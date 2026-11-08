# Spark SQL 内核剖析——Catalyst 与执行计划笔记

《Spark SQL 内核剖析》（ISBN 9787121343148），源码级剖析 Catalyst 优化器、逻辑计划优化、物理执行计划与 codegen 工作机制。本笔记面向面试中"执行计划如何生成与执行"的深水区问题，概念均附中英文对照。

## 一、编译器流水线：从 SQL 到 RDD（Compiler Pipeline）

Spark SQL 把 SQL/DataFrame 当作编译器问题来解，五阶段流水线（每个阶段产出的都是 Tree）：

1. **解析 Parse**：SQL 文本经 **ANTLR 4** 词法/语法分析生成**语法树/抽象语法树**（Syntax Tree / Abstract Syntax Tree, AST），即未解析的未绑定计划 **Unresolved Logical Plan**——此时表名、列名只是字符串，尚未校验。
2. **分析 Analyze**：**分析器 Analyzer** 利用 **Catalog**（元数据：表/分区/列/函数 catalog metadata）与一系列 **Rule**（规则，从头到尾多轮 batch 执行）对 Unresolved Logical Plan 做 **binding**（绑定）：解析属性引用、类型校验，产出 **Analyzed Logical Plan**（解析后的逻辑计划）。
3. **优化 Optimize（Rule-Based）**：**逻辑计划优化器 Logical Plan Optimizer** 基于 Catalyst 的**规则重写（rule-based rewrite）**做**启发式/基于规则的优化（heuristic / rule-based optimization, RBO）**，产出 **Optimized Logical Plan**。核心规则：
   - **谓词下推 Predicate Pushdown**（PushDownPredicate，把 Filter 尽量推向数据源/Join 之下，减少参与计算的数据量）；
   - **列裁剪 Column Pruning**（ColumnPruning，只读取投影用到的列；配合 Parquet/ORC 列式存储可直接跳过列）;
   - **常数折叠 Constant Folding**（ConstantFolding，编译期计算常量表达式）；
   - **相邻 Filter 合并 Combine Filters**（PushDownPredicate 之后合并减少树高）；
   - **Join 重排类**：ReorderJoin（按 join key 引用重排谓词附着位置）、EliminateOuterJoin（按约束把可用性差的 OUTER JOIN 等价转为 Inner）、InferFiltersFromConstraints（由唯一键/传递约束推导新 Filter）、EliminateSubqueryAliases / 去相关（decorrelation）消除子查询；
   - 其他：**投影整合 CollapseProject / CollapseWindow**、**Limit 推送 LimitPushDown / CollectLimit**、**消除常见子表达式（subexpression elimination）**等。
4. **物理计划 Physical Planning**：**Spark Planner** 应用一系列**物理计划策略 Physical Plan Strategies** 把逻辑计划转为一个或多个**物理计划 Physical Plan（SparkPlan）**，再经**基于代价与结构的筛选**取最优。物理计划已到 **RDD（Resilient Distributed Dataset）级别**可执行。
5. **代码生成 Code Generation**：对物理计划做编译（详见第三节）后提交执行（schedule：各 Stage 划分 Task 提交）。

> 面试金句：Parser 负责"听得懂"、Analyzer 负责"对得上"（绑定、校验）、Optimizer 负责"算得省"、Planner 负责"怎么算"，Codegen 负责"算得快"。

### 物理计划策略（Strategies）

- **JoinSelection strategy**（核心）：按**统计信息 statistics / join key 类型 / SQL Hint** 在以下物理 join 中选择：
  - **广播哈希连接 Broadcast Hash Join（BHJ）**：一侧小于 `spark.sql.autoBroadcastJoinThreshold`（默认 10MB）时广播，无 shuffle，最快；但广播侧过大会 OOM，维表 JOIN（star-schema 事实表 JOIN 小维表）首选。
  - **排序合并连接 Sort Merge Join（SMJ）**：两侧按 join key 经 hash分区 Exchange 再 Sort，超大数据量/等值 join 的默认选择（`spark.sql.join.preferSortMergeJoin=true`）。
  - **Shuffled Hash Join（SHJ）**：shuffle 后一侧建 hash map，避免排序开销；`preferSortMergeJoin=false` 且内存足够时可用，AQE 也可在运行时把 SMJ 转 SHJ。
  - **Broadcast Nested Loop Join（BNLJ）/ Cartesian Product**：非等值 join（like、区间条件）兜底，性能最差。
  - 决策顺序：先看 join type（inner/full outer/left semi 等支持性）→ Hint → 两侧 sizeInBytes 能否 broadcast → equality key 支持 hash/merge 与否。
- **分区与排序保证 required ordering**：**RequiredChildDistribution / RequiredChildOrdering**（孩子节点必须满足的**分布 distribution / 排序 ordering** 属性）驱动 planner 插入 **Exchange**（Shuffle）/ **Sort** 算子——这是理解 Spark 物理计划中 shuffle/stage 划分的钥匙：物理树的**打断点 = shuffle boundary = Stage 划分**。
  - 其他常见策略：Aggregation（HashAggregate/SortAggregate，看聚合函数与数据是否有序）、SetOperation、BasicOperators、Window（SortExchange → Window）等。

## 二、Catalyst 优化器（双语核心机制）

- **树 Tree**：.scala `case class` 继承 **TreeNode**，等价变换通过 `transform / transformUp / transformDown` 完成；**规则 Rule** 注册成 **批 Batches**（固定次序+可重复执行直到不动点 fixpoint）。
- 四个阶段共用同一框架：Parser / Analyzer / Optimizer / Planner，全部串在 **QueryExecution** 状态机里（lazy：只定义不执行，极简体系）。
- **基于代价的优化 CBO（Cost-Based Optimization）**：Spark 2.x 起引入统计信息（2.2 做 join reorder），**开关 `spark.sql.cbo.enabled`（默认 false）**，配合 `spark.sql.cbo.joinReorder.enabled`；统计信息含表大小 sizeInBytes、行数 rowCount、列统计（min/max/distinct count 等），由 `ANALYZE TABLE ... COMPUTE STATISTICS` 收集。
- **自适应执行 AQE（Adaptive Query Execution，Spark 3.0+ 引入，3.2.0 起默认开启：`spark.sql.adaptive.enabled`）**：运行时利用 **shuffle 统计信息（map output statistics）** 在查询执行过程中**重新优化/再规划（re-optimization / re-planning）**已完成的 query stage。三大特性（官方文档 3.0 起）：**动态合并分区 Dynamically Coalesce Shuffle Partitions**（用 `spark.sql.adaptive.coalescePartitions.initialPartitionNum` 起手高并行度→按 `advisoryPartitionSizeInBytes` 合并小分区）、**动态切换 Join 策略 Dynamically Switch Join Strategies**（SMJ→BHJ，也包括 SMJ→SHJ）、**倾斜连接优化 Skew Join Handling**（`spark.sql.adaptive.skewJoin.enabled`，超过阈值（默认 256MB `skewedPartitionThresholdInBytes`）且大于中位数因子时，对倾斜分区**分裂（可复制另一侧）成多个任务**）。
  - 实现侧：引入 **QueryStage / AQEShuffleRead** 等新物理节点；按依赖把物理计划切成 DAG，一个 stage 完成即触发下一轮优化。

## 三、执行引擎与 Tungsten（Execution / Tungsten，双语）

- **全阶段代码生成 Whole-Stage Code Generation**：把一个 stage 里紧邻的算子串成一条 **fuse 链**（要求算子支持 `supportCodegen`，当生成的 Java 方法超过 `spark.sql.codegen.methodSplit.threshold` 等限制时自动 fallback 为先生成再解释的执行），用 **Janino** 编译成 Java 源码/字节码，消除**虚函数调用（virtual function call）**与中间对象，极大提升 **CPU 缓存命中 / 寄存器分配 / JIT inlining**。EXPLAIN 里看到 `*(n)`（星号+编号）即 whole-stage codegen 边界。
- **Tungsten 三板斧**：
  1. **内存管理与二进制处理 Memory Management & Binary Processing**：基于 `sun.misc.Unsafe` 直接操作二进制内存，摆脱 JVM 对象头与 GC 开销；行数据统一以 **UnsafeRow**（紧凑二进制格式，fixed-length NullBitSet + 变长数据区）承载，在内存/网络/磁盘之间零拷贝（zero serialization overhead）流转，配合 **catalyst.expressions 生成代码对二进制直接求值**。
  2. **堆外内存 Off-Heap Memory**：`spark.memory.offHeap.enabled` 开启后由 **UnifiedMemoryManager** 按**页 page** 统一分配管理（on-heap / off-heap 两套），大幅降低 GC 压力与 full GC 卡顿。
  3. **缓存友好的计算 Cache-Aware Computation**：数据结构与算术针对 **CPU 缓存局部性（cache locality）** 设计，如排序后顺序访问、紧凑 hash map 探测等。
  - 相关开关与概念：`spark.sql.shuffle.partitions`（默认 200）、**内存列式缓存 cached batches**（`persist(MEMORY_AND_DISK)` 生成 InMemoryRelation，以**列式批 columnar batches** 存储，可做列级压缩与统计加速）。
- **Shuffle / 交换 Exchange**：物理计划中 **`Exchange hashpartitioning(key, 200)`** 表示 shuffle 边界；SMJ 前两侧各需一个 **Exchange + Sort** 满足 required distribution/ordering；执行侧对应 SortShuffleWriter / BypassMergeSortShuffleWriter / UnsafeShuffleWriter（Tungsten 序列化排序）等实现。

## 四、EXPLAIN 与 UI（双语）

- **EXPLAIN（默认 basic，仅物理计划）**：print Parsed/Analyzed/Optimized/Physical 四阶段计划树。
- **EXPLAIN EXTENDED / COST**：EXTENDED 含完整解析与 codegen 表达式信息；**COST** 额外加 **Cost Based 决策信息**（如 join 估算行数）。
- **EXPLAIN CODEGEN / FORMATTED**：CODEGEN 打印 whole-stage codegen 生成的源码（调试用）；**FORMATTED**（3.0+）初始缩进、给出**每个算子详情 details**（含 metrics、分区/分布信息），最易读，推荐面试画图时口头对应。
- **Spark UI SQL tab**：每个 query 的 DAG 与**运行时 metric**（shuffle bytes / output rows / time）可对照 **estimated rows** 验证估算是否准确——CBO 统计信息不准的排查入口。

## 五、理论论文（双语）

- **RDD 论文**：Zaharia et al., *Resilient Distributed Datasets: A Fault-Tolerance Abstraction for In-Memory Cluster Computing*, **NSDI 2012**——内存复用与**血统 lineage** 容错、**变换 transform** 与 **动作 action** 的 DAG 抽象。
- **Spark SQL 论文**：Armbrust et al., *Spark SQL: Relational Data Processing in Spark*, **SIGMOD 2015**——DataFrame/Dataset 统一抽象、Catalyst 核心设计与 lazy evaluation（惰性求值）。
- **Photon**：Armbrust et al., *Photon: A Fast Query Engine for Lakehouse Systems*, **SIGMOD 2022**（Databricks 的 C++ 原生**向量化 vectorized** 执行引擎，与 Spark 生态共存，代表"解析→ 物理计划→ phRuntime"演进方向）。
- **优化器取材**：Catalyst 的 rule/batch 设计在思想上承接 **Graefe 的 Volcano Optimizer Generator（VLDB 1993）** 与 **Cascades Framework（IEEE Data Engineering Bulletin 1995）**：逻辑重写 + 基于代价的计划搜索分层。Calcite 与 Catalyst 同属"不绑定存储引擎"的优化器框架。
- **向量化对照**：Boncz, Zukowski & Nes, *MonetDB/X100: Hyper-Pipelining Query Execution*, **SIGMOD 2005**——以**向量（vector）为单位的批量向量化执行**对抗逐行迭代器，是理解 codegen 与向量化两条路线对比的源头。
- **Morsel-driven 对比**：Leis et al., *Morsel-Driven Parallelism: A NUMA-Aware Query Evaluation Framework for the Many-Core Age*, **VLDB 2015**——以**数据块（morsel）+ 任务窃取（work stealing）**代替 stage/task 静态调度，可与 Spark 的 stage/task 调度对比作面试进阶加分。

## 六、总结：可复述的完整回答脚本（对照 MySQL / PostgreSQL / Presto/Trino）

> 问"Spark SQL 执行计划如何生成与执行"：

1. **SQL/DataFrame → ANTLR4 语法解析 → Unresolved Logical Plan**；
2. **Analyzer 用 Catalog + 规则绑定** → Analyzed Plan；
3. **Optimizer 用 Catalyst 规则批做 RBO**（谓词下推/列裁剪/常数折叠/合并 Filter/ReorderJoin），可选 **CBO** 统计信息；
4. **Spark Planner 用 Strategies 生成物理计划**，JoinSelection 依 statistics/key 在 BHJ/SMJ/SHJ/BNLJ 中选；插入 Exchange/Sort 满足 required distribution/ordering，自然形成 **Stage 划分**；
5. **Whole-stage codegen（Janino）**编译后按 Stage/Task 调度执行，数据以 **UnsafeRow/Page** 形式在 Shuffle / 内存传递；
6. **AQE** 在 Shuffle 边界下运行时**再优化**：coalesce 分区 / 切换 join / 处理 skew。

对照参考：**MySQL/PostgreSQL** 是**传统基于成本的火山模型（volcano / pull-based iterator）**执行器 + 单机 plan 优化；**Presto/Trino** 采用 **pipeline / push-based** 执行（SQL 编译级 stage 化，page 数据结构）；**Spark (SQL)** 则是**逻辑规则优化 + 物理策略选择 + 代码生成 + 分布式 stage 调度**四合一，重 shuffle，重代码生成，配合 AQE 动态调优。
