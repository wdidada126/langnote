# lucene

https://lucene.apache.org/

D:\git\github\elasticsearch\buildSrc\version.properties

elasticsearch     = 7.9.3
lucene            = 8.6.2

## maven pom

## gradle pom
  api "org.apache.lucene:lucene-core:${versions.lucene}"
  api "org.apache.lucene:lucene-analyzers-common:${versions.lucene}"
  api "org.apache.lucene:lucene-backward-codecs:${versions.lucene}"
  api "org.apache.lucene:lucene-grouping:${versions.lucene}"
  api "org.apache.lucene:lucene-highlighter:${versions.lucene}"
  api "org.apache.lucene:lucene-join:${versions.lucene}"
  api "org.apache.lucene:lucene-memory:${versions.lucene}"
  api "org.apache.lucene:lucene-misc:${versions.lucene}"
  api "org.apache.lucene:lucene-queries:${versions.lucene}"
  api "org.apache.lucene:lucene-queryparser:${versions.lucene}"
  api "org.apache.lucene:lucene-sandbox:${versions.lucene}"
  api "org.apache.lucene:lucene-spatial-extras:${versions.lucene}"
  api "org.apache.lucene:lucene-spatial3d:${versions.lucene}"
  api "org.apache.lucene:lucene-suggest:${versions.lucene}"

## 按照年份的更新历史

近六年 Lucene 的主线：8.x 打磨 codec 与 BKD/points；9.x 于 2021 年底引入 HNSW 向量检索并进入高频性能演进；10.x 全面 SIMD/位集化并向混合检索（BM25+向量）扩展，标量量化和预过滤 KNN 是持续主线。ES/Lucene 版本对应（如 ES 7.9.3↔Lucene 8.6.2、ES 9.x↔Lucene 10.x）成为 Spring 项目选型常用参照。

### 2021

- 8.11.1（2021-12）：维护补丁，Luke 内置 log4j 升级至 2.16（缓解 CVE-2021-44228）。
- 9.0.0（2021-12）：要求 JDK 11；新增 HNSW 近邻向量检索；postings 由 FOR-delta 改为 PFOR-delta；文件格式统一小端；消除拆分包。

### 2022

- 9.4（2022-09）：KNN 向量格式与并发索引/搜索逐版加固（9.4.1/9.4.2 为补丁）。

### 2023

- 9.5（2023-01）：新增 byte 向量 KNN 字段与 Int/Long/Float/Double 数值字段；优化 HNSW 图邻接存储。
- 9.8（2023-09）：引入递归图二分（BP）doc id 重排使 postings 更紧凑；top-k 布尔查询提速 11-30%。
- 9.9（2023-12）：HNSW 支持 int8 标量量化（约省 4 倍内存）；HNSW 图合并多线程化；Postings 回归 FOR 编码。

### 2024

- 9.10（2024-02）：新增向量相似度查询与索引排序+block join（setParentField）；尾 postings 改 group-varint。
- 9.11（2024-06）：MemorySegment 零拷贝向量评分（延迟近半）；posix_madvise 支持。
- 9.12（2024-09）：修复 CVE-2024-45772（Replicator 反序列化）；JDK 23 Panama 向量化。
- 10.0.0（2024-10）：要求 JDK 21；新增 IndexInput#prefetch（MADV_WILLNEED）；doc values 稀疏跳索引；搜索并发与 segment 几何解耦；vector kmeans 聚类。
- 10.1（2024-12）：top-k（顶层析取/过滤析取/合取）广泛提速；TieredMergePolicy 支持激进合并配置。

### 2025

- 10.2（2025-04）：dense postings 改为位集编码并用位与合并合取子句；预过滤向量检索实现 ACORN-1；新增 SeededKnnVectorQuery 与 TopDocs#rrf（RRF 融合）。
- 10.3（2025-09）：词法检索 SIMD 向量化（top-100 提速约 40%）；支持 late interaction 多向量重排与 MultiIndexMergeScheduler。

### 2026

- 10.4（2026-02）：新标量量化向量格式（1/2/4/7/8 bit 可选）；postings block 增大带来 10-35% 提速；HNSW 支持延迟构建。
- 10.5（2026-06）：实验性列式批量索引 API、混合检索贝叶斯分数融合；10.5.1/10.5.2（8 月、10 月）修复 HNSW 召回回退与区间查询错误。

## 版本 知识点 论文

说明：经核实，"Lucene 有一篇 2010 年 SIGIR 论文"的说法不准确；Lucene 官方署名文献是 Apache Lucene 4（Białecki, Muir, Ingersoll，OSIR@SIGIR 2012 开源信息检索工坊），另有 LucenePapers wiki 页系统收录组件对应论文。

- 压缩 postings -> FOR-delta/PFOR-delta/位集混合编码决定扫描吞吐。 -> Inverted Files for Text Search Engines（Zobel & Moffat，ACM Computing Surveys 2006）。
- BM25 与 VSM -> 默认评分 BM25，历史默认为 TF-IDF/VSM，模型可插换。 -> Okapi at TREC（Robertson 等，TREC-3 1994）；A Vector Space Model for Automatic Indexing（Salton 等，CACM 1975）。
- FST（term 字典/自动补全） -> 共享前后缀的最小有穷状态转移图，支持 off-heap 加载。 -> Incremental Construction of Minimal Acyclic Finite-State Automata（Daciuk 等，CIKM 2000）。
- BKD/points -> 分块 KD 树支撑多维数值/geo 的 Rossi range 过滤与排序。
- HNSW 向量检索 -> 层级可导航小世界图近似近邻搜索，自 9.0 起为默认向量 codec 基础。 -> Efficient and Robust Approximate Nearest Neighbor Search Using HNSW Graphs（Malkov & Yashunin，IEEE TPAMI 2018）。

总结：Lucene 是 IR 经典论文最密集地落地为工程实现的开源项目之一。