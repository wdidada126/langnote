# PostgreSQL修炼之道：从小工到专家（第2版）——执行计划与查询优化笔记

ISBN 9787111665038。本笔记围绕"执行计划如何生成与执行"组织，概念中英对照。

## 一、PG 的 SQL 执行流水线（SQL Processing Pipeline）

1. **Parser / Analyzer（解析与语义分析）**：词法/语法分析生成解析树，PG 中经 `pg_parse_query` 得到原始解析树（raw parse tree），再由 `pg_analyze_and_rewrite` 完成语义分析（名称解析、类型检查），输出查询树（Query Tree）。对照 MySQL 的"解析→预处理"阶段。
2. **Rewriter（重写器，规则系统 Rule System）**：基于规则系统对 Query 树做改写，最典型的是视图展开（view expansion，把对视图的引用替换为其定义查询）；还处理规则（CREATE RULE）引发的改写。
3. **Planner / Optimizer（计划器/优化器）**：入口 `pg_plan_queries`。PG 是基于代价的优化器（Cost-Based Optimizer, CBO），代价模型以 GUC 常量为参数：`seq_page_cost`（顺序读一页，基准 1.0）、`random_page_cost`（随机读，默认 4.0，SSD 上常调低）、`cpu_tuple_cost`、`cpu_operator_cost`、`cpu_index_tuple_cost`。统计信息来自 `pg_statistic`（由 ANALYZE 采集，行级采样 sample，记录 reltuples、MCV 最常见值 most common values、直方图 histogram、相关性 correlation 等）。
4. **连接顺序搜索**：小连接数用精确动态规划（dynamic programming，源自 System R/Selinger 框架）；超过 geqo_threshold（默认 12 个关系）退化为 GEQO 遗传查询优化器（Genetic Query Optimization）：把 join 顺序编码为整数串，用稳态遗传算法（steady-state GA，改编自 Whitley 的 Genitor，边重组交叉 edge recombination crossover，PG 官方文档第 61 章）。另见 Steinbrunn/Moerkotte/Kemper, "Heuristic and Randomized Optimization for the Join Ordering Problem", VLDB Journal 6(3):191–208, 1997；优化器评论经典：Leis et al., "How Good Are Query Optimizers, Really?", VLDB 2015（基数估计误差与实践计划质量）。
5. **Plan Tree（计划树）→ Executor（执行器）**：优化器输出物理计划树，执行器按火山模型（Volcano/iterator model）自上而下拉取（pull-based），核心分发函数 execProcnode，一次一元组。

## 二、EXPLAIN 与计划阅读（双语要点）

- 计划节点核心三元组：`cost=startup..total`（启动/总代价）、`rows`（估算行数）、`width`（平均行宽）。`EXPLAIN` 仅显示计划；`EXPLAIN ANALYZE` 真实执行，给出 `actual time=startup..total`、`rows`（实际行数）、`loops`（迭代次数；actual time 为每次迭代均值，总耗时须乘 loops，易错点）。
- `EXPLAIN (ANALYZE, BUFFERS)`：统计 shared hit/read、written 与 temp 块（temp 是排序/哈希落盘信号，已对照 PG 文档核实）；`WAL` 选项显示执行产生的 WAL 记录数（PG 13+）；`TIMING` 控制逐节点计时（本身有开销）；`SUMMARY` 控制末尾汇总（ANALYZE 时默认开启）。
- 并行查询（Parallel Query）：Gather / Gather Merge 汇集 parallel worker 结果；Parallel Seq Scan 分摊扫描块；受 max_worker_processes、max_parallel_workers_per_gather 控制。
- 常见物理算子中英对照：Seq Scan 顺序扫描；Index Scan 索引扫描（定位后回表 heap fetch）；Index Only Scan 仅索引扫描（需 Visibility Map 全可见页，Heap Fetches 应近 0）；Bitmap Index Scan + Bitmap Heap Scan 位图扫描（随机 I/O 转相对顺序 I/O）。

## 三、索引策略（Index Types 中英对照）

- B-tree：默认索引，支持等值、范围、排序、多列。Hash：仅等值（PG 10 起才 WAL-logged）。GiST / SP-GiST：含空间、范围类型的通用索引框架。GIN：倒排索引（inverted index），全文检索、数组、JSONB 首选。BRIN（block range index）：块级区间索引，极小但依赖物理相关性，适合时序大表。
- 索引形态：部分索引（partial index）、表达式索引（expression index，如 lower(col)）、覆盖索引（covering index，INCLUDE 列配合 Index Only Scan）。

## 四、优化器干预与计划固化

- PG 无内置 optimizer hints；干预手段是 pg_hint_plan 扩展（第三方，行为随版本差异，待核实）。
- Planner 方法开关 GUC：enable_seqscan、enable_nestloop、enable_hashjoin、enable_sort 等，置 off 只是改变代价权重，是调试/定位工具，非生产手段。
- Prepared Statements：前 5 次执行用 custom plan（代入参数估值），之后切换 generic plan（通用计划）；plan_cache_mode 控制 auto / force_generic_plan / force_custom_plan。固定"5 次"阈值说法待核实（官方表述为 generic 代价比较后切换，5 为现行实现值）。

## 五、回答脚本："执行计划如何生成与执行"（PG 版）

SQL 进入后：Parser→解析树→Analyzer（pg_analyze_and_rewrite）→Query 树→Rewriter（规则系统展开视图）→Planner（pg_plan_queries）：在 pg_statistic 统计与代价常量之上，精确 DP 或 GEQO 搜索连接顺序，为每个候选访问路径估代价取最优，输出 Plan Tree；执行器按火山模型 execProcnode 逐元组拉取，必要时起 parallel worker 由 Gather 汇集。排查用 EXPLAIN (ANALYZE, BUFFERS)：聚焦估算 rows 与实际 rows 偏差（统计陈旧→ANALYZE）、Buffers read/temp 与 loops 语义。
