#linkis

https://github.com/apache/incubator-linkis

https://linkis.apache.org/zh-CN/

Linkis 在上层应用和底层引擎之间构建了一层计算中间件。通过使用Linkis 提供的REST/WebSocket/JDBC 等标准接口，上层应用可以方便地连接访问Spark, Presto, Flink 等底层引擎,同时实现跨引擎上下文共享、统一的计算任务和引擎治理与编排能力。

## 按照年份的更新历史 年份 版本 功能点

Linkis 由微众银行 WeDataSphere 开源（2019 年起在 GitHub 发布 0.x 版本），2021 年进入 Apache 孵化器并发布 1.0.0，2023 年 1 月毕业成为 Apache 顶级项目。演进主线：统一计算中间件 -> 引擎插件化与版本适配 -> 云原生（k8s、Nacos）与治理诊断能力。

### 2021（孵化期）

- 1.0.0（2021-06）：进入 Apache 孵化器后的首个正式版本。

### 2022

- 1.1.0（2022-04）至 1.1.2（2022-07）：孵化期内的引擎与治理能力迭代。
- 1.2.0（2022-09）、1.3.0（2022-10）：1.3.0 为孵化期最后一个大版本。

### 2023

- 毕业：2023-01 从 Apache 孵化器毕业成为顶级项目。
- 1.3.1（2023-01）、1.3.2（2023-04）：Spark 引擎支持提交 jar 包；UDF 支持按 ID 加载；支持多任务固定 EC 执行；Eureka 上报版本元数据；集成 OceanBase 数据源。
- 1.4.0（2023-08）：Hadoop/Spark/Hive 默认版本升级至 3.x；Hive EC 支持并发执行；ECM 重启不再杀 EC（优雅重启）；存储支持 S3/OSS；新增数据源 TiDB、StarRocks、GaussDB；新增 Impala 引擎（实验性）；Spark ETL 支持 hudi/delta。
- 1.5.0（2023-12）：注册中心支持 Nacos；新增 HBase、Nebula、Repl 引擎；支持 Spark/Flink 在 k8s 上提交 jar 任务；Spark 支持 On Yarn Cluster；Entrance HA 与 Linkis Monitor（均实验性）。

### 2024

- 1.6.0（2024-07）：Spring 全家桶升级至最新安全版本；Orchestrator 支持可插拔；结果集支持 ORC/Parquet 存储；Flink 支持 UDF；新增 Doris 引擎；管理台任务看板。

### 2025

- 1.7.0（2025-01）：RPC 支持自动重试；引入 Spring Boot Admin 监控；EC 支持 unhealthy 状态并在空闲时自动退出；ECM 新增容器化模式；LinkisManager 引擎申请异步化。
- 1.8.0（2025-10）：任务事前/事后诊断与 bad job 拦截；数据源展示支持 Ranger，数据源管理支持 Oracle 和 PostgreSQL；支持 Azure 对象存储；新增 OAuth2 认证；修复 JDBC 连 MySQL 等安全漏洞。

## 版本 知识点 论文

论文情况说明：Linkis 是工程型计算中间件产品，无自研顶会论文；其思想对应分布式查询引擎、集群资源管理与批处理系统领域的经典论文。

- 计算中间件/引擎解耦 -> 通过标准接口屏蔽底层引擎差异，实现上层应用与引擎解耦 -> Presto: SQL on Everything（Sethi 等，ICDE 2019）
- 统一计算提交与结果集管理 -> 多引擎统一任务提交与统一结果输出 -> MapReduce: Simplified Data Processing on Large Clusters（Dean & Ghemawat，OSDI 2004）
- 引擎管理与复用 -> EngineConn/ECM 按需启停、复用引擎实例，类似集群资源管理 -> Apache Mesos: A Platform for Fine-Grained Resource Sharing in the Data Center（Hindman 等，NSDI 2011）
- 多租户资源隔离 -> 引擎级资源标签与配额控制 -> Large-scale Cluster Management at Google with Borg（Verma 等，EuroSys 2015）
- 列式结果集存储 -> 1.6.0 起结果集支持 ORC/Parquet -> Dremel: Interactive Analysis of Web-Scale Datasets（Melnik 等，VLDB 2010）

总结：Linkis 把"中间件"思路引入大数据引擎接入层，是计算治理与多引擎联邦方向的代表性工程实践。

