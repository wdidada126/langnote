# OceanBase 数据库执行计划笔记

对应来源：《OceanBase数据库原理与开发实践》(ISBN 9787111798347) 第6章《SQL查询处理与调优》、《金融数据库转型实战：基于OceanBase》第6章、《OceanBase数据库源码解析》(read.douban.com/ebook/440564636)，以及 OceanBase 官方文档（SQL 请求执行流程 / SQL 执行计划 / 实时执行计划展示 / 分布式计划的生成）。本文面向硕博水平读者，中文为主，核心概念附英文对照。

## 0. 资料来源与章节分工

| 资料 | 对应知识点 | 视角 |
| --- | --- | --- |
| 《OceanBase数据库原理与开发实践》第6章 | 执行计划简介、执行计划算子、计划缓存（Plan Cache）、实时执行计划展示（Real-time Plan Display）、分布式执行计划生成（Distributed Plan Generation） | 开发实践，与面试匹配度最高 |
| 《金融数据库转型实战：基于OceanBase》第6章 | 性能调优实战，视图 GV$OB_PLAN_CACHE_PLAN_EXPLAIN 及 TABLE SCAN、JOIN 等常见算子的解读 | 运维/DBA 调优 |
| 《OceanBase数据库源码解析》 | SQL 引擎源码层面：优化器（Optimizer）与执行计划的内部实现 | 源码级，适合高级岗深挖 |
| 官方文档 | SQL 请求执行流程、EXPLAIN 命令格式、查看执行计划、分布式计划生成 | 权威表述，本文事实基准 |

## 1. SQL 请求执行流程（SQL Request Execution Pipeline）

官方文档给出的完整流程（自上而下依次为）：

1. **快速参数化模块（Fast Parameterization）**：将 SQL 中的常量转换为参数，以参数化后的 SQL 文本作为键去 Plan Cache 中取计划，使"仅参数不同"的 SQL 复用同一计划。
2. **执行计划缓存模块（Plan Cache）**：首次执行时生成的执行计划缓存在内存中，后续相同参数化文本直接命中，避免重复优化。
3. **词法/语法解析模块（Parser）**：将 SQL 字符串切分为"单词"（Token），按语法规则生成带语法结构信息的**语法树（Syntax Tree / Parse Tree）**。
4. **语义解析模块（Resolver）**：依据数据库元信息（Meta Data）把 Token 翻译成库、表、列、索引等对象，进行名字解析（Name Resolution）与视图展开（View Unfolding），生成带数据库语义的**语句树（Statement Tree）**。
5. **查询改写（Query Rewrite）**：将一个 SQL 改写为更易优化的等价 SQL，典型规则包括谓词下推（Predicate Pushdown）、外连接消除（Outer Join Elimination）、子查询展开/上拉（Subquery Unnesting、子下推）、相关条件改写等（细则各版本实现有差异，待核实）。
6. **优化器（Optimizer）**：SQL 请求优化的核心，综合考虑 SQL 语义、对象数据特征（统计信息 Statistics）、对象物理分布等因素，解决**访问路径选择（Access Path Selection）、联接顺序选择（Joining Order）、联接算法选择（Join Algorithm Selection）、分布式计划生成（Distributed Plan Generation）**等核心问题，产出最佳执行计划。
7. **代码生成器（Code Generator）**：将执行计划转换为可执行的代码/物理算子树，本身不做优化决策。

说明：官方流程把"查询改写"作为独立阶段（类似其他系统的 Transformer 阶段），Optimizer 阶段主要指基于代价的计划枚举；写代码时不改 README 文档视角的"改写 + 代价优化"两阶段说法，细节以源码（《OceanBase数据库源码解析》）为准（待核实：改写是否完全发生在 CBO 之前）。OceanBase 同时兼容 MySQL 模式与 Oracle 模式租户，语法层兼容但优化器为自研实现，并非直接继承 MySQL 优化器。

## 2. 逻辑执行计划与物理执行计划（Logical Plan vs Physical Plan）

- **逻辑执行计划（Logical Plan）**：EXPLAIN 展示的是优化器针对该 SQL 生成的计划形状，以树（Operator Tree）形式表示，每个节点是一个算子（Operator）。
- **物理执行计划（Physical Plan）**：Code Generator 产出、实际在执行器（Executor）中被调度的算子树；分布式场景下还会被切分成多棵子树在多个 OBServer 上并发执行。
- EXPLAIN 展示的是"将要使用"的候选计划（Plan Cache 未命中时由优化器现算），不等于缓存中真实执行的计划，后者要用实时执行计划展示查询（见第 3 节）。

**EXPLAIN 命令格式（EXPLAIN Command Formats）**：

| 命令 | 说明 |
| --- | --- |
| `EXPLAIN BASIC` | 最基本的计划展示，只列算子树 |
| `EXPLAIN`（默认） | 标准/传统表格输出，含各算子的 output/filter、access 列、分区等 `Outputs & filters` 信息 |
| `EXPLAIN EXTENDED` | 最详细的计划展示，通常用于排查问题（含更多内部信息） |
| `EXPLAIN OUTLINE` | 显示该 SQL 的 Outline 信息（计划固化的中间表示，见第 6 节） |
| `EXPLAIN PLAN_CACHE` | 展示该 SQL 在计划缓存中（会命中）的计划形状 |
| `FORMAT = {TRADITIONAL \| JSON}` | 输出格式选项：TRADITIONAL 为表格（默认），JSON 以键值对输出，包含 EXTENDED 与 PARTITIONS 信息 |

核实说明：四种模式（BASIC/EXPLAIN/EXTENDED/OUTLINE）与 FORMAT=JSON 均已由官方文档确证；"五种"说法中的 PLAN_CACHE 见于官方计划绑定文档指引，各版本文档粒度不一致，使用时以当前版本手册为准（待核实）。

## 3. 计划缓存（Plan Cache）与实时执行计划展示（Real-time Plan Display）

一句话：**参数化后的 SQL 文本是计划缓存的 Key；首次执行走"解析→改写→优化→代码生成"全流程并把物理计划入缓存，之后同文本请求直接命中缓存中的计划**。命中与否取决于参数化 SQL 文本一致、以及计划缓存对象未被淘汰/失效（Schema 变更、统计信息更新、Hint 变化等会使计划失效并重新生成；具体失效条件待核实）。

相关视图：

| 视图 | 作用 |
| --- | --- |
| `GV$OB_PLAN_CACHE_PLAN_EXPLAIN` | 集群维度查询计划缓存中已缓存计划的算子树形状（对应 Oracle 模式为 GV$PLAN_CACHE_PLAN_EXPLAIN，视版本而定，待核实） |
| `V$OB_PLAN_CACHE_PLAN_EXPLAIN` | 当前租户当前 OBServer 上的缓存计划形状 |
| `GV$OB_PLAN_CACHE_PLAN_STAT` | 缓存计划的统计信息（执行次数、命中、内存占用等，待核实列含义） |
| `GV$OB_PLAN_CACHE_STAT` | 计划缓存整体（SQL 语句/内存）统计，待核实 |

**实时执行计划展示（Real-time Plan Display）**：即直接查 `GV$OB_PLAN_CACHE_PLAN_EXPLAIN` / `V$OB_PLAN_CACHE_PLAN_EXPLAIN`，得到的是**计划缓存中真实在执行的物理计划**；而 EXPLAIN 得到的是**逻辑展示的计划**，两者一致与否本身就是诊断计划缓存未命中或计划退化的手段。《金融数据库转型实战》第6章正是基于该视图做调优分析。

## 4. 执行计划算子（Execution Plan Operators）

算子（Operator）是执行计划树的基本节点，每个算子由算子 ID、算子名称、访问对象（NAME）、估算行数（EST. ROWS）、代价（COST）标识，并附 `Outputs & filters` 说明。

**访问类算子（Access Operators）**

- `TABLE SCAN`：全表/索引范围扫描的通用展示，配合 `access` 列说明命中的索引与扫描的分区（`partitions(p[0-4])`）。
- `TABLE GET`：按主键或唯一索引取单行的点查询算子（Get 算子）。
- `INDEX SCAN`：走二级索引扫描，必要时伴随回表（Table Lookup / 回表，索引 merges（回表合并）细节待核实）。

**连接算子（Join Operators）**

- `NESTED-LOOP JOIN`（NLJ，嵌套循环连接）：驱动表每取一行即探测被驱动表；计划中可见 `nl_params_` 传递参数。
- `BLOCK NESTED LOOP`（BNLJ，块嵌套循环连接）：无可用索引时的批量缓存选择。
- `MERGE JOIN`（MJ，归并连接）：两侧输入按连接键有序时逐块归并，分布式计划中常见。
- `HASH JOIN`（HJ，哈希连接）：等值连接，先建哈希表再探测（Build/Probe）。

**分组与排序算子（Grouping / Sorting Operators）**

- `MERGE GROUP BY`、`HASH GROUP BY`、`AGGREGATE`、`SORT`、`LIMIT`：分别对应利用有序性归并分组、哈希分组、去重聚合、排序与取前 N 行。涉及 `T_FUN_SUM` 等聚合函数的输出可见于 `output([...])`。

**分布式交换算子（Distribution/PX Operators）**（详见第 5 节）

- `PX COORDINATOR`：并行执行协调器，汇聚各工作线程结果。
- `EXCHANGE IN DISTR / EXCHANGE OUT DISTR`：跨节点数据交换的入/出口。
- `EXCHANGE OUT DISTR (HASH) / EXCHANGE OUT DISTR (PKEY)`：按哈希或按分区键（Partition Key）重分布。
- `PX PARTITION ITERATOR`：分区迭代器，对参与分布式的分区表按分区逐个下发扫描。

## 5. 分布式执行计划（Distributed Execution Plan）

官方文档《分布式计划的生成》给出的关键事实（示例均已确证）：

- 对一个 HASH 分区 5 份的表 `t1` 做 `SELECT * FROM t1`：
  ```
  |0 |PX COORDINATOR          |
  |1 | EXCHANGE OUT DISTR     |
  |2 |  PX PARTITION ITERATOR |
  |3 |   TABLE SCAN           |
  ```
  即：扫描下推到各分区所在 OBServer 执行，结果经 EXCHANGE 汇聚到协调者。
- `SUM GROUP BY` 若分组键与分区键不一致，计划会变为**两阶段聚合（Two-phase Aggregation）**：`HASH GROUP BY -> EXCHANGE IN DISTR <- EXCHANGE OUT DISTR (HASH) <- HASH GROUP BY <- PX PARTITION ITERATOR <- TABLE SCAN`，本地预聚合后按分组键重分布（Redistribution）再做全局聚合。
- 两张分区表等值连接（Partition-wise Join，分区级并行 join）：若两表按相同键哈希分区，可各自本地扫描后 `MERGE JOIN`，无需额外重分布；否则通过 `EXCHANGE OUT DISTR (PKEY)` 把一侧数据按分区键广播/重分布，再以 `NESTED-LOOP JOIN` 消费。
- **并行执行（Parallel Execution，DOP）**：算子上标记 `dop=Degree of Parallelism`；Stage/Stream 概念上，计划按同一 EXCHANGE 层切分成多个子计划（Stage），同一 Stage 内的数据流（Stream）在各工作线程间并行流转（Stage 划分术语属于通用并行执行框架表述，OB 内部具体命名待核实）。
- **表组（Table Group）**：把相关分区表的分区放在同一日志流/存储节点，使得分区级 join 能就近执行，避免跨机交换（与 Partition-wise Join 配合使用）。
- 数据交换的网络/存储交互遵循 ObIO/内存 copy 语义（ExIO 名称待核实，官方文档多用 EXCHANGE 算子描述）。

## 6. 优化器干预：Hint 与 Outline（Hint and Outline / Plan Freezing）

- **Hint（提示）**：在 SQL 中显式指定访问路径、连接算法、连接顺序、并行度等（如 `/*+ LEADING(...) USE_HASH(...) */`，具体 Hint 清单待核实），优化器受hint约束生成计划。
- **Outline（执行计划固化的中间表示/大纲）**：OceanBase 特色机制，通过 `EXPLAIN OUTLINE` 可查看该计划的 Outline 文本；`CREATE OUTLINE` 将特定 SQL 的计划固化（Plan Freezing），此后即使统计信息变化也按固定计划执行（与 SPM/计划绑定的关系、版本差异待核实）。
- **计划绑定（Plan Binding / SPM 思路）**：官方文档把"计划绑定"描述为保证关键 SQL 稳定性的手段，通过查询 `GV$OB_PLAN_CACHE_PLAN_EXPLAIN` 查看缓存计划形状辅助绑定验证。

## 7. 理论与经典论文（Theory and Classic Papers）

- **OceanBase 官方论文**：*OceanBase: A 707 Million tpmC Distributed Relational Database System*, VLDB 2022（记录 TPC-C 基准与 Paxos 复制、分布式事务与查询执行核心技术）。执行引擎遵循火山模型（Volcano 迭代器模型），逐层调用算子拉取（pull-based）下一行。
- **Selinger et al., SIGMOD 1979**：*Access Path Selection in a Relational Database Management System*，奠基性的动态规划连接顺序选择与基数估计（Cardinality Estimation）框架，OceanBase 的 CBO 亦遵循"基于代价选择最优计划"这一思想。
- **Volcano（Graefe 1993）** 与 **Cascades（Graefe 1995）**：物理算子树 + 代价驱动的计划生成/枚举范式（Volcano/Cascades Optimizer Framework）。
- **与 MySQL 的关系**：OceanBase 提供高度兼容的 MySQL 模式（语法、协议兼容），使迁移应用无需大改；但其 SQL 引擎（Parser/Resolver/Rewriter/Optimizer/Executor）为自研实现，优化器并非 MySQL 内核移植。这一"兼容但不继承"的定位是阅读源码时的基本前提。

## 8. 面试总结：OceanBase 执行计划如何生成与执行

按"生成—呈现—缓存—执行—分布式"五步作答：

1. **生成**：Parser 生成语法树 → Resolver 依据元数据完成名字解析/视图展开 → 查询改写（谓词下推、外连接消除、子查询展开）→ 基于代价的优化器综合访问路径、连接顺序、连接算法与数据分布，生成最佳计划 → Code Generator 生成可执行计划。
2. **呈现**：`EXPLAIN [BASIC|EXTENDED|PLAN_CACHE|OUTLINE]` 与 `FORMAT={TRADITIONAL|JSON}` 查看逻辑计划，读算子树时关注算子名、access 列、EST. ROWS、COST、dop 与 partitions。
3. **缓存**：快速参数化以参数化 SQL 文本为 Key 查 Plan Cache，命中则复用物理计划；看不一致用实时执行计划展示（`GV$OB_PLAN_CACHE_PLAN_EXPLAIN`），这是 OceanBase 区别于"每次现算"的最主要特征之一。
4. **执行**：火山模型逐算子拉取行数据执行；算子包括 TABLE GET/TABLE SCAN、NLJ/BNLJ/MJ/HJ、GROUP BY/SORT/LIMIT 等。
5. **分布式**：分区表计划包含 PX COORDINATOR、EXCHANGE IN/OUT、PX PARTITION ITERATOR；通过哈希/分区键重分布实现全局聚合与跨分区 join，利用表组（Table Group）与 DOP 控制数据倾斜与并行度；可通过 Hint 与 Outline 固化计划（计划绑定）。

加分点：能同时说出"逻辑 EXPLAIN 计划与缓存物理计划可能不一致"，并解释两阶段聚合与 Partition-wise Join 何时出现。

## 附：待核实清单

1. 查询改写具体规则项在各版本中的覆盖范围（谓词下推、外连接消除、子查询展开、相关条件改写等）。
2. `EXPLAIN PLAN_CACHE` 在部分文档版本中未与 BASIC/EXTENDED/OUTLINE 并列列出，"五种格式"提法需按所用版本文档核对。
3. `GV$OB_PLAN_CACHE_PLAN_STAT` / `GV$OB_PLAN_CACHE_STAT` 具体列含义与 V$/GV$ 在 Oracle 模式下的对应视图名。
4. Stage/Stream 划分与 "ExIO" 命名：官方文档以 EXCHANGE 算子描述数据交换，"ExIO"字样未在所查官方文档确认。
5. OceanBase 源码中改写（Rewriter/Transformer）与 CBO 的确切边界、《OceanBase数据库源码解析》对应章节号。
6. 二级索引扫描的回表（Table Lookup）在计划中的具体算子命名与合并回表 optimizations。
7. OceanBase 与 MySQL/Aurora 风格代价模型的任何"继承"说法：仅语法/协议兼容，优化器实现独立已按官方表述转述；论文外的实现细节未展开。
