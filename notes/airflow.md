# Apache Airflow

Apache Airflow 是以 Python 代码定义、调度和监控批处理工作流（DAG）的开源编排平台，代码仓库为 https://github.com/apache/airflow 。项目由 Maxime Beauchemin 于 2014 年在 Airbnb 创建，2015 年开源，2016 年 4 月进入 Apache 孵化器，2019 年 1 月正式成为 Apache 软件基金会顶级项目（TLP），现为数据管道编排领域事实标准之一。

## 按照年份的更新历史 年份 版本 功能点

近年演进主线：2020 年 12 月的 2.0 完成调度器与编程模型重构（TaskFlow API、稳定 REST API、provider 插件化）；2021-2024 年 2.x 以每季度一个 minor 版本推进，先后引入动态任务映射（2.3）、Dataset 数据感知调度（2.4）、deferrable 算子（2.2）与混合执行器（2.10）；2025 年 4 月的 3.0 是迄今最大版本，转向面向服务架构（Task Execution API/Task SDK）、DAG 版本化、资产（Asset）事件驱动调度与 React 新 UI；此后 3.1、3.2、3.3 持续推进人机协同、资产分区与多团队部署。

### 2020

- 2.0.0（2020-12）：全新调度器架构与 DAG 序列化机制；引入 TaskFlow API 函数式编写 DAG；提供稳定 REST API；算子/Hook 等拆分为 provider 包，按需安装。

### 2021

- 2.1.0（2021-05）：引入 Task Group 组织复杂 DAG；连接器类型展示与 UI 改进。
- 2.2.0（2021-10）：引入 deferrable operator（异步挂起式传感器/算子）；支持自定义 Timetable 调度策略。

### 2022

- 2.3.0（2022-04）：动态任务映射（Dynamic Task Mapping），运行期生成 fan-out 子任务；装饰器支持 TaskGroup；序列化与调度细节增强。
- 2.4.0（2022-09）：Dataset 数据感知调度正式发布，任务可宣布产出数据集、下游 DAG 由数据集事件触发。
- 2.5.0（2022-12）：大量质量与易用性改进（"Tick-Tock" 版本），Dataset 事件与调度行为打磨。

### 2023

- 2.6.0（2023-04）：定时表装饰器、deferrable 执行细节与部署工具链（Docker Compose 重写）等改进。
- 2.7.0（2023-08）：参数体系（pytest 参数与 JSON Schema 校验）、DAG 解析与 UI 加强。
- 2.8.0（2023-12）：Python 3.12 支持、元数据库维护 API、通用 SQL Hook 与组件整理。

### 2024

- 2.9.0（2024-04）：Dataset 与 UI 大批增强，跨 DAG 依赖图谱展示改进。
- 2.10.0（2024-08）：多执行器（Hybrid/Multiple Executor）并发使用；DatasetAlias 动态数据集事件；任务实例历史（重试/清理记录可查）；UI 暗色模式；OpenTelemetry Trace 输出；默认启用 Scarf 遥测。

### 2025

- 3.0.0（2025-04）：面向服务架构——Task Execution API 与 API Server（AIP-72）；Task SDK 与稳定创作接口 airflow.sdk；DAG 版本化（AIP-65/66）；调度器托管 Backfill（AIP-78）；Dataset 重命名并升级为 Asset、资产中心语法与外部事件驱动调度（AIP-74/75/82）；Edge Executor（AIP-69）；支持 logical_date=None 的 ML/AI 工作流（AIP-83）；基于 React + FastAPI 的全新 UI；移除 SLA、SubDAG、XCom pickle 等历史特性。
- 3.1.0（2025-09）：Human-in-the-Loop 审批工作流；17 种语言国际化；Deadline Alerts 截止告警；基于 React 的插件体系。

### 2026

- 3.2.0（2026-04）：资产分区（Asset Partitioning）支持细粒度管道编排；多团队隔离部署；同步 deadline 告警回调；Task SDK 与核心持续解耦。
- 3.3.x（2026）：在 3.2 资产分区基础上引入 Partition Mapper 等，单个上游资产事件可扇出到分区化的下游 DAG 运行；当前稳定版为 3.3 系列。

## 版本 知识点 论文

Airflow 无自研或顶会论文，工程知识沉淀在 AIP（Airflow Improvement Proposals）RFC 体系中；相关理论需回溯调度与分布式系统经典文献：

- DAG 编排与调度模型 -> 调度器按拓扑序与优先级在池（Pool）容量内排队执行任务 -> H. Topcuoglu 等，"Performance-effective and low-complexity task scheduling for heterogeneous computing"（HEFT，IEEE TPDS/相关期刊，2002）。
- Task 执行架构解耦 -> 3.0 将任务执行从元数据库直连解耦为 client-server，支持任意环境/任意语言 -> P. Lewis 等，"Ray: A Distributed Framework for Emerging AI Applications"（OSDI 2018）。
- 事件/资产驱动调度 -> 外部消息与数据资产事件触发 DAG -> J. Kreps 等，"Kafka: a Distributed Messaging System for Log Processing"（NetDB 2011）。
- Backfill 与时间语义 -> 按统一 schedule 字段回放历史区间，与流式批处理的窗口语义相关 -> T. Akidau 等，"The Dataflow Model: A Practical Approach to Balancing Correctness, Latency, and Cost in Massive-Scale, Unbounded, Out-of-Order Data Processing"（PVLDB 2015）。
- 传感器与时间等待 -> deferrable operator 将任务挂起至 triggerer 事件循环（AIP-40 工程特性），其协程化 I/O 思想源自 -> M. E. Conway，"Design of a Separable Transition-Diagram Compiler"（CACM 1963，协程概念起源）。

总结：Airflow 的知识体系是工程 RFC 驱动，配以任务图调度、分布式执行框架与消息事件这三条经典文献主线。
