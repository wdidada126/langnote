# cloudberry

https://cloudberry.apache.org/docs/deployment/

https://github.com/apache/cloudberry

## 按照年份的更新历史 年份 版本 功能点

近年演进主线：Cloudberry 由 Greenplum 原班核心开发者推动，2023 年 5 月在 Apache 孵化器立项，代码基于开源 Greenplum 7（更现代的 PostgreSQL 14.4 内核）；孵化期间刻意压缩版本数，首个官方版本 2.0.0-incubating 聚焦 ASF 合规与 PAX 存储，2026 年 2.1.0 转入内核/执行引擎/生态组件的同步增强，并启动 PostgreSQL 14 到 16 的内核升级路线。

### 2023（孵化立项）
- 仓库创建于 2023-05（github.com/apache/cloudberry），此阶段主要为代码与贡献者迁移、CLA/许可治理。

### 2024
- 无正式发版，孵化合规与 roadmap 准备为主。

### 2025
- 2.0.0-incubating（2025年8月25日）：进入孵化后的首个官方版本；完成 ASF 合规（LICENSE/NOTICE/DISCLAIMER、许可头清理、移除二进制工件）；引入 PAX（Partition Attributes Across）行/列混合存储格式，兼顾写入吞吐与 OLAP 扫描性能。

### 2026
- 2.1.0-incubating（2026年4月14日）：新增 UDP2 互联协议提升 segment 间通信效率；ORCA 优化器改进（CTE 裁剪、部分聚合下推与多项正确性修复）；PAX 支持 LZ4 压缩及 I/O、内存管理优化；Append-Optimized 表支持快速 ANALYZE；内置 MCP server 便于对接 LLM 工具链；Cloudberry PXF 与 Backup 组件现代化，官方提供 RPM/DEB 二进制。

## 版本 知识点 论文

论文情况：Cloudberry 自身尚无以项目名义发表的论文；其查询优化器血脉直接继承 Greenplum 的 Orca（独立开源，gporca 项目），Greenplum 系统本身于 SIGMOD 2021 发表了工业级系统论文；PAX 行列混合存储的命名与思想直接来自 2001 年的 PAX 页内分区研究，PostgreSQL 内核根基对应 POSTGRES 系列经典。

- MPP 无共享执行 -> master 编译分布 plan 交给各 segment 执行，表按哈希分布支持并行扫描/聚合/重分布 -> 《Greenplum: A Hybrid Database for Transactional and Analytical Workloads》，Z. Lyu 等，SIGMOD（Industrial Track），2021。
- Orca 模块化优化器 -> 基于 Cascades 的自顶向下代价优化，以 DXL（XML）与环境（GPOS/GPMD）解耦宿主系统，服务 Greenplum/HAWQ -> 《Orca: A Modular Query Optimizer Architecture for Big Data》，M. A. Soliman 等，SIGMOD（Industrial Track），2014。
- PAX 行列混合存储 -> 页内按属性（列）分区（Partition Attributes Across），同一页面既保留追加写也提升列式扫描的 CPU cache 命中 -> 《Data Page Layouts for Relational Databases on Deep Memory Hierarchies》，A. Ailamaki 等，VLDB，2001。
- PostgreSQL 内核 -> MVCC、WAL、函数式系统目录奠定了与 PG 生态兼容的底座 -> 《The POSTGRES Next-Generation Database Management System》，M. Stonebraker、L. Kemnitz，CACM，1991。

总结：Cloudberry 可以理解为"以 Apache 治理方式延续的 Greenplum 7"，其论文坐标是多源叠加的：1991 年 POSTGRES 内核、2014 年 Orca 优化器、2021 年 Greenplum 系统论文，加上 2001 年的 PAX 页布局，共同支撑这个孵化中的 MPP 数据库。
