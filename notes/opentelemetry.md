# OpenTelemetry

OpenTelemetry（OTel）是 CNCF 毕业级的厂商中立可观测性框架（API/SDK/协议/Collector），用于对 traces、metrics、logs（以及 profiles 信号）进行插桩、生成、采集与导出。项目主要托管在 https://github.com/open-telemetry/opentelemetry-specification （规范主仓库）与 https://github.com/open-telemetry/opentelemetry-collector （Collector）等多个仓库。OpenTelemetry 于 2019 年 5 月由 OpenTracing（CNCF）与 OpenCensus（Google）合并而成，同年进入 CNCF Sandbox，2021 年 8 月成为 Incubating，2026 年 5 月正式毕业。

## 按照年份的更新历史 年份 版本 功能点

演进主线：先以"规范先行 + 多语言 SDK + Collector"的三足结构立住根基，2019–2020 年打通首版 SDK 与 Collector；2021 年规范 v1.0、OTLP 与 trace/metric 核心进入稳定，转入 CNCF 更高级别；2022 年补齐 logs、拆分 Collector 仓库结构；2023–2024 年让 OTLP 稳定版落地并宣布 Collector 走向 v1；2025–2026 年完成毕业并扩大 profiles、OpAMP、OTel Arrow 等生态组件。

### 2019–2020

- OpenCensus/OpenTracing 正式合并并宣布进入 CNCF Sandbox（2019-05），此后 OpenTracing 于 2022-01 归档、OpenCensus 于 2023-07 归档。
- 2020 年前后：多语言 API/SDK（第一批 alpha/beta 版本）陆续发布，Collector 以 0.x 每月节奏迭代，OpenTracing 兼容 Shims 提供"桥接式"平滑迁移。

### 2021

- 规范 v1.0（2021-02）：trace 与 metric 规范及 OTLP 达成稳定，公开承诺不做不兼容变更；Java、Go 等主流语言 SDK 跟进稳定版。
- Elastic 向项目捐赠 Elastic Common Schema（ECS），Stanza 日志采集 agent 也被捐赠入 Collector，为 logs 数据模型打底。
- 2021-08：项目被批准为 CNCF Incubating 级别。

### 2022

- Collector 正式拆分为 core 与 contrib 两套仓库结构，components（receivers/processors/exporters）体系定型。
- logs 数据模型与 OTLP 日志协议形态稳定，logs SIG 推进文件采集（filelog receiver）路径；profiles 作为第四个信号立项（2022-05 起该 SIG 开始工作）。
- OpenTelemetry Demo 首个正式版本发布（2022-10）。

### 2023

- opentelemetry-proto（OTLP）发布 1.x 稳定版（2023-11 前后），OTLP/gRPC 与 OTLP/HTTP（含 JSON 编码）语法定型，成为事实上的遥测传输标准。
- OpenCensus 仓库全部归档（2023-07-31），迁移故事闭环。

### 2024

- Collector 公布"通往 v1"路线图：明确稳定的分发形态（仅含 OTLP receiver/exporter 的 distro）、Go modules 稳定标准与内部遥测要求。
- 语义约定（Logs、HTTP 等部分）持续按"稳定优先"推进，语义约定进入独立仓库/独立演进通道；OTel Arrow、OpAMP 等传输与自管理组件进入活跃开发。

### 2025

- 启动毕业流程；profiles 信号继续处于 development 阶段，多语言 SDK 在 config、log 等方面逐步补齐；OTel Operator、Weaver 等配套组件扩展。

### 2026

- 2026-05：CNCF 宣布 OpenTelemetry 毕业（据官方为 CNCF 项目活跃度第二，仅次于 Kubernetes）。
- 同年 3 月起 OpenTracing 兼容层被正式标记为 Deprecated（计划最迟 2027 移除），重心全面转向 OTel 原生规范与生态。

## 版本 知识点 论文

先说明论文情况：OpenTelemetry 自身没有自研顶会论文，项目产物以规范/协议/白皮书形式存在。其两条血统源 OpenTracing 与 OpenCensus 也无同行评审论文；理论源头是 Google 的 Dapper 论文（Dapper, a Large-Scale Distributed Systems Tracing Infrastructure，Benjamin H. Sigelman 等，Google 技术白皮书，2010，未正式发表于会议），业内常见的 OpenTracing 规范（Ben Sigelman 主导，无会议版本）与 OpenTelemetry 规范均是它的工程化延续。

核心技术知识点：

- 三层架构（API/SDK/Collector 分离） -> 应用侧与采集侧解耦，保证接口稳定而实现可替换 -> 对应分布式系统分层设计的经典论文 SEDA（Welsh et al., SOSP 2001）。
- OTLP 统一协议（gRPC/HTTP + Protocol Buffers 编码） -> 以单一 wire format 打透 traces/metrics/logs -> 对应 gRPC（基于 HTTP/2 的 RPC 框架，Google 白皮书，2015）与 Protocol Buffers 规范文档。
- 上下文传播与 SpanContext -> 跨进程边界传递 trace id/parent id/baggage -> 对应 Dapper（2010）及 W3C Trace Context 规范文档。
- 采样（head/tail sampling 与自适应采样） -> 在海量遥测下控制成本、保留有价值样本 -> 对应 Dapper 中按概率采样的思想（Dapper, 2010）。
- Resource + 语义约定 -> 用统一元数据让遥测数据跨后端可关联 -> 对应 OpenCensus/OpenTracing 数据模型的工程延续（无独立学术版本）。

一句话总结：OpenTelemetry 没有顶会论文但"论文血统"清晰——把 Dapper 的采样与传播思想，以及 OpenTracing/OpenCensus 两个工程标准合流，最终变成可执行、可互操作的开源规范与工具链。
