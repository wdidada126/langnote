# Oracle Database 12c 性能优化攻略——执行计划与优化器笔记

《Oracle Database 12c性能优化攻略》（ISBN 9787115373632，人民邮电出版社）系统讲解 Oracle 12c 性能调优，本笔记聚焦执行计划（Execution Plan）与优化器（Optimizer）主线，为硕博水平、面试与原理复习双重用途。概念均给出中英文对照。

## 一、Oracle 优化器双语核心

- 基于代价的优化器 CBO（Cost-Based Optimizer）：Oracle CBO 承袭 System R 的代价估计思想，自 Oracle 7.1 起引入（具体版本演进细节待核实），Oracle 10g 起成为全面默认（optimizer_mode=ALL_ROWS）；9i 及更早版本 optimizer_mode=CHOOSE 时按"有无统计信息"在 CBO/RBO 间切换。CBO 在候选访问路径与连接顺序中，选取代价（Cost，估算的 I/O+CPU）最低的计划。
- 基于规则的优化器 RBO（Rule-Based Optimizer）：早期版本的启发式（Heuristic）排序访问路径，无统计信息依赖，10g 起不再作为默认并逐步受限。
- 基数与选择率：Cardinality（基数，估返回行数）、Selectivity（选择率，谓词过滤后比例），是代价公式的主要输入。基数失准是错误计划的头号根因。
- 系统统计信息（System Statistics，I/O 成本：mreadtim/mbrc；CPU 成本：cpuspeed 等），通过 DBMS_STATS.GATHER_SYSTEM_STATS 收集，或由 I/O 校准（DBMS_RESOURCE_MANAGER.CALIBRATE_IO）产生校准统计（细节标注待核实）。
- 统计收集（DBMS_STATS 收集表/索引/列统计；gather_table_stats 常用），直方图 Histogram：frequency（频率）、top-frequency（高频）、hybrid（混合，12c 自动收集场景新增）与传统 height-balanced（高度均衡）直方图并存，描述非均匀分布（12c 前后各直方图替代关系的细节待核实）。
- 动态采样 Dynamic Sampling（12c 中演进为 Dynamic Statistics，自适应场景下采样级别提高，optimizer_dynamic_sampling）。
- 自适应计划 Adaptive Plans（12c 新增，属于 Adaptive Query Optimization 集）：优化器在 plan 层生成默认计划并插入 Statistics Collector；运行时若实际基数与估算差异显著，则在预先生成的 subplan（如 Nested Loops 子计划与 Hash Join 子计划）间切换，一次执行内完成 adaptation（join method 切换条件为运行时前缀行数超过临界值细节待核实）。注意：adaptive 切换只在首次硬解析执行中生效，之后固化为当前计划（待核实版本差异）。
- SQL Plan Management（SPM，11g 引入）：计划历史 SQL Plan History 与 SQL Plan Baseline；优化器可解析出多个 plan，但只接受 baseline 中 accepted 的，unknown/新计划留在 history。12c 引入自适应 SQL 计划管理（Adaptive SPM：自动演进 evolve，后台验证任务在负载可复现条件下验证新计划，仅当显著优于 baseline 才 accept；相关参数名待核实）。

## 二、执行计划双语：获取与解读

获取途径（全部双语）：
- EXPLAIN PLAN FOR + dbms_xplan.display：不真正执行 SQL，只产出生成计划（含 plan output rows/bytes/cost）。
- AUTOTRACE：SQL*Plus 中执行并展示计划与运行统计。
- dbms_xplan.display_cursor：查看真实执行的计划（plan_hash_value、est_rows vs actual rows）。
- V$SQL_PLAN / GV$SQL_PLAN：共享池（library cache）中已缓存计划；配合 V$SQL_PLAN_STATISTICS_ALL 拿到运行时统计。

Plan shape（计划形状/算子）：
- TABLE ACCESS FULL（全表扫描，多块读 multiblock read）
- INDEX RANGE SCAN（索引范围扫描）、INDEX UNIQUE SCAN（唯一索引一次命中）、INDEX SKIP SCAN（跳扫，复合索引前缀查询）、INDEX FAST FULL SCAN（快速全索引扫描，等价于对索引段的多块读，不分序）
- BY INDEX ROWID 回表；12c 计划算子中的批处理相关特性（如 TABLE ACCESS BY INDEX ROWID BATCHED 之类算子名，待核实）。

连接方法（Join）双语：
- Nested Loops（NLJ，嵌套循环，驱动结果集小+被驱动表有高效索引时优）
- Hash Join（HJ，7.3+ 引入；等值连接大结果集，build table 喂进内存 PGA，probe 剩余）
- Sort-Merge Join（SMJ，排序合并；不等值/合并扫描广泛）
- Cartesian（笛卡尔积，通常暗示基数误估）
- 12c batched/adaptive 特性（如 adaptive join 的 subplan 切换、Vector Transformation 向量转换）细节待核实。

计划的其他语汇：Plan Hash Value（计划的哈希，区分 shape）、predicate information（access/filter 谓词区分）、outline data（计划固化时写入的 hint 集）、cost/%CPU、time estimates。

## 三、提示与计划固化（Hint 与 Plan Control）

- Hint 体系（优化器提示）：LEADING（指定连接顺序的表列表）、USE_NL/USE_HASH/USE_MERGE（指定连接方法）、INDEX（索引提示）、PARALLEL（并行度）、OPTIMIZER_FEATURES_ENABLE（版本特性开关）、OPT_PARAM（会话级参数覆盖）、GATHER_PLAN_STATISTICS（使 dbms_xplan 的真实统计可用）。书写规范：/*+ ... */，多 hint 用空格分隔；hint 不保证被采纳（语法不识别或与 baseline 冲突即被忽略，且通常不告警）。
- Outline（大纲，较旧机制）、SQL Profile（SQL 调优顾问 SQL Tuning Advisor 产出：按运行时数据校准选择率的辅助计划信息，不是计划固化）、SQL Plan Baseline（计划基线，真正的计划固化机制），配合 DBMS_SPM.LOAD_PLANS_FROM_CURSOR_CACHE 固化调整后的计划（版本细节待核实）。
- SQL 干预思路次序：校准统计信息 → hint/SQL Profile → SQL Plan Baseline 固化。

## 四、执行器（Executor）与运行时

- Row Source Generators / row source tree：执行计划本身是一条自上而下的迭代调用树（火山迭代模型 Volcano/Iterator model），每个 row source 实现 open/next/close 协议，上层拉取下层行。
- 并行执行（Parallel Execution）：PX Coordinator（查询协调器 QC）分解任务，PX SEND / PX RECEIVE 通过 Table Queue（TQ）传数据，常见分布（distributions）如 HASH、RANGE、QC (RAND)；IN-OUT 列标注 P->P/P->S 说明并行到并行、并行到串行。
- AWR（Automatic Workload Repository）报告：SQL ordered by Elapsed/CPU/Reads 定位 Top SQL，配合 dbms_xplan.display_awr 拿到当时的真实计划；同时把计划的 est rows vs actual rows（通过 display_cursor rows+bytes）对比，判断是否"计划为什么这样选/为什么错"。
- 反馈回路：Statistics Feedback（原 Cardinality Feedback）与 Adaptive SPM 构成 12c 的"自动再优化（re-optimization）"循环。

## 五、理论论文（双语标注）

- Selinger et al., "Access Path Selection in a Relational Database Management System", SIGMOD 1979（System R 论文：访问路径选择与连接顺序代价估计，Oracle CBO 血统渊源）。
- Volcano/Cascades 系统：Graefe & McKenna, "The Volcano Optimizer Generator", ICDE 1993；Graefe, "The Cascades Framework for Query Optimization", IEEE Data Eng. Bull. 1995——SQL Server 采用该体系，Oracle 新版优化器同样被广泛认为受其影响（该点待核实）。
- "CBO 之父"：Oracle CBO 的具体核心作者公开署名不清，标"待核实"（不要在面试中臆断人名）。

## 六、总结：Oracle 执行计划面试回答脚本

1. 生成：Parser 得解析树 → 优化器（CBO）基于统计信息（表/索引/列统计、直方图、系统统计）估计 cardinality 与 cost，遍历候选访问路径、连接方法与顺序，选最低代价计划；12c 还可能给出 adaptive plan 与 subplan。
2. 执行：row source tree 按火山迭代模型自上而下调用；PX 并行时由 QC 派发任务、TQ 传递数据。
3. 观察：EXPLAIN PLAN 看预估，display_cursor/AWR 看真实，重点比对 est rows vs actual rows 判断基数失准。
4. 干预：先校准统计，其次 hint/SQL Profile，最后 SPM baseline 固化；validate 后下降复盘。
