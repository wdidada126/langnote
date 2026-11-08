# Inside Microsoft SQL Server 2005: Query Tuning and Optimization——执行计划笔记

《Inside Microsoft SQL Server 2005: Query Tuning and Optimization》（Kalen Delaney 等系列续作，ISBN 9780735621961）是 SQL Server 查询调优方向经典。本笔记以执行计划（Execution Plan）与优化器内部机制为主轴，中文为主、概念中英对照，硕博水平，并补充现代版本对照。

## 一、SQL Server 查询处理器流水线（双语）

- Parser（解析器）：语法/语义检查，产出分析树。
- Binder / Algebrizer（绑定与代数化）：名称绑定、类型/权限解析，将语句转化为逻辑表达式树（algebraic tree，代数树），这是进入优化的中间表示。
- Optimizer（优化器）：SQL Server 是 Cascades 体系最著名的商业实现（源自 Goetz Graefe 的 EXODUS→Volcano→Cascades 谱系）。
- Query Processor/Execution：按物理算子树执行，执行模型为 pull/iteration（火山/迭代器模型，算子经 GetNext/GetRow 接口逐行向上拉取；对起初版本的具体接口命名细节待核实）。

优化阶段（Optimization Phases，名词以 Inside SQL Server 描述为准）：
1. Trivial Plan（平凡计划）：简单语句（单表、无复杂谓词）不再做代价搜索，直接给出唯一显而易见的计划。
2. Simplification / Syntactic Transformation（简化与句法转换）：常量折叠（constant folding）、谓词简化、join rearrangement 重排等逻辑改写发生在进入代价优化前后（具体归属阶段待核实）。
3. Full Optimization（完整优化）：基于 transformation rules（转换规则）与 memo 结构迭代搜索，规则分为 exploration（探索类：生成等价逻辑表述，如 join 交换率/结合率、join elimination 联接消除）与 implementation（实现类：逻辑算子落到物理算子）两类（"exploration/implementation"这对术语源自 Cascades，SQL Server 中的确切命名待核实）。
4. 分阶段搜索与超时：SQL Server 按代价阶段递进搜索（阶段划分如 Transaction Processing 阶段等具体名称待核实），超过超时（time out）则返回当前最优计划；成本模型考虑 CPU/IO/内存授予（memory grant）。

## 二、物理算子词汇表（双语）

- Table Scan（表扫描，堆）、Clustered Index Scan（聚集索引扫描，等价于对整表数据顺序读）——两者都是"全量顺序读"，但占用聚集索引时物理路径不同。
- Index Seek / Clustered Index Seek（非聚集/聚集索引查找，点或范围定位，B+ 树自根到叶）。
- Key Lookup（键查找，2005 时代称为 Bookmark Lookup 书签查找，待核实版本命名）：非聚集查找回聚集表取列；用 INCLUDE 覆盖索引可消除。
- 连接算子：NESTED LOOPS（嵌套循环，等值/非等值，外小内索引）、MERGE JOIN（合并连接，需输入有序，靠排序列或索引）、HASH JOIN（哈希连接，build 表 + probe，内存授予不足时 spilling 到 tempdb）。
- 聚合：Stream Aggregate（流聚合，要求输入有序）、Hash Match Aggregate（哈希聚合）。
- Sort（排序，阻塞算子，内存授予不足写 tempdb）。
- Parallelism（并行，即 Exchange 交换：Repartition Streams/Distribute Streams/Gather Streams，配合 thread 的表、分区与并行度 DOP 进行数据重分布）。
- 计划表现：Estimated/Actual Execution Plan（预估/真实执行计划，图形计划；文本/格式选项 SET SHOWPLAN_ALL、SET SHOWPLAN_TEXT、SET STATISTICS PROFILE、SET STATISTICS XML 记录于 Inside SQL Server 2005，命名细节待核实）；计划 XML 中含 Rebind/Rewind、EstimatedRows、Parallel 属性等。

## 三、统计信息与计划生命周期

- Statistics（统计信息，直方图 histogram on key columns/密度 density，DBCC SHOW_STATISTICS 展示直方图与密度信息；自动创建 AUTO_CREATE_STATISTICS、自动更新 AUTO_UPDATE_STATISTICS / 阈值更新 AUTO_UPDATE_STATISTICS_ASYNC）。
- Parameter Sniffing（参数嗅探）：参数化语句编译时按首次传入参数的统计快照定计划并缓存，后续不典型参数复用该计划导致退化。缓解：OPTIMIZE FOR / OPTIMIZE FOR UNKNOWN、RECOMPILE（语句级）、局部变量等。
- 计划缓存 Plan Cache：sys.dm_exec_cached_plans（查看缓存计划）、sys.dm_exec_sql_text / sys.dm_exec_query_plan（取 SQL 文本与 XML 计划）、计划复用（plan reuse，依赖参数化 compiled plan）；计划失效原因：架构变更、统计更新、内存压力下的代价加权淘汰（由资源监视/Lazywriter 递减 cost 淘汰，细节待核实）。
- Plan Guide（计划指南，2005 引入，把 hint/baseline 式计划指定到目标语句；配合 sp_create_plan_guide；现代对应物为 Query Store 强制计划，属后续版本）。

## 四、常见反模式与调优（中英文）

- Missing Index DMV（缺失索引视图族 sys.dm_db_missing_index_details / _groups / _group_stats）：给出的建议缺列顺序/包含列不精细、不覆盖覆盖索引设计，需人工整形；usefulness 与平均 user_seek 成本仅是估算起点。
- 访问路径阶梯：由好到差大致为 Index Seek > Clustered Index Seek(clustered scan of small range) > Range Scan > Index Scan > Clustered Index Scan > Table Scan（即"越靠 Seek 越优"）；注意大范围时 Seek + 大量 Lookup 反而不如全扫（转折点，tipping point 概念，数值化阈值待核实）。
- 隐式数据类型转换（implicit conversion）使谓词无法使用 Seek（如 varchar 列 vs nvarchar 参数引发 CONVERT_IMPLICIT，索引列一侧被转换后丧失顺序性），表现为 Scan；解决：参数与列类型一致。
- 其他：SARGable 谓词（可搜索谓词设计：勿对列包函数）、Key Lookup 风暴、Hash Warn/spilling、Statistics 未更新导致的行数估计 (row estimates) 偏差。

## 五、现代对照（补充，非本书内容）

- 智能查询处理 Intelligent Query Processing（IQP）：SQL Server 2019 引入（2022 继续增强），包括表变量延迟编译（table variable deferred compilation，2019）、标量 UDF 内联（2019）、内存授予反馈、行存储上的批处理执行 Batch Mode on Rowstore。
- 新基数估计器 Cardinality Estimator：SQL Server 2014 引入新 CE；可用 LEGACY_CARDINALITY_ESTIMATION 或数据库级 CE 版本切换回旧版，迁移策略按查询级/兼容级别逐步验证。
- Query Store（查询存储，2016+）：自动留存计划历史与运行统计，发现计划回归 regression 并强制好计划；这是把 2005 书中"手工固化"现代化的机制。

## 六、理论论文（双语）

- Selinger et al., "Access Path Selection in a Relational Database Management System", SIGMOD 1979（System R，代价优化器奠基）。
- Graefe & McKenna, "The Volcano Optimizer Generator", ICDE 1993；Graefe, "The Cascades Framework for Query Optimization", IEEE Data Eng. Bull. 18(3):19-29, 1995——SQL Server 的优化器即是 Cascades 体系的工程化商业代表。
- Leis et al., "How Good Are Query Optimizers, Really?", VLDB 2015（实证揭示基数估计误差对计划质量的主导影响）。

## 七、总结：SQL Server 执行计划面试回答脚本

1. 生成：Parser → Binder/Algebrize 生成代数树 → 优化器（CBO/Cascades 风格：<Trivial Plan 短路 → 转换规则+memo 迭代搜索，分 exploration/implementation>）在搜出的候选中选估计代价最低者；依据是统计信息（直方图/密度）。
2. 执行：物理算子树按火山迭代（GetRow 拉取）执行；Seek/Scan 决定访问路径，NLJ/MJ/HJ 决定连接，Parallelism/Exchange 决定并行。
3. 观察：Estimated vs Actual（XML 计划、SET STATISTICS PROFILE 于经典版本；现代用 SET STATISTICS XML）；DMV 查计划缓存（sys.dm_exec_query_plan）。
4. 干预：更新统计 → 重写 SARGable/类型匹配 → 索引与覆盖列 → OPTIMIZE FOR/RECOMPILE/Plan Guide → （现代）Query Store 强制计划。
