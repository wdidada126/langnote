# Doris 执行计划与查询优化笔记（覆盖《Doris实时数据仓库理论与实战》《深入理解Doris》《Doris查询优化》第7章）

来源：《Doris实时数据仓库理论与实战》（ISBN 9787302662686，含“动态调整执行计划”“向量化查询引擎”）、《深入理解Doris：原理与应用》（第5章 查询规划器原理、Pipeline 执行引擎；第8章 数据湖查询原理）、《Doris查询优化》所属书籍（ISBN 978-7-111-72631-9，第7章：FE 生成 Plan Node Tree 两阶段）。整理日期：2026-11-02。

## 一、Doris 架构（双语）

- **FE（Frontend，前端）**：Java 进程，负责元数据、集群管理、SQL 解析与**查询规划 planner**，内置 MySQL 协议网关；每条 SQL 先在 FE 完成解析、分析、优化，生成可以下发的物理执行计划 Plan Fragment 树。
- **BE（Backend，后端）**：C++ 进程，负责**存储与执行**（Tablet 存取、向量化算子、Shuffle/Exchange 数据传输、Compaction）。执行期间 BE 之间通过 RPC（brpc）交换数据页 chunk。
- **血统 lineage**：Doris 源自百度 PALO（2008，凤凰巢统计系统），2017 年入 Apache 孵化、2018 年毕业成 Apache Doris。**StarRocks 是 2020 年由百度 Doris 部分核心成员基于 Apache Doris 0.13 分支 fork 出来的项目（曾名 DorisDB，后改名 StarRocks，由 CelerData 商业化）**，因此两者架构（FE/BE、分区+分桶的三层数据组织、向量化执行核心）同源，但优化器与 lakehouse 促使独立演进（详见 StarRocks 官方“inspired by Apache Doris”声明与 Medium 对比文）。

## 二、查询规划器 Planner（双语）

- **传统两阶段规划两阶段（older/traditional planner）**：FE 生成 **Plan Node Tree** 分为两阶段，第7章重点：
  1. **单表计划**：先为每个单表生成内部 PlanNode（Scan、Project、Select、Agg、Sort 等），依据分区剪枝 partition pruning、分桶裁剪 bucket prune、列裁剪 column prune 与**基于统计 + 启发式启发式规则**选择访问路径（前导索引/倒排/ordinal 等）；
  2. **多表 Join 计划**：自底向上两两 join，基于 join 顺序启发式与统计信息选择物理 join 算法（hash join、broadcast/shuffle）。
- **新优化器 Nereids（Apache Doris 2.0 引入）**：基于 **Cascades 框架**（官方文档原文“基于 Cascades 框架构建的现代化查询优化器”），先走一轮 **Rewrite Rules** 规则重写（RBO），再进入 **Memo**（Group/GroupExpression 记忆化搜索）结合统计信息做 **CBO 搜索**，得到最优物理计划。规划的“两阶段”在 Nereids 中变为：Rewrite（改写）→ Memo（基于代价的搜索）。待核实：与 StarRocks 自研 Cascades 变体的具体差异。
- **Plan Fragment/Node 树（双语）**：最终计划切分成多个 **plan fragment**（Root、Intermediate、Leaf），Fragment 间通过 Exchange 传输；EXPLAIN 输出即按 plan fragment 组织的 plan node tree。教材第7章核心考察点即是“FE 生成 Plan Node Tree 的两阶段过程”。

## 三、执行引擎（双语）

- **向量化执行 vectorized execution**：Doris 1.x 中执行器从**逐行火山模型 Volcano iterator model** 逐步改造为**行→列（batch/chunk）向量化**，算子列式预取与 SIMD 计算灌木压缩，为执行基础。参考 MonetDB/X100（SIGMOD 2005）向量化思想。
- **Pipeline 执行引擎（Doris 2.0 起引入，官方称主要参考 Hyper 论文的 pipeline 实现）**：查询被切成多个 **Pipeline + PipelineTask**，以阻塞算子（BlockingOperator，如 HashJoinBuild、Sort、聚合）为界拆分，数据驱动 control flow 控制流执行。
- **PipelineX 执行引擎（Doris 2.1）**：解决老 pipeline 的并发受限、阻塞算子内存浪费、调度复杂等问题，引入 **shared hash table**、pipeline dependency（依赖图驱动调度）等；**Doris 3.0 起成为唯一执行引擎**（官方文档：replaced the legacy volcano model since v3.0）。教材中“向量化查询引擎”即对应 1.x/2.x 这一演化过程。

## 四、与数据湖（教材第8章）

- **multi-catalog（多目录，早期为 external table 外部表）**：查询侧通过 catalog 机制直连数据湖与外部数据源：Hive、Iceberg、Hudi、Paimon、Delta Lake、JDBC、ES、其他 Doris/StarRocks 集群等。
- 外部 catalog 的查询同样经过 planner 审批：FE 先向对应 catalog 元数据服务（HMS/Iceberg REST 等）获取分区列表与统计信息，再走同一套规划流程（下推 partition/谓词、列裁剪为主），生成 plan fragment 树下发 BE。第8章考察点：外部表计划生成，以及本地表与外部表 join 时 broadcast vs shuffle 的选择。

## 五、运行时谓词（Runtime Filter）与“动态调整执行计划”

- 教材《Doris实时数据仓库理论与实战》中的“动态调整执行计划”概念：Doris **没有 Spark AQE（Adaptive Query Execution）完全相同的机制**（不做运行期改 DAG 图、换 join 策略）。等价物是**运行时谓词下推 runtime filter**：join build 侧构造 **Join Runtime Filter**（IN predicate / Bloom Filter / Min-Max 三类），推送到 probe/scan 侧，减少扫描与网络传输；另有 **TopN Runtime Filter**（版本 待核实）。Runtime Filter 自 **Doris 0.15** 起正式提供（见 Tencent Cloud 文档/社区博文）。
- 调优参数：`runtime_filter_type`、`runtime_filter_mode`（LOCAL/GLOBAL）、等待超时 `runtime_filter_wait_time_ms` 等（官方文档 Runtime Filter 工作原理与调优）。

## 六、EXPLAIN 工具（双语）

- `EXPLAIN <sql>`：仅展示计划（按 plan fragment 分层输出 plan node tree）。
- `EXPLAIN VERBOSE <sql>`：带更详细的估算信息（行数、成本等）。
- Nereids 增强（官方文档 Analysis Tools 列举）：`EXPLAIN SHAPE PLAN`、`EXPLAIN MEMO PLAN`、`EXPLAIN ALL PLAN` 及 `EXPLAIN PARSED/ANALYZED/LOGICAL PLAN`，可逐级观察解析、分析、逻辑计划、Memo 搜索各阶段。
- `EXPLAIN ANALYZE <sql>`：**Doris 支持**（官方 SQL 手册含此语句，首次精确版本 待核实，2.x 常见）：真实执行并回填每算子的实际耗时、行数、内存，类似 PostgreSQL/Presto 的 EXPLAIN ANALYZE。
- Profile 剖析：`SHOW QUERY PROFILE`、FE Web UI 等（不同版本命令形态 待核实）。统计信息由 `ANALYZE TABLE`（支持 SYNC/抽样 WITH SAMPLE）维护。

## 七、经典论文（双语）

- **MonetDB/X100: Hyper-Pipelined Query Execution** —— SIGMOD 2005（Zukowski, Héman, Boncz），向量化执行的经典出处。
- **Hyper（Timo Neumann & Thomas Neumann）** —— 《Efficiently Compiling Efficient Query Plans for Modern Hardware》（已确认为 ICDE 2011），是 Doris 官方文档自述的 pipeline 执行模型参考来源。
- **Volcano（Graefe & McKenna, SIGMOD 1993）与 Cascades**：Nereids 优化器的算法理论背景。
- **Doris/StarRocks 正式学术论文**：截至检索日期，未检索到 Apache Doris 或 StarRocks 名下公认的顶会系统论文（VLDB/ICDE/SIGMOD），以官方文档为准（待核实）。

## 八、总结：FE Planner 两阶段 + 向量化 Pipeline 执行的“Doris 面试回答脚本”

一句话精炼话术：“用户 SQL 先落到 FE：传统/两阶段规划先做**单表计划**（分区/分桶/列裁剪 + 索引选择）＋统计/启发式驱动，再做**多表 join 计划**，最终切成 Plan Fragment 树；Apache Doris 2.0 引入的 Nereids 优化器基于 **Cascades + Memo**，RBO 重写后进入 CBO 搜索；执行侧 BE 采用**向量化算子 + Pipeline 执行引擎**（2.0 引入、2.1 升级 PipelineX、3.0 成为唯一引擎），PipelineTask 由状态机驱动；join 场景配合**运行时 Runtime Filter（IN/Bloom/Min-Max）**减少扫描以达‘执行期动态调整数据量’的效果；多 catalog 让数据湖（Hive/Iceberg 等）统一走同一 planner/executor；通过 EXPLAIN/EXPLAIN VERBOSE/EXPLAIN ANALYZE（2.x）与 profile 剖析观测计划。与 StarRocks 同源（2020 fork），两者架构高度相似但项目与生态独立。”

## 资料来源

- 《Doris实时数据仓库理论与实战》（清华大学出版社，ISBN 9787302662686）
- 《深入理解Doris：原理与应用》第5章（查询规划器原理、Pipeline 执行引擎）、第8章（数据湖查询原理）
- 《Doris查询优化》所属书籍（ISBN 978-7-111-72631-9）第7章（FE 生成 Plan Node Tree 两阶段）
- Apache Doris 官方文档：query-acceleration/optimization-technology-principle（query-optimizer、pipeline-execution-engine、runtime-filter）、sql-manual（EXPLAIN、ANALYZE）、2.0.0/2.1.0 Release Notes、key-features/pipeline-execution-engine（v3.0 为唯一引擎）
- 社区资料：SelectDB 博客《从 Volcano 火山模型到 Pipeline 执行模型，Apache Doris 执行模型的迭代》、StarRocks 与 Doris 血统对比（Medium/chiavari 社区综述）