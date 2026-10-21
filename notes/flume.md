# flume

Flume is a distributed, reliable, and available system for efficiently collecting, aggregating, and moving large amounts of log data from many different sources to a centralized data store.

Flume 是一个分布式、可靠且高可用的服务，用于有效地收集，聚合和移动大量日志数据。它具有基于流数据的简单灵活架构，良好的可靠性机制、故障转移和恢复机制，具有强大的容错性。
Flume 主要用于大数据处理中，用于收集、聚合和移动大量日志数据。它可以从各种数据源（如本地文件、实时日志、REST 消息、Avro、Syslog、Kafka 等）中收集数据，并将数据写入各种数据接收方（如 HDFS、HBase 等）。

## 按照年份的更新历史

近五年（2020–2026）Flume 总体进入低频维护状态：2019–2021 一度停滞，2022 年集中补发 1.10/1.11，主题是修复长期积压的 CVE（log4j、JNDI 等）、依赖现代化与易用性（HTTP 配置拉取、Spring Boot 部署），此后官方稳定版停留在 1.11.0（1.12 相关变更仅见于代码主线，如 flume-spring-boot 拆分为独立仓库）；受 Kafka 与流处理生态挤压，社区活跃度明显下降。

### 2018（近期基线）

- 1.9.0（2018-09）：1.x 系列的近期基线版本，为 1.10 的依赖与安全现代化铺底。

### 2022

- 1.10.0（2022-06）：Log4j 1.x 全面升级为 Log4j 2.x；修复 CVE-2021-44228、CVE-2022-25167 等；新增 LoadBalancingChannelSelector；支持经 HTTP(S)（如 Spring Cloud Config Server）远程拉取配置并支持复合配置；移除 Kite Dataset Sink 与依赖 ES 0.90 的旧 Sink；支持 ARM64 构建，升级 Hadoop 2.10.1/Kafka/HBase 等依赖。
- 1.10.1（2022-08）：为各 jar 写入 Automatic Module Name 以支持 JPMS；修复 CVE-2022-34916（JMS JNDI 问题）。
- 1.11.0（2022-10）：支持以 Spring Boot 应用方式部署 Flume；Kafka source/sink 支持透传 Kafka 时间戳与 headers；修复 CVE-2022-42468。

## 版本 知识点 论文

说明：Flume 未发布直接对应的开源系统论文（属工程型系统），可锚定其采集场景上下游的经典文献。

- Agent（Source/Channel/Sink） -> 事件驱动管道，事务性 Channel（内存/文件）保证事件 at-least-once 传递，sink 扇出至 HDFS/Hive/HBase/Kafka。 -> Kafka: a Distributed Messaging System for Log Processing（Kreps 等，NetDB 2011，日志流汇入的经典背景）。
- 可靠性与故障恢复 -> 复制/负载均衡多 Channel、sink group 故障切换；1.10 起组件增加"初始化"阶段并把配置外部化。 -> MapReduce（Dean & Ghemawat，OSDI 2004，同类离线日志聚合场景的经典底座）。

总结：Flume 的价值在于把日志采集管道的容错和恢复工程化，其学术脉络应看上游的 Kafka 与分布式计算经典论文。 