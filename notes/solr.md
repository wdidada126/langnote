# Apache Solr

Apache Solr 是构建在 Apache Lucene 之上的高性能、分布式全文检索与搜索引擎平台，支持全文搜索、分面（faceting）、向量搜索、分析统计与地理空间查询，代码仓库为 https://github.com/apache/solr 。项目 2004 年由 Yonik Seeley 在 CNET Networks 内部开发，2006 年开源并入 Apache Lucene 孵化器，2010 年与 Lucene 合并为单一顶级项目，2021 年拆分为独立的 Apache Solr 顶级项目（再次拥有独立 PMC），长期是 Lucene 生态中最成熟的企业检索发行版。

## 按照年份的更新历史 年份 版本 功能点

演进主线：2010-2011 年的 3.x/4.0 完成 SolrCloud 分片化与 ZooKeeper 协调体系；2020-2021 年的 8.x 后期重在安全、副本类型与备份；2022 年的 9.0 是拆分独立项目后的首个大版本，引入向量检索（DenseVectorField/KNN）并恢复了独立项目的发布节奏；9.x 后续版本强化向量检索、v2 REST API、Prometheus 指标与 AI/外部 Tika 集成；9.10 为当前最新分支。

### 2020

- 8.4（2019-12/2020-01）：引入 Package 管理系统（跨节点热部署插件并在受信任仓库签名）与 Package Store；8.4.1（2020-01）为修复版。
- 8.5.0（2020-03）：跨 collection join 过滤器（XCJF）、JSON Request API 的 json.queries、uniqueBlock 聚合；Jetty 支持 IP 白/黑名单环境变量与可选 Java SecurityManager 沙箱。
- 8.6.0（2020-07）：RankFields（跳过非竞争文档的评分）、跨分片跨节点 join 正式可用、HealthCheck 支持 requireHealthyCores、/api/cluster/zk 只读 API、Admin UI 安全面板。
- 8.7.0（2020-11）：熔断器（Circuit Breaker）基础设施（JVM heap 与 CPU 两种实现）；Package 支持加载 schema 组件；ConfigSet 覆盖与单文件上传。

### 2021

- 8.9.1（2021-06）：安全修复与常规 bugfix 维护版本。
- 8.11（2021-11）：ZK chroot 创建支持、SolrJ ConfigSet 上传、MultiAuthPlugin（同时支持 Basic/Bearer）；8.11 成为长期分支，延续到 2024 年仍有 8.11.3/8.11.4 安全维护。

### 2022

- 9.0（2022-05）：独立于 Lucene 发行后的首个大版本；要求 Java 11+；DenseVectorField 与 KNN 查询解析器（向量检索）；Admin UI 内置 SQL 查询；证书认证插件；请求限速（Rate Limiting）；副本可编程放置（placement plugin，替代 autoscaling）；构建体系切换 Gradle。

### 2023

- 9.2（2023-05）：收集单例插件与集群事件处理接口完善、任务管理接口；SolrJ 与内部实现增强（vector search 依赖 Lucene 9 持续演进）。
- 9.3（2023-07）：slim 发行版；向量检索 byte 编码、高维向量、SIMD 加速；vectorSimilarity 函数；INSTALLSHARDDATA 导入离线索引；v2 REST API 与 v1 对齐。
- 9.4（2023-10）：Lucene 升级到 9.8；node 层缓存、更新请求熔断器（Circuit Breaker）、CPU 负载熔断器；trace id 传播；OAuth2/OIDC PKCE 支持。

### 2024

- 9.5（2024-02）：节点级 Memory/CPU 熔断器；TLS keystore 热更新；新增 OpenAPI 规范（v2 API）；v2 API 功能更成熟。
- 9.6（2024-04）：轻量 HttpJdkSolrClient、异步请求新 API、inactive shard 自动清理、cpuAllowed 上限查询、可禁用分布式 IDF；Lucene 升级到 9.10。
- 9.7（2024-09）：schema 1.7 默认开启 DocValues；多线程并发 segment 搜索（opt-in）；wt=prometheus 原生指标；vectorSimilarity QParser（阈值匹配）；Lucene 9.11.1 提升 Java 21 向量检索性能；CLI kebab 风格参数；备份与恢复支持 100+ 分片。

### 2025

- 9.8（2025-01）：跨 DC 复制（Cross-DC Management）从 sandbox 转正；knn_text_to_vector 查询解析器（外部 LLM 服务的文本向量化）；ParallelHttpShardHandlerFactory 低延迟分片查询；memAllowed 内存熔断；嵌套文档分片切分。
- 9.8.1（2025-03）：修复多线程搜索默认关闭的深度行为、Prometheus 指标格式合规、PULL 副本 leader 选举挂起问题与多值枚举型字段分面回归。
- 9.9（2025-07）：索引阶段外部 LLM 向量化；Fuzzy 查询与 Rank 查询能力扩展；function 查询支持 JS 子集（基于 Lucene Expressions）；Jetty 优雅停机。
- 9.10（2025-11）：Java 24 支持；Solr Cell 外部 Tika Server 集成；基于版本的集群保护；fullOuterJoin 流函数；为 Solr 10 做弃用清理（XLSXResponseWriter、进程内 Tika 等）。

### 2026

- 9.10.1（2026-01）：修复 no-rows 分布式查询性能回归、背景空间排序回归、ParallelHttpShardHandler 死锁问题，修复 CVE-2026-22444 与 CVE-2026-22022 两个安全问题。

## 版本 知识点 论文

Solr 没有自研的顶会论文（社区确认并不存在流传的"Lucene SIGIR 2010 论文"，最接近的系统性文献是 Lucene 开发者撰写的书籍与博客），其知识体系参用以下信息检索与系统经典：

- 倒排索引 -> 全文检索底层结构 -> J. Zobel 与 A. Moffat，"Inverted Files for Text Search Engines"（ACM Computing Surveys，2006）。
- BM25 概率评分 -> Solr 默认相似度类 ClassicSimilarity/BM25Similarity 的理论 -> S. Robertson 与 H. Zaragoza，"The Probabilistic Relevance Framework: BM25 and Beyond"（Foundations and Trends in Information Retrieval，2009）。
- 倒排列表压缩 -> PForDelta 等 posting 压缩编解码器在 Lucene 的应用 -> M. Zukowski 等，"Super-Scalar RAM-CPU Cache Compression"（ICDE 2006）。

- 向量检索 -> DenseVectorField/KNN 的 HNSW 图索引 -> Y. A. Malkov 与 D. A. Yashunin，"Efficient and robust approximate nearest neighbor search using Hierarchical Navigable Small World graphs"（IEEE TPAMI 2018）。
- 集群元数据协调 -> SolrCloud 通过 ZooKeeper 协调分片、副本与状态 -> P. Hunt 等，"ZooKeeper: Wait-free coordination for Internet-scale systems"（USENIX ATC 2010）。
- 事务日志与副本一致 -> TLOG 副本、peerSync 依赖写前日志恢复 -> C. Mohan 等，"ARIES: A Transaction Recovery Method Supporting Fine-Granularity Locking and Partial Rollbacks Using Write-Ahead Logging"（ACM TODS 1992）。

总结：Solr 的论文根基来自信息检索（BM25、倒排索引与向量索引）和分布式系统（ZooKeeper、WAL 恢复）领域，工程细节以官方参考指南与变更日志承载。
