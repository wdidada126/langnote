# Hudi

Apache Hudi 是 Uber 发起、以流式增量摄取与行级更新见长的开源数据湖表格式与存储平台，提供 ACID 事务、快照隔离与丰富的索引体系；现为 Apache 基金会顶级项目，GitHub 地址 https://github.com/apache/hudi 。

## 按照年份的更新历史 年份 版本 功能点

演进主线：0.x 阶段以引擎集成（Spark/Flink/Presto/Trino）与多模态索引体系为核心，逐步强化乐观并发控制；1.0.0（2024-12）完成表格式重构（table version 8）成为稳定分水岭；1.x 持续提升写入与元数据性能，并推进可插拔表格式互通。

### 2019-2020
- 2019-01 进入 Apache 孵化器，2020 年毕业成为 Apache 顶级项目。
- 0.5.x（2019-11）起：确立 Copy-on-Write/Merge-on-Read 双表类型、Timeline 事务时间线与增量拉取等基础模型。

### 2021
- 0.9.0（2021-08）：扩展 Spark SQL 行级 DML（update/delete/merge into）等能力。
- 0.10.0（2021-11）：功能与修复迭代。

### 2022
- 0.11.0（2022-04）、0.12.0（2022-10）：提出并落地多模态索引体系的首批形态（如 bucket index），OCC 并发控制增强。

### 2023
- 0.13.0（2023-02）：功能与修复迭代。
- 0.14.0（2023-09-28）：引入全局 Record Index。
- 1.0.0-beta1（2023-11）：新表格式的重构预览。

### 2024
- 0.15.0（2024-06-04）：支持 Spark 3.5/Scala 2.13 与 Flink 1.18；引入与 Hadoop 解耦的存储与 I/O 抽象及原生 HFile reader；0.15.1（2026-05）为修复版本。
- 1.0.0-beta2（2024-07）；1.0.0（2024-12-11）：表格式版本 8，新增二级索引与 Partition Stats 索引；支持 table version 6 向后兼容写入与 0.x 表自动升级。
- 0.14.1/0.14.2（2024-01/2026-06）：维护修复。

### 2025
- 1.0.1/1.0.2（2025-02/2025-05）：bug 修复。
- 1.1.0（2025-11-17）：可插拔表格式框架（与 Apache XTable 协同互通 Iceberg/Delta Lake）；支持 Spark 4.0 与 Flink 2.0；Flink 写吞吐提升 2-3 倍、元数据表读速提升至 4 倍；新增分区 Record Index、分区级 Bucket Index、原生 HFile writer 与 Column Stats V2；提供存储级 lock provider 的无外部依赖多写并发；以 merge modes/merger API 取代 payload 类。
- 1.1.1（2025-12-18）：table version 9 引入索引版本化。

### 2026
- 1.2.0（2026-05-23，公告博客 2026-06）：持续增强引擎支持与表格式互通。
- 1.2.1（2026-09-25）：维护修复；Rust 子项目 hudi-rs 发布至 0.5.0。

## 版本 知识点 论文

自研论文情况：有。《Metadata-as-Data in Apache Hudi: A Multi-Modal Index Substrate for Lakehouse Tables》，作者包括 Sagar Sumit（Anyscale）、Prashant Wason（Uber）、Sivabalan Narayanan 等，发表于 ACM SIGMOD 2026，核心主张是把元数据本身当作一张内部 Merge-on-Read 表来承载多模态索引；此前社区于 2022 年发布过《Introducing Multi-Modal Index for the Lakehouse in Apache Hudi》技术博客。

核心技术知识点机制与经典论文映射：
- COW/MOR 双写模型 -> COW 重写整文件保证读性能，MOR 先写增量日志、后台 compaction 合并，化解更新放大 -> 《The Log-Structured Merge-Tree (LSM-Tree)》，O'Neil 等，VLDB 1996。
- Timeline 事务时间线 -> append-only 操作日志 + 瞬时快照实现 MVCC 与回放 -> 《The Google File System》，Ghemawat 等，SOSP 2003。
- 多模态索引 -> 元数据存成内部 MOR 表（Metadata Table），承载 record/bucket/column stats 等索引 -> 有序元数据 tablet 点查思想 -> 《Bigtable: A Distributed Storage System for Structured Data》，Chang 等，OSDI 2006。
- Clustering/Compaction 等表服务 -> 后台任务重排小文件与聚簇数据布局 -> 分布式排序归并思想 -> 《MapReduce: Simplified Data Processing on Large Clusters》，Dean & Ghemawat，OSDI 2004。
- 乐观并发控制 -> 多写入端提交时做冲突检测 -> 《On Optimistic Methods for Concurrency Control》，Kung & Robinson，ACM TODS 1981。

总结：Hudi 是三个湖仓表格式中最贴近"增量流水线"定位的一个，其 Timeline 事务、索引与小文件管理设计均可追溯到 LSM、OLTP 事务与 MapReduce 等经典系统的工程化组合。
