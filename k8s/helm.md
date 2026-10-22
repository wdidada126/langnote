# helm

k8s的apt yum

## 按照年份的更新历史 年份 版本 功能点

Helm 是 Kubernetes 的包管理器，2020 年 4 月从 CNCF 孵化器毕业。近年演进主线：Helm 3 移除服务端组件 Tiller 后按 minor 版本稳定迭代，2022 年正式支持以 OCI 注册表分发 Chart，2025 年 11 月发布六年来首个新主版本 Helm 4，并与 Kubernetes 1 月/4 月/8 月的发版节奏并行推进。

### 2019-2022
- 3.0（2019-11）：移除 Tiller，直接使用 kubeconfig 与 RBAC 操作集群；release 元数据改为以 Secret 存储；支持库 Chart（library chart）。
- 3.4（2020-11）：实验性支持通过 OCI 注册表推送/拉取 Chart。
- 3.8（2022-02）：OCI 注册表分发 Chart 正式 GA。

### 2025
- 3.17（2025-01）：3.x 常规特性版本（3.18 于 2025-05 接续发布）。
- 4.0（2025-11-12，KubeCon NA 发布）：插件体系重构并支持 WebAssembly 插件；post-renderer 改为插件；对新安装默认启用服务端 Apply（SSA）；基于 kstatus 的资源等待；支持按 OCI digest 安装 Chart 以增强供应链安全；多文档 values；Chart 归档可复现/幂等构建；SDK 全面重构（实验性 chart v3 API 在规划中）。

### 2026
- 3.x 收官：3.20（2026-01）、3.21（2026-05）、3.22（2026-09）为 3.x 最后一支特性线；官方博客宣布 Helm 3 修复至 2026-11-11 结束（安全修复 EOL）。
- 4.x：4.1（2026-01-21）、4.2（2026-05-14）、4.3（2026-09-10）相继发布，当前版本为 4.3.1（2026-10-15）。

## 版本 知识点 论文

说明：Helm 没有系统领域顶会论文，工程知识沉淀于 HIP（Helm Improvement Proposal）、官方博客与 changelog；可对照的经典论文主要来自配置管理与软件部署领域。

- Chart 模板渲染 -> 以 Go template 结合 values 文件生成 Kubernetes YAML，实现可变量化复用的声明式配置 -> Bootstrapping an Infrastructure，Traugott 与 Huddleston，USENIX LISA，1998（Puppet 等配置管理工具亦无公认顶会论文）。
- Release 模型 -> 安装/升级/回滚基于存储在集群 Secret 中的版本化 release 记录，依赖 Kubernetes 声明式控制模型 -> Borg, Omega, and Kubernetes，Burns 等，ACM Queue/CACM，2016。
- 分发与供应链安全 -> Chart 以 OCI 制品分发并支持按 digest 安装防篡改 -> 与确定性部署思想一脉相承，见 The Purely Functional Software Deployment Model，Eelco Dolstra，博士论文，乌得勒支大学，2006。
- 服务端 Apply（Helm 4）-> 借助 kube-apiserver 的 SSA 处理字段所有权与多工具管理冲突 -> 无独立经典论文，由 Kubernetes KEP-952 及相关工程文档承载。

总结：Helm 的论文面由上游 Kubernetes 与配置管理经典间接覆盖，项目自身以 HIP 与官方文档为主要知识载体。
