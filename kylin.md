# Kylin

Apache Kylin曾经因为在 Hadoop 生态系统中采用预计算（Cube）技术，实现了超大规模数据集的亚秒级查询速度而广受赞誉。然而，随着数据分析领域对实时性、灵活性以及云原生解决方案的需求日益增长，Kylin 的架构缺陷逐渐暴露，导致其使用率下降。具体原因包括：
1.预计算范式的局限性：Kylin 通过空间换时间的方式预先计算所有可能的维度组合，这导致了维度爆炸的问题，特别是在处理现代企业常见的30-40个维度时。此外，高基数维度的存在进一步加剧了存储需求和构建失败的风险。
2.僵化的架构与数据新鲜度低：Kylin 的“Schema-on-Build”模式意味着任何模型变更都需要全量历史数据重构，耗时较长。同时，由于其批处理特性，数据更新频率较低，无法满足实时观察的需求。
沉重的运维负担与资源浪费：Kylin 对Hadoop栈的深度依赖增加了系统的复杂性和运维成本。案例显示，在相同任务下，Kylin 所需的资源远高于新一代ROLAP引擎如Apache Doris。
3.ROLAP引擎的技术跨越：新一代ROLAP引擎通过向量化执行和列存技术，无需预计算即可实现高效查询，并支持即时查询和多表关联，提供了更高的灵活性。
最终结论是，尽管Kylin在解决静态报表查询效率问题上曾表现出色，但在探索性分析、实时数据同步、运维简化和存储效率等方面已不再适应当前市场的需求。即便Kylin 5.0尝试引入新特性以图追赶，但市场的焦点已经转向那些更加现代化、高性能的统一OLAP平台。

## 按照年份的更新历史 年份 版本 功能点

2020–2025 年的主线是“去 Hadoop 化与云原生化”：3.x 之后 Kylin 以 Spark 为构建/查询引擎、Parquet 为存储演进 4.x；5.x 重构元数据体系，引入 Apache Gluten 原生引擎与内部表，向现代云上 OLAP 靠拢。

### 2020–2022（3.x 收尾与 4.x 落地）
- 3.1.0（2020-07）：流式 Cube 与 Spark 构建引擎增强。
- 3.1.1（2020-10）/3.1.2（2021-04）：全局字典 Spark 引擎化、查找表快照升级为 Cube 级等增强。
- 4.0.0（2021-08，2020-09/2021-02 先后出 alpha/beta）：以 Spark 执行 Cube 构建与查询、Parquet 存储取代 Hive/Coprocessor，支持 grouping sets、INTERSECT_COUNT 等函数。
- 4.0.1–4.0.3（2022-01/10/12)：支持 PostgreSQL 存储元数据、升级 Spark 3.1.3、Alluxio 本地缓存软亲和修复云上查询性能、修复查询内存泄漏与任务状态误报。

### 2023–2025（5.x 云原生一代）
- 5.0.0-alpha/beta（2023-04/2023-08）：元数据重构；模型推荐、SCD2、计算列、多级分区、流式与融合模型。
- 5.0.0（2024-09）：内部表与逻辑视图、集成 Apache Gluten（ClickHouse 后端）作为原生引擎、Redis 查询缓存、按维度区间的 Segment 裁剪、SQL hint 指定模型。
- 5.0.2（2025-04）/5.0.3（2025-09）：内部表增量并行加载与文件合并、Gluten 元数据 RocksDB 缓存、JDBC 服务发现、min/max 查询走 Calcite 元数据避免提交 Spark 任务。

## 版本 知识点 论文

自研论文情况：未检索到 Kylin 团队在 SIGMOD/VLDB/ICDE 等正式发表的自研论文；核心创新以工程形态存在，例如 Cube Planner——eBay 于 2017 年贡献、随 Kylin 2.3（KYLIN-2727）引入、按查询收益与构建成本比推荐 Cuboid 子集（贪心 + 遗传算法）的方案，仅有技术博客与 Jira 记录，未成正式论文。

- 预计算 Cube 与维度爆炸 -> 以空间换时间物化 Cuboid 组合，30+ 维度时组合数指数级膨胀 -> Data Cube: A Relational Aggregation Operator Generalizing Group-By, Cross-Tab, and Sub-Totals（Gray, Chaudhuri, Bosworth 等，Data Mining and Knowledge Discovery 期刊，1997）。
- Cuboid 挑选与裁剪 -> 按物化收益/构建成本贪心迭代选高性价比维度组合 -> Implementing Data Cubes Efficiently（Harinarayan, Rajaraman, Ullman，SIGMOD 1996）。
- 列存与向量化执行 -> 4.x 起以 Parquet 列存 + Spark 向量化执行替代 Hive + Coprocessor -> Dremel: Interactive Analysis of Web-Scale Datasets（Melnik 等，VLDB 2010）。
- 全局字典与 Bitmap 精确去重 -> 跨 Segment 一致的全局字典编码支撑 Bitmap 交集类聚合（如 INTERSECT_COUNT），高基数维度是字典构建的主要瓶颈 -> Implementing Data Cubes Efficiently（SIGMOD 1996）与上述 Data Cube 体系互为印证。

一句话总结：Kylin 的七年演进本质上是把 90 年代的物化立方思想在 Spark、列存与云原生栈上反复重实现，学术贡献有限，但关于预计算与维度爆炸的工程取舍极具代表性。

