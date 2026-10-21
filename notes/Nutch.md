# Nutch

## 按照年份的更新历史

近五年 Nutch 1.x 走低频维护路线：无大功能演进，重心是依赖升级（Tika 2.x、Hadoop 3.3、crawler-commons）、构建从 JDK 8 升到 JDK 11，以及把 WebApp 拆分到独立仓库；1.20（2024-04）与 1.21（2025-07）延续小版本节奏，原"开源全栈网络检索"的定位已由 Solr/Elasticsearch 生态承接，社区规模明显收缩。

### 2020

- 1.17（2020-07）：维护版本（依赖升级与 bug 修复）。

### 2021

- 1.18（2021-01）：urlfilter-domainblacklist 插件更名 urlfilter-domaindenylist；protocol-http/lib-http 支持 TLSv1.3；升级 Tika 1.25、crawler-commons 1.1、commons-jexl 3，SAX 解析器池化。

### 2022

- 1.19（2022-08）：构建从 JDK 8 迁移到 JDK 11；Nutch WebApp 移入独立仓库 nutch-webapp；移除 parse-swf 插件；升级 Tika 2.x、Any23 2.7、Hadoop 3.3.3；升级 Log4j 2.17 并移除 log4j 1.x 传递依赖；Fetcher 增加线程慢启动与异常主机降速抓取，支持自定义 HostDb 聚合器与 WARC 导出元数据。

### 2024

- 1.20（2024-04）：维护版本（依赖升级与修复）。

### 2025

- 1.21（2025-07）：维护版本。

## 版本 知识点 论文

说明：Nutch 没有单一对应的开源系统论文，应引用其爬虫与索引内核的经典 IR/系统文献。

- 爬取流水线（generate/fetch/parse/updatedb） -> 用 MapReduce 作业串联增量抓取，协议层依托 robots.txt、sitemap 检测与 TLSv1.3。 -> MapReduce（Dean & Ghemawat，OSDI 2004）。
- OPIC 链接评分 -> 按站点/页级在线流式累积链接重要度，用于抓取排序（Nutch 内置 OpicScoringFilter）。 -> Computing PageRank in a Distributed Internet Search System（Abiteboul 等，VLDB 2003）。
- 插件化索引 -> 解析（Tika）、评分过滤与 Solr/Elasticsearch indexer 全部插件化。 -> Inverted Files for Text Search Engines（Zobel & Moffat，ACM Computing Surveys 2006，倒排索引经典综述）。

总结：Nutch 是"开源全栈网络检索"的教科书式实现，其论文对应是爬虫系统与倒排索引两条经典脉络。


