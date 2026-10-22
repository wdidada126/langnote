# k8s

k8s是一个开源容器编排平台，可自动执行容器化应用程序的部署、扩展和管理。近年来，K8s已成为采用云原生架构和容器化技术的组织的标准。
但是由于K8s的复杂性，所以很多公司以及开源组织都在开发相关的工具来简化k8s的使用门槛，这其中就包括两个很优秀的开源工具，Kustomize
（K8s 的配置管理器）和Helm （K8s的包管理器）。

## 按照年份的更新历史 年份 版本 功能点

2020 年以来 Kubernetes 保持每年三个版本的节奏（约 4 月、8 月、12 月发布），演进主线大致为：脱离 Docker 运行时依赖、收敛 API 面（beta API 默认关闭）、安全加固（PodSecurity、CEL 校验、准入策略声明化），再到面向 AI 负载的调度与资源管理（DRA、Pod 级资源、原地调整）。

### 2020-2021
- 1.20（2020-12）：Dockershim 弃用；卷快照（Volume Snapshot）GA；CronJob 升至 beta；SCTP 支持稳定。
- 1.21（2021-04）：CronJob GA；IPv4/IPv6 双栈 GA；不可变 Secret/ConfigMap 升至 beta。
- 1.22（2021-08）：Server-Side Apply 升至 beta；PodSecurity 准入进入 beta，PodSecurityPolicy 标记弃用。
- 1.23（2021-12）：HorizontalPodAutoscaler v2 API GA；PodSecurity 升至 beta。

### 2022
- 1.24（2022-05）：移除 Dockershim，容器运行时全面经由 CRI；新 beta API 默认不再随集群启用；kubeadm 控制面节点标签改为 control-plane；CSIStorageCapacity GA。
- 1.25（2022-08）：PodSecurity GA 并移除 PodSecurityPolicy；CRD 支持 CEL 校验规则（x-kubernetes-validations）。

### 2023
- 1.27（2023-04）：ReadWriteOncePod 卷访问模式 GA；Pod 调度门（SchedulingGates）进入 beta。
- 1.28（2023-08）：原生 sidecar 容器（可重启的 init 容器，KEP-753）进入 alpha。
- 1.29（2023-12）：sidecar 容器升至 beta；kube-proxy nftables 后端进入 alpha。

### 2024
- 1.30（2024-04，Uwubernetes）：Pod 调度就绪（schedulingGates）GA；ValidatingAdmissionPolicy GA；按容器指标的 HPA GA；Pod 用户命名空间进入 beta。
- 1.31（2024-08，Elli）：AppArmor 支持 GA；Linux 节点 swap（LimitedSwap 模式）进入 beta；多 Service CIDR 进入 beta；调度器引入 QueueingHint。
- 1.32（2024-12，Penelope）：动态资源分配（DRA）架构重构并移除旧 alpha API；Pod 级资源 requests/limits 进入 alpha；CustomResourceFieldSelectors GA；WatchList（API 流式读取）进入 beta。

### 2025-2026
- 1.33（2025-04，Octarine）：原地 Pod 资源调整（In-place Resize）升至 beta；Job SuccessPolicy GA；EndpointSlice TopologyAwareHints GA。
- 1.34（2025-08，Of Wind & Will）：DRA 核心 GA（GPU 等设备可按 PV 式 API 声明分配）；Pod 级资源升至 beta；卷扩容失败恢复 GA；解耦式 Taint 管理器稳定。
- 1.35 及以后（2025 年底-2026）：维持每年三版节奏，DRA 生态与 AI 基础设施能力持续增强；官方 releases 页显示最新为 1.37.0（2026-08-26 发布）。

## 版本 知识点 论文

论文情况：Kubernetes 本身未发表系统领域顶会论文；其设计思想的权威记录是 Google 三代集群管理系统的回顾文章 Borg, Omega, and Kubernetes（Burns、Grant、Oppenheimer、Brewer、Wilkes，首发于 ACM Queue 2016 年 1-2 月刊，后载于 Communications of the ACM 第 59 卷第 5 期，2016）。底层经典论文集中来自其前身系统。注意：Omega 论文发表于 EuroSys 2013（布拉格），而非 SOSP。

- 声明式 API 与控制循环 -> 控制器 watch 对象，比对期望状态与观测状态并循环收敛（reconcile） -> Borg, Omega, and Kubernetes，Burns 等，ACM Queue/CACM，2016。
- 集群调度 -> 从单体调度演进到共享状态乐观并发调度 -> Large-scale Cluster Management at Google with Borg，Verma 等，EuroSys，2015；Omega: Flexible, Scalable Schedulers for Large Compute Clusters，Schwarzkopf 等，EuroSys，2013；Mesos: A Platform for Fine-Grained Resource Sharing in the Data Center，Hindman 等，NSDI，2011。
- API 层存储与一致性 -> 全部对象状态经 kube-apiserver 写入 etcd，靠 Raft 复制保证一致 -> In Search of an Understandable Consensus Algorithm (Raft)，Ongaro 与 Ousterhout，USENIX ATC，2014。
- 声明式配置管理 -> 期望状态加执行器的思想早于 Kubernetes 存在于传统配置管理工具（Puppet 等，无公认顶会论文） -> Bootstrapping an Infrastructure，Traugott 与 Huddleston，USENIX LISA，1998。

总结：Kubernetes 的学术谱系以 Google 系（Borg、Omega）与 UC Berkeley（Mesos）为核心，项目自身主要依赖 KEP、设计文档与发版说明沉淀工程知识。

