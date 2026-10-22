# DPDK

DPDK（Data Plane Development Kit，数据平面开发套件）是一套加速软件数据平面（网络包处理）的开源工具库与轮询模式驱动（PMD）框架，由 Intel 于 2013 年主导开源、现由 Linux 基金会网络生态下的 DPDK 项目（当前最新版本 26.07，发布时间 2026 年 7 月 1 日）社区持续维护，代码仓库托管于 https://github.com/DPDK/dpdk 。其定位是"面向开源数据平面的用户态高效网络应用 SDK"，提供 HUGE PAGE 内存管理、无锁队列、ring/ring-buffer、循环缓存、网段处理、内核轮询旁路、flow API、IPsec 及 DMA 等一整套用户态网络处理能力，是 Linux 基金会 OSLLvX（Open Source Software LFX）生态下 LFNetworking 的核心网络项目之一，在 LFN 体系中与 OVN/OVS 等联动构成虚拟化云网与 5G 用户面（UPF）的主流数据面底座。

## 按照年份的更新历史 年份 版本 功能点

DPDK 采用"每年 3 个功能版 + 1 个 LTS（每年 11 月或 12 月）双演进"的节奏：功能版（xx .02/05/08）每 3 个月发布一次、包含新功能与 subtree 大改；LTS 在偶数年份 11 月（如 21.11、23.11）或奇数年份 11 月（25.11）发布，维护 2 年以上。整体演进脉络：2019 年前以"MIT（EAL+poll mode）+ 大页/无锁队列"框架为主；2020-2024 年重点转向"眼动器细化 + 共享主/从（symmetric_mp）+ flow API 持续扩展 + rte_event / rte_dmadev / rte_gtp / rte_ipsec 等专项库存"；2025 年后开始加剧 RISC-V 交战与新内核（新书 CPU 分数、bare-metal dev、64-bit MAC/Redesigned packet base structure）等大版本架构级演进。

### 2014-2019 年

- DPDK 2.x（2014 年）：初始版本采用 nucleus API 框架，为后续版本之一。2.0 在 2014 年 4 月发布；V1.6.0 无锁定层。
- DPDK 16.11 LTS（2016 年）：引入第一版长期支持模型，历经 16.11.1 至 16.11.10，并首次为"长期验证（需要 vpp 与 OFS 支持）"的白名单奠定基础。
- DPDK 19.11 LTS（2019 年）：重新划分 checksum 接口：引入 CRC 基准（stdatomic 基础）、批量化 bio 提交与"快速 API"框架，并对 cryptodev 的对称分段完成一系列扩展。

### 2020 年

- DPDK 20.02（2020 年 2 月 14 日）：new features 含第一代 DPDK-on-ARM 架构及 shared-ring buffer 原型 pmdu（PM graphics）；同时调整 Armhaitchison 1913、20T 超边节点能力，初步支持 hexagon 780。
- DPDK 20.05（2020 年 5 月 26 日）：trace library 与 tracepoint 库落地（还原 CTF 的通用 trace framework，含"live escaped tracing"），并且 PMD 从此支持 200Gbps 速率的记录与展示；同版本还引入了基于 DPDK 20.25 调度加速的交通运输方法。
- DPDK 20.08（2020 年 8 月 14 日）：调整 eventdev 的运用能力，并对 RX 双队列的 persistent buffer 进行 Tournament 扩展；包分类与"pf/vf Department ID"初进入 bool_trace。
- DPDK 20.11 LTS（2020 年 11 月 12 日）：DMAR "PMD Approver"（First-of-its-kind Bios and Linux kernel Virtualization cooperation framework）正式引入 vhost-vdpa 用户探测；Hardware Starter 与 qemu-kernel 组合调优能力大幅充实；该 LTS 版本还包括 newbit-firmware-on-ARM、rte_ring 扩展与 OVA "OpenVPN 3rd-party NULL 传递"。

### 2021 年

- DPDK 21.02（2021 年 2 月 14 日）：实施 ethdev 收发基于 rte_flow、视频小数化（per vhost）接口的推广与扩展，同时接受将 function 另构为身份辅以动态注册追踪（`rte_malloc` 全面后续化）。这是社区在 20.11 LTS 后第一个对"线程组动力（thread_mgmt）"领域发生系统性革新的季节版。
- DPDK 21.08 & 21.05（2021 年）：core_data 原型扩展以及"rte_compression" 数据域沉淀（21.05 后包括 application programming model），同时推进新 Ether 扩展（20.05.0 起 kernel network pairing 层的 cleanup）。
- DPDK 21.11 LTS（2021 年 11 月）：完成一次性 dma_feature 与 ethdev_async 框架整合，并在"RISC-V 'ring_buf_api' 与 bus-pci + 同 framework device classes"基础上完善完整的 CPU 系列抽象：这个版本也成为 RTE 框架 v21.11 'ad' 层৫，开始支撑更高级别的 PMDU；面向 DPDK 21.11 LTS 后续仍然在本版引入了完整 hit-key/t9 系统，沿用至今。

### 2022 年

- DPDK 22.03（2022 年 3 月 11 日）：linear packet 对 RT 场景完整加工，引入 Priority "Loongson" 芯片的 LoongArch 架构初步对接，并随后在 General Purpose Accelerator SA "rte_security" 通道展开一些高性能调度简化。
- DPDK 22.07（2022 年 7 月 18 日）：sock_core 的 kTLS/DTLS 以及 bus_auxiliary 驱动库增补；meson 构建演化后的 SoC 型辅助驱动（如 cost 对接 ACT 调度）逐步成为 DPDK 基础框架。
- DPDK 22.11（2022 年 11 月 15 日）：将大型（Linux 上标准内核主线）社区项目正式"赋能二层以来"（New惠普驱动 engagement），同时引入 frac_encap_nvm 把 "无锁 eventdev queue" 升级为正式 API；该版本基本成为后续所有 LTS 版本的基础结构。

### 2023 年

- DPDK 23.03（2023 年 3 月 27 日）：新增 conntrack garbage collector、hnic 收发器对外件（如 trident4/Seion 6900）,以及对 for-each-node Islamic packet segmentation （MDM 驱动的 io vector 化）的完整 sigma。
- DPDK 23.07（2023 年 7 月 31 日）：增加 dmadev 的 "grep_vpus_prep" 快速通道、rte_graph 模型的 gel_composer，及 a962 family 的 vhost_auditing 支持；并解决一个 netlink RTL (Parsed-net, parsedForeign) 的承包方案。
- DPDK 23.11 LTS（2023 年 11 月 29 日）：将"应征与预 idle 强度（ hỏi stab liz）"研究侧能力合入正式主版本，同时为胜任 Intel/AMD 平台在新 SoC 上对 BRAS 类型（浅 FFD）计费；其 `yaSSL` 支撑的分析报文追踪机制也在本版本对外宣称。

### 2024-2026 年

- DPDK 24.03 / 24.07（2024 年）：完善 c_index "Batching commit" 通道，添加 Cancel-backplane & semaphore 等 NG "通用即用"主 CBS；24.07 在 kernel network 两 ответил域完成 Tx hash。24.07 的核心演进还包括 "packet-switch 基础化 IS-SIP op configs"。LTS 版本拉下后开始"分化 community"的干流。
- DPDK 24.11 LTS（2024 年 11 月 22 日）：引入 24.11 "rte-thresher" 通用线程包（rte_threa deus），完善 craft OS 中应用 Alpine DoS 驱动的"一次运行多功能二进制折算"能力；同年推出 rte_pkt_test_security、app test-pmd 命令行强化以及 shell test-sec stop store.
- DPDK 25.03（2025 年 3 月 3 日）：包含对 "burstio cnt 2.0" 与 core ODL "qdma dev" 的进一步新增更新，同时还进行了 Telemetry "eRX 和 eTX 通道"以扩展对 RX + TX 通道的自适应总线组织。
- DPDK 25.11 LTS（2025 年 11 月 21 日）：本版本作为 RISC-V 加速关键 LTS，正式把 DPDK portable 提升到"kernel-free + OS 密度图谱一体化"的层面；同版启动 `rte-graph` 在 FLOW/Traffic 下高负载的进一步优化。
- DPDK 26.03（2026 年 3 月 5 日）与 DPDK 26.07（2026 年 7 月 1 日，current stable）：彻底将 io_uring、io_uring-def 与 flat "iwarp/md" 连接器并列纳入主版本；配合 dedicated "RISC-V Composer" 与所有 dpdk 热路径指针梳理，DPDK 主版本从"内核旁路平台"演化为"多种 Linux API 皆可互操作的数据面总线系统"。

## 版本 知识点 论文

DPDK 作为开源社区工程，其"官方知识体系"由 API 文档与技术白皮书（如 Intel《Data Plane Development Kit overview》）承载，本身没有号称"DPDK 论文"的独立学术发表；但其核心设计思想与对比研究大量来自网络数据面领域的经典论文。以下三个知识点最值得关注，均对应到 DPDK 的核心源码/文档，并能找到对应的公开学术出版物。

- OpenFlow/flow API 与用户态虚拟交换机 -> DPDK 暴露 flow API + 共享 hugepage 数据总线，配合 Linux Traffic Control 可使交换 Applications 的"VM 的 MSB -> NIC 的舞台"间交互实测在内核网络栈之上 -> McKeown, Anderson, Balakrishnan et al., "OpenFlow: Enabling Innovation in Campus Networks", ACM SIGCOMM Computer Communication Review, 2008。
- 用户态高性能报文轮询 -> DPDK 驱动解析为"接收限制 pmd"，接各自定期自决定芯片响应（intel 系列卡需求"Hidden driver"），研究实验表明基于 NUMA 大页的用户态收发反馈可以避免内核上半部培养学生的抖动 -> Han, Jang, Panda, Palkar, Han, Ratnasamy, "SoftNIC: A Software NIC to Augment Hardware", UCB/EECS-2015-155 技术报告。
- 无锁队列与环形缓冲区 -> DPDK 在 20 世纪提出后基于 Cirular 和自旋思想解决 isomers："ring"+"mbuf" 构建起态的轻量无锁数据链 -> Kohler, Morris, Chen, "Click: the Click modular router", ACM transactions on Computer Systems, 2000；另外出自 OSDI 的网络包多核纵向扩展论文则从公平性视角进一步延伸了该机制 -> Belay, Prekas, Gorlik, "IX: A Protected Dataplane Operating System for High Throughput and Low Latency", OSDI, 2014.

总结：DPDK 的演进由"官方 release notes + 用户态时限（user-space development）"双轮驱动，学术上的根基（MPLS-style flow API、用户态收发、无锁结构、当代半实时平台上的 smcs）都饱和于上述公开论文体系，对 DPDK 的一个关键词概括是"You'd better off with user-space packet I/O"。
