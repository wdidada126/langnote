# 大数据SQL优化：原理与实践——Hive 与 Flink 执行计划笔记

《大数据SQL优化：原理与实践》（ISBN 9787111767039）以 Hive / Spark / Flink 为蓝本讲解语法体系与执行原理，其中"Flink 执行原理"（逻辑优化、物理优化）与"利用执行计划"章节是面试答题的直接素材。本笔记聚焦 Hive 与 Flink 的执行计划生成与执行，Spark 部分见 [Spark_SQL内核剖析.md](Spark_SQL内核剖析.md)。

## 一、Hive 执行计划（Hive Execution Plan，双语）

编译流水线（源自 Hive 源码结构，书中"执行计划"章节口径一致）：

1. **SQL → AST**：**ANTLR** 生成的解析器把 HiveQL 解析为**抽象语法树 Abstract Syntax Tree（ASTNode）**。
2. **AST → QB**：语义分析阶段把 AST 切分为**查询块 Query Block（QB）**——SELECT/FROM/WHERE/子查询各自成块，`getMetadata` 向 metastore 校验表与分区（**分区裁剪 partition pruning 在此就开始**）。
3. **QB → 逻辑计划 Operator DAG**：QB 编译成**操作符树 Operator Tree（DAG）**，核心算子中文名对照：
   - **TableScanOperator**：表扫描（含 partition/sample 逻辑）；
   - **FilterOperator**：过滤（谓词，对应 SQL 的 WHERE/HAVING）；
   - **JoinOperator / MapJoinOperator**：连接（普通 shuffle join 与 **MapSide Join 广播连接**分支）；
   - **GroupByOperator**：分组聚合；**SelectOperator**：投影列裁剪后的表达式计算；
   - **ReduceSinkOperator**：**Shuffle 边界标记**——它决定输出 key（join key / group key）并触发 shuffle，是理解 Hive MR 计划的钥匙：**出现 ReduceSinkOperator 的位置即是 Map→Reduce 的分界（partition/key/order 构成 shuffle 语义三要素）**；
   - **LimitOperator / FileSinkOperator**：截断与写出。
4. **逻辑优化（Rule-Based，启发式）**：**谓词下推 Predicate Pushdown（hive.optimize.ppd）**、**列裁剪 Column Pruning（hive.optimize.cp）**、**MapJoin 转换（hive.auto.convert.join）**、**GroupBy 局部聚合 Map-Side / 两阶段 Reduce（hive.map.aggr）**、**Join 顺序调整**、**分区裁剪、Bucket Map Join / Skew Join 特化**。
5. **物理计划 Physical Plan**：由 **SemanticAnalyzer 生成 executable plan**，默认**MapReduce**（Map 阶段并行 shuffle→Reduce），可选 **Tez / Spark** 执行引擎（此时 DAG 直接表达为 MRR / Combine stage；Tez 的 Dynamic/Dedup Edge、**broadcast edge** 可避免多次扫表，Spark 引擎则复用 shuffle）。
6. **CBO（Hive on Calcite）**：Hive 0.14 起，AST → RelNode（Calcite 关系代数）进入**Calcite CBO**：利用**表/列统计信息 statistics** 进行 **Join 重排（join reordering）、Join 算法选择（map join vs common join）、Top-N / 视图消除等改写**，开关于 `hive.cbo.enable`（新版本默认开）。优化后再翻译回 Operator Tree，因此源码中存在"AST→QB→RelNode→Calcite 优化→Operator"双边转换路径。

## 二、Flink 执行计划（Flink Execution Plan，双语）

流式 SQL，由 **Calcite** 承担解析与优化（Blink Planner，1.13+ 已融合为默认 planner）：

1. **SQL → SqlNode → RelNode**：SQL 经 Calcite 解析为 **SqlNode AST**，校验（validate）后转为 **RelNode/RexNode 逻辑计划**（LogicalTableScan、LogicalJoin 等）。Table API 则由 relational translation 直接生成同一中间表示。
2. **逻辑优化 Logical Optimization（Rules-Based）**：用 Calcite 的 **HepPlanner** 配规则做**子计划复用 Sub-Plan Reuse（合并相同子表达式，一次计算多处复用）、谓词/条件算子下推（含对 source 的谓词下推）、子查询去相关（decorrelation，Hep 叶子节点的子查询 unwind）、谓词跨 join 下推、聚合改写（批模式/流的 local-global 前置重写）**等。
3. **物理优化 Physical Optimization（Cost-Based）**：用 **VolcanoPlanner** + **FlinkCostFactory** 自定义成本公式（IO/Ram/Cpu/Cpu 函数族、网络传输）做**基于代价的优化 Cost-Based Optimization**：
   - **物理算子选择**：`ExecNode` 依赖 **required physical trait（分配/排序属性）** 与 **TraitSet**（如 `batch` vs `stream` convention、**ChangelogMode** 流上 insert/delete/update 语义）绑定；
   - **Join 优先级调整 join reorder（CBO 依据统计选择顺序）、join 算法选择 join strategy**（RegularJoin 特化 Interval Join / 维表 LookupJoin；批模式支持 SMJ/HashJoin/NestedLoop 并可 broadcast）；
   - **shuffle/连续算子合并、Sink 决策**（upsert vs append sink）。批模式自 1.16 起引入部分自适应优化（如动态并行度）【待核实具体版本】。
4. **物理计划 → Transformation（DataStream 层级 Plan）**：`ExecNode` 翻译成 Flink 算子级别的 **Transformation 图**，随后 ProgramGraph→JobGraph 由 JobManager 调度；**Batch 模式是确定性调度（shuffle 边为阻塞边界）**，Streaming 是连续流式处理。
5. **执行 Execution**：Flink 的核心代价来自 **checkpoint / 状态处理**——**异步 Barrier 快照 Async Barrier Snapshot（Asynchronous Barrier Snapshotting，分布式快照 distributed snapshot 思想（Chandy-Lamport）在数据流图上的工程化）** 保证 Exactly-Once；**RocksDB / Heap State Backend 的 state size 影响 join/agg 有状态算子的内存水位**——流 join 必然形成**状态 Stateful Operator**（两流 join 的全量 state / window state / keyed state TTL），因此 Flink SQL 优化重 **State TTL（`table.exec.state.ttl`）与 MiniBatch**。

> 一句话：**Hive 的 ReduceSink、Flink 的 Exchange/KeyBy、Spark 的 Exchange** 都在标记"shuffle 边界"，只是执行引擎从 MapReduce 演化到 Pipeline。

## 三、三引擎对照表（Execution Plan Comparison）

| 维度 | Hive | Spark SQL | Flink |
| :--- | :--- | :--- | :--- |
| 解析器 | ANTLR（AST） | ANTLR4（Unresolved Logical Plan） | Calcite（SqlNode） |
| 优化器 | 启发式规则 + Calcite CBO（`hive.cbo.enable`） | Catalyst（RBO 规则批 + CBO + AQE 运行时优化） | Blink Planner（HepPlanner RBO + VolcanoPlanner CBO） |
| 逻辑算子 | Operator DAG（TableScan/Filter/Join/ReduceSink） | LogicalPlan（TreeNode） | RelNode |
| 物理计划 | MR/Tez/Spark DAG | SparkPlan（RDD 级）+ 策略 | ExecNode → Transformation |
| Shuffle/交换边界 | ReduceSinkOperator | Exchange（hashpartitioning）+ Sort | Exchange / KeyBy / hashshuffle |
| 执行模型 | Map-Reduce 分阶段批处理；Tez 为 DAG 应用模型 | Stage/Task 管道化（whole-stage codegen） | 流式 pipeline（continual，纯流）与批 pipeline（bounded） |
| 特殊优势 | 元数据 / Hive 兼容生态最全 | 内存列式 + AQE 运行时再优化 | 低延迟流处理 + 精确一次 checkpoint |

## 四、优化实操双语纲要（Practical Optimization Checklist）

- **并行度 Parallelism / 分区数**：Spark `spark.sql.shuffle.partitions`（默认 200，AQE 可后置合并）；Flink `table.exec.resource.default-parallelism` / `env.setParallelism`；Hive `mapreduce.job.reduces`（旧口径，Tez 走 `tez.grouping.min/max-partition-size` 自动分桶）。
- **Shuffle 成本 Shuffle Cost**：避免不必要的 repartition / sort；开启 shuffle 中间/溢流数据压缩（`spark.shuffle.compress`、Hive 的 map/reduce 输出压缩）减少网络/IO。
- **倾斜处理 Skew Handling**：
  - Spark：**AQE skew join（3.0+）**，`skewJoin.skewedPartitionThresholdInBytes`（默认 256MB，基于 shuffle 统计自动拆分倾斜分区）；
  - Hive：`hive.optimize.skewjoin=true` + `hive.skewjoin.key`（把倾斜 key 拆出单独 MR 处理）；`hive.groupby.skewindata`（group 倾斜时拆两阶段：map 端随机预聚 → reduce 端按真实 key 聚合）；或对倾斜 key 先 sample、加盐（two-phase / split key）再聚合；
  - Flink：**Keyed state 倾斜 → 二次 keyBy（加盐 two-phase, split key）或 local aggregation（MiniBatch / Local-Global）**。
- **Broadcast / MapJoin（Map-Side Join）**：
  - Hive:**`hive.auto.convert.join` + `hive.mapjoin.smalltable.filesize`**（小表低于阈值走 MapJoin），**Bucket Map Join**（分桶对齐可免小表全分发）、**Sort Merge Bucket（SMB）Join**（预排序免 shuffle，需分桶+排序表且 CBO 开启）；
  - Spark：`autoBroadcastJoinThreshold` / SQL Hints `/*+ BROADCAST(t) */`；
  - Flink：批模式 broadcast join 执行（流式以 broadcastState 状态 Join 例外）。
- **Cache / 物化 Materialization**：
  - Hive:**物化视图 Materialized View**（3.0+ 支持自动重写 query rewriting）；
  - Spark:`persist` / `cache` 生成 InMemoryRelation；AQE 模式下 **ReuseExchange**（相同子计划复用 exchange）仍生效（`spark.sql.exchange.reuse`）；
  - Flink:`tableEnv` 作业级 Cache / **temporal join cache 维表的 LookupJoin 缓存（`lookup.cache.max-rows` / TTL）**。
- **统计信息 Statistics**:`ANALYZE TABLE ... COMPUTE STATISTICS [FOR COLUMNS]`——CBO/AQE 得到准确 estimate 的前提。

## 五、理论论文（双语）

- **MapReduce**：Dean & Ghemawat, *MapReduce: Simplified Data Processing on Large Clusters*, **OSDI 2004**——批处理计算模型与 shuffle 的鼻祖。
- **Hive**：Thusoo et al., *Hive - A Warehousing Solution Over a Map-Reduce Framework*, **PVLDB 2009**（成因：把 SQL 语法编译到 MR DAG，QB/ReduceSink 就是这篇的设计）。
- **Flink 的两个根基**：
  - Alexandrov et al., *The Stratosphere Platform for Big Data Analytics*, **VLDB Journal 2014**——PACT 编程模型 + **基于代价的数据分布优化（先算好各算子输出分布 strategies，两阶段 optimizer，比 MR 高级的"预裁剪 pipeline"思想，Flink 前身）；
  - Carbone et al., *State Management in Apache Flink: Consistent Stateful Distributed Stream Processing*, **PVLDB 2017**——异步 barrier 快照 / 增量 checkpoint。
- **Calcite**：Begoli et al., *Apache Calcite: A Foundational Framework for Optimized Query Processing Over Heterogeneous Data Sources*, **SIGMOD 2018**——RelNode / Rule / Trait / Planner 四件套，说明为什么 Hive 与 Flink 会"共厂"（Calcite 优化器插件化，SQL 解析+关系代数+RBO+CBO 全链路）。
- **进阶**：Graefe, *The Cascades Framework for Query Optimization*, IEEE Data Eng. Bulletin 1995（Volcano/Cascades 双流；Calcite VolcanoPlanner 正源于此）。

## 六、查看执行计划的命令（How to Read Plans，双语）

- **Hive**:`EXPLAIN [EXTENDED | CBO | DEPENDENCY | AUTHORIZATION | AST] query`——EXTENDED 展示每个算子的数学表示；**CBO** 直接显示 Calcite 优化后的计划（含 join 顺序/算法与 estimated rows）；**DEPENDENCY** 显示读写哪些表/分区（数据血缘）；FORMATTED 输出结构化 JSON 便于工具解析。
- **Flink**:`EXPLAIN [simple | extended] <statement>`——extended 打开 input/condition/estimate 等细节，能看到 **Estimates（估算行数/字节）与物理 trait 绑定**；流任务看计划里的 **ChangelogMode 是否为 UPSERT（决定下游用 append 还是 upsert sink）**；批任务关心多余 Exchange 是否被合并。
- **Spark**：见前一篇 EXPLAIN / FORMATTED / UI SQL tab。

## 七、总结：面试回答脚本（Hive / Flink 执行计划）

> 问"Flink SQL 执行计划如何生成与执行"：

SQL/Table API → **Calcite 解析为 SqlNode AST** → **validate 后转 RelNode 逻辑计划** → **Blink Planner 两阶段优化**：**逻辑优化（HepPlanner，规则：谓词下推、子查询去相关、Sub-Plan 复用）** → **物理优化（VolcanoPlanner，基于成本的物理算子选择，按 required trait 绑定 ExecNode）** → 翻译为 **DataStream 层的 Transformation 图** → JobManager 生成 JobGraph 调度执行；流式作业通过 **CheckPoint 的异步 barrier 快照**保证 Exactly-Once，代价集中在 **join/agg 的有状态算子（state）与 TTL 管理**。

> 问"Hive 执行计划"：

HiveQL → **ANTLR 语法分析成 AST** → **切成 QB 查询块**（向 metastore 校验元数据与分区裁剪）→ **编译为 Operator DAG**（TableScan/Filter/Join/GroupBy/**ReduceSink 标记 shuffle 边界**）→ **启发式规则优化**（PPD 谓词下推、列裁剪、MapJoin 转换）→ **可选 Calcite CBO**（`hive.cbo.enable`，join reorder 基于统计）→ **生成 MR/Tez/Spark 物理计划执行**。

对照第三节的表格，即可顺势把 Spark / Presto（pipeline）的口径补齐：**差异在执行模型（批分阶段 vs pipeline vs 流式），共性在"Parser→Analyzer→Optimizer→Physical Plan→Executor"的编译器式流水线**。
