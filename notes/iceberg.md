# iceberg

https://iceberg.apache.org/

paimon

## source code

git clone -b apache-iceberg-1.4.2 https://github.com/apache/iceberg.git
cd iceberg
./gradlew build -x test -x integrationTest


## 语言库

### cpp
https://github.com/apache/iceberg-cpp

给数据湖添加事务等管理能力

## 按照年份的更新历史 年份 版本 功能点

近年演进主线：Iceberg 从 Netflix 内部项目于 2020 年毕业为 Apache 顶级项目，0.x 阶段确立 Format v2 行级删除与 manifest 元数据树架构，1.0.0（2022）进入生产稳定期；1.x 阶段持续跟进 Spark/Flink 新版本、完善 REST Catalog 与多语言生态（PyIceberg、Rust、C++、Go），并逐步落地 v3 规范（Deletion Vectors、纳秒时间戳等）。

### 2020
- 成为 Apache 顶级项目（2020 年）。
- 0.10.0（2020）：Format v2 支持，为 MERGE INTO 等行级操作提供删除文件框架。

### 2021
- 0.12.0（2021-08）：社区投票批准 Format v2 表格式规范；0.12.1（2021-11）修复维护。

### 2022
- 0.13.x（2022-02/06）、0.14.0（2022-07）：修复与依赖更新。
- 1.0.0（2022-10）：1.0 稳定版发布，进入大规模生产可用阶段。
- 1.1.0（2022-11-28）：弃用 1.0 前 API 并新增多项功能。

### 2023
- 1.2.0（2023-03）、1.3.x（2023-05/07）、1.4.x（2023-10/11/12）：常规功能与修复迭代。

### 2024
- 1.5.x/1.6.x（2024-05 至 2024-08）：1.6.0 新增 Kafka Connect commit coordinator 与 record converter。
- 1.7.0（2024-11-08）：修复、依赖更新与多项新功能。

### 2025
- 1.8.x（2025-02）、1.9.x（2025-04 至 2025-07）：1.9.2 修复 502/504 重试导致表损坏的问题。
- 1.10.0（2025-09-11）：支持 Spark 4.0 与 Flink 2.0；新增 BigQuery Metastore Catalog 插件；Deletion Vectors（v3 特性）趋于成熟；compute_partition_stats 支持增量刷新；Flink 新增 IcebergSink/IcebergSource。

### 2026
- 1.10.x 补丁（2025-12 至 2026-05）、1.11.0（2026-05-19）：修复与新功能。
- 1.12.0（2026-09-29）：修复与新功能；iceberg-cpp、iceberg-rust、iceberg-go 与 PyIceberg 等子项目持续发布。

## 版本 知识点 论文

自研论文情况：官方未发表以 Iceberg 本体为主题的顶会论文，项目由 Netflix 数据平台工程实践驱动；学界常引 Armbrust 等《Lakehouse: A New Generation of Open Platforms that Unify Data Warehousing and Advanced Analytics》（CIDR 2021）及 Jain 等 Lakehouse 存储系统对比研究（CIDR 2023）作为权威文献。

核心技术知识点机制与经典论文映射：
- 快照与原子提交 -> catalog 原子替换元数据指针 + manifest 快照树实现 MVCC 可重复读 -> 《Bigtable: A Distributed Storage System for Structured Data》，Chang 等，OSDI 2006。
- 隐藏分区 -> 分区仅存于元数据、查询自动推导裁剪，物理布局对用户透明 -> 《C-Store: A Column-oriented DBMS》，Stonebraker 等，VLDB 2005。
- Copy-on-Write 与行级删除文件 -> 数据文件不可变，修改靠重写副本或删除文件叠加 -> 《The Log-Structured Merge-Tree (LSM-Tree)》，O'Neil 等，VLDB 1996。
- 列级统计与 data skipping -> manifest 记录每文件 min/max/null 计数以裁剪扫描 -> 《Dremel: Interactive Analysis of Web-Scale Datasets》，Melnik 等，VLDB 2010。

总结：Iceberg 的设计实质是把数据库系统的元数据管理与事务思想搬到不可变对象存储之上，从而在数据湖获得数据仓库级别的可靠性。
