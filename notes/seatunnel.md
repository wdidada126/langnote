# Apache SeaTunnel

Apache SeaTunnel（原名 Waterdrop）是面向海量数据的分布式数据集成与同步引擎，覆盖离线批、流式与 CDC 场景，代码仓库为 https://github.com/apache/seatunnel 。项目最初于 2017 年在乐视（Leshi）内部开发，同年 7 月以 Waterdrop 为名在 GitHub（InterestingLab）开源，2021 年 10 月更名 SeaTunnel，2021 年 12 月进入 Apache 孵化器，2023 年 5 月毕业成为 ASF 顶级项目（TLP），是国产开源大数据项目进入 Apache 生态的代表性案例。

## 按照年份的更新历史 年份 版本 功能点

演进主线：2.0-2.1.x 时代基于 Spark/Flink 引擎适配层运行；2022 年 12 月的 2.3.0 首次内置自研 Zeta（ST-Engine）执行引擎，摆脱对 Spark/Flink 的依赖；2.3.x（2023-2026）围绕 CDC、schema 变更、整库同步、checkpoint 稳定性和连接器生态持续迭代；2026 年 9 月的 3.0.0 是重大项目里程碑（927 个 PR、30 个新连接器），引入 AI 辅助配置与更强的容错能力。

### 2022

- 2.1.0（2022-03）至 2.1.3（2022-07）：SeaTunnel API 1.x 稳定，基于 Spark/Flink 的连接器与转换器生态扩张。
- 2.2.0-beta（2022-09）、2.3.0（2022-12，孵化期）：首个自研 Zeta 引擎登场，支持 checkpoint、高吞吐分片调度；提供 SeaTunnel 引擎/Spark/Flink 三引擎并行支持。

### 2023

- 2.3.1/2.3.2（2023-03/06）：Zeta 引擎 checkpoint 与恢复打磨，REST API 与监控增强，CDC 连接器框架完善（MySQL CDC 等）。
- 2.3.3（2023-08，同期毕业）：Zeta 引擎稳定性提升（批量拉取 JobMetrics 接口、CPU 开销优化），连接器生态继续扩张。

### 2024

- 2.3.4（2024-02）至 2.3.8（2024-10）：每季度迭代，整库（多表）同步、schema 变更（schema evolution）能力在该阶段逐步引入；Zeta 引擎动态负载均衡与 checkpoint 改进；连接器大量扩充（Paimon/Iceberg/Doris/StarRocks/ClickHouse 等）；SeaTunnel Web 与 REST API v2 逐步完善。

### 2025

- 2.3.9（2025-01）至 2.3.12（2025-09）：持续打磨 Zeta 引擎与 CDC 链路；跨源连接器支持继续扩大；2.3.12（2025-09）为 3.0 前最后一个稳定分支版本。

### 2026

- 2.3.13（2026-03）：新增 checkpoint API 和 checkpoint min-pause 配置；Flink 1.20.1 与 Flink 引擎 CDC schema evolution；大文件逻辑分片并行读（csv/text/json/parquet）；新增 HugeGraph sink、DuckDB source/sink、AWS DSQL sink、IoTDB 2.x connector、Milvus sink 等；transform 支持多模态 embeddings 与 RegexExtract；新增面向 RAG 的 markdown 解析器；Zeta 支持嵌套数组/Map 类型。
- 3.0.0（2026-09）：927 个 PR、30 个新连接器（BigQuery/CosmosDB/Facebook Ads/Google PubSub/Salesforce/Stripe/TikTok Ads/DB2 CDC/Vitess CDC 等）；AI 辅助流水线（自然语言生成配置、dry-run 校验、LLM provider CLI）；PostgreSQL CDC ADD COLUMN 与 SQL Server CDC schema evolution；表级故障隔离与死信队列（DLQ）；Python Source/Transform（Python 自定义源）；引入 Calcite SQL transform；PDF 解析与 RAG 文本分块；Zeta 引擎长期基准测试框架（STIP-32）。

## 版本 知识点 论文

SeaTunnel 无自研或顶会论文，设计以社区 RFC（STIP 等）与官方文档承载；核心机制对应以下分布式系统经典论文：

- Zeta 引擎 checkpoint 机制 -> 全局一致快照用于故障恢复 -> K. M. Chandy 与 L. Lamport，"Distributed Snapshots: Determining Global States of Distributed Systems"（ACM TOCS，1985）。
- 流式精确一次语义 -> 端到端 exactly-once 写出与事务恢复依赖状态 checkpoint -> P. Carbone 等，"State Management in Apache Flink: Consistent Stateful Stream Processing at Scale"（PVLDB 2018）。
- 数据分片并行读 -> 定制切片并行拉取源数据 -> J. Dean 与 S. Ghemawat，"MapReduce: Simplified Data Processing on Large Clusters"（OSDI 2004）。
- CDC 与日志回放 -> 从 binlog/WAL 捕获增量变更并回放下游 -> J. Kreps 等，"Kafka: a Distributed Messaging System for Log Processing"（NetDB 2011，日志为中心的数据集成思想）。
- 连接器微内核架构 -> 以 SPI 插件扩展数十种数据源，微内核 + 插件的软件架构思想见 R. Grimm 与 D. Moir 的内核扩展文献综述。

总结：SeaTunnel 没有顶会论文，学术视角主要落在分布式快照、日志复制与 MapReduce 式并行这三类经典机制上。
