# IoTDB



实际有 iotdb时序数据库就是java写的 清华大学的项目 目前这个在物联网方面应用很多
IoTDB使用了层次化的时序数据模型,可以方便地组织和管理不同类型和来源的时序数据,并且支持多维索引和元数据缓存,提高查询性能。


java数据库

问题只说数据库，没说是 RDBMS/SQL 还是 NoSQL，从一些场景来讲，Lucene、Solr、ElasticSearch、Neo4j 等都是数据库，这些都是 Java 开发的，而且都不局限于通过 Java 调用，Python、PHP 都可以调。我司（小作坊）就直接拿 Lucene、Neo4j 当数据库用。为升级和数据安全起见，还是会在关系数据库里存一份，但应用层都是直接读 Lucene、Neo4j 的。要讲点缺点的话，RDBMS 这个 R 确实好用，在 Lucene 里关联是很麻烦的，内部提供的关联太严格、太鸡肋；采用 IN 的模式，条件规模受限制，且无法关联排序。Neo4j 补足了这个缺点，能玩的花样比关系数据库多多了，只是二者要结合用好的话在应用层面比较麻烦。Lucene、Solr、ElasticSearch 操作繁琐？封装呗，我给 Lucene 做了一个类似 MongoDB 的 JSON 封装，同时，也给我们的关系数据库做了一个相同的 JSON 封装，所以二者用起来基本上一样的，大部分简单场景使用时甚至不必关心底下存哪种库里了。在统计上，数据量不太大的情况，可以封装出媲美 SQL 的 group by/count/sum 等，而且条件约束上基本上不必关心索引优化，毕竟 Lucene 就是为解决索引而生的。至于磁盘空间、零散文件这些小问题在如今都不是问题，磁盘不值钱（相对一个不太大的数据规模）。没精力折腾 Lucene？用 ElasticSearch 嘛，开箱即用。我拿 Lucene 折腾只是因为用的比较早，习惯了，也舍不得丢了。至于为啥“国内”的程序员没做这些，也许有的，名气小吧，小团队光做这个养活自己都难，只能当个副业。我了解到有些准大厂基于 ES、Lucene、Hadoop 等封装类 RDBMS，能用常规 SQL 那种，没开源而已吧；或者开源了，像我们这样的小作坊用不着，大厂又不可能用竞争对手的。

## 按照年份的更新历史

IoTDB 由清华大学开发，2020 年 11 月成为 Apache 顶级项目。0.11/0.12 时代（2020–2021）补齐联网与单机能力，0.13（2022-03）进一步完善后，1.0（2022-12）稳定了新的分布式架构；1.x 时期按季度演进查询与运维能力；2025 年起进入 2.x 双模型时代（树模型 + 表模型，支持标准 SQL）与 AI 能力（内置时序大模型 Timer-XL、Sundial 等）。

### 2021–2022
- 0.12.0（2021-04）：单机/集群能力持续完善的早期长期支持线。
- 0.13.0（2022-03）：1.0 之前的主要功能基线（后续 0.13.1–0.13.4 维护至 2023 年）。
- 1.0.0（2022-12）：稳定版本的新分布式架构，ConfigNode/DataNode 双角色、DataRegion/SchemaRegion 分区与多副本同步。

### 2023
- 1.0.1（2023-02）、1.1.x（2023-04 起）：新聚合方式 GROUP BY VARIATION 与 GROUP BY CONDITION、DIFF/COUNT_IF 等函数、流水线化查询执行引擎加速查询。
- 1.2.0（2023-09）：引入流处理框架与动态模板，新增 substring/replace/round 等内置函数；随后 1.2.1、1.2.2 快速跟进修复。

### 2024
- 1.3.0（2024-01）：SSL 加密通信、数据同步监控统计。
- 1.3.1（2024-04）：一键式集群控制脚本、实例信息收集脚本、更多内置函数。
- 1.3.2 / 1.3.3（2024-07 / 2024-11）：以性能、稳定性与监控改进为主。

### 2025
- 1.3.4（2025-04）：1.x 长期维护线的延续版本。
- 2.0.1-beta（2025-02）：首次发布树、表双模型架构，表模型支持标准 SQL 读写与流处理。
- 2.0.2–2.0.5（2025-04 至 2025-08）：表模型陆续补齐权限管理、UDF/UDTF、系统表、嵌套查询、窗口函数、ASOF JOIN、树到表视图与 Spark 生态集成。

### 2026
- 2.0.6（2026-01）：双模（树、表）架构的正式版；MATCH RECOGNIZE 支持聚合函数。
- 2.0.8 / 2.0.10 / 2.0.11（2026-04 至 2026-09）：CTE、集合运算、DEBUG SQL、C 语言 SDK、负载均衡与节点巡检增强；新增 Edge 边缘版；AI 模块增强（内置模型 CPU 并发推理）；1.3.x 线同步维护至 1.3.7（2026-03）。

## 版本 知识点 论文

IoTDB 团队（清华大学）有持续的自研论文系列：系统论文 SIGMOD 2023《Apache IoTDB: A Time Series Database for IoT Applications》（2025 年扩展为 TODS 第 50 卷第 2 期长文），面向 IoT 的文件格式论文 PVLDB 2024《Apache TsFile: An IoT-native Time Series File Format》，早期还有 VLDB 2020 演示论文。核心技术点：

- 时序文件格式 -> 列式组织、按设备聚簇并按序列连续存放、为每条序列独立选编码/压缩 -> "Apache TsFile: An IoT-native Time Series File Format"（Zhao、Qiao、Huang、Wang 等，PVLDB Vol.17，2024）
- 编码选择 -> 对比多种时间/值编码在不同序列形态下的时空收益 -> "Time Series Data Encoding for Efficient Storage: A Comparative Analysis in Apache IoTDB"（Xiao 等，VLDB 2022）
- 乱序数据 -> 基于分层 LSM 思路计算有序/乱序写入的取舍 -> "Separation or Not: On Handling Out-of-Order Time-Series Data in Leveled LSM-Tree"（Kang 等，ICDE 2022）
- 聚合索引 -> 面向聚合查询的时序索引 -> "Dual-PISA: An Index for Aggregation Operations on Time Series Data"（Qiao 等，Information Systems 期刊 2020）
- 系统定型 -> TsFile + 引擎的端边云一体化设计 -> "Apache IoTDB: A Time Series Database for IoT Applications"（Wang 等，SIGMOD 2023）

总结：IoTDB 是少数“产学研一体”的国产 Apache 项目，SIGMOD 2023 / TODS 2025 系统论文与 PVLDB 2024 TsFile 论文使其在时序数据库学界有完整的技术叙事。


