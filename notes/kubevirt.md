# KubeVirt

KubeVirt 是把虚拟机作为一等公民引入 Kubernetes 的虚拟化管理层，通过 CRD（VMI/VM/VMI Migration 等）声明并管理 VM 生命周期，让容器与虚机在同一编排平面统一调度。GitHub 地址：https://github.com/kubevirt/kubevirt。项目 2017 年 1 月由 Red Hat 发起并孵化，2019 年 9 月进入 CNCF Sandbox，2022 年 4 月成为 CNCF 孵化项目（截至调研尚未毕业）。

## 按照年份的更新历史 年份 版本 功能点

演进主线：KubeVirt 早期解决"VM 如何长在 K8s 上"的集成问题（virt-launcher Pod + libvirt/QEMU、容器盘、热迁移、GPU/SR-IOV），随后进入与 Kubernetes 同步的发版节奏，逐步补齐适合云的虚机特性（热插拔 CPU/内存/盘/网卡、实例类型、快照与克隆、机密计算），2023 年 7 月发布 v1.0 并正式承诺 API 兼容，之后 v1.1–v1.7 持续把核心功能推向 GA 并扩展机密计算与规模化能力。

### 2020–2022（v0.3x–v0.58，季度发版阶段）

- v0.32–v0.38（2020 年）：基于 virt-launcher Pod 封装 libvirt/QEMU 的核心架构定型；支持容器镜像作为磁盘（containerDisk）、虚拟机在线热迁移、启动/停止等基本生命周期。
- v0.44–v0.53（2021 年）：支持资源密集型工作负载的 GPU/vGPU 单卡直通；CPU 绑定与 NUMA topology 亲和；SR-IOV 高性能网络与 Multus 多网卡；离线与在线磁盘快照；控制平面与工作负载的非中断升级；进入大规模生产采用的验证期（Arm、CoreWeave、Kubermatic 等）。
- v0.54–v0.58（2022 年）：改善可运维性与观测（runbook、告警）；向无 root/非特权容器运行模式演进；实例类型（instancetype）与偏好（preference）API 孵化。
- CNCF 动态：2019 年 9 月进入 Sandbox，2022 年 4 月升为 CNCF 孵化项目。

### 2023

- v1.0.0（2023 年 7 月）：核心 kubevirt.io API 存储版本升至 v1（并宣布后续移除 v1alpha3）；CPU 热插拔（实验）；持久化 vTPM；KSM 与 freePageReporting 内存超分初步支持；AMD SEV-ES 实验支持；instancetype API 发布 v1beta1；单集群多架构（multiarch）安装；QEMU 多线程迁移（multifd）。
- v1.1（2023 年 11 月）：内存热插拔；持久化 NVRAM（UEFI）；主机侧 USB 设备直通；SEV 远程认证 API；virt-operator 默认部署 Common InstanceTypes；virtctl 创建 VM 时默认推断实例类型；网络绑定插件（network binding）API 定型；存储侧接入 CDI volume populators。

### 2024

- v1.2.0（2024 年 3 月）：新增集群级 `vmRolloutStrategy` 控制变更是否实时生效；网络绑定插件 API 扩展（可标记可迁移、支持 macvtap 绑定插件）；克隆 API 支持注解/标签过滤；对已弃用的 passt 特性开始报错。
- v1.3.0（2024 年 7 月）：HyperV 特性直通；卷迁移（volume migration）与 updateVolumesStrategy；快照/导出 API 升到 v1beta1；偏好支持 vCPU 拓扑 spreadOptions；支持 s390x 架构构建。
- v1.4（2024 年 11 月）：多项功能转 GA——网卡热插拔、Common InstanceTypes、NUMA 映射、GPU/vGPU 分配；网络绑定插件进入 Beta 并新增 managedTap；卷迁移功能可用；libvirt 升级到 10.5.0、QEMU 9.0.0；virt-handler 权限收敛等安全加固。

### 2025

- v1.5（2025 年 3 月）：对齐 Kubernetes 1.32；存储/卷迁移、VM 实时更新（CPU/内存/卷热插拔基础）、网络绑定插件转 GA；按 virtqueue 映射配置 IOThreads 提升 CPU 性能；网卡链路状态动态 up/down；最小权限加固——命名空间管理员不再默认拥有发起热迁移的权限。
- v1.6（2025 年 7 月）：对齐 Kubernetes 1.33，继续规模化与稳定性打磨。
- v1.7（2025 年 11 月）：引入 VMpool（pool.kubevirt.io/v1beta1，含主动/机会式扩缩与自愈策略）；Intel TDX 实验支持、AMD SEV-SNP 实验支持、IBM Secure Execution 升 Beta；通用化迁移优先级；VideoConfig/panic device 等 Beta 特性；移除已弃用的 instancetype v1alpha1/v1alpha2 API。

## 版本 知识点 论文

KubeVirt 没有发表过自研顶会论文，社区文献以官方用户手册、架构文档和 Red Hat 工程博客为主；其技术根基可对应到裸机虚拟化、Linux 热迁移与 Kubernetes 声明式设计的经典公开文献。

- virt-launcher + libvirt/QEMU 集成 -> 每个 VMI 对应一个 virt-launcher Pod，Pod 内由 libvirt 驱动一个 QEMU 进程，把 VM 的生命周期挂到 Pod 生命周期上 -> K. Kivity 等，"kvm: the Linux Virtual Machine Monitor"，Ottawa Linux Symposium，2007（另见 libvirt/QEMU 官方文档）。
- CRD 化的虚拟机 API -> 用 VMI/VM 等 CRD 复用 K8s 的调度、存储、网络与生态（Prometheus、CSI、Multus），替代独立控制平面 -> B. Burns 等，"Borg, Omega, and Kubernetes"，ACM Queue / CACM，2016。
- 在线热迁移 -> 预拷贝内存迁移 + 迁移目标 Pod 编排，支撑节点维护与驱逐策略 -> C. Clark 等，"Live Migration of Virtual Machines"，USENIX NSDI，2005。
- 网络多平面 -> 通过 Multus NetworkAttachmentDefinition 与 SR-IOV/bridge/masquerade 绑定为 VM 提供从默认网络到高性能直通的多网卡栈 -> Multus CNI 与 SR-IOV 官方规范（Multus CNI 文档；PCI-SIG SR-IOV 规范，Intel 等，2008 起至今）。
- 存储：containerDisk 与卷热插拔 -> 镜像以容器盘打包、PVC 经 virtiofs/SCSI 挂载并支持热插拔与卷迁移 -> Kubernetes CSI 规范（Kubernetes CSI Documentation，SIG-Storage，2019 起至今）。

总结：KubeVirt 的核心思想是"用 K8s 原语重新包装成熟虚拟化栈（libvirt/QEMU/KVM）"，属于编排层集成而非虚拟化内核创新，工程上以热迁移、热插拔与机密计算为持续主线。
