# MySQL 内核设计与实现

[MySQL内核设计与实现 豆瓣链接](https://book.douban.com/subject/37470369/)

作者：赵景波；机械工业出版社，2025-7（注：豆瓣该条目 ISBN 为 9787111785651，与手头 9787111778899 略有出入，待核实；同书名可能有印次差异）。本书是面向 MySQL 5.7/8.0 的内核级源码指南：以一条 SQL 语句的完整生命周期为主线，串联连接协议、数据字典（data dictionary）、Server 层查询优化、InnoDB 存储引擎（缓冲池/双写/自适应哈希/后台线程）、索引物理实现、并发控制（MVCC + 锁）与高可用（复制/MGR）。特点是"源码 + 调试环境 + 物理操作剖析"，适合高级岗面试中解释"优化器如何与存储引擎交互"。本书覆盖优化器与执行器为辅，InnoDB 为主；本文笔记在其框架上补足"执行计划如何生成与如何执行"的内核主线。

## 执行计划深度笔记（内核视角）

### 1. SQL 端到端生命周期与源码模块对照

一条 SELECT 的完整路径（模块名以 MySQL 8.0 源码为准）：

1. **网络与分发**：连接线程在 `do_command()` 中读取报文，进入 `dispatch_command()`（sql_parse.cc），按 COM_QUERY 分发。Server 层与客户端交互遵循 MySQL 客户端/服务器协议（client/server protocol），每连接一个线程（8.0 可选线程池 thread pool 为企业版特性）。
2. **解析 parse**：词法分析（lexer）由手写的 flex 替代实现（sql/lex.h、sql_lex.cc）产出 token 流，语法分析（parser）由 bison 生成的 SQL Parser（sql/sql_yacc.yy）产出解析树（parse tree）。8.0 起解析器输出 PT-node（sql/parse_tree_items.h 等），再构造 `Query_block`（旧名 select_lex）。语句级内存用 MEM_ROOT（arena 内存分配器，sql/mem_root_allocator.h）一次性分配、语句结束整块释放，避免碎片。
3. **解析.resolve（语义分析/名字解析 name resolution）**：`Query_block::prepare()` 链路完成表定位（经 8.0 事务性数据字典 dd，sql/dd/），视图展开（view merge/materialization）、常量折叠（constant folding）、子查询转换（IN→semi-join）、外连接消解（外连接转内连接 outer-to-inner join conversion，当 WHERE 中有拒绝 NULL 的条件时）。
4. **优化 optimize**：核心在 `JOIN::optimize()`（sql/sql_optimizer.cc）。先做逻辑重写（logical rewrites）：派生表合并（derived merge）与物化（materialization）二选一、条件传播（WHERE→ON）、`sql/sql_resolver.cc` 与 `sql/sql_union.cc` 等配合；然后进入 join order 搜索。传统优化器（traditional optimizer）基于评分/贪心的有限枚举：`choose_table_order()`（待核实函数名），深度受 `join_buffer_size`/`optimizer_search_depth`（默认 62 内贪心，超出用启发式）约束，底层是 Selinger 风格动态规划（dynamic programming）在左深（left-deep）树上的有限变体。MySQL 8.0 引入实验性 hypergraph optimizer（sql/join_optimizer/ 目录，`hypergraph_join_optimizer.cc`）：把查询建模为超图（hypergraph），join 环判定用 DPhyp 变体算法（Moerkotte & Neumann 提出），再用 Cascades 风格的 cut-and-try 搜索（`RelationalExpression`、`AccessPath` 结构）。
5. **计划生成**：传统优化器直接在 JOIN 上填充 `QEP_TAB`/`AccessPath`；8.0 后统一生成迭代器树（iterator tree，sql/iterators/*.cc，如 `IndexScanIterator`、`MaterializeIterator`）。旧 `CREATE_ITERATOR`（待核实）把 AccessPath 翻译为可执行的 `RowIterator` 链。
6. **执行 execute**：传统路径在 sql_executor.cc（`sub_select()`、`evaluate_join_record()` 等）；8.0 新执行器（iterator executor）改为 pull/迭代器模型，`SELECT_LEX::RunBeforeHooks`（待核实）、入口 `handle_query()` → `Sql_cmd_dml::execute()` → `JOIN::execute() → m_root_iterator->Read()`。EXPLAIN/EXPLAIN ANALYZE 直接在迭代器树上打印实际行数与循环时间。

### 2. 代价模型 Cost Model 内核实现

- **可配置成本表**：MySQL 5.7.12 起引入 `mysql.server_cost`（server 层操作：disk_temptable_create_cost、disk_temptable_row_cost、key_comparison_cost、memory_temptable_create_cost、memory_temptable_row_cost）与 `mysql.engine_cost`（引擎层 io_block_read_cost、memory_block_read_cost，可按 engine_name/设备区分）。`handler` 通过 `cost_model_flags`（待核实）与之联动。
- **索引下潜估算 index dive**：对给定范围调用 `handler::records_in_range(index, min_key, max_key)`，InnoDB 实现为 `ha_innobase::records_in_range()`（storage/innobase/handler/ha_innodb.cc），用 B+ 树上两次叶页定位估算区间内记录数与页数（估算经 `btr_estimate_n_rows_in_range`）。连续等值/范围前缀即可全程 dive，避免依赖估算公式，这也是为什么直方图（histogram，8.0 `ANALYZE ... UPDATE HISTOGRAM`，实现在 sql/mf_histogram/json_dom，待核实）能进一步改善非索引列估算。
- **基数估算（cardinality estimation）**：基于 persistent statistics 的列统计（平均长度、distinct、null 值数）与 `records_in_range` 相乘得出 join 中间结果行数；等值选择率（selectivity）受 `eq_range_index_dive_limit`（默认 200）控制，超过则退化为统计平均。

### 3. handler API 与存储引擎交互（执行器—引擎接口）

- 执行器从不直接碰磁盘，它只通过抽象 handler 类（sql/handler.h）发起调用：`ha_index_read_map`（前缀定位）、`ha_index_next` / `ha_index_prev`、`ha_index_first`/`ha_index_last`、`ha_rnd_next`（全表顺序扫）、`ha_read_range`（范围读）、`ha_rnd_pos`（按 rowid 定位，用于 join buffering 后回表）。InnoDB 侧对应 `ha_innobase::index_read`、`index_next`、`rnd_next` 等模板方法实现。
- **ICP（Index Condition Pushdown，索引条件下推）**：把仅涉及索引列的 WHERE 条件从 Server 层下推到引擎层，在索引记录处先过滤，不合格则跳过回表。开关 `optimizer_switch='index_condition_pushdown'`，内核体现为 handler 的 `index_cond_push` 与 InnoDB 的 `innobase_index_cond`。
- **MRR（Multi-Range Read，多范围读）**：先将二级索引命中的主键（rowid）排序缓冲，再按主键顺序批量回表，把随机 I/O 转为近顺序 I/O；配合 BNL 的 **Batched Key Access（BKA，批量键访问）** 使用 join buffer 攒批。开关 `mrr`、`mrr_cost_based`、`batched_key_access`。
- 分层哲学：执行器（Server 层）只描述"逻辑/算子"，handler 把逻辑算子翻译为引擎调用，数据页的获取、缓存、锁与版本可见性全部由 InnoDB 负责。执行器不直接读磁盘，数据页一律经 **InnoDB Buffer Pool**。

### 4. InnoDB 数据访问路径（Data Access Path）

- 基本单位：**page 页（默认 16KB，可用 `innodb_page_size` 配置）**；B+ 树非叶节点存键+子页指针，**扇出（fanout）通常数百（约 16KB/记录长度），三层树即可支撑千万级行**（书本第 7 章给出 5.7 下的实测：非叶节点约 1200 个指针[待核实]）。
- **聚簇索引（clustered index）**：主键索引即数据本身（叶子页含完整行 + 事务 ID/回滚指针）；表内行按主键物理有序。**二级索引（secondary index）** 叶子存索引键 + 主键值，取整行需**回表（row lookup / back to clustered index）**，代价模型即按此估计二次 B+ 树探测。**覆盖索引（covering index，using index）** 无需回表，是面试常考的 I/O 优化项。
- **页分裂（page split）** 与 **页合并（page merge）**：插入导致页满时按中点或插入点分裂（InnoDB 分裂点选择有 insert-point 与 middle 两种策略[待核实]）；删除后空闲率低于 `MERGE_THRESHOLD`（默认 50%）触发与兄弟页合并。
- **Buffer Pool**：默认改进 LRU：新页插入 **midpoint（new-list 5/8 处，`innodb_old_blocks_pct` 默认 37）**，old 区页须在 `innodb_old_blocks_time`（默认 1000ms）后再次命中才升入 young 区，防全表扫描"一次性污染"。
- **AHI（Adaptive Hash Index，自适应哈希索引）**：以 B+ 树搜索模式监视器（`btr_search_enabled`）自动为热点前缀建哈希，等值查询一次哈希定位直接到叶页。前缀长度受 `innodb_adaptive_hash_index_parts`（默认 8 分区）分片降低争用。
- **readahead 预读**：`buf_read_ahead_random/linear`，线性预读在检测到连续同 extent 页命中超过阈值（5.7 后 `innodb_read_ahead_threshold` 默认 56/64 页）时异步预取下一 extent。
- **持久化统计（persistent statistics）**：`mysql.innodb_table_stats` / `mysql.innodb_index_stats`，采样页数 `innodb_stats_persistent_sample_pages` 默认 20（即随机取 20 个叶页估算索引键分布），`innodb_stats_auto_recalc` 在表数据变化约 10% 时自动重算。

### 5. 执行器模型对照（双语）

- **Volcano / Iterator 迭代器模型（pull-based，拉取式）**：每个算子实现 `open/next/close`，上层算子向下层拉取一行。经典文献：Graefe, "Query Evaluation Techniques for Large Databases", ACM Computing Surveys, 1993。优点：内存按行、任意流式组合；缺点：大量虚函数调用（per-tuple overhead）。
- **向量化（vectorized execution）**：算子按批（batch，数百到数千行）处理，利用 CPU 缓存与 SIMD。代表：MonetDB/X100（Zukowski & Boncz, "MonetDB/X100: A Hyper-Pipelined Query Execution Engine", SIGMOD 2005）。
- **MySQL 8.0/8.4 的折中**：迭代器 + 临时表物化（temp-table materialization）——排序、分组、物化派生表仍走 internal tmp table（8.0 起默认 TempTable 引擎，sql/sql_temptable*.cc，待核实），并非向量化引擎。MySQL 也无 JIT/LLVM 编译执行（对比 SQL Server Hekaton、Spark Codgen）。
- 单线程执行为主（InnoDB 8.0 后有 parallel read 用于一致性读/检查[待核实]），复杂分析靠外部引擎（如 HeatWave）。

### 6. 经典理论论文（中英双语 + 年份）

| 论文 | 作者 | 会议/年份 | 与 MySQL 的关联 |
|---|---|---|---|
| Access Path Selection in a Relational Database Management System（关系数据库中访问路径选择） | Selinger, Astrahan, Chamberlin, Lorie, Price | SIGMOD 1979 | System R；MySQL 传统优化器 join 顺序 DP + 代价估计 的源头 |
| The Volcano Optimizer Generator（Volcano 优化器生成器） | Goetz Graefe | ICDE 1993 | 迭代器执行模型的直接出处 |
| The Cascades Framework for Query Optimization（Cascades 查询优化框架） | Goetz Graefe | IEEE Data Engineering Bulletin 1995 | hypergraph optimizer 的搜索骨架 |
| Analysis of Two Existing and One New Dynamic Programming Algorithm for the Generation of Optimal Bushy Join Trees（三种 DP 连接树生成算法分析） | Moerkotte & Neumann | VLDB 2006 | DPhyp；MySQL 8.0 hypergraph 优化器中避免笛卡尔积 join 树搜索的核心算法 |
| How Good Are Query Optimizers, Really?（查询优化器到底有多好？） | Leis, Mühlbauer, Gubser, Pfister, Neumann, Kemper | VLDB 2015 | 证明基数估算（cardinality estimation）误差是传统优化器计划偏差的第一来源 |
| MonetDB/X100: A Hyper-Pipelined Query Execution Engine | Zukowski, Heman, Nes, Boncz | SIGMOD 2005 | 对照：向量化执行 vs 迭代器 per-tuple 开销 [补充] |

**诊断工具**：
- `optimizer_trace`：`SET optimizer_trace='enabled=on'; EXPLAIN ...; SELECT * FROM information_schema.OPTIMIZER_TRACE;` 输出 join 顺序搜索的每一步代价比较（传统优化器下）。
- `EXPLAIN ANALYZE`（8.0.18+）：执行真条语句并在 AccessPath 树上附 actual rows/loops/time；接受迭代器树（迭代器执行计划）。
- `performance_schema` 语句事件（events_statements_history_long、events_statements_summary_by_digest 等）做历史语句画像。
- `SHOW STATUS LIKE 'Handler%'` 观察 handler 调用次数，是判断"执行器调了哪些引擎原语"最直接的指标（如 Handler_read_key、Handler_read_rnd_next）。

### 7. 面试回答脚本（"一条 SELECT 是如何产生并执行计划的"）

示例回答框架：

1. 报文进入 `dispatch_command(COM_QUERY)`（sql_parse.cc），解析器（flex 版 lexer + bison parser）产出解析树，MEM_ROOT 管理语句活性内存。
2. `Query_block::prepare()` 做名字解析、视图展开、常量折叠、子查询改写（IN→semi-join）、外连接转内连接（语义保证时）。
3. `JOIN::optimize()`（sql/sql_optimizer.cc）做逻辑重写后，进入 join order 搜索：传统优化器对左右深度受限的树做 Selinger 风格 DP/贪心 + 代价估计（server_cost / engine_cost 两张可配置代价表，`records_in_range` 索引下潜估算基数）；8.0 可选 hypergraph optimizer（sql/join_optimizer/，超图模型 + DPhyp 变体 + Cascades 风格搜索）。
4. 代价最低的物理计划被翻译为**迭代器树**（sql/iterators/）：如 `IndexRangeScan → NestedLoopIterator（block-nested-loop/BKA）→ FilterIterator（或 ICP 下推）→ SortIterator → LimitIterator`。
5. 执行（sql_executor.cc 与迭代器执行器）：算子沿 handler API（ha_index_read_map / ha_index_next / ha_rnd_next / ha_read_range）向 InnoDB 要数据；InnoDB 在 B+ 树上定位 16KB 页，命中判断走 Buffer Pool（midpoint LRU），热点等值查询可被 AHI 加速；二级索引命中的过滤条件下推由 ICP 在引擎层完成，MRR/BKA 在回表前对主键排序减少随机 I/O。
6. 输出行沿拉取链向上流动，排序/分组/派生表在内部临时表（TempTable 引擎）物化；期间可通过 EXPLAIN ANALYZE / optimizer_trace / Handler 计数器复盘。

一句话总结："**计划是代价估计的产物，执行是迭代器树沿着 handler API 拉取缓存在 Buffer Pool 中的数据页的过程**；优化器管 join 顺序与访问路径选择，执行器只负责算子编排，数据访问的事实与代价都由 InnoDB 的 B+ 树访问路径决定。"

### 8. 与《高性能MySQL》对照

| 维度 | 本书（MySQL内核设计与实现） | 《高性能MySQL（第4版）》 |
|---|---|---|
| 定位 | 内核/源码级：协议、数据字典、InnoDB 架构、并发控制、高可用都落到源码与调试 | DBA 工程实践：索引/查询优化、复制、备份、可观测性、容量规划 |
| 执行计划 | 拆到 `JOIN::optimize` / 迭代器树 / handler API / 记录级 InnoDB 访问路径 | 拆到 EXPLAIN 输出解读、索引设计、"最优访问路径" 的朴素选型规则 |
| 理论 | 关联优化器经典论文与代价模型内核 | 少理论，多经验法则与 schema/查询 反模式 |
| 适用 | 内核开发、高级面试（解释"为什么索引这样生效"） | 日常调优、 运维、故障处理佳 |
| 风格 | 源码调试路径+架构图+参数命名 | 实战 checklist + 基准方法 |

一句话："本书解释**为什么**（内核层），HPM 解释**怎么做**（工程层），两者互补。"

---

#### 不确定标注清单

- ISBN 两处不一致：用户给定 9787111778899 vs 豆瓣条目 9787111785651 —— 待核实。
- 原书覆盖版本：豆瓣简介为 5.7 + 8.0，8.4 覆盖度待核实（本文笔记为通识补充）。
- 部分函数/文件名按 8.0 内核记忆给出：`choose_table_order()`、`CREATE_ITERATOR`、`cost_model_flags`、`innobase_index_cond`、`Sql_cmd_dml::execute()` 的调用链细节等标注了"待核实"或受版本影响，内核开发时请以对应版本源码为准。
- InnoDB 非叶节点具体扇出数值（本笔记引用 1200/页）随行长与页大小变化，书中数值待核实。
