# KubeEdge

KubeEdge 是业界首个云原生边缘计算项目，把 Kubernetes 的编排与调度能力扩展到边缘，提供云边协同、元数据同步、边缘离线自治与 IoT 设备管理。GitHub 地址：https://github.com/kubeedge/kubeedge。项目由华为云于 2018 年 11 月开源并捐赠，2019 年 3 月成为 CNCF Sandbox（首个云原生边缘项目），2020 年 9 月进入孵化，2024 年 10 月（KubeCon NA 2024 宣布）正式毕业，是中国公司捐出的首批 CNCF 毕业项目之一。

## 按照年份的更新历史 年份 版本 功能点

演进主线：KubeEdge 的架构是 CloudCore（云端）+ EdgeCore（边缘代理）+ MetaServer/Mapper（设备），围绕"弱网/弱资源边缘"逐步补齐云边管控（tunnel、令牌与证书）、边缘离线自治、边缘应用生命周期（EdgeApplication/NodeUpgradeJob）与设备接入（Mapper/DMI）。1.9 之前打通基础能力，1.10 起进入规模化与工程化阶段，1.15 开始支持 Windows 边缘节点与 Mapper-Framework，1.18–1.21 聚焦安全、任务 API 重构与可观测性，社区来自 35 个以上国家、110+ 组织（含华为云、DaoCloud、中国联通、ARM 等）。

### 2020–2021（v1.3–v1.9）

- v1.5（2020 年底前后）：简化 Device Mapper 参考架构并抽出 SDK；Modbus Mapper 的 Golang 实现；支持从云端 `kubectl exec` 直连边缘 Pod；新增 keadm debug 子命令用于边缘排障。
- v1.6（2021 年 2 月）：MetaServer 上线（alpha），边缘应用可通过本地 kube-API 端点使用原生 K8s API/CRD；新增云边自定义消息路由（Rule/RuleEndpoint API）；离线自治简化为 Pod 打标 `app-offline.kubeedge.io=autonomy`；新增 OPC-UA Mapper。
- v1.7（2021 年）：CloudCore 支持 Active-Active HA 部署（alpha）；EdgeSite 支持管理边缘上的完整小集群；EdgeMesh 从 EdgeCore 解耦为独立组件；提供 Mapper 开发框架。
- v1.9（2021 年 12 月）：ServiceBus 支持边缘到云的自定义 HTTP 请求路由；CloudCore 可脱离 K8s Master 独立运行并支持 Helm 容器化部署；EdgeMesh 增加 TLS 加密；支持 rpm 包安装（openEuler 等）。

### 2022–2023（v1.10–v1.15）

- v1.10：keadm 新增容器化部署与离线安装子命令（beta init/join/reset）；发布下一代轻量 Edged 预览；推出 Edgemark 大规模性能测试框架；EdgeMesh 支持 QUIC 隧道、UDP 代理与云边/边边 SSH 转发；K8s 依赖升至 1.22。
- v1.13（2023 年 1 月）：统一 Informer 与缓存优化使 CloudCore 内存降低约 40%；所有发布制品（二进制与镜像）数字签名，达到 SLSA L3；K8s 依赖升至 1.23.15；基于 DMI 的 Modbus Mapper；NodeUpgradeJob 支持指定并发的边缘节点滚动升级；提供一致性测试 runner。
- v1.15（2023 年 10 月）：支持 Windows Server 2019 边缘节点与 Windows 容器；Device API 升级到 v1beta1（协议配置改由 CustomizedValue，新增数据面字段）；DMI 数据面 alpha 版与 Mapper-Framework 脚手架（`make generate` 一键生成 Mapper 工程）；边缘支持原生 Static Pod（/etc/kubeedge/manifests）；MetaServer 支持非资源类请求使 Cilium/Calico 等插件可在边缘运行。

### 2024（v1.16–v1.19）

- v1.16（2024 年 1 月）：云端 keadm upgrade 与边缘 NodeUpgradeJob 全面打通（超时、并发、子任务管理）；新增 ImagePrePullJob 批量预拉镜像；keadm 支持 Windows 边缘节点安装；containerd/docker/cri-o/isulad 四种容器运行时兼容测试；EdgeApplication 覆盖字段扩展；DMI 数据面集成 Redis/TDengine。
- v1.18（2024 年 7 月）：RouterManager 支持高可用；CloudHub websocket 增加 node 授权模式（校验节点只能操作自身资源）；设备状态上报；keadm `--set` 支持安装期自定义完整 edgecore.yaml；token/CA/证书代码重构；K8s 依赖升至 1.29.6。
- v1.19（2024 年 10 月）：EdgeCore 支持边缘事件上报（kubectl get events 可见）；NodeUpgradeJob 增加 OTA 升级确认卡点与镜像摘要校验；Mapper 支持设备方法调用与数据写回；mapper 数据面接入 OpenTelemetry；Dashboard 用 Next.js/MUI 重写并升级 API。

### 2025–2026（v1.20–v1.21）

- v1.20.0（2025 年 1 月）：主要进行维护性补丁（edged.rootDirectory 默认值调整为 /var/lib/kubelet 等）与既有能力的连续跟踪。
- v1.21（2025 年 6 月）：新一代 Node Task API（Phase + actionFlow 的状态模型重设计）；NodeGroup 闭环流量控制实现跨边缘区域网络隔离；ConfigUpdateJob 支持云端批量更新边缘 EdgeCore 配置；Dashboard 一键部署并与 kubeedge/keink 项目集成；另有 v1.21.1 等维护版本持续修复。

## 版本 知识点 论文

KubeEdge 有较深学术渊源：其团队在边缘计算与边云协同 AI 方向发表过多篇论文与综述，并有 Sedna（边云协同 AI 框架）等项目对学术社区的正式定义；其余项目本身没有自研顶会论文。

- 云边端协同架构 -> CloudCore/EdgeCore 通过统一的网络协议栈与元数据同步服务把云端能力延伸到边缘 -> Y. Xiong 等，"Extend Cloud to Edge with KubeEdge"，IEEE/ACM Symposium on Edge Computing (SEC)，2018（被视为该项目的奠基论文）。
- 边缘自治与元数据同步 -> EdgeCore 内置轻量 kubelet 兼容层与本地 MetaServer，断网时靠同步与缓存保持应用与 API 自治 -> B. Burns 等，"Borg, Omega, and Kubernetes"，ACM Queue / CACM，2016（说明 Kubernetes 声明式与控制循环模型，KubeEdge 边缘端复用同一模型）。
- 边云协同 AI -> Sedna 定义跨云边的联合推理、增量学习、联邦学习与终身学习框架 -> Z. Zheng 等，"KubeEdge-Sedna v0.3: Towards Next-Generation Automatically Customized AI Engineering Scheme"（arXiv:2304.05985，最初发表于《自动化博览》边缘计算专辑，2022）。
- 边缘横向伸缩研究 -> 围绕 KubeEdge 平台衍生出节点级 HPA 等系统性学术跟进 -> L. H. Phuc 等，"Node-Based Horizontal Pod Autoscaler in KubeEdge-Based Edge Computing Infrastructure"，IEEE Access，2022。

总结：KubeEdge 是"Kubernetes 云原生范式在边缘场景的第一次系统性落地"，学理上以云边协同架构论文为起点，围绕弱网自治、设备接入与边云协同 AI 持续产品化，学术与开源社区互动较深。
