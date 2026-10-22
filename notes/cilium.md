# cilium



k8s


API-aware Networking and Security

#### API-aware Networking and Security




ClusterMesh是*Cilium*的多集群实现,可以帮助*cilium*实现跨数据中心、跨VPC的多K8S集群管理

Cilium是一个纯开源软件，没有哪家公司提供商业化支持，也不是由某一公司开源，该软件用于透明地保护使用Linux容器管理平台（如Docker和Kubernetes）部署的应用程序服务之间的网络连接。

Cilium的基础是一种名为BPF的新Linux内核技术，它可以在Linux本身动态插入强大的安全可见性和控制逻辑。由于BPF在Linux内核中运行，因此可以应用和更新Cilium安全策略，而无需对应用程序代码或容器配置进行任何更改。



https://cilium.slack.com/



Cilium 是一个用于容器网络领域的开源项目，主要是面向容器而使用，用于提供并透明地保护应用程序工作负载（如应用程序容器或进程）之间的网络连接和负载均衡。
Cilium 在第 3/4 层运行，以提供传统的网络和安全服务，还在第 7 层运行，以保护现代应用协议（如 HTTP, gRPC 和 Kafka）的使用。 Cilium 被集成到常见的容器编排框架中，如 Kubernetes 和 Mesos。
Cilium 的底层基础是 BPF，Cilium 的工作模式是生成内核级别的 BPF 程序与容器直接交互。区别于为容器创建 overlay 网络，Cilium 允许每个容器分配一个 IPv6 地址（或者 IPv4 地址），使用容器标签而不是网络路由规则去完成容器间的网络隔离。它还包含创建并实施 Cilium 规则的编排系统的整合。

## 按照年份的更新历史 年份 版本 功能点

近五年（2020-2026）演进主线：从 eBPF 版 kube-proxy 替换、Hubble 可观测性，走向去 sidecar 的 Service Mesh（每节点共享 Envoy）、ClusterMesh 多集群、WireGuard/IPsec 透明加密、Gateway API 与 BGP 接入；2021-10 进入 CNCF 孵化，2023-10-11 毕业为 CNCF 顶级项目。

### 2020
- Cilium 1.8（2020-06，官方发布博客）：XDP 加速负载均衡；集群级流可见性；Host 网络策略；原生 GKE/Azure 模式与会话亲和；策略审计模式（Policy Audit）。
- Cilium 1.9（2020-11）：Maglev 一致性哈希；Deny 策略；VM 工作负载支持；OpenShift 集成；Hubble mTLS 与带宽管理。

### 2021
- Cilium 1.10（2021-05，博客）：WireGuard 透明加密；BGP 支持；Egress IP 网关；XDP NodeLocal 负载均衡；新 Cilium CLI 与阿里云集成。
- Cilium 1.11（2021-11）：Service Mesh beta（每节点共享 Envoy 守护进程，去 sidecar 模式首秀）；拓扑感知路由（Topology Aware Routing）；OpenTelemetry 覆盖。

### 2022
- Cilium 1.12（2022-07）：内置 Ingress 控制器；多集群（ClusterMesh）API 完整化；Service Mesh GA 化推进；External Workloads（非 Kubernetes 工作负载接入）。

### 2023
- Cilium 1.13（2023-02）：Gateway API；mTLS 数据路径（对接 SPIFFE/SPIRE）；Service Mesh；BIG TCP 大帧；SNI 网络策略；SBOM 供应链支持。
- Cilium 1.14（2023-07）：透明互认证（SPIFFE 身份）；Service Mesh 增强；非 Kubernetes 网络支持；大规模多集群。
- 2023-10-11 CNCF 宣布 Cilium 毕业（2021-10-13 入孵，毕业前治理/安全审计完成）。

### 2024
- Cilium 1.15（2024-02）：Gateway API 1.0 支持；ClusterMesh 规模提升；安全优化。
- Cilium 1.16（2024-07）：Netkit 高性能虚拟设备；Gateway API GAMMA 支持；BGPv2；多播数据路径。

### 2025
- Cilium 1.17（2025-02）：Pod 出口流量 QoS 优先级标注；多集群 MCS API；Gateway API 1.2.1；网络策略计算性能优化；SDS 管理 Envoy TLS 密钥。
- Cilium 1.18（2025-07）：负载均衡控制面重构（降内存）；多设备 L2 声明；扩展 IPv6 支持（IPv6 underlay 下 kube-proxy 替换、加密 overlay）；入口带宽控制；依赖升级至 Envoy 1.34/LLVM 19.1。

### 2026
- Cilium 1.19（2026-02）：网络策略增强；Multi-Pool IPAM 转稳定；IPv6 内核要求放宽等进展。
- Cilium 1.20（2026-07）：Gateway API ExternalAuth 与 TCPRoute/UDPRoute；ENI IPAM IPv6；继续 IPv6/策略演进。

## 版本 知识点 论文

论文情况：Cilium 项目自身没有专门的顶会论文，但其核心依托的 eBPF/XDP 技术由内核社区（含 Cilium 核心开发者 Borkmann、Fastabend）在有影响力的会议发表过多篇论文，以下均已核实存在。

1. eBPF/XDP 数据平面 -> 在网卡驱动上下文直接安全执行 eBPF 程序，实现内核态最前端的包处理、策略与负载均衡 -> The eXpress Data Path: Fast Programmable Packet Processing in the Operating System Kernel，Toke Høiland-Jørgensen、Jesper D. Brouer、Daniel Borkmann（Cilium 开发者）等，ACM CoNEXT，2018。
2. eBPF 安全内核扩展（verifier/JIT） -> 静态验证器保证用户程序不破坏内核，是 eBPF 数据面安全性的根基 -> Specification and verification in the field: Applying formal methods to BPF just-in-time compilers in the Linux kernel，Luke Nelson、Jacob Van Geffen、Emina Torlak、Xi Wang，USENIX OSDI，2020。
3. 内核可编程扩展范式 -> 用户自定义程序经验证钩入内核热点路径（网络之外的存储栈同理） -> XRP: In-Kernel Storage Functions with eBPF，Yuhong Zhong 等，USENIX OSDI，2022（最佳论文）。
4. 验证器工程化 -> 围绕 BPF verifier 的正确性与性能改进 -> Verified programs can party（BPF verifier 优化），EuroSys，2022。
5. eBPF 安全风险面 -> eBPF 能力强但也带来跨容器攻击面，是共享内核部署（如 Cilium）需正视的问题 -> Cross Container Attacks: The Bewildered eBPF on Clouds，Yi He 等，USENIX Security，2023。

总结：Cilium 的价值在于把经过系统领域论文检验的 eBPF/XDP 内核可编程技术工程化为云原生网络与安全平台，其数据面性能与安全模型（身份而非 IP 的策略）是理解其与传统 CNI 差异的关键。

