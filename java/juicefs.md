# juicefs

https://juicefs.com/zh-cn/

## 按照年份的更新历史 年份 版本 功能点

JuiceFS 由 Juicedata 于 2017 年以 SaaS 形态开始服务，2021 年 1 月 11 日正式在 GitHub 开源。近年演进主线是：元数据引擎从最初唯一的 Redis 插件化扩展到 SQL、TiKV、etcd、FoundationDB 等 10 余种，数据层支持 40 余种对象存储；协议面从 POSIX 扩展为 HDFS、S3 网关、WebDAV 与 Kubernetes CSI；版本上以 1.0/1.1/1.2/1.3 四个 LTS 版本为主干，1.2 之后持续加强权限管理（ACL、Ranger）与大规模运维能力。以下内容来自 GitHub juicedata/juicefs Releases 与 JuiceFS 官方博客 Release Notes。

### 2020 年至 2021 年

- 开源（2021-01）：基于 4 年线上打磨的 SaaS 版本开源社区版；架构为"元数据（数据库）+ 数据（对象存储）+ 客户端（FUSE/Java SDK/S3 网关）"三部分；首个元数据引擎为 Redis（全内存、支持乐观事务）。开源前版本号序列为 0.x，2021 年至少每月一个 beta 节奏迭代，新增 Hadoop Java SDK、S3 Gateway、CSI 驱动与 Windows 客户端。

### 2022 年

- v1.0.0-beta3（2022-05）：新增 etcd 元数据引擎；支持 Redis Cluster（以固定前缀落单分片保证事务）与 Amazon MemoryDB for Redis（同步复制保障可靠性）。
- v1.0（2022-01 发布许可证变更公告，将 AGPLv3 改为 Apache 2.0）。
- v1.0.0（2022-08，第一个 LTS，维护 24 个月）：走向生产就绪；对象存储端支持 Redis 的 sentinel/cluster 模式；提供回收站（Trash）、延迟删除、数据静态加密；元数据备份/导入导出工具支持引擎迁移与自动备份。

### 2023 年

- v1.1（2023-09，第二个 LTS）：目录配额（quota）、目录克隆（clone，纯元数据拷贝）、restore 批量恢复回收站文件、debug 一键诊断报告；新增 FoundationDB 与 GlusterFS 支持；root-squash 降权挂载、本地缓存完整性校验、TiKV 独立 GC 线程等稳定性改进。

### 2024 年

- v1.2（2024-06，第三个 LTS）：支持 POSIX ACL（setfacl/getfacl）；挂载进程优雅重启实现在线参数调整与平滑升级；S3 网关获得 IAM 与事件通知；新增 compact 命令按路径压缩分片；NFS、Dragonfly、Bunny 可作为对象存储；本地缓存盘故障自动检测隔离；dump 元数据导出优化（按规模动态选择逐文件策略与并发预取）。

### 2025 年至 2026 年

- v1.3（2025-07，第四个 LTS，维护至 2026 年）：新增 Python SDK（数据加载较 FUSE 约 3 倍提速）；SQL 元数据引擎全面优化（事务简化提速 20% 以上、并发控制提升约 10 倍）；TiKV point-get 模式化简事务，stat 与读操作平均提速约 50%；亿文件（100 million）备份经 Protocol Buffers 二进制格式提速至分钟级；集成 Apache Ranger 细粒度权限；Windows 客户端兼容性大幅增强；readdir 流式、O_TMPFILE、FUSE 异步直读等密集改进。
- v1.3.x 在 2026 年作为 LTS 持续维护，社区版与 SaaS 并行演进。

## 版本 知识点 论文

JuiceFS 团队目前没有发表同行评审的顶会论文，相关技术以官方博客、GitHub Release Notes、工程分享（如 2025 年 SNIA 开发者大会与 KubeCon NA 关于在对象存储上构建可靠 POSIX 存储取代 S3FS 的报告）为主。核心知识点与经典文献对应如下：

- 元数据与数据分离架构 -> 元数据存数据库、数据放对象存储，客户端合二为一 -> 对应领域经典论文：The Google File System，Ghemawat、Gobioff、Leung，SOSP，2003；其"彻底分离元数据与数据"思想与 Colossus/WarmStorage 及 JuiceFS 一脉相承。
- 元数据强一致与可插拔引擎 -> 元数据操作依赖数据库事务（Redis、SQL、TiKV 等）保证跨客户端强一致 -> 对应领域经典论文：In Search of an Understandable Consensus Algorithm (Raft)，Ongaro、Ousterhout，USENIX ATC，2014（TiKV 以 Raft 维护多副本一致性）。
- 事务型元数据引擎的参考实现 -> 1.1 支持 FoundationDB 作为元数据引擎 -> 对应领域经典论文：FoundationDB: A Distributed Unbundled Transactional Key Value Store，Zhou 等，SIGMOD，2021。
- POSIX 兼容与 HDFS 生态 -> 基于 FUSE 的客户端与 Java SDK 复刻本地文件系统与 Hadoop 协议 -> 对应领域经典论文：The Hadoop Distributed File System，Shvachko 等，USENIX ATC，2010。
- 对象存储数据层与分块布局 -> 文件按 Chunk（64 MiB 默认）/Slice/Block（4 MiB 默认）拆分写入对象存储，减少大文件单请求与碎片化 -> 对应领域经典论文：写路径与追加分段的思路可参考 Finding a Similar Photo ("Needle") in a Haystack，Beaver 等，OSDI，2010；文件系统写放大与顺序化可参考 The Design and Implementation of a Log-Structured File System，Rosenblum、Ousterhout，ACM Transactions on Computer Systems，1992。
- 客户端本地缓存加速分布式读写 -> 本地磁盘缓存热点块、分布式缓存组共享预热 -> 对应领域经典论文：Alluxio（前身 Tachyon）体现内存态分布式缓存加速数据密集型计算的思想，Li 等，USENIX ATC，2014（Tachyon 报告）。

总结：JuiceFS 的核心竞争力在于把"元数据强一致"交给成熟数据库、把"数据持久化"交给对象存储，从而以插件化方式组合出适配百万到百亿级文件的云原生文件系统；学习时应以其官方 Release Notes 与工程分享为主，辅以 GFS、Raft、FoundationDB、Haystack 等经典论文理解背后的存储设计原理。
