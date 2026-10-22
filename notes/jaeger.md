# Jaeger

Jaeger（发音类似"耶格尔"，德语"猎人"）是 Uber 于 2015 年内部构建、2017 年开源的分布式链路追踪平台，提供 trace 的存储、查询、可视化与服务依赖分析；主代码库为 https://github.com/jaegertracing/jaeger （v2 与 v1 同仓库维护）。出身于 Uber、深受 Dapper 与 Zipkin 影响的 Jaeger 早期原生对齐 OpenTracing 数据模型，2017 年成为 CNCF 第 12 个项目、2019 年 10 月成为 CNCF 毕业项目，此后成为 OTLP 时代最成熟的追踪后端之一。

## 按照年份的更新历史 年份 版本 功能点

演进主线：2017 年 v1.0 起步（OpenTracing 原生 + 多存储后端）；随后十年依次补齐自适应采样、远程存储插件、OTLP 原生接入，并在 2024 年 11 月完成 v1→v2 的架构级跃迁——把 OpenTelemetry Collector 作为运行时底座重写全部组件，2025–2026 年进入 v2 稳定迭代期。

### 2017

- v1.0.0（2017-12）：后端正式 GA；新增 Elasticsearch 存储后端（此前仅 Cassandra）、Prometheus 作为组件默认指标后端、大幅重构 Web UI（虚拟视口技术支持 5 万 span 的超大 trace）。

### 2018

- v1.5 时代（2018 年）：引入自适应采样（adaptive sampling）与远程采样策略下发，SDK 从后端集中获取每服务/端点的采样概率，解决"高流量服务全靠人工调采样率"的问题。
- 存储、部署体系完善：Kubernetes 支持主要由 Red Hat 贡献，Operator 形态逐步成型。

### 2019

- CNCF 毕业（2019-10）：Jaeger 是最早期毕业的一批项目之一；同 年 OpenTracing/OpenCensus 合并消息落地，Jaeger 数据模型继续兼容。

### 2020

- v1.17–v1.21：继续打磨 Badger 本地存储与并发索引器，提供 gRPC Remote Storage 插件接口用于接入自研/第三存储。

### 2022

- v1.35（2022-06）：jaeger-collector 原生支持 OTLP gRPC/HTTP receiver，用户可用 OTel SDK 直接写 Jaeger；1.x 后续版本还引入 Service Performance Monitoring（SPM）等能力。

### 2024

- v1.x 收尾（1.62 等）与 v2.0（2024-11）：v2 以 OpenTelemetry Collector 架构为底座重写全部组件——原生 OTLP、批量处理管道、扩展可复用 OTel 生态；整包仅一个 jaeger 二进制，YAML 按角色配置 all-in-one/query/collector 等。

### 2025

- v2.1–2.22 存储体系推进：Storage v2 接口（存储层内部使用 OTel 语义）逐步落地，官方推动 ClickHouse 作为正式存储后端，Helm Chart 与 OTel Operator 集成、UI 原生 OTel 数据等按路线图推进。
- 与此同时 1.x 仍并行发版（例如 2.10.0/1.73.0、2.11.0/1.74.0 同日发布）为存量用户兜底。

### 2026

- v2.16–2.22（至 2026-10 持续）：采样、存储与 UI 能力持续打磨，1.x 维护行进一步收窄，v2 成为唯一主力。

## 版本 知识点 论文

先说明论文情况：Jaeger 没有自研顶会论文。其理论脉络是 Dapper（Dapper, a Large-Scale Distributed Systems Tracing Infrastructure，Sigelman et al., Google，2010，白皮书未正式发表于会议）与 Zipkin 的开源工程实践；创始人 Yuri Shkuro 的专著《Mastering Distributed Tracing》（Packt，2019）是项目一手权威读物；" adaptive sampling"类学术论文版本也不存在，均以博客/规范形式发布。

核心技术知识点：

- Trace/Span 与跨进程上下文传播 -> 用 trace_id / parent_span_id 贯穿调用链并可关联事件与日志 -> Dapper（2010）。
- 采样机制（head vs tail、远程/自适应） -> 后端按流量实时回算每服务每端点的采样概率，替代静态配置 -> Dapper 的概率采样思想 + Jaeger Adaptive Sampling 博客（Yuri Shkuro, 2018，无同行评审版本）。
- 存储化链路索引（Elasticsearch/Cassandra/Badger） -> 用倒排/范围索引支撑 service/operation/duration/ tag 维度查询 -> Cassandra（Lakshman & Malik, SIGOPS Operating Systems Review, 2010）。
- 异步管道与削峰（Kafka 作为 ingester 与 storage 之间的中转） -> 处理每日数十亿 span 的突发规模 -> SEDA（Welsh et al., SOSP 2001）。
- v2 架构（基于 OTel Collector） -> 把"接收/处理/导出"抽成可插拔组件（pipeline），用统一的 OTel 数据类型对接全部存储与 UI -> OpenTelemetry 规范（官方文档，非论文）。

一句话总结：Jaeger 不是"论文驱动的项目"，而是把 Dapper/Zipkin 追踪模型（Dapper 2010）在大规模生产中工程化、并在 2024 年之后全面拥抱 OpenTelemetry 的追踪后端。
