# PrestoDB

针对大数据的分布式查询引擎

Presto是Facebook开源的MPP（Massive Parallel Processing）SQL引擎，其理念来源于一个叫Volcano的并行数据库，该数据库提出了一个并行执行SQL的模型，它被设计为用来专门进行高速、实时的数据分析。Presto是一个SQL计算引擎，分离计算层和存储层，其不存储数据，通过Connector SPI实现对各种数据源（Storage）的访问。

Presto的企业实践-滴滴-知乎.mhtml

## 按照年份的更新历史（年份 版本 功能点）

近年演进主线：PrestoDB 继续按 0.2xx 到 0.300 的版本号稳定发版，重点从新功能转向代价优化（动态过滤、HBO、物化视图改写）与基于 Velox 的原生执行（Presto C++/Prestissimo）；同时，Presto 原始作者（Martin Traverso、Dain Sundstrom、David Phillips）于 2018 年离开 Facebook 后分叉出 PrestoSQL（2019-01 发布 PrestoSQL 301 首版），2020-12-27 因商标争议更名为 Trino，首个 Trino 版本 351 于 2021-01-03 发布，此后按月度节奏独立演进（2026 年文档已至 Trino 483），与 PrestoDB 形成并行的两大社区。

### 2020
- PrestoDB 0.241（2020-09）：动态过滤（experimental 配置项）与 bucket pruning 提升 join 性能；新增 Oracle 连接器；Druid 连接器支持数据写入；实现 REST 端点授权。
- Trino 侧（PrestoSQL）：2020 年 1 月 328 至 12 月 349 持续月度发版；2020-12-27 官宣 PrestoSQL 更名 Trino。

### 2021
- PrestoDB 0.247（2021-02）：支持临时（会话级）函数；JDBC 新增 QueryInterceptor 接口；Hive 连接器支持分区统计优化与 fragment 结果缓存。
- PrestoDB 0.260（2021-08）：新增 Prometheus 连接器与 UUID 类型；Iceberg 升级至 0.11.1；聚合/order-by/window 三类 spill 支持独立开关。
- Trino 351（2021-01-03）：更名后首个版本，协议头、包名、配置项全面改为 Trino 命名；当年继续月度迭代（如 360，2021-07-30）。

### 2022
- PrestoDB 0.272（2022-04）：基于代价的优化默认启用；流式聚合（按键序数据免建哈希表）；Iceberg 支持多集群并发插入；新增 Lark Sheets 连接器。
- PrestoDB 原生 Delta Lake 连接器（2022-03 官方公告）：基于 Delta Standalone 直接读 Delta 事务日志，替代早期 symlink manifest 方案。

### 2023
- PrestoDB 0.283（2023-07）：Presto-on-Spark/Velox 原生执行支持广播 join，Prestissimo 支持写 Parquet；历史优化器（HBO）落地并设超时；动态过滤去掉实验标记；节点间通信支持 JWT；移除 RPM 安装格式。

### 2024
- PrestoDB 0.289（2024-09）：Delta 连接器改用 Delta-Kernel API，可读 Delta 协议 3,7；Presto C++ 支持数据缓存持久化 SSD 与 CTE 物化；HBO 支持失败查询自动重试优化；Iceberg 新增 remove_orphan_files 过程。

### 2025
- PrestoDB 0.295（2025-10）：强制要求 Java 17；Web UI 与 JDBC 客户端支持 OAuth2；支持跨集群查询重试；Arrow Flight 连接器支持 mTLS；内联 SQL 函数迁移为独立插件。
- PrestoDB 0.292-0.294（2025-08）、0.296（2025-12）：按月发布小版本，重点持续打磨 Presto C++ 原生执行与连接器修订。

### 2026
- PrestoDB 0.297（2026-04）：Iceberg 连接器支持 V3 表格式、MERGE、BRANCH/TAG DDL 与单表多语句快照隔离事务；物化视图改写支持 predicate stitching 与基于代价的选择；新增 CREATE VECTOR INDEX 与 Lance 连接器（读写 LanceDB 数据集）。
- PrestoDB 0.299（2026-08）：新增 Arrow federation 连接器支持联邦查询；TIMESTAMP 语义按 SQL 标准对齐（值不随会话时区变化）；Iceberg REST catalog 支持 Basic Auth/TLS/代理；Hive 依赖升级 4.0.1。
- PrestoDB 0.300（2026-10）：作为里程碑版本发布，延续原生执行与湖格式连接器路线。

## 版本 知识点 论文

论文情况：Presto 没有专门针对"海量数据代价优化与分布式执行"的官方顶会理论论文；系统学脉主要通过工程论文与社区文档呈现。可确认的官方论文有两篇：“Presto: SQL on Everything”（Facebook，Nileema Shingte、Christopher Berner 等，SIGMOD 2019）与 “Presto: A Decade of SQL Analytics at Meta”（PACMMOD Vol.1 No.2，SIGMOD 2023）。用户常见的“Big Data on Cloud”并非 Presto 的论文标题，未检索到与该名称对应的官方 Presto 文献。

- MPP 并行执行（coordinator/worker、exchange shuffle、计算存储分离） -> 把 SQL 查询拆成带并行度的算子树分布式下发执行 -> Graefe, “Volcano: An Extensible and Parallel Query Evaluation System”, IEEE TKDE, 1994。
- 规则+代价的自顶向下查询优化 -> 引擎优化器继承 Cascades 式记忆化搜索框架 -> Graefe & McKenna, “The Volcano Optimizer Generator”, ICDE 1993；Graefe, “The Cascades Framework for Query Optimization”, IEEE Data Engineering Bulletin, 1995；Soliman 等, “Orca: A Modular Query Optimizer Architecture for Big Data”, SIGMOD 2014（工业）。
- 代价模型与计划选择 -> 基于统计的访问路径选择 -> Selinger 等, “Access Path Selection in a Relational Database Management System”, SIGMOD 1979。
- 原生向量化执行（Presto C++/Prestissimo，基于 Velox） -> 列式批处理向量化执行引擎复用 -> Pedreira 等, “Velox: A Unified Execution Engine for AI Platforms”, PVLDB, 2022；Boncz 等, “MonetDB/X100: Hyper-Pipelining Query Execution”, SIGMOD 2005。
- 湖仓表格式连接器（Iceberg/Delta/Lance） -> 引擎通过开放表格式元数据做快照读写 -> Armbrust 等, “Lakehouse: A New Direction in DBMS Research”, CIDR 2021。

总结：PrestoDB 的技术价值在于把并行执行（Volcano/TKDE 1994）、代价优化（System R/SIGMOD 1979 与 Cascades/ICDE 1993）与向量化原生执行（X100、Velox）三条经典数据库技术路线工程化成统一 SQL 引擎，其“论文身份”由 SIGMOD 2019/2023 两篇系统论文代表。