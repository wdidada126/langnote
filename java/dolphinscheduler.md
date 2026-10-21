# dolphinscheduler

https://github.com/apache/incubator-shardingsphere

## 按照年份的更新历史 年份 版本 功能点

DolphinScheduler 前身 Easy Scheduler 由易观（Analysys）于 2017 年启动，2019 年 3 月开源，2019 年 8 月进入 Apache 孵化器，2021 年 3 月 17 日毕业成为 Apache 顶级项目（ASF 于 2021-04 官方宣布）。近年演进主线：孵化期 1.3.x -> 2.0 去中心化架构重构 -> 3.x 插件化与云原生增强。

### 2020（孵化期）

- 1.3.0（2020-06）至 1.3.4（2020-12）：孵化期最后一个大版本系列，1.3.4 为孵化期收尾版本。

### 2021

- 毕业：2021-03-17 从 Apache 孵化器毕业，成为 ASF 顶级项目。
- 2.0.0（2021-12）：移除 ZooKeeper 依赖，实现去中心化的多 Master 调度架构。

### 2022

- 3.0.0（2022-08）：发布 3.x 大版本，采用全新前端界面，任务与工作流体系进一步模块化、插件化。
- 3.1.0（2022-09）：进入 3.1.x 快速迭代线（持续到 2023-08 的 3.1.8）。

### 2023

- 3.2.0（2023-10）：发布 3.2 大版本系列。

### 2024

- 3.2.1（2024-02）：稳定性修复。
- 3.2.2（2024-07）：修复多个安全漏洞（含 CVE-2024-29831、CVE-2024-43202）。

### 2025

- 3.3.0-alpha（2025-04）、3.3.1（2025-08）、3.3.2（2025-10）：发布 3.3 系列。

### 2026

- 3.4.0（2026-01）、3.4.1（2026-03）：发布 3.4 系列前两个版本。
- 3.4.2（2026-05）：新增 Amazon EMR Serverless 任务插件、gRPC 任务插件（DSIP-90）、通用 OIDC 认证（DSIP-88）、重构工作流串行策略（DSIP-92）。
- 3.4.3（2026-09）：新增定时缺失触发策略（missed fire policy，DSIP-107）。

## 版本 知识点 论文

论文情况说明：DolphinScheduler 是工程型开源工作流调度系统，无自研顶会论文；其核心设计对应工作流调度与分布式系统领域的经典论文。

- DAG 工作流调度 -> 以 DAG 组织任务依赖并进行可视化编排与触发 -> MapReduce: Simplified Data Processing on Large Clusters（Dean & Ghemawat，OSDI 2004）
- 通用数据流编排 -> 声明式数据流 DAG 在分布式执行器上运行 -> Dryad: Distributed Data-parallel Programs from Sequential Building Blocks（Isard 等，NSDI 2007）
- 去中心化调度架构 -> 多 Master 对等节点取代单点与外部 ZooKeeper 依赖 -> Large-scale Cluster Management at Google with Borg（Verma 等，EuroSys 2015）
- 集群资源管理与多租户 -> 多租户与资源隔离思想源自两级调度框架 -> Apache Mesos: A Platform for Fine-Grained Resource Sharing in the Data Center（Hindman 等，NSDI 2011）
- 节点共识与高可用 -> 去中心化后的状态一致性依赖共识协议 -> In Search of an Understandable Consensus Algorithm (Raft)（Ongaro & Ousterhout，USENIX ATC 2014）

总结：DolphinScheduler 将工作流 DAG、去中心化调度与云原生部署结合，是进入 Apache 体系并持续演进的国产开源调度系统代表。
