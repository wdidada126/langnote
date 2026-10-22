# Flux CD

Flux 是面向 Kubernetes 的开放可扩展持续交付工具集，由 GitOps Toolkit（一套 controller-runtime 控制器与 CRD API）组成。GitHub 仓库为 fluxcd/flux2，2016 年 7 月起源自 Weaveworks，2019 年进入 CNCF Sandbox，2021 年 3 月达到孵化级别，2022 年 11 月 30 日毕业（第 18 个毕业的 CNCF 项目）。

## 按照年份的更新历史

演进主线：Weaveworks 的 Flux 1.x（遗产线）在 2020 年前后奠定 GitOps 概念与拉式部署模型；2020 年 4 月起社区用 controller-runtime 和 CRD 从零重写，即 Flux v2（GitOps Toolkit 0.x 预发布）；2021-2022 年两条线并行、1.x 逐步退役；2023 年 Flux 2.0 GA 后进入 2.x 小版本节奏，按 Kubernetes 发布节奏每年约三个 minor 版本。

### 2016-2019
- Flux 1.x（2016）：Weaveworks 为自身部署可预测性构建的首版工具，催生 GitOps 术语。
- Flagger（2018 诞生）：配套渐进交付子项目。
- 进入 CNCF Sandbox（2019-07-15）。

### 2020
- Flux 2 决定重写（4 月）：改用 controller-runtime、拆分为专职控制器与 CRD API。
- Flux 1.x 进入维护模式（10-06）：仅关键缺陷与安全补丁；GOTK 组件发布 Alpha。

### 2021
- 进入 CNCF 孵化（03-12）；与 Flux 1 达成特性对齐（02-18），镜像自动化进入 Alpha。
- Flux 1 被 v2 取代（06-30）：GOTK 全部组件达到 Beta、生产可用；旧线仅收 CVE。

### 2022
- OCI Artifact 支持（2022）：Helm 图表与清单可存入容器镜像仓库。
- Flux 1.x 及 helm-operator 归档（11-01）；毕业公告（11-30）；v2 CLI 0.x 发布候选、承诺向后兼容。

### 2023
- v2.0.0 GA（07，7 月 5 日达成）：GitRepository/Kustomization/Receiver 等 API 升级为 stable，控制器支持分片与横向扩展，集成 AWS/Azure/GCP Workload Identity 免密认证，满足 SLSA Build Level 3。
- v2.1.0（09）：Git push options/refspec/Gerrit/HTTP 与 SOCKS5 代理；SSA 注解新增 IfNotPresent、Ignore 策略；DataDog 通知；监控栈迁移到 kube-state-metrics 自定义资源指标。
- v2.2.0（12）：helm-controller 调解模型重构（pending-* 状态恢复、Helm 测试）；对象级 drift detection 与按字段忽略；Gitea 引导；Cosign keyless 验证校验 issuer。

### 2024
- v2.3.0（05）：Helm API 商用 GA（HelmRelease v2、HelmChart/HelmRepository v1）；新增 .spec.chartRef 引用 OCIRepository；支持 Notation 签名验证；Terraform provider 重构并兼容 OpenTofu。
- v2.4.0（09-30）：S3 兼容存储的 Bucket 源 API 达到 GA；继续打磨通知与镜像自动化。

### 2025
- v2.5.0（02-20）：将 CEL（Common Expression Language）集成进控制器，支持自定义健康检查与 webhook receiver 等。
- v2.6.0（05-29）：OCIRepository API 升为 v1（GA），OCI 产物命令转正；支持镜像摘要 pinning、对象级 Workload Identity、sparse checkout。
- v2.7.0（09-30）：镜像自动化三 API（ImageRepository/ImagePolicy/ImageUpdateAutomation）转 GA；新增 ExternalArtifact 与 ArtifactGenerator（source-watcher 组合/拆分源）；OpenTelemetry 追踪；ConfigMap/Secret 引用变更监听；旧 beta API 移除并提供 flux migrate 迁移。

### 2026
- v2.8.x（2026 上半年）：回归上游 Helm（最终回到 v4.2.x），CVE 修复与依赖升级，GCP 主权云镜像仓库支持。
- v2.9.0（06-30）：Flux CLI 插件系统（flux plugin）；SSA 字段级忽略规则；SOPS 支持 Age 后量子算法；Git SSH key 签名与验证；ArtifactGenerator 路径模式发现 monorepo；无 Secret 的 OIDC webhook Receiver；此后 2.9.4-2.9.6 持续修补。

## 版本 知识点 论文

Flux 没有正式的学术顶会论文；GitOps 概念源自 Weaveworks 2017 年前后的系列文章（作者 Alexis Richardson 等，行业文献），而其控制器架构与 reconciliation 循环可追溯至 Kubernetes 及 Google 集群管理系统的经典论文。

- GitOps Toolkit 控制器套件 -> 用声明式 CRD + 控制循环持续将集群状态向 Git/OCI 中的期望状态收敛 -> Large-scale Cluster Management at Google with Borg（Abhishek Verma 等，EuroSys，2015）。
- GitOps 拉式部署模型 -> Agent 在集群内轮询变更并自应用（actions on pull request 的自动化） -> GitOps: A Path to More Self-Service IT（Alexis Richardson，Weaveworks 企业博客，2017 年前后，行业文献）。
- 控制器分片与多集群扩展 -> v2.0 引入 sharding 与横向扩展，hub-spoke 模型管理与 AWS/Azure/GCP 统一 -> Omega: Flexible, Scalable Schedulers for Large Compute Clusters（Malte Schwarzkopf 等，EuroSys，2016）。
- Flagger 渐进交付 -> 金丝雀/蓝绿发布由指标分析自动推进或回滚 -> Canary Release（Martin Fowler，martinfowler.com 与 Danilo Sato，行业文章，2014）。
- OCI Artifact 与供应链验证 -> 用容器仓库取代 Git 存储，配合 Cosign/Notation 验签与摘要 pinning -> SLSA 供应链安全等级规范（OpenSSF/Google，2021，行业规范）。

总结：Flux 把 GitOps 的声明式控制循环产品化为可分片、可扩展、可验证的控制器套件，工程模式可与文化源流分别对应 Borg/Omega 与 GitOps 行业文献。
