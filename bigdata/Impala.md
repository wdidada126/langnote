# Impala

Apache Impala 是一个开源的、原生的大规模并行处理（MPP）SQL 查询引擎，专为存储在 Hadoop 生态系统（HDFS、HBase、Kudu、S3 等）中的大数据提供低延迟、高并发的交互式分析查询能力。它和之前聊的 Flink 定位完全不同：Flink 做流计算，Impala 做的是交互式 SQL 查询，可以理解为跑在 Hadoop 数据上的“MPP 数据库引擎”。

### 核心定位：快，但不取代批处理

Impala 的核心价值是交互式 BI 查询和即席分析。它用 C++ 编写，并利用 LLVM 在查询时动态生成代码，以此获得比传统基于 MapReduce 的引擎（如旧版 Hive）快得多的响应速度。

但它并不取代 Hive 或 MapReduce 做长时批处理 ETL 任务。官方文档明确说明，Impala 是查询工具的补充，长跑批处理仍应交给 Hive/MapReduce。

### 架构：三个核心守护进程

Impala 的集群由三个角色构成，部署模式比较轻量：

1. Impala Daemon (`impalad`)
这是核心工作进程，运行在每个数据节点上。它可以接受来自 `impala-shell`、Hue、JDBC/ODBC 的查询，并充当协调者（Coordinator），把查询并行分发到集群其他节点执行，最后汇总结果返回给客户端。

2. Impala StateStore (`statestored`)
负责监控所有 `impalad` 的健康状态，并把结果持续广播给集群。如果某个节点宕机，其他节点能及时知晓并避开它。这个进程只需要在集群中的一台主机上运行。它挂了不影响集群正常运行，只是容错能力会下降。

3. Impala Catalog Service (`catalogd`)
负责把通过 Impala 执行的 SQL 元数据变更（建表、加载数据等）同步到所有节点。有了它，通过 Impala 做的元数据变更就不需要手动执行 `REFRESH` 或 `INVALIDATE METADATA`。但如果元数据变更是通过 Hive 做的，仍然需要手动刷新。

### 与 Hive 的关系：共享元数据，体验统一

Impala 和 Hive 是互补共存的关系，不是替代关系：

*   共享 Hive Metastore：Impala 直接使用 Hive 的元数据存储，因此能直接查询 Hive 表，数据文件不需要复制或转换。
*   共享 SQL 语法与接口：Impala 支持 HiveQL 的常见 SQL-92 特性（SELECT、JOIN、聚合函数等），并提供 JDBC/ODBC 驱动，方便 BI 工具接入。
*   分工明确：可以用 Hive 做重度的 ETL 转换，然后用 Impala 对结果做快速的交互式查询。

### 适用场景与限制

适合的场景：
*   对 Hadoop 上的大规模数据做交互式即席查询和 BI 报表。
*   日志分析、用户行为分析等需要较快返回结果的离线/准实时分析。

需要注意的限制：
*   仅支持 Linux，官方支持 x86_64，arm64 为实验性支持。
*   内存要求较高：JOIN 操作时部分数据会加载到内存，官方建议内存 128 GB 以上，理想 256 GB 以上。
*   DML 能力较弱：核心是查询（SELECT），对 UPDATE/DELETE 支持有限或没有，数据写入主要靠 `INSERT INTO` 和 `INSERT OVERWRITE` 做批量写入或覆盖。
*   需要 Hive Metastore：这是 Impala 运行的前提，必须部署 MySQL 或 PostgreSQL 作为元数据库。

总结来说，Impala 是你 Hadoop 数据湖上做快速 SQL 查询的一把好手，尤其适合那些已经用 Hive 管理数据、但苦于查询延迟太高的 BI 分析场景。
