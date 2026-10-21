# Apache Druid

Apache Druid 是面向 OLAP 的实时分析数据库：分布式、列式存储，主打毫秒级交互式查询、实时流摄取与高可用，常用于用户画像、监控告警与 BI 看板。GitHub 地址 https://github.com/apache/druid ，是 Apache 软件基金会顶级项目，2012 年由 Metamarkets 开源、2015 年进入 Apache 孵化器、2018 年正式毕业。

## 按照年份的更新历史

Druid 的演进主线：2020–2021 年（0.19–0.22）以向量化查询引擎与 SQL 路由打磨为核心；2022 年 24.0 引入多阶段查询引擎（MSQ）与 SQL 摄取，开启"新引擎时代"；2023–2024 年围绕 MSQ、SQL 标准兼容与生态集成（Iceberg、Delta Lake）扩展；2025–2026 年 MSQ 并入核心、虚拟 segment 存储落地，并移除 Hadoop 摄取等历史包袱。

### 2020
- 0.19.0（2020-07）：GroupBy 与 Timeseries 查询的向量化引擎默认启用（自 0.16 起为可选功能，此版本转为默认）。
- 0.20.0（2020-10）：表达式虚拟列与多种聚合器的向量化支持（最高 3–5 倍提速）；基于哈希分区的查询 segment 裁剪；GroupBy/Scan 支持 offset 分页。

### 2021
- 0.21.0（2021-04）：弃用 ZooKeeper 3.4 支持，清理旧依赖。
- 0.22.0（2021-09）：移除 ZooKeeper 3.4 支持；新增表达式聚合器（reduce 类聚合）；SQL 查询路由增强（可解析 SQL 的 Broker 选择策略）；向量化覆盖面继续扩展（DataSketches 等聚合器）。

### 2022
- 0.23.0（2022-03）：分区与原子替换能力改进；增强 Kafka inputFormat 集成；查询取消 API；SQL 错误信息与除零防护等易用性改进。
- 24.0.0（2022-09）：引入多阶段查询引擎 MSQ 与 SQL 摄取（INSERT/REPLACE + EXTERN），官方推荐方式、较原生批摄取明显提速；新增嵌套 JSON 列；zstd 压缩选项；Web 控制台查询编辑器多标签。

### 2023
- 25.0.0（2023-05）：MSQ 与嵌套列达到生产就绪；嵌套数据支持 Avro/ORC/Parquet/Protobuf；实验性 Kubernetes Peon（无 MiddleManager 摄取）；front-coded 字符串字典压缩（约 30% 体积缩减）。
- 26.0.0（2023-06）：原生数组类型（ARRAY<STRING/LONG/DOUBLE> 以嵌套列存储）；schema 自动发现与 UNNEST；MSQ 支持数组参数与 EXTEND 子句。
- 28.0.0（2023-12）：支持 Apache Iceberg 数据源；metadata 表新增 used_status_last_updated 列；对齐 ANSI SQL 的空字符串与 null 比较语义。

### 2024
- 29.0.0（2024-02）：SQL 标准兼容——PIVOT/UNPIVOT 与不等值连接；EARLIEST/LATEST 支持数值列；Delta Lake 直接读取；MSQ 增加 Azure/GCS 支持与数据导出；新增 Spectator Histogram 与 DD Sketch 扩展。
- 30.0.0（2024-06）：Kinesis/Kafka 摄取体验改进；Delta Lake 支持增强；GCS 与 Azure Blob 集成推进；窗口函数持续完善并接近 GA。
- 31.0.0（2024-10）：面向复杂查询（含高基数 GROUP BY）的新查询引擎 profile，达到交互级速度；SQL 窗口函数增强；MSQ 并发运行与控制台数据浏览器改进。

### 2025
- 32.0.0（2025-02）：ANSI SQL 兼容性查询结果行为调整。
- 33.0.0（2025-04）：引入 segment metadata cache（segment 元数据缓存）。
- 35.0.0（2025-11）：MSQ 任务引擎并入核心（要求移除 druid-multi-stage-query 扩展）；SQL 分组取 Top 场景改用得以向量化的 groupBy 引擎替代 topN；移除 GroupBy v1 旧引擎；fallback 向量化默认开启。

### 2026
- 36.0.0（2026-02）：Broker 查询黑名单 API（按数据源/查询类型/上下文动态拦截，无需重启）与动态默认查询上下文；groupBy 查询 spill 文件数上限；跨投影合并嵌套聚合查询与摄取端字符串维度长度管控。
- 38.0.0（2026-09）：支持 Java 25（弃用 Java 17）；移除 Hadoop 摄取与基于 ZooKeeper 的 segment 公告机制（HTTP 成为唯一 server view）；Historical tier 别名与基于 interval-tree 的 segment 元数据检索；Kafka/RabbitMQ supervisor 可重置到最新 offset 并开始有界 backfill。

## 版本 知识点 论文

Druid 没有官方顶会系统长文，早期设计以 2014 年官方白皮书 "Druid: A Real-Time Analytical Data Store"（Fangjin Yang、Eric Tschetter、Xavier Léauté、Gian Merlino 等）为代表，核心技术点通常引用列存/TSDB 通用经典：

- 列式存储与编码 -> 列组织、词典编码与位图压缩使查询只触碰所需列 -> "C-Store: A Column-oriented DBMS"（Stonebraker 等，VLDB 2005）
- 向量化执行 -> 批量 tuple 处理取代逐行解释执行，CPU 缓存与预取友好 -> "MonetDB/X100: Ultra-Fast Data Processing in a Column-Store"（Zukowski 等，CIDR 2005）
- 位图索引 -> 维度列词典编码 + bitmap/roaring bitmap 加速过滤与聚合 -> "Improved Query Performance with Variant Indexes"（O'Neil、Quass，SIGMOD 1997）
- 近似基数与草图 -> HLL/theta sketch 换取秒级可扩展去重 -> "HyperLogLog: the analysis of a near-optimal cardinality estimation algorithm"（Flajolet 等，DSA 2007）
- 实时与历史双路 -> Lambda 式"实时摄取 + 历史深存储（deep storage）"的分离分层 -> Druid 官方白皮书（Yang 等，2014）

总结：Druid 的零顶会论文意味着它主要体现在工程实践而非学界理论，其设计语汇（列存、位图索引、向量化、近似草图、实时+深存储分层）恰好逐一对应上述列存数据库与 TSDB 的经典论文。
