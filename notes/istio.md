# istio

## 源代码
Istio是一个开源的服务网格平台，它的源代码托管在GitHub上，地址为
https://github.com/istio/istio

makefile组织的
Go语言的

Istio因其性能表现疲软

Istio 的设计目标
作为一款 Service Mesh 模式的实现，Istio 最根本的设计目标就是实现 Service Mesh 的设计构想：
将“应用程序”与“网络”解藕: 将服务之间、服务与集群外部的网络通讯和安全机制从微服务的业务逻辑中解藕，并作为一个与平台无关的、独立运行的程序，以减少开发和运维人员的工作量。
保障网络环节: 应用程序的目标是“将某些东西从A传送到B”，而 Service Mesh 所要做的就是实现这个目标，并处理传送过程中可能出现的任何故障。
提供应用层面的可见性和可控性: 通过每个微服务中的 Sidecar ，Service Mesh 得以将服务间通信从底层的基础设施中分离出来，让它成为整个生态系统的一个独立部分——它不再是单纯的基础设施，更可以被监控、托管和控制。
除此之外，Istio 还有着其他更加关键的设计目标，这些目标对于使系统能够应对大规模流量和高性能地服务处理至关重要。
最大化透明度( 与“解藕”类似，但具体到基于 Pod 实现 ): Istio 使用 Sidecar 代理来捕获流量，并且在尽可能的地方自动编程网络层，以路由流量通过这些代理，而无需对已部署的应用程序代码进行任何改动。注入 sidecar 代理到 pod 中并且修改路由规则后，Istio 就能够调解所有流量。
增量扩容策略: 扩展策略系统，集成其他策略和控制来源，并将网格行为信号传播到其他系统进行分析。策略运行时支持标准扩展机制以便插入到其他服务中。
可移植性: Istio 必须能够以最少的代价运行在任何云或预置环境中。将基于 Istio 的服务移植到新环境应该是轻而易举的，而使用 Istio 将一个服务同时部署到多个环境中也是可行的（例如，在多个云上进行冗余部署）。
策略一致性: 在服务间的 API 调用中，策略的应用使得可以对网格间行为进行全面的控制，但对于无需在 API 级别表达的资源来说，对资源应用策略也同样重要。策略系统作为独特的服务来维护，具有自己的 API，而不是将其放到代理或 Sidecar 中，这容许服务根据需要直接与其集成。Istio 的核心功能
Istio 的核心功能有以下五点：
流量管理: Istio 通过 Pilot 所提供的 API 动态地配置所有 Pod 中 Sidecar 的路由规则，进而控制服务间的流量和 API 调用。Istio简化了断路器、超时和重试等服务级别属性的配置，并且可以轻松设置 A/B 测试、金丝雀部署和基于百分比的流量分割的分阶段部署等重要任务。
安全: Istio 提供给开发人员应用程序级别的安全性。Istio 提供底层安全通信信道，并大规模管理服务通信的认证、授权和加密。使用 Istio ，服务通信在默认情况下是安全的，它允许跨多种协议和运行时一致地实施策略——所有这些都很少或根本不需要应用程序更改。将 Istio 与 Kubernetes 的网络策略结合使用，其优势会更大，包括在网络和应用层保护 Pod 间或服务间通信的能力。
可观察性: Istio 的 Mixer 组件负责策略控制和遥测收集。通过 Istio 的监控功能，可以了解服务性能如何影响上游和下游的功能；其自定义仪表板可以提供对所有服务性能的可视化，从而了解性能如何影响其他进程。
平台独立: Istio 是独立于平台的，旨在运行在各种环境中，包括跨云、内部部署、Kubernetes、Mesos 等。您可以在 Kubernetes 上部署 Istio 或具有 Consul 的 Nomad 上部署。
集成和定制: 策略执行组件可以扩展和定制，以便与现有的 ACL、日志、监控、配额、审计等方案集成。
Istio 的实现原理
Istio 的架构在逻辑上分为“控制面”和“数据面”。
“数据面“：由一组 Sidecar 构成。这些 Sidecar 可以调节和控制微服务及 Mixer 之间所有的网络通信。
“控制面“：负责管理和配置代理路由流量。此外，控制面通过 Mixer 来实施策略和收集各个 Sidecar 的遥测数据。


在 Istio 和 Envoy 中，对通讯协议的支持，主要体现在 HTTP/1.1 和 HTTP/2 上，这两个是 Istio / Envoy 中的一等公民。而基于 HTTP/1.1 的 REST 和基于 HTTP/2 的 gRPC，一个是目前社区最主流的通讯协议，一个是未来的主流，Google 的宠儿，CNCF 御用的 RPC 方案，这两个组成了目前 Istio 和 Envoy（乃至 CNCF 所有项目）的黄金组合。 

而我们 SOFAMesh，在第一时间就遇到和 Istio/Envoy 不同的情况，我们需要支持 REST 和 gRPC 之外的众多协议： 

SOFARPC：这是蚂蚁金服大量使用的 RPC 协议(已开源) 

HSF RPC：这是阿里集团内部大量使用的 RPC 协议(未开源) 

Dubbo RPC: 这是社区广泛使用的 RPC 协议(已开源) 
其他私有协议：在过去几个月间，我们收到需求，期望在 SOFAMesh 上运行其他 TCP 协议，大部分是私有协议

## 按照年份的更新历史 年份 版本 功能点

近五年（2020-2026）演进主线：先以 istiod 完成控制面收敛（移除 Mixer 离线式策略/遥测架构），再推进多集群与虚机工作负载、Gateway API，2022-09 宣布无 sidecar 的 ambient mesh（ztunnel L4 + waypoint L7 分层），2023-06 起 Alpha、2024-05（1.22）Beta、2024-11（1.24）正式 GA；2022-09-30 进入 CNCF 孵化，2023-07-12 毕业。

### 2020
- Istio 1.6（2020-05-21）：完全合并控制面组件进 istiod（移除独立部署的 Citadel、Galley、Sidecar Injector 等）；遥测/策略改由代理内生成，终结 Mixer 外挂架构；SDS 默认启用；新增 WorkloadEntry CRD 支持非 Kubernetes 工作负载；实验性支持 Kubernetes Service APIs（Gateway API 前身）。
- Istio 1.7（2020-08）：延续非 Kubernetes 工作负载与多集群主线，持续收敛安装与升级体验。
- Istio 1.8（2020-11）：恢复 Helm v3 支持，优化 istiod 部署形态。

### 2021
- Istio 1.9（2021-02）：虚拟机工作负载融入网格成为一等公民（WorkloadGroup 等新 API/流程落地）。
- Istio 1.10（2021-03）：引入基于 revision 的金丝雀升级与 sidecar 注入改进。
- Istio 1.11（2021-08）：多集群发现与 east-west 网关体系完善。
- Istio 1.12（2021-11）：引入并增强 Kubernetes Gateway API（beta）支持，为从 VirtualService 向新路由 API 迁移铺路。

### 2022
- 全年发布 1.13（2022-02）、1.14（2022-05）、1.15（2022-08）、1.16（2022-11）：按季度节奏持续强化多网络多集群、虚机、遥测与 istioctl 运维体验；2022-09 对外宣布 ambient mesh 架构。

### 2023
- Istio 1.17（2023-02）：常规迭代（Kubernetes 版本适配等）。
- Istio 1.18（2023-06）：ambient mesh 数据面首次以 Alpha 提供。
- Istio 1.19/1.20（2023-08/2023-11）：ambient 能力持续完善（ztunnel/waypoint 迭代）；2023-07-12 Istio 毕业 CNCF。

### 2024
- Istio 1.22（2024-05-13）：ambient 模式达 Beta（内存/CPU 开销相对 sidecar 场景降 90% 以上）；支持 Gateway API v1.1 的 mesh 场景并转 Stable；delta xDS（增量配置推送）默认启用。
- Istio 1.24（2024-11-07）：ambient 模式（ztunnel、waypoint 及 API）达 Stable/GA。

### 2025
- Istio 1.25-1.27（2025-02 至 2025-08）：季度版本持续迭代 ambient、Gateway API 与遥测。
- Istio 1.28（2025-11-05）：ambient 数据面对 ServiceEntry resolution NONE 行为调整；BackendTLSPolicy 仅支持 v1。

### 2026
- Istio 1.29（2026-02）：ambient 多网络多集群支持达 Beta，遥测/连通性/可靠性改进。
- Istio 1.31（2026-08-31）：季度节奏下的持续演进（1.30 于 2026 年中发布）。

## 版本 知识点 论文

论文情况：Istio 及其 ambient 架构均无顶会论文（官方主要以博客与设计文档发布）；以下知识点引用的为相关领域经典文献。

1. 控制面/数据面分离与 istiod 收敛 -> 控制面集中推送 xDS 配置，数据面由每 Pod sidecar（Envoy）承载 -> SEDA: An Architecture for Well-Conditioned, Scalable Internet Services，Matt Welsh、David Culler、Eric Brewer，ACM SOSP，2001（事件驱动分层服务架构的经典，Envoy 线程模型与其一脉相承）。
2. mTLS 与零信任 -> 网格内工作负载使用加密身份做双向认证与授权 -> TLS 1.3，RFC 8446，IETF，2018。
3. delta xDS 配置推送 -> 由"全量状态"改为增量推送，语义与 SotW 等价，1.22 起默认 -> 自研工程协议，无顶会论文（规范见 Envoy/Istio 官方文档）。
4. ambient L4/L7 分层 -> L4 mTLS 由每节点共享的 ztunnel 承担，L7 路由/重试/拆分才按需启用 waypoint 代理 -> 无顶会论文，属工程实践（2022-09 官方博客与架构文档为准）。
5. Gateway API 表达路由 -> 以 CRD 将入口/网格路由标准化 -> 无顶会论文，Kubernetes 社区规范。

总结：Istio 近五年由"重 sidecar、重策略外挂"走向"轻操作面、L4 基座 + L7 按需"的 ambient 路线，其可引用的学术注脚仍是 SEDA 式事件驱动数据面与 TLS/SPIFFE 身份体系，多数新机制以工程文档而非论文形态存在。

sidecar 概念 envoy是具体实现，sidercar模式



Sidecar模式

https://www.jianshu.com/p/330b00dc40d7

Init 容器：Pod 中的一种专用的容器，在应用程序容器启动之前运行，用来包含一些应用镜像中不存在的实用工具或安装脚本。

iptables：流量劫持是通过 iptables 转发实现的。
其他私有协议：在过去几个月间，我们收到需求，期望在 SOFAMesh 上运行其他 TCP 协议，大部分是私有协议