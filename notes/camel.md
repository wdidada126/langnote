# Apache Camel

Apache Camel 是一个开源的企业级集成框架（Enterprise Integration Framework），以"消息路由 DSL + 300 多个组件（Component）连接一切协议与系统"为核心能力，让开发者用 Java、XML、YAML 等领域语言声明式地编写数据管道与集成流。GitHub 地址：https://github.com/apache/camel。项目由 James Strachan 于 2007 年发起并捐赠给 Apache 软件基金会，2008 年正式成为 Apache 顶级项目（TLP）。

## 按照年份的更新历史 年份 版本 功能点

演进主线：Camel 3.0（2019 年底）对核心做了大规模模块化重构，随后 2020—2022 年以季度节奏推出 3.x，同时把重心转向云原生——Camel K（Kubernetes 上运行 Camel）、Camel Quarkus、Camel JBang CLI、Kamelets 低代码连接器相继成熟；2023 年 8 月发布分水岭版本 Camel 4.0（Java 17 + Jakarta EE 10 + Spring Boot 3 / Quarkus 3）；此后 4.x 保持每季度一版，逐步建立 LTS 体系（4.4、4.8、4.10、4.14、4.18、4.22），并在 2024—2026 年持续加强默认安全与 AI 集成能力。

### 2020

- 3.1～3.6 系列密集发布：3.4（2020-06）成为 3.x 首个 LTS。
- camel-core 完全去 Spring 化：核心不再依赖 Spring XML，模块拆分为 camel-core-engine、camel-api 等（3.0 奠定）。
- Camel K 1.0 GA（2020 年中）：路由代码直接跑在 Kubernetes/OpenShift 上，支持自动缩减到零实例的开箱集成。
- Camel Quarkus 1.0（2020-08）：极快启动与 GraalVM 原生镜像编译支持。
- camel-kafka-connector 发布：把全部 Camel 组件以 Kafka Connect 连接器形式输出。

### 2021

- 3.7（2020-12，LTS）、3.10、3.11（2021-06，LTS）、3.14（2021-12，LTS）交替演进；2.25.4（2021-05）为 Camel 2.x 最后一版，2 时代结束。
- Kamelets 模型在 Camel K 侧成熟：以"简化版路由做成的可插拔连接器"简化 Kafka 场景的接入。
- YAML DSL 与 route 配置外部化能力增强，健康检查（HealthCheck）、Micrometer 指标持续完善。
- Camel K 支持原生模式（native mode），Quarkus 原生镜像构建集成加深。

### 2022

- 3.15～3.19 逐月小步快跑，全年无停歇；3.20（2022-12，LTS）成为 3.x 收官主线，同步支撑 4.0 的开发起点。
- Spring Boot 2.7、Quarkus 2.x 支持；camel-kamelets 大幅扩充云服务连接器。
- 路由引擎性能与组件测试工具（camel-test-junit5）改进；camel-openapi 相关模块替代旧 swagger 支撑。

### 2023

- 3.21（2023-06，LTS）、4.0（2023-08-14，重大 LTS）：最低 Java 17，javax 全量迁移到 jakarta（JEE 10），官方仅主推 Spring Boot 3 / Quarkus 3 / camel-main 三种运行时；路由引擎性能优化；新组件含 camel-observation（Micrometer Observation）、camel-opensearch、camel-aws2-step-functions、camel-zeebe 等。
- Camel JBang 增强：`camel run --camel-version=`、`camel log`、`camel trace`、`camel cmd send`、K8s manifest 导出；XML DSL 与 YAML DSL 支持内联 bean 声明（camel-xml-io / camel-yaml-io）。
- 4.1（2023-10）、4.2（2023-11）；3.22（2023-12，LTS）作为 3.x 最终 LTS 延续到 2024 年底。

### 2024

- 4.4（2024-02，首个 4.x LTS）：正式支持 Java 21，适配 Spring Boot 3.2 与 Quarkus 3.x。
- 4.5～4.7 补齐 REST/OpenAPI、可观测性能力；camel-catalog 与组件生成工具链持续自动化。
- 4.8（2024-09，LTS）：4.x 第二条 LTS 线，健康检查与微调优改进；3.22.x 于年末结束维护。

### 2025

- 4.10（2025-02，LTS）：RouteBuilder 新增 `customize` lambda 风格配置；Camel JBang 的 modeline 被弃用，推荐改用外部 `application.properties`。
- 4.12（2025-05）：183 项功能与改进；4.14（2025-08，LTS）：新增 `camel-langchain4j-agent`（AI Agent）、`camel-iso8583`（金融报文），Camel JBang 默认切到 JDK 21，新增 `camel test`、路由分组控制与更快的 `camel debug`。
- 4.15（2025-10）、4.16（2025-11）继续季度发布；4.14.x 成为主线 LTS 之一。

### 2026

- 4.17（2026-01）、4.18（2026-02，LTS）、4.19～4.21（2026-04 至 2026-07）。
- 4.22（2026-08，LTS）：官方发布 Camel TUI（30+ 标签页的终端应用，内置 YAML DSL 编辑与 AI 助手）、Camel CLI 一键安装器、camel-ai-tool 统一 AI 工具抽象与内置 MCP 服务器（Camel 路由可被 LangChain4j、Spring AI、OpenAI 等调用）；延续默认安全努力（JEP-290 反序列化过滤器、URI 动态白名单、路径穿越防护、凭据掩码）。当前 LTS 线为 4.18.x 与 4.22.x（4.14.x 同时退役）。
- 4.23（2026-10）已发布，后续版本按季度节奏推进。

## 版本 知识点 论文

说明：Camel 本身没有自研的学术顶会论文，但其立身之基全部来自软件工程领域公开的经典书籍与论文；社区文档也明确标明其设计是对企业集成模式的工程化实现。主要知识点如下：

- 企业集成模式 DSL 化：Camel 把 Message、Channel、Router、Translator 等抽象固化为 URI 端点与路由 DSL -> 机制上是把模式目录变成可组合的处理器链 -> 出处：*Enterprise Integration Patterns*, Gregor Hohpe & Bobby Woolf, Addison-Wesley, 2003（书，即 EIP 圣经）。
- 管道-过滤器路由引擎：路由中每个 EIP 是一个 Processor，逐级处理 Exchange -> 机制上是匿名管道-过滤器架构风格的运行时化 -> 出处：*Software Architecture: Perspectives on an Emerging Discipline*, Mary Shaw & David Garlan, Prentice Hall, 1996。
- 异步消息中间件定位：Camel 的 kafka/AMQP 组件承接大规模日志与事件流 -> 其原型理论来自 Kafka 的分区、多消费者组与顺序持久化日志设计 -> 出处：*Kafka: a Distributed Messaging System for Log Processing*, Jay Kreps, Neha Narkhede, Jun Rao, NetDB Workshop（VLDB 附属研讨会）, 2011。
- Kubernetes 无服务器集成：Camel K 使路由随 Pod 弹性伸缩甚至缩到零 -> 借鉴的是 Borg 的双层调度与 K8s 的声明式资源模型 -> 出处：*Large-scale Cluster Management at Google with Borg*, Abhishek Verma 等, EuroSys, 2015。

小结：Camel 的学术表里没有自己的论文，但它是把 2003 年 EIP 书、消息系统论文（Kafka、Borg/K8s 一脉）真正"代码化"的最完整工程实现之一，集成理论的活体教科书。
