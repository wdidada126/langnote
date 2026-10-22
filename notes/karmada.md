# Karmada

Karmada（Kubernetes Armada）是一个开放的多云、多集群 Kubernetes 容器编排管理系统，用户无需修改应用即可让云原生应用跨多个 Kubernetes 集群与云厂商运行。GitHub 地址：https://github.com/karmada-io/karmada。项目由华为云于 2021 年 4 月 25 日在 HDC.Cloud 2021 大会上开源（联合工商银行、浦发银行、小红书、中国一汽等 8 家企业发起），技术底座来自华为云多云容器平台 MCP 与 Kubernetes Federation v1/v2 的实践沉淀；2021 年 9 月 15 日被 CNCF 接纳为 Sandbox 项目（CNCF 首个多云容器编排项目），2023 年 12 月通过 TOC 投票升级为 CNCF Incubating（孵化）项目。

## 按照年份的更新历史 年份 版本 功能点

Karmada 的演进主线是：先以 Kubernetes 原生 API 兼容性为核心，建立"资源模板 + PropagationPolicy 传播策略 + OverridePolicy 差异化改写 + 多集群调度器"的资源分发模型；随后补齐可观测与重调度（descheduler）、多集群服务发现（MultiClusterService）、联邦 HPA、应用优先级抢占等生产化能力；近年转向大规模性能（优先级队列、Webster 副本分配算法、驱逐限速）与 AI/大数据多组件负载（FlinkDeployment、RayCluster 等资源解释器与统一放置）的精细化调度。发布节奏自 v1.0 起基本保持约每季度一个 minor 版本。

### 2021 年

- v0.x 系列（2021.04-2021.12）：确立核心 API 模型——资源模板（直接使用 Kubernetes 原生 API 声明）、PropagationPolicy/ClusterPropagationPolicy 传播策略、OverridePolicy/ClusterOverridePolicy 差异化改写；实现集群生命周期管理（join/keep/unjoin）与 push/pull 两类集群接入方式；建立 karmada-scheduler-estimator 等组件雏形。
- v1.0.0（2021.12，12 月）：引入 karmada-aggregated-apiserver，通过 /apis/cluster.karmada.io 聚合端点代理访问成员集群资源；提供 kubectl-karmada promote 命令，老集群存量工作负载可平滑提升入 Karmada 托管而不重启容器；验证与 ArgoCD、Flux、Istio、Velero、Prometheus 等生态组件的集成；控制器以"--controllers"参数插件化管理；Resource Interpreter Webhook 框架支持自定义副本解释；karmadactl init 一条命令安装。

### 2022 年

- v1.1.0 / v1.3.0 / v1.4.0（2022 年 3 月至 11 月）：按季度例行 minor 迭代，重点打磨调度器打分插件、status 聚合与安装体验（细节以官方 CHANGELOG 为准）。
- v1.2.0（2022.05）：引入 karmada-descheduler 组件，按周期重平衡调度决策，支持把资源不足集群中的 Pending 副本驱逐到有余量的集群；新增 spread-by-region 跨地域高可用约束；调度器新增 ClusterLocality 打分插件与 SpreadConstraint 过滤插件；karmadactl 新增 deinit 卸载命令。

### 2023 年

- v1.5.0（2023.02）：新增 ClusterAffinities 多调度组，可声明主备集群分组（如低成本集群优先、故障时迁移到备用组）；PropagationPolicy 支持 schedulerName 字段，可接入任意第三方自定义调度器。
- v1.6.0（2023 上半年）：例行迭代与稳定性增强（以官方 CHANGELOG 为准）。
- v1.7.0（2023.08）：新增 CronFederatedHPA 定时联邦弹性 API；引入 MultiClusterService 支持跨集群服务暴露与发现；PropagationPolicy 支持按优先级抢占资源（PropagationPolicyPreemption 特性门控）；通过 ConflictResolution 支持存量资源批量迁移到 Karmada；FederatedHPA 支持基于自定义指标扩缩容。
- v1.8.0（2023 下半年）：重新设计 MultiClusterService，支持以原生 Kubernetes 命名规则跨集群消费服务（ServiceProvisionClusters/ServiceConsumptionClusters）；静态权重副本分配算法优化，实现副本按权重均衡打散；hpaReplicasSyncer 控制器负责在上游 HPA 扩缩时保留副本数；资源模型支持任意资源类型（不再限于 cpu/memory 等内置资源）；跨集群统一查询能力增强。
- 2023.12：CNCF TOC 投票通过，进阶为 Incubating（孵化）项目。

### 2024 年

- v1.9.0 / v1.12.0（2024 年）：例行 minor 迭代，聚焦调度与控制面的稳定性（以官方 CHANGELOG 为准）。
- v1.10.0（2024）：新增 WorkloadRebalancer API，可对已分发资源触发主动重调度；资源对象引入 permanent-id 永久 ID 机制，替代此前的 uid 标签方案，解决重建对象后的引用失效问题。
- v1.11.0（2024）：引入资源传播阶段（propagation phase）的暂停与恢复（Suspension）能力，可灵活冻结/恢复向成员集群的分发。

### 2025 年

- v1.13.0（2025.03）：引入应用优先级调度（Binding Priority and Preemption），高优先级应用（如 AI 训练任务）可优先获得调度与多集群资源；资源调度阶段同样支持暂停与恢复，支撑多租户配额管控；Karmada Operator 持续增强（如 apiserver sidecar 定制）。
- v1.14.0（2025.05）：控制器性能持续优化；明确集群故障迁移语义，消除隐式故障迁移；Operator 等运维能力完善。
- v1.15.0（2025 下半年）：为多模板复杂负载提供精确资源感知（内置多模板负载的资源解释器），为多组件调度打基础；引入 controller-runtime 优先级队列（ControllerPriorityQueue），组件重启或切主后优先处理最新变更，显著缩短恢复时间。
- v1.16.0（2025.11）：引入多组件工作负载统一调度（MultiplePodTemplatesScheduling 特性门控），内置 FlinkDeployment、SparkApplication、RayCluster/RayJob、TFJob、PyTorchJob、MPIJob、Volcano Job 等资源解释器，将 JobManager/TaskManager 等组件整体放置到资源充足的单个集群；副分配算法引入 Webster（Sainte-Laguë）方法，保证副本分配的单调性与余数公平；taint manager 新增驱逐队列限速（--eviction-rate），防止大规模故障时的级联失效；控制器优先级队列扩展到非 controller-runtime 控制器。

### 2026 年

- v1.17.0（2026.02）：新增工作负载亲和与反亲和调度（WorkloadAffinity，将关联负载调度到同一集群或将同组负载打散到不同集群）；ControllerPriorityQueue 升级为 Beta 并默认启用；依赖资源分发控制器的启动处理时间从 20 分钟以上优化到约 5 分钟；Karmada Dashboard v0.3.0 同时发布。
- v1.18.0（2026 上半年）：例行 minor 迭代及多组件调度、亲和性能力的完善（细节见官方 CHANGELOG）。
- v1.19.0（2026.08）：最新 minor 正式版本；同期 v1.20 已进入 alpha 预览（2026.09）。

## 版本 知识点 论文

截至目前，Karmada 社区没有以项目名义自研发表的顶级会议论文，其技术成果主要以开源代码、设计 Proposal、官方博客与 CNCF 声明形式沉淀。下面列出其核心机制可对应的领域经典文献。

- 声明式多集群资源模型（资源模板 + PropagationPolicy/OverridePolicy）-> 机制：直接复用 Kubernetes 原生 API 作为模板，用策略 CRD 声明放置与差异改写，由控制器执行 reconciliation 循环 -> 对应论文："Borg, Omega, and Kubernetes"，Brendan Burns 等，ACM Communications（CACM），2016。
- 多集群调度器（过滤 + 打分、动态权重）-> 机制：先按集群 API 能力/资源过滤，再以 ClusterLocality、SpreadConstraint 等插件与 DynamicWeight 动态权重打分选优 -> 对应论文："Firmament: Fast, Centralized Cluster Scheduling at Scale"，Ionel Gog 等，OSDI，2016。
- 副本分配的 Webster（Sainte-Laguë）法 -> 机制：把集群权重映射为整数副本数，保证总副本增加时集群副本不减（单调性）与余数按"小者优先"公平分配 -> 对应论文："Fair Representation: Meeting the Ideal of One Man, One Vote"，Michel Balinski 与 H. Peyton Young，Brookings Institution Press，1982（apportionment 比例分配理论经典）。
- 集群故障检测与优雅驱逐 -> 机制：基于 lease 心跳为失联集群打 not-ready/unreachable 污点（taint）标记，taint manager 以限速队列按序驱逐并迁往健康集群 -> 对应论文："Leases: An Efficient Fault-Tolerant Mechanism for Distributed File Cache Consistency"，Cary Gray 与 David Cheriton，SOSP，1989。
- 应用优先级调度与抢占 -> 机制：ResourceBinding 声明优先级并允许低优先级任务被抢占，让训练/推理等关键任务优先占用多集群资源 -> 对应论文："Dominant Resource Fairness: Fair Allocation of Multiple Cluster Resources"，Ali Ghodsi 等，NSDI，2011。

总体来看，Karmada 在 Kubernetes 声明式模型之上补齐了多集群放置、副本分配、故障迁移与资源公平分配等能力，其实现思路与集群调度、比例分配、分布式租约等领域的经典论文一脉相承。
