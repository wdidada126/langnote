# couchdb

https://couchdb.apache.org/
Seamless multi-master syncing database with an intuitive HTTP/JSON API, designed for reliability
https://github.com/apache/couchdb
erlang语言写的
couchdb的设计团队就是当时ibm db2的研发人员，后来才拉出去单干开源的。
而基于服务水平协议（SLA）的Cloudant作为开源CouchDB的商用解决方案，可用于管理大型或快速增长型的Web或移动应用，特别适合需要处理大规模并发、低延时、混合读写的操作型数据存储，它独到的数据复制和同步技术支持持续的数据可用性以及移动或远程用户的离线应用。

sla
服务水平协议（Service Level Agreement，SLA）是在一定开销（通常这个开销是驱动提供服务质量的主要因素）下，为了保障服务的性能和可靠性，服务提供商与用户间或者服务提供商之间定义的一种双方认可的协定。

## 按照年份的更新历史 年份 版本 功能点

近六年演进主线：3.0 完成"默认安全 + 分区数据库"（2020-02），3.2 引入 Fair Share 复制调度（2021-10），3.4 翻新 JavaScript 引擎并重写全文检索（2024-09），3.5 系列延续稳定性与性能修复（2025-2026），当前稳定主线为 3.5.x。以下时间以 Apache 发布归档和 CouchDB 官方博客为准。

### 2020
- 3.0.0（2020-02）：默认安装安全锁定（认证与校验默认开启）、用户可定义的分区数据库、升级 SpiderMonkey 60、官方支持 ARM/PPC 架构。
- 3.0.1/3.1.0（2020 年内，源归档时间 2020-03 与 2020-07）：3.x 分支的维护与新特性版本。
- 3.1.1（2020-09）：安全修复版本。

### 2021
- 3.1.2（2021-09）：3.1 分支收尾维护。
- 3.2.0（2021-10）：新增 Fair Share 复制调度器（按 _replicator 库指定相对优先级），Elixir/视图引擎栈更新。

### 2022
- 3.2.2（2022-04）：修复高危漏洞 CVE-2022-24706，优化冲突文档压缩。
- 3.3.0（2022-12）：3.3 分支起点（3.3.1 于 2023-01 快速跟进修复）。

### 2023
- 3.2.3/3.3.2（2023-04）：修复 CVE-2023-26268，改进 JavaScript 进程管理，视图/搜索超时可配置。
- 3.3.3（2023-12）：3.3 分支收尾。

### 2024
- 3.4.0（2024-09）：Nouveau（全新 Lucene 底座全文检索，beta）、QuickJS 引擎（较 SpiderMonkey 91 快约 5 倍、内存约 1/6，可运行时切换）、xxHash 数据校验、PBKDF2-SHA256 口令哈希与连续认证失败临时封禁；随后 3.4.1/3.4.2（2024-09/10）下调默认项并修复 Nouveau 建索引问题。

### 2025-2026
- 3.4.3（2025-03）：修复附件大小计算导致的压缩调度问题。
- 3.5.0-3.5.2（2025-05 至 2026-05）：JS 引擎运行时切换、Nouveau 升级 Lucene 9.12、持续的复制与压缩性能修复，当前稳定版。

## 版本 知识点 论文

CouchDB 无自研顶会论文。项目由前 IBM Lotus Notes 研发人员 Damien Katz 于 2005 年启动，多主复制与冲突处理思想渊源自 Lotus Notes（商用文档数据库），弱网收敛与最终一致方向与 Dynamo 同源同向；学术上它主要作为被研究与对比的开放系统出现。其实现可对应如下经典论文。

- MVCC 文档版本与冲突保留 -> 每次写生成新修订 _rev，读写互不阻塞，复制时识别修订树分支 -> Reed（Naming and Synchronization in a Decentralized Computer System，MIT LCS，1978，博士论文）。
- Copy-on-Write B-tree 索引 -> 文件追加写与快照一致读，后台压缩回收旧文件 -> B-tree（Bayer & McCreight，Organization and Maintenance of Large Ordered Indices，Acta Informatica 1972）。
- 多主同步复制协议 -> 基于 revision 树的推送/拉取复制在离线弱网下最终收敛 -> Dynamo（DeCandia 等，SOSP 2007）。
- Erlang/OTP actor 并发与容错 -> 每请求、每分片以独立进程隔离，supervision 树自动恢复 -> Armstrong（Making Reliable Distributed Systems in the Presence of Software Errors，KTH，2003，博士论文）。
- MapReduce 视图 -> 以 map/reduce 对文档增量维护索引 -> MapReduce（Dean & Ghemawat，OSDI 2004）。

总结：CouchDB 是"经典论文驱动实现"的典型数据库：MVCC、B-tree、多主复制、Erlang 容错与 MapReduce 均源自论文而非自研学术产出，自身无顶会论文但工程生命力极强。