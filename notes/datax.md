# datax



[datax github repo](https://github.com/alibaba/DataX)



DataX 是阿里巴巴集团内被广泛使用的离线数据同步工具/平台，实现包括 MySQL、Oracle、SqlServer、Postgre、HDFS、Hive、ADS、HBase、TableStore(OTS)、MaxCompute(ODPS)、DRDS 等各种异构数据源之间高效的数据同步功能。

竞品
canal

## 按照年份的更新历史 年份 版本 功能点

DataX 于 2018 年 1 月在 GitHub 开源，是阿里云 DataWorks 数据集成的开源版本；早期长期没有正式版本发布，2022 年起社区改为按"年月"命名版本进行月度迭代，重心是扩充 Reader/Writer 通道插件、升级依赖与修复安全漏洞，datax_v202309 之后未再发布新版本。

### 2022

- datax_v202205（2022-06）：更新 MaxCompute、Hologres、OSS、TDengine 等通道插件；修复安全漏洞；调整通用打包流程。
- datax_v202209（2022-09）：新增 StarRocks Reader/Writer、DataHub Reader/Writer、SLS Reader/Writer；OceanBase 支持分区粒度切分并适配 3.2.3 版本；ElasticSearch Writer 支持 7.x；MySQL 升级为可连接 8.0 的 JDBC 驱动。
- datax_v202210（2022-10）：OceanBase Reader/Writer 支持 4.x；新增 Doris Writer；TDengine 插件更新；新增 DigestTransformer 节点（支持 SHA1/MD5 摘要）。

### 2023

- datax_v202303（2023-03）：新增 adbmysqlwriter、databendwriter、selectdbwriter 插件；修复 sqlserver、hdfs、cassandra、kudu、oss 等插件问题；fastjson 升级到 fastjson2。
- datax_v202306（2023-07）：新增 neo4jwriter、clickhousereader 插件；优化并精简 oceanbase、hdfs、databend、txtfile 等插件代码。
- datax_v202308（2023-08）：OTS、databend 插件更新；修复 OceanBase 驱动问题。
- datax_v202309（2023-09）：新增华为 GaussDB 读写插件；HdfsReader/HdfsWriter 支持 parquet 读写；增加 DataX 调试模块；txtfilewriter 支持导出 insert 语句；优化 obwriter 性能。此为目前最后一个官方发布版本。

## 版本 知识点 论文

论文情况说明：DataX 是工程型离线数据同步框架，无对应自研顶会论文；其设计思想对应数据集成与分布式批处理领域的经典工作。

- Framework+Plugin 双层架构 -> 将同步抽象为 Reader/Writer 插件与统一调度框架，新增数据源即接入生态 -> MapReduce: Simplified Data Processing on Large Clusters（Dean & Ghemawat，OSDI 2004）
- 通道并发与切分 -> 按切分键把表数据分片，由多线程通道并行搬运 -> Resilient Distributed Datasets: A Fault-Tolerant Abstraction for In-Memory Cluster Computing（Zaharia 等，NSDI 2012）
- 异构数据集成 -> 围绕 Schema 与数据源互操作的理论基础 -> Data Integration: The Teenage Years（Doan, Halevy, Ives，VLDB 2012）
- 列式存储读写 -> HDFS 插件支持 Parquet 列存格式 -> Dremel: Interactive Analysis of Web-Scale Datasets（Melnik 等，VLDB 2010）
- 增量同步 -> 商业版 DataWorks 支持实时与全增量同步，底层依赖日志型数据管道 -> Kafka: a Distributed Messaging System for Log Processing（Kreps 等，NetDB 2011）

总结：DataX 以插件生态覆盖主流数据源，工程实践可追溯到 MapReduce 以来的批处理与数据集成经典论文。

