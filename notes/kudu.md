# Kudu

Kudu存储引擎

system design很容易判断水平的，网上那些只是套路，告诉你该怎么回答问题，但是很多实践细节和取舍，没有自己做过是不清楚也说不到的。还有算法“过”的标准不是你写出来能跑就行，理想情况是一次性bug free再加规范unit test.

你讲的都是技术层面，殊不知系统设计要先看什么业务，和面试官沟通业务，然后做需求分析，产出用例，领域模型，技术选型，边缘case的取舍，会用到什么中间件和工具实现等等，这是开放性的考验你的思维模型的东西。平时没积累，只刷题的话不好过的。

## 按照年份的更新历史 年份 版本 功能点

2020 年以来 Kudu 演进缓慢但稳定，主线是安全能力（静态加密、JWT）、主节点运维简化（Raft 配置变更、软删除）、副本自动均衡与实验性事务扩展。

### 2020–2021（1.13–1.15）
- 1.13.0（2020-09）：实验性 CDC（Change Data Capture）能力与配套 Spark 工具。
- 1.14.0（2021-01）：常规维护版本。
- 1.15.0（2021-06）：实验性多行事务（支持 INSERT/INSERT_IGNORE）、master 的 Raft 配置变更与增删 master 的 CLI 工具、Kudu RPC 支持 TLSv1.3、按表磁盘/行数写限额。

### 2022–2024（1.16–1.17）
- 1.16.0（2022-04）：WebUI 新增 /startup 启动进度页，支持修改已有表的副本数等改进。
- 1.17.0/1.17.1（2023-09/2024-11）：静态数据加密（AES-CTR，支持 Ranger/Hadoop KMS）、按 range 独立的 hash schema、软删除表、服务端自增列与实验性非唯一主键、JWT 认证、range/table 感知的副本放置、Prometheus 指标暴露、tablet leader 自动均衡。

### 2025–2026（1.18 线）
- 1.18.0（2025-07）/1.18.1（2026-01）：进入“ongoing support”主线；1.18.1 修复 1.18.0 引入的 Java 客户端依赖问题，并包含 BINARY 列备份等修复。

## 版本 知识点 论文

论文情况：Kudu 的权威文献是 Cloudera 团队 2015 年发布于项目官网的技术白皮书《Kudu: Storage for Fast Analytics on Fast Data》（Todd Lipcon, David Alves, Dan Burkert, Jean-Daniel Cryans, Adar Dembo 等）；经检索，未发现其在 SIGMOD/VLDB/OSDI 等顶会正式发表的记录，“曾投稿顶会未中”的说法也无可靠公开来源佐证，如以白皮书和社区讲稿为准则不能称之为“顶会论文”。

- Raft 一致性与副本选举 -> 每个 tablet 副本以 Raft 复制，leader 选举与 pre-election 控制故障切换时的不可用窗口 -> In Search of an Understandable Consensus Algorithm（Ongaro & Ousterhout，USENIX ATC 2014）。
- 行列混合 Delta 存储架构 -> MemRowSet（内存行存）+ DiskRowSet（列存 base + DeltaRowSet 增量修改日志，靠合并消除 delta 累积） -> C-Store: A Column-oriented DBMS（Stonebraker 等，VLDB 2005）；The Log-Structured Merge-Tree（O'Neil 等，Acta Informatica，1996）。
- 编码与扫描加速 -> 列块采用 plain/bit-pack/字典/前缀等编码并配合 Bloom 过滤器索引 -> Dremel: Interactive Analysis of Web-Scale Datasets（Melnik 等，VLDB 2010）。
- 分布式事务 -> 以 commit/abort 状态位 + MVCC 时间戳实现单行事务，1.15 起支持实验性多行事务 -> Spanner: Google's Globally-Distributed Database（Corbett 等，OSDI 2012）。
- 系统定位 -> 在 HDFS（高吞吐顺序扫描）与 HBase/Cassandra（低延迟随机读写）之间提供折中的主键存储 -> Bigtable: A Distributed Storage System for Structured Data（Chang 等，OSDI 2006）。

一句话总结：Kudu 不是一个“论文驱动”的项目，而是把 LSM、列存、Raft、MVCC 等多种成熟技术折中融合到一张全序主键表上的工程集成典范，其技术白皮书是理解该设计的唯一一手材料。

