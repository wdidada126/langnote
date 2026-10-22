# Argo CD

Argo CD 是 Kubernetes 的声明式 GitOps 持续交付控制器：以 Git 仓库为期望状态的唯一事实源，持续对比集群实际状态并自动/手动同步（含漂移检测、健康评估与回滚）；主仓库为 https://github.com/argoproj/argo-cd ，隶属 CNCF 毕业的 Argo 项目族（含 Workflows、Events、Rollouts 等）。Argo 由 Applatix 出身、2018 年被 Intuit 收购后成为 Intuit 内部与外部广泛使用的部署系统，2020 年 3 月（Argo 整体）进入 CNCF Incubating，2022 年 12 月项目整体毕业；Argo CD 自 2018 年起集成于 Red Hat OpenShift GitOps，是当前 CNCF 端用户调研中占比最高的 GitOps 方案。

## 按照年份的更新历史 年份 版本 功能点

演进主线：v1.x（2019–2020）确立"Git 为源 + 模板工具（Helm/Kustomize/Jsonnet） + hooks/RBAC/SSO"的 GitOps CD 基本盘；v2.x（2021–2025）补齐通知、ApplicationSet 多集群/monorepo 自动化、日志 RBAC、高水准安全审计等；v3.0（2025-05）开始收紧默认安全与废弃旧配置，进入 3.x 季度化节奏（AppSet UI、PreDelete Hook、Hydrator 等）。

### 2019

- v1.x 系列（2019 年起）：核心控制器稳定为"对比 live/target 差异 + 应用级 sync/rollback"；多源模板（Kustomize/Helm/Jsonnet/plain YAML）与 PreSync/Sync/PostSync hooks、RBAC、OIDC/SSO 组成完整功能面。

### 2020

- v1.5–v1.8：规模与运维性改造（大规模集群下 diff/sync 性能、缓存）、AppProject 等多租户特性继续加固；Argo 整体进入 CNCF Incubating（2020-03）。

### 2021

- v2.0（2021-04）：新增通知框架（Slack/邮件/webhook 触发器）、ApplicationSet 控制器（生态项目 v0.1）、UI 引入 Pod 视图；Image Updater 等 Argo Labs 生态组件同期成型。
- v2.1（2021-08）：ApplicationSet 增加 Matrix 生成器等新生成器，向"一个资源管多集群"演进。

### 2022

- v2.3（2022-01）：ApplicationSet 控制器并入 Argo CD 主套件，随主版本一起发布；多 source 应用等能力推进；日志作为 RBAC 一等资源可开启。
- 2022-12：Argo 项目整体在 CNCF 毕业（含第三方安全审计）。

### 2023

- v2.8/2.9（2023-08/11）：集中开展安全修复与缺陷收尾，AppProject/仓库凭证与集群配置的安全面继续完善。

### 2024

- v2.10–2.12（2024-02/05/08）季度节奏维护；v2.13（2024-11）、v2.14（2025-02）继续升级内置 Helm/Kustomize 并为 v3 完成安全与性能收口。

### 2025

- v3.0 GA（2025-05-06）：低风险的大版本升级——应用追踪默认改为 annotation 方式、细粒度 update/delete RBAC 默认生效（不再继承到子资源）、logs RBAC 默认开启、JSON 日志默认、内置默认 resource.exclusions、彻底移除 argocd-cm 内嵌 repositories 配置。
- v3.1（2025-08）：OCI 制品作为应用源（beta）、客户端 apply→服务端 apply 迁移、Hydrator、UI 参数化 Action 等。
- v3.2（2025-11）：Progressive Sync 增加按部署顺序反向删除（deletionOrder: Reverse）、PR 生成器支持按标题匹配、Hydrator 并行化等。

### 2026

- v3.3 GA（2026-02）：PreDelete/PostDelete hooks 落地、Hydrator 强化、AppProject 细化到 CRD 粒度的集群资源白名单、Redis 凭证卷挂载等；v3.4（2026-05）、v3.5（2026-08）季度节奏继续发布，v3.6 于 2026-11 计划发布（截至 2026-10 处于 RC），内置 Helm 已迭代到 4.x。

## 版本 知识点 论文

先说明论文情况：Argo CD 亦无自研顶会论文。"GitOps" 概念工程源头是 Weaveworks 2017 年的博客文章《GitOps - Operations by Pull Request》（Alexis Richardson 等，无同行评审版本）；后来由 CNCF 组建 OpenGitOps 工作组以白皮书/规范文档推动术语标准化，同样不属于学术论文。

核心技术知识点：

- 声明式 GitOps（pull 型 reconcile） -> 集群状态向 Git 声明收敛，而非 CI 主动 push -> Borg, Omega, and Kubernetes（Burns et al., CACM 2016）中确立的控制循环范式。
- 三方 diff 与上一次同步状态保留 -> 用"上一次同步目标 + 当前 live + Git 期望"三方合并做漂移检测 -> 算法源头为 Myers 差分算法（Eugene W. Myers, An O(ND) Difference Algorithm and Its Variations, Algorithmica, 1986）。
- RBAC 与 SSO/OIDC 多租户 -> AppProject + 角色 + OIDC 组映射授权 -> Role-Based Access Controls（Sandhu et al., ACM TISSEC, 1998）。
- 服务器端 apply / 应用级 CRD 与 hooks 编排 -> 预/后置 Hook 编排 Blue/Green、金丝雀发布 -> 基于 Kubernetes Job 调度语义（无独立论文）。
- ApplicationSet 生成器 -> 用 List/Cluster/Git/Matrix 生成器批量实例化 Application -> 元编程模板的工程实践（无独立论文）。

一句话总结：Argo CD 的知识体系是"GitOps 思想（Weaveworks 2017）+ Kubernetes 控制循环（CACM 2016）+ 传统 RBAC 与 diff 合并算法"的工程集成，学术引用基本都来自其上游与所属社区，而非 Argo 自身发表。
