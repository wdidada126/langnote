# Effective MySQL之SQL语句最优化

https://zh.zlibrary-east.se/book/12156500/538abe

https://book.douban.com/subject/20438822/

作者: (美) 布拉德福(Bradford，R.)
ISBN: 9787302304296
出版年: 2013-1

https://effectivemysql.com/book/optimizing-sql-statements/

随书代码
https://github.com/effectiveMySQL/OptimizingSQLStatements/

《Effective MySQL之SQL语句最优化》是由MySQL专家Ronald Bradford撰著，书
中提供了很多可以用于改进数据库和应用程序性能的最佳实践技巧，并对这些技巧
做了详细的解释。本书希望能够通过一步步详细介绍SQL优化的方法，帮助读者分
析和调优有问题的SQL语句。
主要内容
●　找出收集和诊断问题必备的分析命令
●　创建MySQL索引来改进查询性能
●　掌握MySQL的查询执行计划
●　找出影响查询执行和性能的关键配置变量
●　用SQL语句优化的生命周期来识别、确
认、分析然后优化SQL语句，并检查优化的结果
●　学习使用不为常人所知的一些性能技巧
来改进索引效率并简化SQL语句

Ronald Bradford是一位在关系型数据库领域拥有20多年丰富经验的专家。他拥有深厚的专业背景以及10年以上Ingres和Oracle系统的工作知识，在过去12年中他致力于MySQL——世界上最流行的开源数据库的发展。他曾在2009年被提名为MySQL社区成员和2010年的Oracle ACE Director，其咨询领域的专家背景以及多次在国际会议上的发言也为他赢得了广泛的国际知名度。他还是Planet MySQL(2010)最受欢迎的个人MySQL技术博客作者，并且是清华大学出版社引进并出版的《PHP+MySQL专家编程》一书的作者之一。

MySQL在被Oracle公司收购之后成为主要的数据库解决方案，并获得了更多社区推广的机会。Ronald是世界范围的Oracle用户组中最受欢迎的MySQL的受邀发言人，该用户组的范围遍及北美、南美、欧洲以及亚太地区。

## 第1章 DBA五分钟速成

## 第2章 基本的分析命令
2.1 EXPLAIN命令 12
2.1.1 EXPLAIN PARTITIONS命令 14
2.1.2 EXPLAIN EXTENDED命令 15
2.2 SHOW CREATE TABLE命令 16
2.3 SHOW INDEXES命令 18
2.4 SHOW TABLE STATUS命令 19
2.5 SHOW STATUS命令 22
2.6 SHOW VARIABLES命令 25
2.7 INFORMATION_SCHEMA 26


SHOW CREATE TABLE xxxTableName

## 第3章 深入理解MySQL的索引

https://github.com/effectiveMySQL/OptimizingSQLStatements/blob/master/sql/chapter01.sql

## 第4章 创建MySQL索引

尽管EXPLAIN命令不会执行SQL语句，但当执行计划确定时它会执行FROM语句中的子查询。

QEP

QEP是MySQL的一个术语,全称是Query Execution Plan,即查询执行计划。
QEP描述了MySQL服务器如何解析和执行特定的SQL查询语句的计划。

当MySQL收到SQL语句时,它会做以下工作:
1. 解析和验证SQL语句的语法
2. 生成查询执行计划(QEP)
3. 根据QEP执行查询操作
4. 返回查询结果

其中生成QEP是关键步骤。
QEP决定了MySQL将会如何执行查询:
- 是否使用索引
- 访问的表顺序
- 针对每个表使用的访问类型
- 需要多少行扫描

这些信息都包含在QEP中。
所以QEP实际上就是MySQL如何最有效利用资源执行查询的蓝图。

通过一个叫`EXPLAIN`的SQL语句,我们可以查看MySQL的执行计划,了解它的QEP。

例如:

```sql
EXPLAIN SELECT * FROM users WHERE id = 1;
```

EXPLAIN会返回QEP相关信息,从中我们可以分析出:

- MySQL将使用哪个索引
- 预计需要扫描的行数
- 访问类型等等

通过分析QEP,我们就能分析查询性能,进而优化查询。

## 第5章 创建更好的MySQL索引





## 第6章 MySQL配置选项

## 执行计划与 QEP 深度笔记（本书视角 + 现代 MySQL 8.0+ 对照）

> 口径说明：本书英文版（Effective MySQL: Optimizing SQL Statements, Oracle Press/McGraw-Hill）出版于 2012 年，中文译本 2013 年 1 月（清华大学出版社），成书面向 MySQL 5.5/5.6 时期；"现代 MySQL" 指 8.0 与 8.4 LTS。凡未能核对原文的细节一律标注"待核实"。

### 1. SQL 优化生命周期（SQL Optimization Lifecycle）

本书第 1、7 章将慢查询治理组织为五步闭环：识别（Identify）→ 确认（Validate / Confirm）→ 分析（Analyze）→ 优化（Optimize）→ 检查（Review），强调"优化后必须回到生产口径再验证"，避免只在测试环境收敛。书中配套的诊断工具链按两个时代对照：

- 发现问题：慢查询日志（slow query log，配 `long_query_time`）在两个时代都是入口；现代 MySQL 还可用 performance_schema 语句事件（statement events）与按摘要聚合的 `events_statements_summary_by_digest` 定位高频劣化语句。
- 剖析执行：本书时代以 `SHOW PROFILE` / `SHOW PROFILES` 做 SQL 语句剖析（statement profiling，见第 7 章"语句分析"，具体用法待核实）；该机制此后被官方标记废弃（deprecated），现代替代方案是 performance_schema 的 `events_statements_current/history_long` 与 stage/wait instrumentation。
- 分析计划：`EXPLAIN` 输出 QEP，是本书两条主线（第 2 章基础命令、第 9 章详解）交汇处。本书时代的 `EXPLAIN EXTENDED` / `EXPLAIN PARTITIONS` 语法在 5.7 已废弃、8.0 起移除，扩展信息改由 `EXPLAIN FORMAT=JSON` 加 `SHOW WARNINGS` 提供；8.0.18 起另有 `EXPLAIN ANALYZE`（实际执行并给出各迭代器 iterator 的真实耗时与行数），8.4 引入 `explain_format` 系统变量控制默认输出格式。

### 2. QEP：查询执行计划（Query Execution Plan）与"指定 QEP"

QEP 是本书核心术语：优化器基于代价（cost-based optimizer，见 4.6.1）对每条语句动态计算执行蓝图，涵盖表连接顺序（join order）、每表的访问类型（access type）、候选与实际索引、预估扫描行数等。本书第 4 章 4.6.2"指定 QEP"的一个关键论断是：MySQL 不支持为给定查询固化 QEP——数据分布随时间变化，QEP 是每次执行时重新确定的，存储过程也只缓存解析后的查询树而不缓存计划。这构成该章的"限制"叙事：代价模型可用的统计信息有限，只能靠索引提示干预。

本书时代的干预手段是索引提示（index hints）：`USE INDEX`（软性建议）、`FORCE INDEX`（强制）、`IGNORE INDEX`（排除），并可细分为 `FOR JOIN` / `FOR ORDER BY` / `FOR GROUP BY` 三个阶段——索引在连接/过滤、排序、分组三个阶段可能被分别选用，`possible_keys` 为空时的 `key` 值往往来自 ORDER BY/LIMIT 的路径（作者博客有专门讨论）。

作为对照补充（非本书内容），现代 MySQL 8.0+ 提供了注释形式的优化器提示（optimizer hints，`/*+ ... */`，需紧跟 SELECT/UPDATE 等关键字），能力远超索引提示：索引类如 `INDEX`、`NO_INDEX`、`JOIN_INDEX/ORDER_INDEX/GROUP_INDEX` 及其反义；连接与子查询策略如 `JOIN_ORDER`、`JOIN_FIXED_ORDER`、`JOIN_INDEX`，`BKA`（batched key access）/`NO_BKA`、`MRR`/`NO_MRR`、`SEMIJOIN`、`NO_SEMIJOIN` 及其材料化/首匹配等子策略；资源与会话干预如 `MAX_EXECUTION_TIME(N)`、`SET_VAR(var=value)`、`QB_NAME`（查询块命名以跨作用域施加提示）。注意 `JOIN_FIXED_ORDER` 的效果相当于旧式的 `SELECT STRAIGHT_JOIN`。待核实：8.0 各 hint 的引入小版本（如 `SET_VAR` 为 8.0.3）。

### 3. EXPLAIN 逐列解读与 type 阶梯

第 9 章逐列讲解释义：`id`（SELECT 序号）、`select_type`（SIMPLE/PRIMARY/SUBQUERY/DEPENDENT SUBQUERY/DERIVED/UNION 等）、`table`、`partitions`（EXPLAIN PARTITIONS 扩展列，现已并入标准输出）、`possible_keys`（候选索引；书提示其数量过多往往意味着冗余单列索引）、`key`（实际选用索引）、`key_len`（所用索引前缀字节数，用于判断复合索引用到几列）、`ref`（与索引比较的列或常量 const）、`rows`（预估扫描行数）、`filtered`（经 WHERE 过滤后的行占比估计，EXPLAIN EXTENDED 扩展列）、`Extra`（`Using index` / `Using where` / `Using filesort` / `Using temporary` / `Using index condition` 等）。`type` 是最重要的列，构成访问类型的"质量阶梯"（自优至劣）：

system（单行表，const 特例）> const（主键/唯一键等值）> eq_ref（连接中的唯一索引查找）> ref（非唯一索引等值）> ref_or_null（含 NULL 的 ref）> index_merge（多索引合并 intersection/union/sort_union）> range（索引范围扫描）> index（扫全索引树）> ALL（全表扫描 table scan）。衡量标准：`type` 至少达 range；避免 `Using filesort` 与 `Using temporary`（排序 grouping 未走索引）。现代口径补充：8.0.18 起连接中旧 `eq_ref` 之外还可见 hash join 产物，需用 `EXPLAIN FORMAT=TREE` 才能显示。

典型反模式（anti-pattern），本书与现代一脉相承：

- `SELECT *`：抵消覆盖索引（covering index）收益，`Extra` 中无法出现 `Using index`。
- 函数包裹索引列：`WHERE f(col)=...` 令索引失效；本书 4.6.4 指出 MySQL 5.x 没有基于函数的索引（function-based index）这一限制，8.0.13 起才支持函数索引（functional index）。
- 隐式类型转换（implicit type conversion）：字符串列与数字比较会导致索引不可用或全索引扫描。
- 前导通配符 LIKE（leading wildcard `LIKE '%x'`）：B-Tree 有序性失效；本书第 4 章有专节讨论模式匹配用索引（Using Indexes for Pattern Matching），其思路在现代仍适用，但辅助手段（如全文索引与 5.7+ 的 ngram 分词）随版本演进，详情待核实。

### 4. 索引策略

- 组合索引（compound / composite index）与最左前缀（leftmost prefix）：多列索引按定义顺序的连续前缀才可被查找；`key_len` 可验证命中前缀长度。本书第 4 章覆盖单列/多列索引与索引基数（index cardinality）时反复强调"用一条复合索引替代多条单列索引"。
- 前缀索引（prefix index）与索引选择性（index selectivity）：对长字符列取前 N 字符建索引可省空间并提升内存命中率，但要保证选择性接近全列去重率；书内推荐的具体抽样/统计方法本文未逐一核实（待核实）。
- 冗余索引（redundant index）：第 8 章专节"去除重复索引、删除不用的索引"，指同一列集合的重复定义与 `(a)` 当 `(a,b)` 已存在时的前缀冗余；现代 MySQL 可查 sys schema 的 `schema_redundant_indexes`，`information_schema.innodb_...` 与 performance_schema 的未用索引统计（8.0 `sys.schema_unused_indexes` 依赖性能 schema 的索引使用计数，开启方式见 `sys` 文档，待核实）。
- 覆盖索引（covering index）：查询所列全部列都包含于索引，`Extra` 显示 `Using index`；该书宣传语中的"partial indexes"即指前缀索引（部分索引），非 PostgreSQL 语义上的条件部分索引——口径需澄清。

### 5. 配置变量对 QEP 与真实执行的影响

本书第 6 章（MySQL 配置选项）主张：同一 QEP 在不同配置下性能差异巨大。会话级排序/连接缓冲区——`join_buffer_size`（供 join buffering/block nested loop 与 8.0 hash join 使用，避免逐行回表）、`sort_buffer_size`（filesort 内存区，不足则落盘）、`tmp_table_size` 与 `max_heap_table_size`（内部内存临时表上限，超限转磁盘 InnoDB/Aria 临时表，影响 `Using temporary` 的查询）。这些是每连接分配，调大即放大并发内存占用（书中有相关告警，具体表述待核实）。而真正决定数据访问延迟的往往是全局的 InnoDB 缓冲池（InnoDB buffer pool，`innodb_buffer_pool_size`）：缓冲命中率决定相同计划下是内存读还是 I/O。现代口径补充：8.0.18 起内连接在无可用索引时可采用 hash join（这是旧 BNL 的替代），需用 `EXPLAIN FORMAT=TREE` 才能显示；InnoDB 缓冲池自 5.7 起支持在线扩缩（online resize），5.5 时代调整仍需重启（具体版本口径以官方手册为准，待核实）。

### 6. 方法论评述（As 补充阅读，非本书内容）

本书的优化器叙事停留在启发式（heuristic，rules-based）+ 有限代价模型阶段：优化器瑕疵靠手册化"启发式规则+索引提示+验证回归"弥补。从体系结构视角看，这恰是教科书式演进的中间剖面：Selinger et al. "Access Path Selection in a Relational Database Management System"（SIGMOD 1979）确立 System R 的自底向上动态规划 + 基数/选择率估计的代价模型范式，MySQL 的现代内核（如 8.0 的直方图统计 histogram statistics，`ANALYZE TABLE ... UPDATE HISTOGRAM`）正是把表/索引级粗糙统计细化为列级分布；Leis et al. "How Good Are Query Optimizers, Really?"（VLDB 2015）则用 cardinality estimation error 实证显示：即便成熟的代价优化器，估计误差仍是第一性能变量。机器学习查询优化（learned optimizer，如 Bao/Neo 类工作）目前主要在研究与新内核，生产 MySQL 中仍以成本校正（histogram、`optimizer_trace`，5.6 引入）与 hint 干预为主。因此"理解 QEP + 主观验证"的训练法（本书核心）并未过时，只是工具从 hint 黑箱转为可观测的 tree/trace/analyze 三件套。

### 7. 一句总结

本书价值在于方法论（生命周期五步闭环）+ 工具链（EXPLAIN/SHOW 命令族）+ 可操作索引技巧（复合索引、覆盖索引、冗余索引清理）；其 QEP 概念与 access type 阶梯至今有效，但旧时代技巧（索引提示、EXPLAIN EXTENDED、SHOW PROFILE）应替换为现代表达（optimizer hints、EXPLAIN FORMAT=JSON/TREE、EXPLAIN ANALYZE、直方图统计）。



