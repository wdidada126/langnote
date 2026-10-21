# paimon

https://paimon.apache.org/

## 仓库代码
https://github.com/apache/incubator-paimon/

微信官微
sudo systemctl enable sshd
sudo systemctl start sshd

## 按照年份的更新历史 年份 版本 功能点

Paimon 前身为 Flink 社区的 Flink Table Store（2022 年发起），2023-02 进入 Apache 孵化器，2024-04 经 ASF 官方宣布毕业为顶级项目。演进主线：以"湖格式 + LSM"支撑流式实时更新为根基，0.x 阶段补齐多引擎（Flink/Spark/Hive/Trino）与 Iceberg 兼容能力，1.x 稳定表格元数据与托管目录，2.0 起向"多模态湖仓"演进（向量、全文、Blob 混合检索）。

### 2023
- 0.4.0-incubating（2023-06）至 0.7.0-incubating（2024-02）：孵化器内快速迭代，确立主键表、LSM 文件组织、多种合并引擎（dedup/partial-update/aggregate/first-row）、ACID、时间旅行与 Schema Evolution 等核心能力。

### 2024
- 毕业为 Apache 顶级项目（2024-04，ASF 官方博客宣布）；官方总结的能力点包括追加表大规模批流处理、实时更新与可定义合并引擎、准确完整的 changelog 产出、z-order 重排与 minmax 数据跳过。
- 0.8.x（2024-05 至 2024-07）：引擎支持扩展与修复。
- 0.9.0（2024-09）：新增 Iceberg 兼容支持（可按 Iceberg 格式落湖表）。

### 2025
- 1.0.0/1.0.1（2025-01）：1.x 稳定版本线开启。
- 1.1.x（2025-04/05）、1.2.0（2025-06）：功能与修复迭代，文档体系扩展。
- 1.3.0/1.3.1（2025-10/11）：持续迭代。

### 2026
- 1.3.2（2026-05）、1.4.x（2026-04/06）：补丁与功能迭代；Rust、Python（PyPaimon）等子项目同步发展。
- 2.0.0（2026-08）：多模态统一湖仓：多模态表（标量/文本/BLOB/定长向量/Variant）、Data Evolution（新增派生列无需重写未动列）、BTree/Bitmap/向量/全文等就地检索索引与多路混合排序，以及 PyPaimon 与 PyArrow/PyTorch/Ray Data 等 Python 原生生态；1,100+ 提交、100+ 贡献者。
- 2.1.0（2026-10）：延续 2.0 主线。

## 版本 知识点 论文

自研论文情况：截至 2026-10 没有以 Paimon 本体为主题的官方自研顶会论文，核心设计以官方文档、规范页与社区博客为准。

核心技术知识点机制与经典论文映射：
- 湖格式 + LSM -> 主键表按分桶维护 LSM 文件组，写增量、读时合并与压缩 -> 《The Log-Structured Merge-Tree (LSM-Tree)》，O'Neil 等，VLDB 1996。
- 合并引擎与 changelog -> 增量记录经 dedup/部分更新/聚合/首行等引擎合并并产出正确完整 changelog -> 排序归并流水线思想 -> 《MapReduce: Simplified Data Processing on Large Clusters》，Dean & Ghemawat，OSDI 2004。
- 快照与 ACID 事务 -> snapshot 元数据检查点 + 原子提交，提供时间旅行 -> 原子记录与一致性元数据思想 -> 《The Google File System》，Ghemawat 等，SOSP 2003。
- 追加表布局优化 -> 小文件自动合并、z-order 重排配合 minmax 跳过查询 -> 列存投影与查询裁剪思想 -> 《C-Store: A Column-oriented DBMS》，Stonebraker 等，VLDB 2005。

总结：Paimon 的差异化在于把 LSM-Tree 的实时更新能力嵌入数据湖表格式，以贴近 Flink 流处理的方式补齐湖仓的实时一环。
