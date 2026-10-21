# hadoop

数据计算 mapreduce
数据存储 hdfs

## 版本

release-3.3.6
rel/release-3.3.3
rel/release-3.2.4
rel/release-3.3.2 2022
release-3.3.1 2021

## 源代码托管地址
https://github.com/apache/hadoop

For the latest information about Hadoop, please visit our website at:
http://hadoop.apache.org/

and our wiki, at:
https://cwiki.apache.org/confluence/display/HADOOP/

### 集群部署
基于Docker快速搭建多节点Hadoop集群
https://dockone.io/article/8868

Hadoop是一个分布式系统基础架构，由Apache基金会开发。用户可以在不了解分布式底层细节的情况下，开发分布式程序。充分利用集群的威力高速运算和存储。

## HDFS
Hadoop实现了一个分布式文件系统（Hadoop Distributed File System），简称HDFS。HDFS有着高容错性的特点，并且设计用来部署在低廉的（low-cost）硬件上。而且它提供高传输率（high throughput）来访问应用程序的数据，适合那些有着超大数据集（large data set）的应用程序。HDFS放宽了（relax）POSIX的要求（requirements）这样可以流的形式访问（streaming access）文件系统中的数据。

hadoop

百度C++自研，后来用hadoop

## hadoop商业级产品
Hortonworks免费
HDP,CDH.
Hortonwork Hadoop与Cloudera Hadoop是两大Hadoop实施商。
Cloudera是老牌的Hadoop供应商，除了定制化的Hadoop还提供培训以及支持。
Hortonworks是新兴的Hadoop供应商，与Cloudear最大的不同，他是免费的。但同样也提供培训与支持，培训与支持是收费的。

hadoop官网支支持linux
yarn
hdfs配置

## MapReduce算法
是的，Hadoop实现了MapReduce算法。MapReduce是一种计算模型，被广泛使用的开源大数据技术Hadoop实现了这种模型。在Hadoop的MapReduce实现中，输入和输出都是以key-value键值对的形式体现的。MapReduce将复杂的、运行于大规模集群上的并行计算过程高度地抽象到了两个函数——Map和Reduce上，并且允许用户在不了解分布式系统底层细节地情况下开发并行应用程序，并将其运行于廉价计算机集群上，完成海量数据地处理。

## 官方example

## Other Hadoop-related projects at Apache include:

Ambari™: A web-based tool for provisioning, managing, and monitoring Apache Hadoop clusters which includes support for Hadoop HDFS, Hadoop MapReduce, Hive, HCatalog, HBase, ZooKeeper, Oozie, Pig and Sqoop. Ambari also provides a dashboard for viewing cluster health such as heatmaps and ability to view MapReduce, Pig and Hive applications visually alongwith features to diagnose their performance characteristics in a user-friendly manner.
Avro™: A data serialization system.
Cassandra™: A scalable multi-master database with no single points of failure.
Chukwa™: A data collection system for managing large distributed systems.
HBase™: A scalable, distributed database that supports structured data storage for large tables.
Hive™: A data warehouse infrastructure that provides data summarization and ad hoc querying.
Mahout™: A Scalable machine learning and data mining library.
Ozone™: A scalable, redundant, and distributed object store for Hadoop.
Pig™: A high-level data-flow language and execution framework for parallel computation.
Spark™: A fast and general compute engine for Hadoop data. Spark provides a simple and expressive programming model that supports a wide range of applications, including ETL, machine learning, stream processing, and graph computation.
Submarine: A unified AI platform which allows engineers and data scientists to run Machine Learning and Deep Learning workload in distributed cluster.
Tez™: A generalized data-flow programming framework, built on Hadoop YARN, which provides a powerful and flexible engine to execute an arbitrary DAG of tasks to process data for both batch and interactive use-cases. Tez is being adopted by Hive™, Pig™ and other frameworks in the Hadoop ecosystem, and also by other commercial software (e.g. ETL tools), to replace Hadoop™ MapReduce as the underlying execution engine.
ZooKeeper™: A high-performance coordination service for distributed applications.

## 按照年份的更新历史 年份 版本 功能点

近六年 Hadoop 的演进主线：3.3 线（2020–2023）作为长期稳定支线持续维护，3.4 线（2024 起）聚焦云对象存储——S3A 全面迁移 AWS SDK v2、DataNode 锁细化、YARN Federation 增强，并进行大规模传递性 CVE 整治；2026 年推出 3.4 线维护版与全新 3.5.0 支线。

### 2020–2022
- 3.3.0（2020-07）：3.3 支线首个版本，包含 YARN、HDFS 纠删码与 RBF 的大量增强及依赖升级。
- 3.3.1（2021-06）、3.3.2（2022-03）：以缺陷修复与安全整改为主的维护版本。

### 2023
- 3.3.5（2023-03）：大规模依赖升级以压降传递性 CVE；修复 ABFS 读流的关键缺陷；新增面向云存储的 Vectored IO API；首次发布 Arm64 二进制。
- 3.3.6（2023-06）：3.3 线最终版本（含 117 项变更）；开始随发布物提供 SBOM 工件；RBF 支持基于 MySQL 的 token 存储；将 recoverLease、setSafeMode、isFileClosed 等 HDFS 专用 API 上移至 Hadoop Common 以规范 FileSystem 接口。

### 2024
- 3.4.0（2024-03）：3.4 支线首版，含 2888 项变更：S3A 升级到 AWS SDK v2；DataNode 将 FsDatasetImpl 单锁拆分为卷粒度锁；改进 YARN Federation 与 Capacity Scheduler；增强 RBF 与纠删码；修复大量传递性 CVE。
- 3.4.1（2024-10）：新增 Bulk Delete 批量删除 API；提供不含 AWS SDK 的 lean 发行包（体积约减半）；完成 SDK v2 迁移稳固并支持 S3 Express One Zone；ABFS 支持固定 SAS token，宣布 WASB 驱动弃用。

### 2025
- 3.4.2（2025-08）：S3A 支持 S3 条件写与 analytics accelerator 输入流；此后仅提供 lean 发行包；为安全原因升级 Avro 1.11.4 与 Jetty 版本；YARN 时间线服务仅支持 HBase 2。

### 2026
- 3.4.3（2026-02）：3.4 支线维护版，提供 aarch64 二进制。
- 3.5.0（2026-04）：全新 3.5 支线首个版本，提供 aarch64 二进制。

## 版本 知识点 论文

自研顶会论文情况：Hadoop 项目的核心亲历者论文是《The Hadoop Distributed File System》（Shvachko 等，IEEE MSST，2010）与《Apache Hadoop YARN: Yet Another Resource Negotiator》（Vavilapalli 等，ACM SoCC，2013）；需注意项目并未在 OSDI 发表 HDFS 论文——OSDI 2004 的 MapReduce 与 SOSP 2003 的 GFS 是 Google 论文，仅作为 Hadoop 的架构蓝本。

- HDFS 架构与容错 -> NameNode 集中管理元数据，DataNode 依赖块副本、心跳与租约机制实现容错与流式数据访问 -> 《The Hadoop Distributed File System》，Konstantin Shvachko 等，IEEE MSST，2010（架构蓝本《The Google File System》，Sanjay Ghemawat 等，SOSP，2003）
- MapReduce 计算模型 -> Map 产出键值对、经 shuffle 排序聚合后交给 Reduce，框架托管容错与调度 -> 《MapReduce: Simplified Data Processing on Large Clusters》，Jeffrey Dean、Sanjay Ghemawat，OSDI，2004
- YARN 两层资源调度 -> ResourceManager 专职资源分配，编程模型解耦为运行在容器中的 ApplicationMaster，支撑 Spark、Tez 等多框架 -> 《Apache Hadoop YARN: Yet Another Resource Negotiator》，Vinod Kumar Vavilapalli 等，ACM SoCC，2013
- HDFS 纠删码存储 -> 以 Reed–Solomon 纠删码替代三副本，在同等容错下将存储开销降低约 50% -> 《A Tutorial on Reed-Solomon Coding for Fault-Tolerance in RAID-like Systems》，James S. Plank，Software: Practice and Experience，1997

总结：Hadoop 的学术脉络从 Google 三驾马车（GFS、MapReduce）的技术蓝本，落到工程团队的 MSST/SoCC 亲历论文上，与 Hive 的 PVLDB/ICDE 论文共同构成 Hadoop 生态的经典文献基线。
