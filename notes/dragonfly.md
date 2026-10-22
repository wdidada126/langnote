# Dragonfly2（Dragonfly）

Dragonfly（Dragonfly2 为其第二代实现）是一个云原生的镜像与文件 P2P 分发系统，依托 P2P 技术提供高效、稳定、安全的数据分发与加速，可选配内容可寻址文件系统 Nydus 以加速 OCI 容器启动。GitHub 地址：https://github.com/dragonflyoss/dragonfly（历史仓库 Dragonfly2）。项目由阿里巴巴于 2015 年 6 月创建、2017 年 11 月正式开源，2018 年 10 月加入 CNCF Sandbox，2020 年 4 月 9 日进入 Incubating，2025 年 10 月 28 日 CNCF TOC 通过毕业投票（2026 年 1 月 14 日 CNCF 正式官宣毕业），是少数国产出身并已达 CNCF Graduated 级别的项目。

## 按照年份的更新历史 年份 版本 功能点

Dragonfly 的演进主线是：1.x 时代以 dfget/dfdaemon/supernode 三件套实现 P2P 镜像分发及其静态 CDN 回源；2.x（Dragonfly2）用 Go 重写为 manager/scheduler/seed-peer/peer 的分离架构，以 gRPC 重构协议并引入控制台、预热等运营能力；近年转向 Rust 客户端（内存安全与性能）、P2P 协议演进（Vortex、分布式限流）、大规模 AI 模型/大文件分发与可观测性建设，支撑阿里双十一等超大流量场景。

### 2017-2019 年（Dragonfly 1.x）

- 2017.11：阿里巴巴开源 Dragonfly 1.0，包含 dfget（peer 侧下载代理）、dfdaemon（镜像拉取拦截代理）与 supernode（中心调度与回源节点）三大组件。
- 2018.10：加入 CNCF Sandbox 项目。
- 2019.11：Dragonfly 1.0 达到 production-ready，广泛服务企业容器镜像分发（支持 Prometheus、containerd、Harbor、Helm 等生态集成，host 级限速与被动 CDN 回源为特性卖点）。

### 2020-2021 年（Dragonfly2 / v2.0）

- 2020.01：子项目 Nydus（内容可寻址容器镜像文件系统，按需加载）开源。
- 2020.04：进入 CNCF Incubating。
- v2.0.0（2021.09）：Dragonfly 2.0 正式发布，仓库由 Dragonfly 迁移为 Dragonfly2；全面重构为 manager/scheduler/seed peer/peer 分离架构，统一回源适配层支持 HDFS、各云存储、Maven/Yum 等多种存储类型；支持主动拉取、主动推送、实时同步、远程复制、自动预热等多种分发模式；基于 gRPC 重新设计 P2P 协议框架；提供传输加密、基于账号的认证与限流、多租户隔离；客户端支持第三方软件以 C/S 模式原生集成 P2P 能力；DFstore 对象存储接口；与 Harbor、Nydus 生态深度集成。

### 2022 年

- v2.0.x 系列（2022 全年）：2.0 后的例行修正与大型场景打磨，管理、调度、客户端三端日趋稳定，客户端配置与观察项持续丰富。

### 2023 年

- v2.1.0（2023.08）：全新 Console v1.0.0 上线（管理运营界面）；新增网络拓扑探测（peer 间时延用于更优调度）；manager 支持以 feature 模式控制 scheduler 能力；新增 Personal Access Token、manager rest TLS；cluster 收敛为 scheduler cluster + seed peer cluster 的 1:1 模型（M:N 模型废弃）；dfstore 支持 JuiceFS 后端；Trail of Bits 完成第三方安全审计。

### 2024 年

- v2.1.x 系列（2024 上-中）：引入 persistent cache task、host manager 等能力，任务类型标准化（TaskType_STANDARD/PERSISTENT/PERSISTENT_CACHE）；镜像与 release 使用 cosign/SLSA3 签名；peer 禁止分享时的调度过滤、预热范围管理与过期任务清理等优化。
- v2.2.0（2024.12）：客户端以 Rust 重写（dragonflyoss/client，内存安全与性能提升）；支持预取（prefetch）带宽限速与 leeching（不分享模式）；针对 Nydus 大量小 IO 的客户端优化（HTTP 层缓存、RocksDB 内存缓存、CRC32-Castagnoli 硬件加速等）；定义 P2P 传输协议 V2；Harbor v2.13 预热增强（多架构镜像、预热范围粒度、指定调度器集群）；新增任务管理器/Peer 管理器与 cluster scopes（hostname/CIDR 匹配）；服务间 gRPC mTLS；Prometheus/Grafana 看板体系；参与 OCI Model Specification 定义，支持 AI 模型工件分发。

### 2025 年

- v2.3.0（2025.07）：新增持久缓存任务（dfcache import/export，面向大文件与 ML checkpoint 高速读写）；资源搜索（文件/镜像/持久缓存任务统一检索）；发布 Vortex 协议（Rust 实现的 TLV 高性能 P2P 文件传输协议）；大文件分发调度算法与负载均衡重写；PAT 支持作用域、预热分布式限速与 piece length 配置；用户操作审计日志、GC 监控与强制触发；下载支持硬链接避免拷贝；piece hash 硬件加速与磁盘 GC 阈值管理；OpenTelemetry 全链路 tracing。
- 当年还陆续发布 v2.3.x/v2.4 等修复与增强版本。

### 2026 年

- 2026.01：CNCF 正式官宣毕业（Graduated），官方数据为超过 130 家公司的 271 名个人贡献者与约 26,000 次 commit。
- v2.5 系列（2026 持续演进，10 月仍在发布 rc 补丁，如 v2.5.3-rc.1）：面向 AI 分发场景持续完善 manager 配置（如自定义 root 密码）与稳定性。

## 版本 知识点 论文

截至目前，Dragonfly 社区没有以项目名义自研发表的顶级会议论文，其技术沉淀主要体现在开源代码、协议设计文档与社区博客中。下面列出其核心机制可对应的领域经典文献。

- P2P 分发/usr 回源分流 -> 机制：将镜像仓库/对象存储的下行压力转移到节点间剩余带宽的 P2P 网络，seed peer 仅作最终回源节点 -> 对应论文："Incentives Build Robustness in BitTorrent"，Bram Cohen，Workshop on Economics of Peer-to-Peer Systems，2003。
- 调度器亲缘选择与 parent 选优 -> 机制：基于 P2P 任务 DAG（有向无环图）结构，从候选 parent 集合中按带宽/优先级并结合网络拓扑探测选优 -> 对应论文："DONet (CoolStreaming): A Data-driven Overlay Network for Peer-to-Peer Live Media Streaming"，Xinyan Zhang 等，INFOCOM，2005。
- 主动 CDN 与被动 CDN 回源 -> 机制：seed peer 或按需（被动）或预热（主动）作为内容源回源，结合 LRU/缓存管理降低源站压力并加速冷启动 -> 对应论文："The Akamai Network: A Platform for High-Performance Internet Applications"，Bruce Maggs 与 Ramesh Sitaraman，ACM SIGOPS Operating Systems Review，2012。
- 去热点与负载均衡 -> 机制：以 cluster scope 匹配、动态权重与资源利用率调度将流量在 seed peer/peer 间均匀分布，避免热点集中 -> 对应论文："Consistent Hashing and Random Trees: Distributed Caching Protocols for Relieving Hot Spots on the WWW"，David Karger 等，STOC，1997。

总体来看，Dragonfly 以 BitTorrent 式 P2P 分发为骨架、以 CDN 回源与内容寻址为补充，其调度、选优与去热点机制能与 P2P 数据驱动网络、CDN 架构与分布式缓存负载均衡领域的经典论文一一呼应。
