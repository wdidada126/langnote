# beam

https://beam.apache.org/

An advanced unified programming model

[Apache Beam指南](https://blog.csdn.net/vinfly_li/article/details/79396948)

分布式数据处理发展迅猛 –> 新的分布式数据处理技术越来越多 –> Hadoop MapReduce，Apache Spark，Apache Storm，Apache Flink，Apache Apex –> 新技术高性能 , 受欢迎,人们喜新厌旧 –> 业务的迁移 –> 迁移条件: 学习新技术,重写业务逻辑 –> 懒 –> 怎么办 ??
Apache Beam 应运而生
贵族身份:
Apache Beam - 原名 Google DateFlow
2016年2月份成为Apache基金会孵化项目
2017年1月10日正式毕业成为顶级项目
继MapReduce，GFS和BigQuery之后，Google在大数据处理领域对开源社区的又一个超级大的贡献

Apache Beam是大数据的编程模型，定义了数据处理的编程范式和接口，它并不涉及具体的执行引擎的实现，但是，基于Beam开发的数据处理程序可以执行在任意的分布式计算引擎上，目前Dataflow、Spark、Flink、Apex提供了对批处理和流处理的支持，GearPump提供了流处理的支持，Storm的支持也在开发中。

综上所述，Apache Beam的目标是：

提供统一批处理和流处理的编程范式
能运行在任何可执行的引擎之上

## 按照年份的更新历史 年份 版本 功能点

Apache Beam 自 2016 年 2 月进入 Apache 孵化器、2017 年 1 月毕业成为顶级项目，从 2.0（2018）起保持较高发布频率。2020 年以来的演进主线是：统一批流模型持续稳定化、跨语言管道（Portability）成熟、ML 生态（RunInference、MLTransform）成型、Beam YAML 低代码化，以及 2025 年启动的 Beam 3.0 前期工作（Prism 本地 Runner、弃用 Java 8）。

### 2020
- 2.25.0（2020-10）：Splittable DoFn 成为 Java 系 Runner（Direct、Flink、Jet、Samza 等）执行 Read 的默认方式；Python 2 与 Python 3.5 支持移除；KinesisIO、SnowflakeIO 增加跨语言支持；新增 InfluxDB IO。

### 2021
- 2.35.0（2021-12）：Go SDK 支持 MultiMap side inputs；统一跨语言 Transform 的 URN 规范；ParquetIO 默认启用可分裂读取。

### 2023
- 2.51.0（2023-10）：RunInference 新增 KeyedModelHandler，单个 transform 可加载多个模型；支持对用户管道运行 mypy 类型检查。
- 2.52.0（2023-11）：Beam YAML 稳定发布，管道可声明式编写；发布 Java 21 SDK 容器镜像；Python 状态与 side input 缓存默认开启 100MB。
- 2.53.0（2024-01）：新增 NATS IO 连接器（Go）；Java 引入复合 transform 错误处理框架；跨语言管道本地运行不再依赖 Docker。

### 2025
- 2.62.0（2025-01）：Spark Runner 支持流式有状态处理；Python 3.8 进入退役流程。
- 2.64.0（2025-03）：Managed API 覆盖 Iceberg、Kafka、BigQuery 等 I/O 连接器。
- 2.66.0（2025-07）：Prism Runner 对多数使用 direct runner 的 Python 管道默认启用；宣布 Beam 3.0 开发启动（弃用 Java 8）；2.70.0（2025-12）移除已 EOL 的 Python 3.9 支持。

### 2026
- 2.71 至 2.77（2026-01 至 2026-10）：保持约季度级发布节奏，以依赖升级与安全修复为主（如 2.73.0 升级 ActiveMQ、PostgreSQL JDBC 修复多个 CVE），继续为 3.0 铺路。

## 版本 知识点 论文

**论文情况：** Beam 的理论基础直接来自 Google 官方原文《The Dataflow Model: A Practical Approach to Balancing Correctness, Latency, and Cost in Massive-Scale, Unbounded, Out-of-Order Data Processing》（Tyler Akidau、Robert Bradshaw、Craig Chambers 等，PVLDB Vol.8 No.12，2015），即"Dataflow Model VLDB 2015"论文，已核实为 Beam 模型的正规出处；Beam 官方文档明确其模型演进自 MapReduce、FlumeJava 与 MillWheel。2026 年 PVLDB 还刊出续作《The Dataflow Model Revisited》（Akidau 等，VLDB 2026）。

- 窗口（Windowing，滚动/滑动/会话窗） -> 以事件时间为无界乱序数据划窗，使聚合结果在乱序下仍然正确 -> 《The Dataflow Model》（Akidau 等，VLDB 2015）
- 水位线（Watermark） -> 以进度度量表示"事件时间 X 之前的数据已到齐"的估计，控制结果产出时机 -> 《MillWheel: Fault-Tolerant Stream Processing at Internet Scale》（Akidau 等，VLDB 2013）
- 触发器与累积模式（Trigger / Accumulation） -> 控制窗口结果何时发出、多次结果如何相互修正，显式权衡正确性、延迟与成本 -> 《The Dataflow Model》（Akidau 等，VLDB 2015）
- 有界的管道优化与代码生成 -> Google 在数据并行管道上的工程化源头 -> 《FlumeJava: Easy, Efficient Data-Parallel Pipelines》（Chambers 等，PLDI 2010）

总结：Beam 是少数"先有顶会论文、后有开源框架"的模型驱动项目，窗口/水位线/触发器三件套均可在 Dataflow VLDB 2015 中找到原始定义。
