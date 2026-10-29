# flink

官方微信号：Ververica2019
微信公众号：Apache Flink
微信视频号：ApacheFlink
学习网站：https://flink-learning.org.cn/

https://flink.apache.org/
`flink-1.16.2-bin-scala_2.12` 文件名中的 `scala_2.12` 表示这个 Flink 二进制包是用 Scala 2.12 版本编译的。这意味着 Flink 源代码是使用 Scala 2.12 版本开发的，并且这个二进制包也支持 Scala 2.12。

 flink设计蛮好
 是德国一个大学实验室的研究成果 被开源出来的 创始人已经从阿里离职

 ### 书籍
flink原理与实践
剑指大数据――Flink学习精要（Java版）
基于Apache Flink的流处理 
Flink原理、实战与性能优化
Flink实战派
深入理解Flink核心设计与实践原理
Flink入门与实战
Flink大数据分析实战
Flink内核原理与实现
Flink原理与实践
Flink设计与实现
Flink与Kylin深度实践


2023找工作，不会fink都被排除
spark不火了

## flink开发工程师
2年以上flink开发经验，能熟练利用flink进行流计算/离线计算开发和数据分析；
熟悉至少三种大数据平台生态圈，包括但不限于Hadoop, Spark, Flink, Kafka, Hbase, Elasticsearch，Impala, Presto, Hive，Clickhouse等；
熟练掌握Java、Shell、Python等常用编程语言
具备数据分析能力，对多维数据建模、存储、查询有一定的经验
加分项：1) 了解机器学习，有数据挖掘经验; 2) 阅读过大数据框架源码；3).熟悉分布式系统原理和算法

岗位职责
1.基于Apache  Flink + Hadoop / Kubernetes 建设甜橙实时计算平台
2.参与Flink内核的定制和改进，与开源社区保持合作
3.负责系统基础模块的设计，性能优化，报警监控等
4.参与业务需求讨论，能够真正理解用户需求，并实施相关解决方案
5.维护服务与业务支持，保证系统可用性和满足SLA要求
岗位要求
1. 计算机、通信等相关专业，具备良好的计算机技术基础   
2. 熟悉Java编程，具备扎实的数据结构和算法基础     
3、深入了解Flink，向社区贡献过patch者优先。
4、熟悉Hadoop EcoSystem常用开源框架，有实时流计算开发经验者优先。

## 源码编译
git clone -b release-1.18.1 https://github.com/apache/flink.git
cd flink
./mvnw clean package -DskipTests

## 版本
Flink 1.18.1
Flink 2.0.0 的正式发布日期是2025年3月24日
Flink 2.0.1：2025年11月10日
Flink 2.0.2：2026年5月11日

## 讨论
https://issues.apache.org/jira/projects/FLINK/issues/FLINK-34522?filter=allopenissues

## 按照年份的更新历史 年份 版本 功能点

近6年的演进主线是：1.10 完成 Blink 双引擎融合并推向流批一体 SQL，1.15 前后完成 DataStream API 稳定化与流式 SQL 生产化，1.19/1.20 进入 Flink 2.0 前的 API 收敛期，2025 年起进入 2.x 时代（DataStream API v2、移除 Scala API 与大量弃用接口）。以下依据 Flink 官方博客公告与下载页整理，仅列可确认事实。

### 2020
- Flink 1.10（2020年2月11日）：Blink 集成完成，Flink SQL 流式硬ening、生产级 Hive 集成与 TPC-DS 全量覆盖，原生 Kubernetes 预览，PyFlink 大幅推进。
- Flink 1.11（2020年7月）：统一的流批 SQL 连接器、自适应调度器预览、原生 PyFlink。
### 2021
- Flink 1.12（2020年12月发布，官方列表归档于12月）：DataStream 批处理执行模式增强、高级 batch shuffle 原型、State Processor API 强化为状态管理工具。
- Flink 1.13（2021年5月）：Flink SQL 产品化收官，统一 Catalog API、自适应调度器继续强化。
- Flink 1.14（2021年9月）：DataStream API 相关治理收尾、状态后端与检查点机制进一步打磨。
### 2022
- Flink 1.15（2022年5月）：DataStream API 稳定与弃用接口分层清洗，State TTL 机制增强。
- Flink 1.16（2022年10月）：持续打磨流批一体 SQL 与连接器生态。
### 2023-2024
- Flink 1.17（2023年3月）： Runtime 性能与可观测性增强。
- Flink 1.18（2023年10月）：SQL 与连接器持续完善，支持 Java 11/17 之上的新特性整理。
- Flink 1.19（2024年3月）：正式弃用 Scala API 等旧接口，为 2.0 铺路。
- Flink 1.20（2024年8月2日）：2.0 前最后一个 1.x 小版本，进一步清理弃用 API。
### 2025
- Flink 2.0（2025年3月）：主版本切换，DataStream API v2、移除 Scala API 与大量历史弃用接口。

## 版本 知识点 论文

自研顶会论文方面：Flink 前身 Stratosphere 的设计见于 VLDB Journal 2014；其状态管理机制有 VLDB 2017（PVLDB Vol.10 No.12）专文，是目前 Flink 最权威的系统论文；另外有 arXiv 技术报告描述 checkpoint 快照协议（非顶会正式发表）。核心知识点如下：

- 分布式快照 checkpoint -> 基于 barrier 的异步分布式快照，pipeline 化实现全局一致状态、不停流 -> Lightweight Asynchronous Snapshots for Distributed Dataflows, Paris Carbone 等, arXiv 技术报告, 2015（领域经典参照 Distributed Snapshots: Determining Global States of Distributed Systems, K. Mani Chandy 与 Leslie Lamport, ACM TOCS, 1985）。
- 状态管理与容错 -> 显式声明状态、分区化后端与回滚恢复支撑 exactly-once -> State Management in Apache Flink, Paris Carbone, Stephan Ewen, Gyula Fóra, Seif Haridi, Stefan Richter, Kostas Tzoumas, PVLDB, 2017。
- 事件时间与 watermark -> 用水位线刻画事件时间进度，支持乱序窗口计算 -> 领域经典参照 MillWheel: Fault-Tolerant Stream Processing at Internet Scale, Tyler Akidau 等, OSDI, 2013。
- 流批一体编程模型 -> 数据流图统一表达有界/无界计算 -> The Stratosphere Platform for Big Data Analytics, Alexander Alexandrov 等, The VLDB Journal, 2014。
- 端到端 exactly-once -> 两阶段提交 sink 事务提交；出处领域经典参照 The Transaction Concept: Virtues and Limitations, Jim Gray, VLDB, 1981。
- 流式 SQL 优化 -> 基于 Apache Calcite 的规则优化器承载 SQL 前端（Calcite 思想上承 Cascades，Goetz Graefe, 1995 Microsoft Research 技术报告，无顶会正式论文）。

总结：Flink 是少数把核心 checkpoint 机制写成 PVLDB 论文的流引擎，事件时间、分布式快照与两阶段提交共同构成其 exactly-once 流处理的学术根基。
