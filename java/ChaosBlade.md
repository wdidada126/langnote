# ChaosBlade

关于开源:ChaosBlade从混沌工程实验工具到混沌工程平台

Dingding group (recommended for chinese): 23177705
Slack group: chaosblade-io
Gitter room: chaosblade community
Email: chaosblade.io.01@gmail.com
Twitter: chaosblade.io


## 按照年份的更新历史 年份 版本 功能点

ChaosBlade 2019-03 起由阿里巴巴开源，包含 chaosblade 实验工具与 chaosblade-box 平台；2021-04-28 进入 CNCF Sandbox（至今为孵化级）。2020~2026 的演进主线：故障场景从 OS/容器/JVM 应用扩展到 K8s 与云厂商资源，再到工具链工程化治理（统一编译打包、CI/CD）与 AI 原生能力（Blade AI，基于 LangGraph 的自主韧性测试智能体）。

### 2019-2020（0.x 阶段）
- 0.1~0.5（2019-07~2020-02）：CPU/内存/网络/磁盘/进程等基础资源注入，Dubbo/RocketMQ/Jedis 等应用插件，K8s Pod/Node 实验，网络包重复/乱序/损坏实验。
- 0.6~0.8（2020-05~11）：Pod 文件系统 I/O 实验、端口占用、SSH 执行通道、JVM 异步准备、MongoDB 插件。
- 0.9~0.10（2020-11~2021-03）：arm64 平台支持，Kafka/Elasticsearch/HBase 插件，Redisson/Lettuce 支持。

### 2021
- 1.0.0（2021-03，GA）：生产就绪版本；Servlet 支持自定义状态码（4xx/5xx）；修复容器内 CPU 百分比计算与 JVM 重启后实验报错；配套 chaosblade-operator 1.0。
- 1.2.0（2021-05）：K8s 节点重启/崩溃/污点实验、网络限速实验、停止 kubelet/docker 服务、删除 Job 资源。
- 1.3.0（2021-08）：Kafka/RocketMQ 消息堆积场景。
- 1.4.0（2021-12）：场景与执行器持续扩充。

### 2022
- 1.5.0（2022-01）~1.6.1（2022-06）：OS/容器/中间件故障场景继续扩展，工程改进。
- 1.7.0（2022-09）：时间回拨（time travel）实验；进程 kill/stop 支持 --pid；依赖 sandbox 1.3.4 支持 JDK18；JVM 实验性能优化与插件懒加载；新增 zookeeper/clickhouse 插件。

### 2023-2024
- 1.7.2（2023-05）~1.7.3（2024-01）：Go 升级 1.20；MySQL 插件支持 Sharding-JDBC 4.x；新增 AWS 云资源故障实验（exec-cloud）；K8s operator 修复；CPU 占用等场景修复。
- 1.7.4（2024-07）：例行维护与缺陷修复。

### 2025
- 1.7.5（2025-09）：工程化治理：统一 make OS_ARCH 编译打包并允许 MODULES 裁剪、全面切换 GitHub Actions 发布流水线、修复 40+ issues；exec-jvm 支持 JDK17+、新增 Java 特定异常注入；新增 chaosblade-space-exploration（可观测数据接入与故障空间感知）子项目；明确按月版本与社区治理计划。
- 1.8.0（2025-10）：支持 kubectl-proxy 访问集群；可指定 chaosblade 数据文件路径；exec-os 支持 Windows；引入独立的 OS 插件规范（cpu/memory/disk/network/process/file/script/time）与 CRI 插件规范（容器生命周期/容器内 JVM）；operator 过滤 terminating Pod。

### 2026
- Blade AI（2026-05~09）：blade-ai v0.1.0~v0.7.2 十余个版本快速迭代；2026-06 阿里云峰会开源"自主韧性测试智能体"——自然语言驱动意图澄清、纯规则引擎安全校验与人工确认门、两层注入效果验证与对等的恢复闭环、19 种内置场景以 SKILL.md 插件式扩展。
- 1.8.1（2026-09）：blade-ai 模块并入主干；实现 Kubernetes CRD 定义。
- 1.8.2（2026-10）：CodeQL SAST 安全流水线；grpc 1.83.2 等依赖安全升级；修复 exec-os 静态 tc netem 解析；同日维护线发布 1.7.6。


## 版本 知识点 论文

ChaosBlade 没有对应顶会发表的论文——它是混沌工程方法论的工程化工具，学术与社区文献映射如下。

- 混沌实验统一模型 -> 实验按"目标资源（target）、范围（scope）、故障动作（action）、匹配器（matcher，如 --percent/--count）"四要素声明式定义，由分层 spec 与执行器（exec-os/exec-jvm/exec-k8s 等）解耦实现，统一结果上报 -> "Principles of Chaos Engineering"（Netflix 社区白皮书，2016）。
- JVM 字节码级注入 -> ChaosBlade 通过 javaagent 将 JVM-Sandbox attach 到目标 JVM，在方法调用前后织入延迟/异常/返回值改写逻辑 -> Java Instrumentation API（JSR 163，java.lang.instrument，JCP，2004）。
- 云原生故障注入 -> chaosblade-operator 以 CRD 声明实验并对 Pod/Node/容器注入 -> 声明式 API 与控制循环（Kubernetes 架构文档，CNCF，2015，无论文）。
- 演练闭环与可回滚 -> immortal 实验支持 destroy 回滚与 status 查询验证，体现混沌实验"可终止、可观测"要求 -> "Chaos Engineering: System Resiliency in Practice"，C. Rosenthal、N. Jones 等，O'Reilly，2020。
- 生产级故障注入即测试 -> 在生产/预发环境持续注入故障以验证系统韧性 -> "Failure Injection Testing"，A. Kehayias，Netflix 技术博客，2014。

总结：混沌工程领域本身以白皮书与工业实践文献为主流（这是项目共性而非 ChaosBlade 独有缺失），ChaosBlade 的价值在于把上述方法论落成四要素实验模型、多平台执行器与（2026 年起的）AI 智能体闭环。