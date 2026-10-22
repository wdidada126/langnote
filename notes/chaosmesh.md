# Chaos Mesh

Chaos Mesh 是面向 Kubernetes 的声明式混沌工程平台，通过 CRD 定义故障实验，覆盖 Pod/网络/IO/内核/JVM/HTTP 等多层注入，并提供 Workflow 编排与 Dashboard。GitHub 地址：https://github.com/chaos-mesh/chaos-mesh。项目源自 PingCAP 为保证 TiDB 弹性而构建的内部混沌平台，2019 年 12 月 31 日开源，2020 年 7 月捐入 CNCF Sandbox，2022 年 2 月成为 CNCF 孵化项目（截至调研尚未毕业）。

## 按照年份的更新历史 年份 版本 功能点

演进主线：Chaos Mesh 的路线是"故障类型不断向上下两层延伸 + 编排能力闭环"。向下从 Pod 级 Chaos 到内核（KernelChaos）与物理机（Chaosd/PhysicalMachineChaos），向上进入应用层（JVMChaos、HTTPChaos）；2.0 引入 Workflow 与 Schedule 构成"实验 -> 编排 -> 调度 -> 状态检查"的完整混沌工程循环；2.5 之后向多集群、可视化与稳定化方向发展，维护节奏进入细粒度补丁与供应链安全维护。

### 2020

- v1.0（2020 年 7 月）：正式 GA 并进入 CNCF Sandbox；支持 PodChaos、NetworkChaos、IOChaos、TimeChaos、KernelChaos、StressChaos 等系统级故障类型；以 CRD 声明实验对象与 Chaos Dashboard 可视化；最初作为 TiDB 的测试平台沉淀而来。

### 2021

- v2.0（2021 年 7 月）：重大重构，控制器与 API 统一；引入 Workflow 编排引擎（串/并/条件分支，设计上参考 Argo Workflow）；引入 Schedule 定时调度实验；新增服务端 HTTPChaos 与应用层 JVMChaos（基于 Java Agent/chaosblade-exec-jvm）；提供面向物理机的独立注入工具 Chaosd；Dashboard 支持创建复杂 Workflow。
- v2.1（2021 年底，2.1.x 补丁延续至 2022 年 3 月）：打磨 Workflow/Schedule 稳定性；增加实验状态、归档与 metric 细化等改进。

### 2022

- v2.2（2022 年 4 月）：新增 AzureChaos（VM 关机/重启/磁盘卸载）与 StatusCheck（应用健康检查不达标时中止实验）；新增 PhysicalMachine CRD 走向物理机混沌；Workflow 新版拖拽 UI（预览）；HTTPChaos 支持客户端注入；引入 memStress 内存压测与 cgroup v2 支持。
- v2.3（2022 年 7 月）：chaos-daemon 中实现 blockchaos（块设备故障，实验）；PhysicalMachineChaos 对齐 Chaosd 能力（限速、延迟等）；命名空间从 chaos-testing 改为 chaos-mesh；实验状态与故障恢复路径增强。
- v2.5（2022 年 11 月）：多集群能力——新增 RemoteCluster 资源与 clusterregistry，可在集群内安装 Chaos Mesh 并跨集群注入/恢复；HTTPChaos 支持 TLS；镜像签名等供应链改进。

### 2023

- v2.6（2023 年 5 月）：稳定性版本；默认部署 Chaos DNS Server（可关闭）；离线 Helm Chart 支持多集群安装；依赖升级至 K8s 1.26。

### 2024–2025

- v2.7（2024 年 9 月）：NetworkChaos 完善 netem/rate 支持；chaos-dns-server 支持亲和性配置；支持远程集群实验状态同步与 Dashboard 子路径部署、values.schema.json 等 chart 规范化；v2.7.3（2025 年 8 月）为对应维护版。
- v2.8（2025 年 9 月）：Helm 支持附加部署额外 K8s 对象；workflow task 节点支持 labels；K8s 依赖升至 1.33 并迁移 Go 1.24；Dashboard 改用 Vite/SWC 构建、State 用 Zustand 替代 Redux；移除 chaosctl；后续 2.8.x（2026 年 2–10 月）密集进行 CVE 修复与依赖升级，并弃用 install.sh（改用 Helm）；截至 2026 年 10 月最新维护版本为 v2.8.5/v2.8.6。

## 版本 知识点 论文

Chaos Mesh 没有发表过自研顶会论文，官方文献以文档、博客与 CNCF 公告为主；用户提到的"Netflix 出身"实为方法论渊源——混沌工程作为实践由 Netflix Chaos Monkey 推广，Chaos Mesh 的 Workflow 设计参考了 Argo Workflow，但项目本身与 Netflix 无代码或人员上的直接传承。

- 陈述式混沌模型 -> 用 CRD 描述故障（selector 定位目标、action 定义动作、duration 控制时长），由 controller-manager 调度 daemon 执行 -> B. Burns 等，"Borg, Omega, and Kubernetes"，ACM Queue / CACM，2016（声明式与控制循环思想的项目载体）。
- 网络故障注入 -> NetworkChaos 基于 Linux Traffic Control 的 netem/tc 实现延迟、丢包、乱序与分区 -> S. Hemminger，"Netem: Emulating real networks in open source"，Ottawa Linux Symposium，2005。
- 内核级故障注入 -> KernelChaos/TimeChaos 依托 eBPF（BCC）与 LD_PRELOAD 装载机制在内核或用户态拦截 syscall 与时间函数 -> eBPF 参考指南（BPF and XDP Reference Guide，Cilium 官方文档，2018–至今）。
- 应用层注入 -> JVMChaos 通过 Java Agent 字节码增强实现方法延迟/返回值篡改/异常抛出，HTTPChaos 以代理方式劫持请求响应 -> Java Platform Debugger/Instrumentation 技术规范（Oracle JDK 文档）与 byteman 等 agent 框架；方法论层面依据 Principles of Chaos Engineering（principlesofchaos.org，2016 起）。

总结：Chaos Mesh 是"声明式 CRD + Linux 系统级注入技术 + Workflow 编排"的混沌工程平台化代表，学理上属于工程范式落地而非原创算法贡献，核心价值在把混沌工程闭环做成 Kubernetes 原生能力。
