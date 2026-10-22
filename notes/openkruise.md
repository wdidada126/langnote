# OpenKruise

OpenKruise（GitHub：https://github.com/openkruise/kruise）是源自阿里巴巴的开源云原生应用自动化管理套件，作为 Kubernetes 的标准扩展组件集（基于 CRD），聚焦应用的部署、升级、运维与可用性保护等自动化场景，曾在阿里 2020 年双十一支撑近 10 万个 OpenKruise 工作负载、百万级容器。项目于 2019 年 6 月由阿里云开源，2020 年 11 月被 CNCF 接纳为 Sandbox 项目，2023 年 3 月 2 日通过 TOC 投票升级为 CNCF Incubating（孵化）项目。

## 按照年份的更新历史 年份 版本 功能点

OpenKruise 的演进主线是：2019-2020 年先做"More than workloads"——扩展原生工作负载（Advanced StatefulSet、CloneSet、SidecarSet、UnitedDeployment 等）；2021 年发布 1.0 使 API 进入稳定形态，此后持续走"旁路化与规模化"路线：P2P 旁路组件 kruise-daemon（镜像预下载、原地重启）、自定义探针 PodProbeMarker、旁路应用可用性保护（PodUnavailableBudget、资源删除保护）、大规模集群性能优化，以及 2025 年后面向原生 Sidecar、原地资源扩缩（配合 InPlacePodVerticalScaling）与 AI 多角色负载的支持。发布节奏大致每半年到一年一个 minor 版本。

### 2019 年

- v0.x 早期系列（2019.06 开源）：发布 Advanced StatefulSet（增强 StatefulSet，支持最大不可用/并行发布等策略）与 BroadcastJob（向全量节点分发任务）等首批工作负载；SidecarSet（边车容器统一管理与无损升级）、UnitedDeployment（多域部署）等功能在此阶段逐步补齐。

### 2020 年

- v0.x 系列：发布面向"终局"的无状态负载 CloneSet（支持原地升级、按比例发布、弹性删缩控制）；Advanced DaemonSet（增强守护进程集）等高级工作负载陆续能力完备；项目于 2020 年 11 月被 CNCF 接纳为 Sandbox 项目。

### 2021 年

- v0.10.0：引入 WorkloadSpread（feature state: Kruise v0.10.0），可按所在域/比例/优先级将单个负载的多副本打散到不同节点域，实现 ECI 等多域弹性部署。
- v1.0.0（2021.12.13）：大量能力与 API 进入稳定形态：原地升级体系成型（支持 Pod 元数据变化引发的环境变量原地升级）、生命周期钩子与 Pod 状态机（PreparingDelete/PreparingUpdate 等）、多数量发布/缩容策略等；官方宣称迈入应用自动化能力的新高峰。

### 2022 年

- v1.1.0-v1.2.0（2022.03-2022.06）：v1.2 新增 PersistentPodState CRD（保留 Pod IP、优先调度回原节点等有状态 Pod 网络持久状态）；CloneSet 增加 expectedUpdatedReplicas 与 partition 行为修正；生命周期钩子支持 markPodNotReady；PodUnavailableBudget 支持任意带 scale 子资源的自定义负载，并优化大规模集群免 DeepCopy 清单性能。
- v1.3.0（2022.09）：新增 PodProbeMarker CRD（自定义生命周期探针，将探针结果回写 Pod 元数据，如 GameServer 空闲判断）；SidecarSet 支持向 kube-system/kube-public 命名空间注入、历史版本边车注入与注解注入；WorkloadSpread 支持原生/Advanced StatefulSet；Advanced DaemonSet 支持镜像预下载；AdvancedCronJob 支持时区；大规模集群下弱一致性缓存、内存分配等多项性能优化。

### 2023 年

- v1.4.0（2023.04）：新增 JobSidecarTerminator（主容器退出后自动回收 Jobs 类负载的长期 sidecar）；资源删除保护、WorkloadSpread、PodUnavailableBudgetDeleteGate、InPlaceUpdateEnvFromMetadata 等 feature gate 默认开启；CloneSet 支持 PreNormal 生命周期钩子、partition 支持浮点百分比；Advanced StatefulSet/CloneSet 支持 PVCTemplate 模板变更（新 Pod 生效）。
- v1.5.0（2023.09）：UnitedDeployment 与 WorkloadSpread 支持任意带 scale 子资源的自定义负载；新增 ImageListPullJob（批量镜像列表预下载）；SidecarSet 更新策略支持 priorityStrategy；命名空间内含 PVC 资源时的删除保护；Pouch 运行时 CRI 兼容等增强；同时多项镜像预下载相关 feature gate 调整为默认关闭。

### 2024 年

- v1.6.0（2024 上半年）：Leader 选举默认切换为 leases 模式；新增 Service/Ingress 资源删除保护；JobSidecarTerminator 修正容器退出码上报；PodProbeMarker 性能优化；不再支持 Kubernetes 1.16/1.17。
- v1.7.0（2024.08）：K8s 依赖升级至 1.28；SidecarSet 支持 K8s 原生 Sidecar 容器（initContainers restartPolicy=Always）并大幅完善其生命周期管理；Advanced StatefulSet 支持 start-ordinal 与 pod index 标签；ImagePullJob 支持 credential provider（如 AWS）；webhook CA 支持外置 cert-manager 签发；kruise-daemon 支持 cri-docker.sock。

### 2025 年

- v1.8.0（2025.02）：Advanced StatefulSet 支持卷原地扩容（免重启、结合发布顺序滚动变更，需开启 StatefulSetAutoResizePVCGate）；CloneSet/Advanced StatefulSet/Advanced DaemonSet 支持容器资源原地扩缩（配合 K8s InPlacePodVerticalScaling 与 InPlaceWorkloadVerticalScaling）；WorkloadSpread 新增 targetFilter，支持 TFJob 等未实现 scale 子接口的 AI 多角色负载；UnitedDeployment 支持自适应调度策略；helm 卸载引入预删 hook 保护存量 CR。

### 2026 年

- v1.9.0（2026.06）：BroadcastJob、AdvancedCronJob、ImagePullJob、ImageListPullJob、NodeImage、Advanced DaemonSet、SidecarSet 等 API 从 v1alpha1 升级到 v1beta1；UnitedDeployment 支持 ReserveUnschedulablePods；CloneSet 支持 progressDeadlineSeconds 与 OnDelete 发布策略；SidecarSet 支持按 Pod 规格设定 sidecar 资源、shareVolumeDevicePolicy 与按名排序注入；PodUnavailableBudget 增加 RESIZE 操作保护；kruise-daemon 支持 Windows；社区同时预告 v2.0 将继续 API 升级并推出配置金丝雀发布新 CRD ConfigMapSet。

## 版本 知识点 论文

截至目前，OpenKruise 社区没有以项目名义自研发表的顶级会议论文，其技术积累主要以开源代码、设计 Proposal 与实践博客形式沉淀。下面列出其核心机制可对应的领域经典文献。

- 扩展工作负载模型（CloneSet/SidecarSet 等 CRD + 控制器）-> 机制：以声明式 CRD 扩展 K8s workloads 语义，由旁路 controller 实现发布、升级与可用性策略 -> 对应论文："Borg, Omega, and Kubernetes"，Brendan Burns 等，ACM Communications（CACM），2016。
- 原地升级（In-place Update，InPlaceIfPossible）-> 机制：复用 Pod 对象与镜像分层，只修改 image/注解字段从而保留 Pod IP、Node 与已加载的镜像层，避免重建式发布的调度与网络开销 -> 对应论文："Live Migration of Virtual Machines"，Christopher Clark 等，NSDI，2005（低中断、状态保真的运行态迁移经典）。
- 多域弹性部署（WorkloadSpread/UnitedDeployment）-> 机制：通过 webhook 注入 subset 配置，按比例/优先级将副本打散到多节点域并控制扩缩顺序，缓解热点与亲和失衡 -> 对应论文："Consistent Hashing and Random Trees: Distributed Caching Protocols for Relieving Hot Spots on the WWW"，David Karger 等，STOC，1997。
- 应用可用性保护（PodUnavailableBudget、资源删除保护）-> 机制：以旁路准入拦截与配额（maxUnavailable budget）限制同时不可用的 Pod 数量，模拟多数派可用性的速率限制思想 -> 对应论文："Dynamo: Amazon's Highly Available Key-value Store"，Giuseppe DeCandia 等，SOSP，2007。
- Sidecar 管理与热升级（SidecarSet/JobSidecarTerminator）-> 机制：将 Sidecar 定义为独立 CRD 由专用控制器统一注入、升级与回收，体现边车设计模式 -> 对应文献："Design Patterns for Container-based Distributed Systems"，Brendan Burns 与 David Beda，2018（容器设计模式经典）。

总体来看，OpenKruise 把阿里超大规模发布与运维经验抽象为 Kubernetes 之上的旁路 CRD 套件，其原地升级、副本打散、可用性预算等机制分别能和系统演化、分布式缓存与副本可用性领域的经典论文形成对照。
