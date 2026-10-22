# dapr

https://github.com/dapr/dapr

分布式应用运行时

https://dapr.io/

Dapr 是一个可移植的、事件驱动的运行时，它使任何开发人员能够轻松构建出弹性的、无状态和有状态的应用程序，并可运行在云平台或边缘计算中。

discord有社群


[Dapr 简介 - 分布式应用运行时](https://xie.infoq.cn/article/c94eaef7b3e35ad484964be07)

阿里用？

Dapr与C#

## 按照年份的更新历史 年份 版本 功能点

Dapr 由微软于 2019 年 10 月开放，2021 年 2 月发布 1.0 GA，2021 年 11 月进入 CNCF 孵化，2024 年 11 月从 CNCF 毕业。1.10 之后的主线是 Workflow（可持久化长流程）、组件可插拔与安全（mTLS、工作流历史签名），当前线为 1.18（2026-06）。

### 2021
- 1.0（2021-02）：正式 GA；sidecar 通过 HTTP/gRPC 提供状态管理、发布订阅、服务调用、输入输出绑定、Actor 等构建块 API；Kubernetes 侧由 sidecar-injector 自动注入。
- 1.2 至 1.5（2021-05、07、09、11）：转入稳定发布节奏，1.5 后进入 Cloud Native Computing Foundation 孵化（2021-11）。

### 2022
- 1.6 至 1.9（2022-01、04、07、10）：按季度节奏发布四个版本，构建块与组件生态持续扩充。

### 2023
- 1.10（2023-02）：引入 Dapr Workflow（alpha，长时、有状态流程）；发布订阅支持批量发布；弹性（resiliency）策略转正；提供可插拔组件 SDK 与多应用本地运行命令。
- 1.11（2023-06）：Configuration API 转正；新增 alpha 级 Cryptography 构建块（加解密在 sidecar 内完成，应用不接触密钥）；服务调用可访问非 Dapr HTTP 端点。
- 1.12（2023-10）：HTTP 服务调用改为默认流式并转正；Workflow 升级 beta 并增加 Java SDK；状态存储引入事务性 outbox 预览。

### 2024
- 1.13（2024-03）：组件热重载（预览），修改组件不再重启 sidecar；新增低基数 HTTP 服务端指标。
- 1.14（2024-08）：新增 Jobs API 与新控制平面服务 Scheduler；Workflow 历史事件支持链式加密签名，校验失败的工作流被终止。
- 2024-11：CNCF 毕业（graduated project）。

### 2025
- 1.15（2025-02）：Workflow 引擎重写后转正，应用可从零扩容到多副本且任务保持持久；Actor 运行时重实现；Java SDK 增加 Spring Boot 集成。
- 1.16（2025-09）：多应用 Workflow（跨应用调用活动或启动子工作流并保持持久性）；Sentry 支持 JWT 与 OpenID Connect；追踪增加 W3C Baggage 传播。

### 2026
- 1.17（2026-02）：Workflow 版本化（命名版本或补丁，新旧实例各自重放其代码），新增历史保留策略；批量发布订阅转正；CLI 增加工作流与 Scheduler 管理命令。
- 1.18（2026-06）：Jobs API 转正；Workflow 历史签名可配置启用（依赖 mTLS 与 SPIFFE X.509 身份）；Sentry 工作负载身份密钥改用 Ed25519；方向聚焦可持久、可验证的执行（workflows 与 AI agent）。

## 版本 知识点 论文

**论文情况：** Dapr 是由工业界（微软团队，后由 CNCF 社区维护）打造的运行时，本身没有发表在顶会的原始系统论文；其各构建块可对应以下经典学术成果。

- Sidecar 与构建块（building block）组件模型 -> 运行时与应用进程解耦，以本地 HTTP/gRPC 暴露统一 API，组件按可插拔方式替换实现 -> 《Design Patterns for Container-Based Distributed Systems》（B. Burns、D. Oppenheimer，O'Reilly 技术报告，2017）
- 虚拟 Actor（Dapr Actors） -> Actor 不需显式激活，运行时按需放置与恢复，配合提醒（reminder）与定时器实现可靠性 -> 《Orleans: Distributed Virtual Actors for Programmability and Scalability》（S. Bykov 等，Microsoft Research 技术报告 MSR-TR-2014-41）
- 持久化工作流与弹性策略 -> 用事件溯源重放恢复执行状态，外加可声明重试超时、断路 -> 《Life Beyond Distributed Transactions: an Apostate's Opinion》（P. Helland，CIDR 2007）；《Durable Functions: Semantics for Stateful Serverless》（S. Burckhardt 等，Microsoft Research，2021）
总结：Dapr 没有单一顶会论文，但 sidecar、虚拟 Actor、事件溯源等设计都各自对应微服务领域的经典系统论文，是研究模式的工程化产品实现。
