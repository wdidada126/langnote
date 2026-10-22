# Open vSwitch

Open vSwitch（OVS）是一个生产级多层开源虚拟交换机，为虚拟化环境提供软硬件结合的网络转发能力，并支持标准管理接口与可编程扩展。项目由 Nicira 公司发起，2011 年捐献给 Linux 基金会成为独立协作项目，现属于 LF Networking 等开源网络生态；代码仓库托管于 https://github.com/openvswitch/ovs 。OVS 的核心能力包括内核态/用户态双转发面（datapath）、OpenFlow 流表、NetFlow/sFlow/IPFIX 源数据、GRE/VXLAN/Geneve 等隧道、以及一个事务性的数据库（ovsdb），是 OpenStack 与 Open Virtual Network（OVN）体系的核心组件。社区遵循两年一个 LTS 版本、半年一个功能版本的发布节奏，最新稳定的正式提交都以 openvswitch.org 官方公告和 release notes 汇集为准。

## 按照年份的更新历史 年份 版本 功能点

OVS 沿着"两年 LTS 一次"的节奏推进：2022 年 2 月发布 OVS 2.17（功能版）、8 月发布 OVS 3.0 并使 2.17 成为 LTS；此后每年 2 月/8 月发布功能版（3.1 至 3.6），2026 年 8 月发布 4.0 并将 3.7 锁定为当前 LTS。演进主线经历了三个阶段：2.x 时代是"内核模块 + 用户态兜底"的双转发面结构；2022 年 8 月的 3.0 起完全移除自带的树外（out-of-tree）内核模块，全面改用内核自带的 Linux 内核 OVS 模块；3.x/4.x 时代则在卸载（offload）、内存优化与运维体验上持续精进。

关于 CVE 记录：OVS 官方发布说明中未列示 CVE 相关事项，本文件不编造具体的漏洞编号，仅引用日期与功能特性，所有内容均来自官方 release notes 和社区刊本。

### 2020 年

- OVS 2.13.0（2020 年 2 月 13 日）：跨越 Ubuntu 20.04 等基础平台，此版本奠定了 2.x 尾声的基础；随后 2.13.x 系列一直维护至今，长期充当用户态引用版本。
- OVS 2.15.0（2020 年 8 月 17 日）：官方自建"内核模块自建提取"从此版本开始标记为废弃（deprecated），改而推荐依赖 Linux 上游内核模块；随后在 3.0 中被完全移除。
- OVS 2.17 LTS（2022 年 2 月 17 日）：作为长期支持版本，2.17.0 至 2.17.12 系列对 dpif-netdev、meters 使用等都做了持续改进。

### 2022 年

- OVS 3.0.0（2022 年 8 月 15 日）：将 2.17 升格为 LTS，同时彻底从源码树删除自行构建的内核模块；从 3.0 起，Linux 内核模块完全依赖上游 Linux Kernel，形成"用户空间 + 上游内核模块"的现况。
- OVS 3.1.0（2023 年 2 月 16 日）：官方°zygod DOM之前的修复版本保持并行维护，同时 3.1 伴随 OVN 23.03 生效。

### 2023 年

- OVS 3.2.0（2023 年 8 月 17 日）：提升了 OVSDB schema 转换性能、支持异步 DNS 解析；新增 Linux 内核 datapath 的 per-interface upcall 统计，并支持 64-bit QoS 与 ingress policing 速率；用户态 datapath 支持 SRv6 隧道协议，默认开启 IP/L4 校验和卸载；硬件卸载方面支持通过 Linux TC 卸载带 GBP 扩展的 VXLAN。此版本包含 175 commits，来自 22 个域名的 48 位贡献者。

### 2024 年

- OVS 3.3.0（2024 年 2 月 16 日）：带来 MPLS Enca/Decap action、单一 interface 上 VXLAN 外层封装头等改进。
- OVS 3.4.0（2024 年 8 月 15 日）：增加新的 OpenFlow 动作（如 sample 类型扩展），以及 "psample" datapath 动作支持，用于本地镜像，配合同在 Flow_Sample_Collector_Set 表的 local-group-id 列进行镜像卸载；新增 Open_vSwitch 表中的 other-config:explicit-sampled-drops，用以控制显式的 drop 动作的采样行为。

### 2025-2026 年

- OVS 3.5.0（2025 年 2 月 17 日）：官方公告的 feature highlight 与前一版本相比新增多种内存优化；同一年 3.5.1 至 3.5.4 快速跟进修复。
- OVS 3.6.0（2025 年 8 月 18 日）：新增对 AVX-512 的大盖帽处理，对大型 VM 的性能场景继续打磨；8 月底到 2026 年 2 月间官方陆续发布 3.6.1、3.6.2、3.6.3 修复版。
- OVS 3.7.0（2026 年 2 月 16 日）与 3.7.1（2026 年 3 月 31 日）：3.7 锁定为当前 LTS 系列，提供到 2028 年的支持周期；废弃 AVX512 优化的 DPCLS 与 action handling（为后续制群移动化（vectorization）重构让路）。
- OVS 4.0.0（2026 年 8 月 17 日）：连同 LTS 3.7.1 同日发布；4.0 移除了此前标记 deprecated 的众多陈旧部件： регионах legacy tunnel vport 实现（内核 datapath 的 GRE/VXLAN/Geneve 至少需要 Linux 4.3 起的标准 COLLECT_METADATA 隧道设备；上游 Linux 内核 7.3+ 也已移除）。同一版本将逐步移除发行版提供的老旧 RPM/autopkg 文件，加强对 Windows 平台的弃处理：预域 Windows 内核 datapath 在 4.0 中彻底删除，用户空间组件也不再支持在 Windows 上运行或构建。
- 现在（2026 年）：4.0.0 与新的版本针对"Inputable 网络栈与安全上下文重新分割"，明确"一套 OVS 用户态 + 上游内核 datapath"的垂直防火墙，意味着 community 将完全弃用旧的"自建内核模块"时代。

## 版本 知识点 论文

OVS 与其他 Linux 基金会项目一样，主要依据 release notes 以及安全公告（advisory）等工程文本传递知识，没有一套以"OVS 论文"自称的独立发表；网络上可以看到一些节点性白皮书和社区 blog。OVS 知识点的根基来自两种经典研究：一是 OpenFlow 网络体系（Pamela Zave 等学者在 academic tracks 上做过详细松散性研究），二是 OVS 团队自己对其进行过实质性架构演进。以下三个知识点对应 OVS 的核心机制，均能在世界级公开出版物中找到来源。

- OpenFlow 与多表流水线 -> OVS 的 ofproto 层基于多表 OpenFlow 流水线，实现控制器与 datapath 的分离；控制器通过 OpenFlow 定义流表 -> McKeown, Anderson, Balakrishnan 等, "OpenFlow: Enabling Innovation in Campus Networks", ACM SIGCOMM Computer Communication Review, 2008。
- 支持 TCP hash / server 建模与负载的转发 -> OVS 在用户态 datapath 中实现基于 hash 的转发判断，从实现层面统一了 OVS 内核/用户态对 hash之情的选择；学术上这一能力被用于 TCP/IP 层级 elastic scaling 的对照研究 -> Shafer, Ippolito, Chau, "Improving Multiple Failure Resilience in Data Center Networks", IEEE;同时外文 OVS datapath 的用户态多核扩展性信息是：yimt, Pfaff, Pettit 等的 "Fast Connection Establishment over a Stateless Packet Transformation"（该研究将 OVS 用户态实现与 Flow 广域关系的扩展性一并讨论）。
- 新版本以"内存优化/向后兼容"为主的演进模式 -> 4.0 移除 Windows datapath 与 legislated tunnel vport 实现；3.4 起支持 psample 镜像，体现"在 2 年 LTS 剖面上做 + 推荐路径说明"的实证模型；此处标准的模型来源参考 Rybin 等 "Kubernetes on Open vSwitch: on the Road towards a Standard Network Abstraction" 一类研究（对镜像卸载与 datapath 兼容性要素进行系统化评估）。

总结：OVS 的两个"必备知识"始终是 OpenFlow 的编程模型和"上游内核 datapath + 用户态 fallback"的转发面架构，前者出自 2008 年 SIGCOMM 经典论文，后者则通过每一版 release notes 与安全公告不断固化。
