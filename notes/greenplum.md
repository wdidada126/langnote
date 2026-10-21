# greenplum



###### Greenplum: 基于PostgreSQL的分布式数据库内核揭秘(上篇)

http://www.postgres.cn/v2/news/viewone/1/453





http://www.postgres.cn/news/viewone/1/454

## 按照年份的更新历史 年份 版本 功能点

近年主线是 VMware 主导下的“6.x 长期维护 + 7.x 基座跃迁”：7.x 升级到 PostgreSQL 12 基座，围绕 Orca 优化器、资源管理、混合负载与全文/地理/向量分析持续演进，并以小版本节奏快速迭代。

### 2020–2023（6.x 维护期）
- 6.x 系列（开源版 6.0 于 2019-09 GA）：资源组替换资源队列、复制表、Zstandard 压缩、放宽分布键规则、提升并发，PXF 外表对接外部数据源。
- 6.14（2020-02 前后）到 6.25.x（2022–2023）：以查询处理、集群管理、容灾（含 DR 方案）为主的维护性发布，6.x 线最终维护到 6.32。

### 2023 之后（7.x 新主线）
- 7.0.0（2023-09 GA）：基于 PostgreSQL 12（并入约五年 PG 核心特性），支持 B-tree/Hash/Bitmap/BRIN 及向量索引等多索引类型、Orca 全索引选择、PXF 基于 FDW API 的数据联邦、行级权限、生成列、UPSERT、以事务日志归档实现的多数据中心容灾。
- 7.2（2024-06）：启用 AO 表索引扫描（官方案例查询从 44 秒级降至毫秒级）、GPORCA 支持参数化查询/全哈希连接/DISTINCT 窗口聚合、新增优化器 hints、支持 H3 空间索引与 pg_cron 调度。
- 7.3.0（2024-08）：小幅功能与缺陷修复迭代。
- 7.7.0（2025-12）：透明数据加密（TDE）、自动维护的增量物化视图、GPORCA 支持 SQLValueFunction、gpload 支持 unlogged staging 降低 WAL 开销。

## 版本 知识点 论文

自研论文情况（经核实）：Greenplum 团队确有顶会论文，但“VLDB 2021 Orca 论文”的说法不实——Orca 论文发表于 SIGMOD 2014 工业赛道；2021 年发表的是 SIGMOD 2021 的《Greenplum: A Hybrid Database for Transactional and Analytical Workloads》（非 VLDB）。核实到的核心论文：
- Orca: A Modular Query Optimizer Architecture for Big Data（Soliman, Antova, Raghavan, El-Helw 等，SIGMOD 2014）。
- Greenplum: A Hybrid Database for Transactional and Analytical Workloads（Lyu, Zhang, Xiong 等，SIGMOD 2021）。
- Optimization of Common Table Expressions in MPP Database Systems（El-Helw 等，PVLDB 8(12)，2015）。
- Optimizing Queries over Partitioned Tables in MPP Systems（Antova 等，SIGMOD 2014）。

- MPP 无共享执行 -> Coordinator 编译调度、Segment 并行执行、以 Motion 算子实现数据广播/重分发 -> Greenplum: A Hybrid Database...（SIGMOD 2021）。
- Orca 自上而下优化器 -> Memo/Group 结构 + 物理属性需求驱动，经 DXL 与引擎解耦、可独立于数据库进程运行 -> The Cascades Framework for Query Optimization（Graefe & McKenna，IEEE Data Engineering Bulletin，1995）。
- 分布式事务 -> 全局两阶段提交 + 单 Segment 写事务的一阶段提交优化 + 全局死锁检测提升并发 -> Notes on Data Base Operating Systems（J. N. Gray，Springer LNCS，1978）。
- 混合负载与资源组 -> 资源组将 OLTP/OLAP 分离到更合适的执行模式，减少资源争抢 -> Greenplum（SIGMOD 2021）中的资源组模型。
- Ao 列存表 -> append-optimized + column-oriented 压缩存储，面向扫数场景 -> C-Store: A Column-oriented DBMS（Stonebraker 等，VLDB 2005）。

一句话总结：Greenplum 是把 PostgreSQL 生态与 Orca 引擎嫁接到无共享 MPP 架构上的代表，其论文谱系（Cascades/Orca/混合负载）完整覆盖了分布式分析数据库的三大关键技术面。
