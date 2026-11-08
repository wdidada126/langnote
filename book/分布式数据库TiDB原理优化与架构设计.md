# 分布式数据库 TiDB：原理、优化与架构设计——执行计划笔记

- 书目：《分布式数据库 TiDB：原理、优化与架构设计》（机械工业出版社，ISBN 978-7-111-77223-1）
- 核心章节：第 7 章"SQL 优化"（优化器工作原理、查看执行计划、执行计划管理 Optimizer Hints / Binding）、第 9 章"执行计划缓存"
- 辅助资料：PingCAP 社区文章《TiDB 优化器与执行计划管理实践》（CBO 流程、代价公式、选错计划原因）、TiDB 官方文档 EXPLAIN/EXPLAIN ANALYZE/SPM/Plan Cache、TiDB 源码阅读系列（两阶段优化、required property）
- 整理日期：2026-11-02（硕博水平笔记，核心概念中英双语对照）

## 1. SQL 层架构与两阶段优化流程

TiDB 采用计算存储分离（storage-compute separation）架构：tidb-server 是无状态计算节点，负责 SQL 解析、优化、生成执行计划并归并计算；数据存储在 TiKV（行存，OLTP）与 TiFlash（列存，OLAP），由 PD 调度。

优化流水线（planner pipeline）：

1. **Parser**：基于系统生成的 yacc/goyacc 语法解析器（lexer/parser 由 grammar 文件系统生成，源码阅读系列有专文）将 SQL 文本解析为抽象语法树（AST，Parse Tree）并进行合法性检查。
2. **逻辑优化（Logical Optimization，rule-based / 基于规则）**：对逻辑计划施加启发式规则改写（logical rewrite rules），包括：
   - 谓词下推（predicate pushdown）：过滤条件下推至扫描/连接附近，甚至推到 coprocessor 下压到存储层；
   - 列裁剪（column pruning）：只保留父算子所需的列，减少传输数据量；
   - 聚合消除（aggregation elimination）、去重消除、外连接转内连接（outer join elimination）、最大最小消除（max/min elimination）、子查询展开（query decorrelation，decorrelated logical plan）等；
   - 索引合并（index merge）的逻辑部分。
3. **物理优化（Physical Optimization，cost-based / 基于代价）**：从逻辑计划出发，自顶向下为每个节点选择物理算子（physical operator）并确定 Join 顺序与访问路径。关键概念是 **required property**（所需物理属性，如输出按某键有序）：物理优化在满足子节点 required property 的候选实现中比代价，必要时插入排序等"强制属性"算子（enforce props）。源码中逻辑优化对应 `planner/core` 的 `logicOptimize`（规则由 `opt-rule-list` 驱动），物理优化对应 `physicalOptimize`/`prop` 体系。
   - Join 顺序：表数量小（阈值内）采用动态规划（dynamic programming），否则退化为贪心（greedy join reorder）（确切阈值与变量名待核实）。
4. **Plan Cache（计划缓存）**：命中缓存的计划可跳过 Parser 之后的优化阶段；直方图等统计信息更新会触发缓存失效（详见第 4 节）。

最后生成的 PhysicalPlan 通过 distsql 层构造 Coprocessor 请求分发执行。执行器采用火山模型（Volcano / iterator model）逐行拉取；部分算子（如 HashAgg、TiFlash 侧）有向量化／批量执行（vectorized execution）实现。

## 2. EXPLAIN 输出与 FORMAT 选项

`EXPLAIN`（不执行查询）输出 5 列（官方文档已核实）：

| 列 | 含义（中英对照） |
| --- | --- |
| id | 算子 ID（operator ID），树状结构：数据自子节点流向父节点，每个算子有且仅有一个父节点；树状缩进表达计划结构 |
| estRows | 估计行数（estimated rows），依据统计信息与算子逻辑估算；v4.0 之前叫 count；v6.4.0 起 IndexJoin/Apply 的 Probe 端子节点 estRows 语义有变化 |
| task | 算子所属 task 类型：root task 在 tidb-server 执行；cop task 在 TiKV/TiFlash 并行执行；拓扑为一个 root task 挂多个 cop task，root 以 cop 输出为输入（task: root vs cop[tikv]/cop[tiflash]） |
| access object | 访问对象（access object）：表 table、分区 partition、索引 index（仅直接访问数据的算子具有） |
| operator info | 算子其他信息，如扫描范围 range、排序 keep order、统计信息状态 stats:pseudo（表示无可用统计信息） |

`EXPLAIN ANALYZE` 真实执行并返回额外列：actRows（实际行数）、execution info（含 cop_task rpc 时间、TiFlash dtfile 扫描信息）、memory、disk。

`FORMAT` 选项（已核实，官方列出的全集）：默认（即 `row`）、`brief`（算子 ID 简化）、`dot`（DOT/graphviz 图格式，可转 PNG）、`row`（默认表格）、`tidb_json`（JSON 数组，含 subOperators；注意 TiDB 不支持 MySQL 的 `FORMAT=JSON/TREE`）、`verbose`（额外输出 estCost 代价估算列）、`plan_cache`（显示计划缓存命中诊断信息于 warning）、`cost_trace`（扩展 row，额外输出 estCost 与 costFormula 代价公式列）。

## 3. 统计信息与 CBO：代价估计与选错计划

统计信息（Statistics）基础：

- `ANALYZE TABLE [WITH 'option']` 手动收集；自动分析（auto analyze）由 `tidb_auto_analyze_ratio`（修改行数占比超过阈值）与时间窗口（`tidb_auto_analyze_start_time` 等）触发；系统表 `mysql.stats_meta / stats_buckets / stats_histograms / stats_topn`，可用 `SHOW STATS_META / STATS_TOPN / STATS_HEALTHY / STATS_BUCKETS` 查看。
- 直方图（histogram）：等深直方图（equal-depth histogram）＋ TopN 值；高频值用 TopN 精确统计，其余用桶内均匀分布假设。
- 直方图之外的两个 sketch（已核实，非 HyperLogLog）：**NDV（number of distinct values）估计使用 FMSketch（Flajolet-Martin sketch，基数估计），等值查询频次估计使用 CMSketch（Count-Min sketch，频率估计）**。若旧资料称 HLL，是指通用基数估计思想；TiDB 实现为 FMSketch（原任务笔记中"HyperLogLog"说法已在本次整理中更正）。
- 无统计信息或过期时执行计划显示 `stats:pseudo`，估计不可靠。
- 多列相关性：TiDB 支持多列索引前缀统计；列组合选择率（multi-column correlated selectivity）有依赖列统计（`tidb_multi_plan_...`，上述变量名待核实）。

代价公式（community 文章示例，经化简，具体系数以版本为准，待核实）：索引回表读（IndexLookUp）类代价形如 `cost = a * (C(读索引, N_index) + sel * C(回表, N_table))`，即"索引行数 + 选择率 × 回表行数 + 网络/常量项"；CBO 用统一 cost model（早期模型未充分校准，v6.x 引入优化器代价模型改进与 more accurate cost，具体版本待核实）。

**优化器选错计划的确切常见原因**（对应"参数化错误/region 估计"条目，写确切版）：
1. 统计信息过期（stale stats）或缺失（pseudo stats）——写入热点导致 count 快速漂移；
2. 列间相关性：优化器默认列独立假设（independent assumption），组合谓词选择率乘法失真；
3. 行数估计把 region/存储层信息当近似输入，region 数量与实际行规模不匹配（尤其写入尚未自动 analyze）；范围查询在均匀分布假设下失真；
4. 代价模型粗糙/未调参、个别算子代价常数与人手上限不符；
5. 多表 Join 搜索空间被限制（DP 表数上阈值后贪心非最优）；
6. 参数化问题：缓存/绑定计划中的常量按 point 估计失效（计划与字面值分布不匹配）。

## 4. 优化器干预：Hints、SPM 绑定、Plan Replay、计划缓存

- **Optimizer Hints**（基于 MySQL 5.7 注释式语法 `/*+ HINT(...) */`，放置于 SELECT 后）。已核实的常用 Hint：`USE_INDEX(t, idx)`、`IGNORE_INDEX(t, idx)`、`FORCE_INDEX`（与 USE_INDEX 同效果）、`USE_INDEX_MERGE(t, idx...)`、`HASH_JOIN(t...)`（旧名 `TIDB_HJ`）、`MERGE_JOIN(t...)`（旧名 `TIDB_SMJ`）、`INL_JOIN / INL_HASH_JOIN / INL_MERGE_JOIN` 与 `NO_INDEX_*` 系列、`SEMI_JOIN_REWRITE()`、`READ_FROM_STORAGE(TIFLASH[t..], TIKV[t..])`、聚合相关 `HASH_AGG / STREAM_AGG`、MPP 相关 `MPP_1PHASE_AGG / MPP_2PHASE_AGG / BROADCAST_JOIN / SHUFFLE_JOIN`。Hint 不生效需用 `SHOW WARNINGS` 排查（表名/库名缺失、位置错误等）。
- **SQL Plan Management（SPM）**：将"绑定"作为保证计划稳定的机制。
  - 手动绑定（manual binding）：`CREATE BINDING` / `DROP BINDING` / `SHOW BINDINGS`；
  - 基线采集（baseline capture）：`SET GLOBAL tidb_capture_plan_baselines = ON` 自动为多计划语句建立绑定；
  - 基线演进（baseline evolution）：`SET GLOBAL tidb_evolve_plan_baselines = ON` 自动验证新计划并入绑定（开启后代价较大，生产慎用）；`EXPLAIN FORMAT = verbose` 可显示绑定信息来源。
- **PLAN REPLAYER**（plan replay）：`PLAN REPLAYER DUMP` 一键导出现场（表结构、统计信息、SQL、绑定、执行计划），`RESTORE`/`CAPTURE`/`EXTRACT` 恢复或持续捕获问题现场，便于问题重现与归档（CAPTURE 引入版本待核实，约 v6.2 前后）。
- **Plan Cache（计划缓存）**：
  - Prepared 语句计划缓存（Prepared execution plan cache）：对 PREPARE/EXECUTE 与ד + 客户端二进制协议生效，主要适用简单计划（PointGet / IndexLookUp / TableScan 等算子，且计划规模在限定内；早期版本即已支持，精确引入版本待核实；命中的作用：跳过 Parser 后的优化阶段）；
  - 非 Prepare 语句计划缓存（non-prepared plan cache）：`tidb_enable_non_prepared_plan_cache` 自 v7.1.0 引入；限制适用语句形态（简单 SELECT/UPDATE/DELETE/REPLACE 等，不支持窗口函数、随机函数等），可缓存计划最大大小 `tidb_plan_cache_max_plan_size` 默认 2 MB（v7.1.0 起，官方文档核实）；诊断用 `EXPLAIN FORMAT = "plan_cache"`；
  - 缓存以 SQL digest / plan digest 为 key，schema 版本、统计信息版本变化会失效。

## 5. 分布式执行：Coprocessor 与 MPP

- **Coprocessor（下推计算）**：优化器在物理优化阶段将谓词过滤、聚合初算、列裁剪下推成 cop task 发往 TiKV/TiFlash，多范围并行；root task 汇总结果。task 列中表现为 `cop[tikv]` / `cop[tiflash]`。
- **TiFlash + MPP 引擎**：TiFlash 是 Raft Learner 列存副本，TP/AP 隔离读取；MPP 模式（v5.0 引入 beta，GA 版本待核实约 v6.x）允许 Join/Agg 在 TiFlash 多节点间 shuffle 执行：**Broadcast Join（广播）** 与 **Shuffle（Shuffled Hash Join，Hash Join 按交换键分区，exchange operator 概念）**；聚合可一阶段（MPP_1PHASE_AGG）或两阶段（MPP_2PHASE_AGG）。选择 MPP 的判定依赖表规模估算（waiting 默认策略待核实）。
- **Region 与查询局部性（query locality）**：数据按 region 切分置于 TiKV Leader；region 分裂影响扫描范围请求分布，`SPLIT REGION` 大表预分裂可减少热点；扫描算子在 access object/operator info 反映 range 划分，实际 region 数影响并发请求构造（distsql 并发度，`tidb_distsql_scan_concurrency`）。

## 6. 理论与经典论文（双语对照）

- **TiDB 论文**："TiDB: A Raft-based HTAP Database"，PVLDB 13(12): 3072-3084，VLDB 2020（作者 Dongxu Huang, Qi Liu, Qiu Cui 等，PingCAP 团队，通讯作者 Zhuhe Fang；已核实）。覆盖 Raft-based HTAP、TiKV 行存 + TiFlash 列存 learner 副本、乐观/false 冲突处理等。
- **通用查询优化经典**：
  - Selinger et al., "Access Path Selection in a Relational Database Management System"（System R，SIGMOD 1979）——代价模型与动态规划 Join 顺序的源头；
  - Graefe, "Query Evaluation Techniques for Large Databases"（ACM Computing Surveys 1993）与 Graefe & McKenna, "The Volcano Optimizer Generator"（ICDE 1993）；Graefe, "The Cascades Framework for Query Optimization"（Data Engineering Bulletin 1995）——Volcano/Cascades 内存结构化优化器框架；
  - "How Good Are Query Optimizers, Really?"（Viktor Leis et al., PVLDB 9(3), VLDB 2015）——cardinality estimation 是选错计划的头号原因，实证划定了 join order search 的评价标准；与本书第 3 节 TiDB 选错原因相互印证。
- **执行模型**：TiDB 执行器采用火山模型（Volcano / iterator model，源码阅读系列与官方文档均有专述）；与之对照的有向量化执行（vectorized execution，TiFlash 采用）、批处理模型（Spark 等采用），可在持续追问时展开。

## 7. 面试要点：TiDB 执行计划如何生成与执行

标准回答框架（Bilingual keywords）：两阶段优化 + 分布式执行 + 干预手段。

1. **生成**：Parser（yacc AST）→ 逻辑优化（规则：predicate pushdown / column pruning / aggregation elimination / index merge 等 rule-based rewrite）→ 物理优化（Cost-Based，逐算子选物理实现，尊重 required property，小表 DP 大表贪心定 Join 序）→ distsql 构造 root/cop task。
2. **执行**：tidb-server 执行 root task（火山模型 iterator），下推部分以 cop task 并行执行于 TiKV/TiFlash coprocessor；AP 请求可经 TiFlash MPP 用 Broadcast/Shuffle Hash Join 跨节点执行；EXPLAIN 五列 id/estRows/task/access object/operator info 全面描述，task 列区分 root 与 cop[tikv]/cop[tiflash]。
3. **统计与代价**：histogram（等深）+ TopN，NDV 用 FMSketch、频率用 CMSketch；ANALYZE/auto analyze 维护；stats:pseudo、列独立假设、Join 搜索上限是选错主因（呼应 Leis 2015）。
4. **稳定性干预**：Optimizer Hints（USE_INDEX/IGNORE_INDEX/READ_FROM_STORAGE 等）、SPM（CREATE BINDING 手动绑定、baseline capture、evolution）、Plan Replay 现场复现、Plan Cache（Prepared + v7.1+ 非 Prepared，digest 失效机制）。
5. **高阶加分点**：cost_trace/verbose 查看代价公式与 estCost；format=tidb_json 用于程序化读取；PLAN REPLAYER 供 On-Call 诊断；TiDB 不支持 MySQL FORMAT=JSON/TREE。

## 不确定与待核实清单

1. Plan Cache（Prepared）精确引入版本（社区文章与书中口径需对照）——待核实；
2. Join reorder DP 的表数阈值与相关变量名——待核实；
3. 代价公式具体系数与"代价模型改进/大规模校准"的版本——待核实；
4. 依赖列统计 / multi-column selectivity 相关变量名（tidb_multi_plan_... 记忆可能不准）——待核实；
5. PLAN REPLAYER CAPTURE 的引入版本（约 v6.2）——待核实；
6. TiFlash MPP 的 GA 版本（约 v6.x）与 MPP 路径选择的默认策略参数——待核实。
