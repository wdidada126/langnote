# hbase
列式数据库
https://hbase.apache.org/downloads.html
2.5.5	2023/06/13
2.4.17	2023/04/06


https://www.zhihu.com/question/39859266/answer/83676259

纠正一个理解错误，hbase不是oltp，作为一个NoSQL，他顶多是olp, 没有transaction。而且仅在rowkey上支持索引。在性能上不如memcached和redis，但是持久化存储方面比内存NoSQL强啊。作为文档型NoSQL在分布式存储上比mongo做sharding和MapReduce分析方便多了啊。当然最重要的原因是这样，设想你要存储用户的地址和喜好，这当然可以做成结构化SQL。但是用户把家搬到上海了，那么以前在北京的地址要update覆盖掉吗，我们要计算分析用户的整个人生周期的活动记录和喜好，来推测他的行为，收入，知识层次，信用，道德水准之类的，当然他的相关历史行为是不能被丢弃的。所以hbase可以很好的适应这样的场景。这只是简单的举个例子，mongo在小规模下也可以适应这种场景，不过随着数据增长，会涉及到sharding和gridfs让人痛苦的要命。当然以上场景也可以用其他工具，比如Cassandra，但是hbase和accumulo是跟hdfs以及mapreduce,Spark等结合的最好的，不但可以方便地存，更可以方便地算，这才是用hbase重要的原因吧。当然hbase不是银弹，不能解决所有问题，所以才会有那么多其他的NoSQL和SQL。---------补充你的补充提问的补充回答1.当然会有数据分析的需求，放了N多数据，如果只是为了存着，成本太高了。hbase依赖于hdfs存储，就我目前的认知范围，还不知道怎么在没有hadoop的情况下安装hbase。2.用户生命周期数据为何要存成日志，难道不需要获取了吗，每次网页申请获取一个用户数据都要跑一遍MR计算吗？另外，hbase是可以update的。只不过机制跟sql完全不同。3.事实上，hbase适合大数据量的查询，但并不适合大范围的查询，他就是put，get kv对，海量数据下跑类似select一样的检索scan一遍全表？

Caused by: java.io.FileNotFoundException: HADOOP_HOME and hadoop.home.dir are unset.


https://blog.csdn.net/qq_35590459/article/details/102540091

https://github.com/xnnre/winutils


http://127.0.0.1:16010/master-status

1 set set JAVA_HOME=D:\Program Files\Java\jdk1.8.0_171(注意是反斜线路径是自己的jdk安装路径)

2 set HBASE_MANAGES_ZK=false;


打开新的cmd命令常窗口,将目录定位到hbase的bin目录下输入:hbase shell进入hbase shell命令模式

hadoop三个进程master zk 
hbase类似数据库
hbase可以基于zk
hbase可以基于本地文件系统或者hdfs
https://apachecn.gitee.io/hbase-doc-zh/#/docs/2



## source code

https://github.com/apache/hbase



git clone -b rel/2.5.7 https://github.com/apache/hbase.git
cd hbase
mvn clean install -DskipTests

## 按照年份的更新历史 年份 版本 功能点

近6年 HBase 的演进主线：2.2/2.3/2.4 三条线以稳定性、HBCK2 与 MTTR 打磨为主；2.5/2.6 转向安全（TLS）、运维（备份恢复、纠删码、Prometheus）增强；2026 年 3.0.0 正式 GA，全面转向 JDK17、同步复制与新可观测体系。

### 2020

- 2.3.0（2020-07）：JDK11 初步支持；Hadoop 升至 2.10.0/3.1.2、ZooKeeper 升至 3.5.7；客户端连接 ZooKeeper 变为可选（MasterRegistry，HBASE-18095）；新增 TinyLFU BlockCache 与持久内存 BucketCache；MTTR 改进（WAL 直接拆分为 HFile）。
- 2.4.0（2020-12）：2.x 线第五个 minor 版本，以稳定性与可靠性提升为主，2.4 线此后作为长期维护分支持续发布补丁。
- 2.2.6（2020-03）：2.2 线后期的维护版本，此后 2.2 线逐步进入 EOL。

### 2022

- 2.5.0（2022-09）：2.5 线首个版本，日志框架迁移到 log4j2（2.5 仅支持 log4j2），聚焦稳定性与可运维性改进；2.4 线并行维护（如 2.4.14 于同期发布）。

### 2023

- 2.5.5（2023-06）：2.5 线补丁版本；同期 2.4.17（2023-04）继续维护 2.4 线。

### 2024

- 2.6.0（2024-05）：2.6 线首个版本，约 560 个 issue；内置全量/增量备份恢复（Backup/Restore）；RPC 原生 TLS 加密与双向认证；支持 HDFS 纠删码（EC）存储表数据目录；配额（Quotas）多项改进；引入 StoreFileTracker 元数据化跟踪 Store 文件列表；Prometheus metrics 端点；SnapshotProcedure/FlushProcedure 过程化改造；移除 XZ 压缩支持。
- 2.4.18（2024-05）：2.4 线最后一个版本，随后 2.4 线 EOL。

### 2025–2026

- 3.0.0（2026-08）：3.x 线首个 GA，含自 2.0.0 以来 5000+ 修复；仅支持 JDK17（放弃 JDK8/11）；新增同步复制（Synchronous Replication）；OpenTelemetry 链路追踪（替换 HTrace）；分布式 MOB compaction；备份恢复功能转正；复制 peer/队列存储可脱离 ZooKeeper（改用文件系统与 HBase 表）；不再支持 Hadoop 2.x；RSGroup balancer 移入核心；日志迁移 log4j2。（3.0.0-beta-1 早在 2024-01 发布，GA 历经多轮 ITBLL 大规模测试后推出。）

## 版本 知识点 论文

论文情况：HBase 是 Google Bigtable 论文的开源实现，最直接对应 Bigtable（OSDI 2006）；其存储引擎的 LSM 理论源自 LSM-Tree 论文——需注意该文实际发表于期刊 Acta Informatica（Springer，1996），并非 VLDB 会议论文，引用时应写期刊出处。

- Region 与 Range 分区 -> 表按 rowkey 连续区间切分为 Region，由 Master 调度分配到 RegionServer，支持自动分裂与负载均衡 -> Bigtable: A Distributed Storage System for Structured Data，Fay Chang 等，OSDI，2006。
- LSM 写入引擎 -> 写 WAL 后进入 MemStore，flush 生成不可变 HFile，后台 Compaction 合并，读取多路归并 -> The Log-Structured Merge-Tree (LSM-Tree)，Patrick O'Neil 等，Acta Informatica，1996。
- WAL 预写日志 -> 先持久化日志再写 MemStore，RegionServer 宕机后通过 WAL split 回放恢复数据 -> Bigtable: A Distributed Storage System for Structured Data，OSDI，2006。
- ZooKeeper 协调 -> 负责 meta 表定位、Master 选举与 RegionServer 活性检测，2.3 起客户端可经 MasterRegistry 绕开 ZK -> ZooKeeper: Wait-free coordination for Internet-scale systems，Patrick Hunt 等，USENIX ATC，2010。
- HDFS 存储底座 -> HFile 与 WAL 存于 HDFS，借助多副本/纠删码获得持久性（3.x 支持表目录 EC） -> The Google File System，Sanjay Ghemawat 等，SOSP，2003。

总结：HBase 的核心机制几乎都能在 Bigtable 论文中找到原型，工程实现则以 LSM-Tree、ZooKeeper、GFS 等经典论文为基础演化而来。
