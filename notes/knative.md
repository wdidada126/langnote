# Knative

Knative 是基于 Kubernetes 构建的开源无服务器与事件驱动应用平台，官网 https://knative.dev ，核心代码托管在 GitHub knative 组织下（主仓库 knative/serving 与 knative/eventing，另有 knative/func 函数工具链等），是 Kubernetes 上装机量最大的 Serverless 层，Google Cloud Run 即基于 Knative 构建。项目由 Google 于 2018 年发起，IBM、Red Hat、VMware、SAP 等深度参与共建。归属沿革：2018-2021 年由 Google 自治持有（当时并非 CNCF 托管项目），2021-11-30 Google 提交捐赠申请，2022-03-02 被 CNCF TOC 正式接收为 Incubating 项目，2025-09-11 TOC 投票通过毕业，CNCF 于 2025-10-08 宣布 Knative 成为 Graduated 项目。截至目前它是 CNCF 官方托管且已毕业的项目。

## 按照年份的更新历史 年份 版本 功能点

演进主线：Knative 分三个子平台沿统一节奏发版——Serving 负责"HTTP 触发的自动伸缩容器运行时"（Service/Revision/Route 抽象、缩放至零、灰度流量），Eventing 负责"基于 CloudEvents 的异步事件订阅、路由与投递"（Broker/Trigger/Source 体系），Functions（func CLI）把前两者封装为一等函数开发体验。版本演进分三段：2018-2021 的 0.x 时代快速试错并收敛 API（v1alpha1→v1beta1→v1）；2021-11 发布 v1.0，宣告所有核心仓库稳定、适用于商用；进入 CNCF 后自 2022 起保持每季度发版（1 月、4 月、7 月、10 月第 4 周周二）。近两年（2024-2026）的重点是 TLS/OIDC 安全默认与 EventPolicy 事件授权、Gateway API 网络层演进、EndpointSlice 等基础组件现代化，以及 Functions/MCP 生态的扩展。

### 2020

- v0.14（2020-04）：弃用 v1alpha1 Eventing API，开始清理旧版 API 双轨制。
- v0.17（2020-08）：引入 v1 Eventing API 并移除 v1alpha1，事件模型向 CloudEvents 生态对齐。
- v0.19（2020-11）：移除 Serving 的 v1alpha1 与 v1beta1 API，Serving API 收敛至 v1。

### 2021

- v0.21（2021-02）、v0.22（2021-04）、v0.24~v0.26（2021-06~09）：常规迭代与合规准备。
- v0.23（2021-05）：移除 Eventing v1beta1 API，Eventing API 收敛至 v1。
- v1.0（2021-11-02）：Serving 与 Eventing 全部仓库进入 v1 稳定轨道，发布周期转为约每季度，所有权为 Google（2022 年后才入 CNCF）。

### 2022

- v1.1（2021-12-14）、v1.2（2022-01-25）：v1 轨道前两个小版本，稳定性修补。
- v1.3（2022-03-08）：CNCF 接收为 Incubating 当月发布。
- v1.4~v1.8（2022-04~10）：每季度常规发版，Serving 缩放与 queue-proxy、Eventing 事件投递持续增强与依赖栈更新。

### 2023

- v1.9~v1.12（2023-01~10）：保持每季度发版；最低 Kubernetes 版本随上游逐季抬升（1.24 起）；依赖与安全更新随季进行。

### 2024

- v1.13~v1.16（2024-01~10）：Eventing 的安全性成为主线，先后引入实验性 TLS 支持、OIDC 身份、EventPolicy（谁可向谁发事件/订阅事件的授权策略）与 auth-proxy 组件。

### 2025

- v1.17（2025-01-28）：最低 K8s 1.30。
- v1.18（2025-04-22）：最低 K8s 1.31。
- v1.19（2025-07-22）：最低 K8s 1.32。
- v1.20（2025-10-21）：最低 K8s 1.32，继续安全配置中心化。
- 毕业（2025-09-11，CNCF 于 10 月 8 日宣布）：前置条件包括 Ada Logics 执行的 OSTIF 安全审计、与 TAG Security 完成的自我评估、TAG Runtime & App Delivery 的 General Technical Review；治理上到 2024 年 12 月已把 Trademark、Steering、Technical Oversight 三个委员会合并为单一 Steering Committee，并确立年度选举与维护者生命周期制度。

### 2026

- v1.21（2026-01-27）：最低 K8s 1.33，常规功能与上游依赖更新。
- v1.22（2026-04-28）：最低 K8s 1.34；Eventing 的 auth-proxy 动态查询 EventPolicy，事件类型/事件转换器补齐 EventPolicy；集中 TLS 配置并默认最低 TLS 1.3；OTEL 观测指标补全；IntegrationSource/IntegrationSink 等次级组件扩展。
- v1.23（2026-07-28，当前最新发布）：Serving 支持 generic ephemeral volumes（volumeClaimTemplate）、startup probe 校验与 IPv6 双栈；Eventing 由弃用的 Endpoints 迁移至 EndpointSlice；func 新增 func logs（流式函数日志）与 func clusters（一键创建本地开发集群）命令，MCP server 显著增强；Kafka/RabbitMQ 组件安全修复。
- v1.24（2026-10-27 计划发布）。

## 版本 知识点 论文

Knative 属于工程实践与规范驱动型项目，官方以设计文档驱动迭代，事件模型遵循 CloudEvents 规范，本身没有专属学术论文；其机制可追溯到如下经典论文。

- 缩放至零与请求驱动的自动伸缩 -> Knative Serving 以 queue-proxy 观测的并发请求数为指标驱动自动伸缩器，在无流量时把 Pod 缩到零、请求到达时经 Activator 冷启动以避免长期空载 -> 《Autopilot: Workload Autoscaling at Google》（Peng Huang 等，OSDI 2020），是 Google 内部大规模自动伸缩实践的系统论文。
- Revision 与灰度流量 -> Service 通过不可变 Revision 组织版本，蓝绿/金丝雀发布与回滚就是改 traffic 分流比例，这一"以版本为中心的应用管理"源自 Google 内部集群管理经验 -> 《Large-scale cluster management at Google with Borg》（Abhishek Verma 等，EuroSys 2015），以及综述《Borg, Omega, and Kubernetes》（Brendan Burns 等，CACM 2016）。
- Eventing 事件总线 -> Broker/Trigger 的发布-订阅与内容过滤事件路由实现生产者与消费者解耦，其工业前身是高吞吐分布式消息系统 -> 《Kafka: A Distributed Messaging System for Log Processing and Aggregation》（Jay Kreps、Neha Narkhede、Jun Rao，NetDB@NSDI 2011）。
- Serverless 范式的学术定位 -> Knative 所代表的"函数即部署单元、按需付费、免运维"正是 Serverless 云编程讨论的核心对象 -> 《Cloud Programming Simplified: A Berkeley View on Serverless Computing》（Johann Schleier-Smith 等，UC Berkeley/arXiv 2019；扩展版 Serverless Computing: One Step Forward, Two Steps Back 载 CACM 2021）。

一句话总结：Knative 是把 Google Serverless（Borg 系统上的版本管理与自动伸缩）经验移植为 Kubernetes 声明式 API 与控制器的工程产物，其核心机制（缩放至零、Revision、事件总线）分别能对应 Autopilot、Borg/EuroSys、Kafka 这几篇被广泛引用的经典论文。
