# uniffle


Apache Uniffle (incubating) 是一个通用的Remote Shuffle Service，已经支持Spark和MapReduce框架（Tez框架支持正在研发中）,可以在K8S上部署运行，支持内存 本地盘 HDFS混合存储，提高大Shuffle的稳定性
目前 0.6.1版本 已经release，可以下载使用，欢迎大家使用，star，提issue，刚了解项目想给项目贡献代码的也可以从项目的good first issue入手
https://uniffle.apache.org/download/

## 按照年份的更新历史

Uniffle 源自腾讯 2021 年开源的 Remote Shuffle Service，2022-06 进入 Apache 孵化器，2025-02 毕业成为顶级项目。演进主线：早期（0.6.x–0.7.x）搭齐功能与稳定性；中期（0.8.x–0.9.x）转向生产化与性能（Tez 支持、Netty 传输、堆外内存、Dashboard、Rust 版 Shuffle Server）；近期（0.10.x）转向可运维性与生态兼容。

### 2022
- 0.6.0（2022-10）：进入孵化器后首个发布；优化 Shuffle Server 分配策略；引入可插拔的 SelectStorageStrategy 与 LowestIOSampleCostSelectStorageStrategy；支持 Kerberos 认证的 HDFS。
- 0.6.1（2022-12）：稳定性与性能增强、bug 修复为主。

### 2023
- 0.7.1（2023-07）：修复读取内存数据时应用过期、缓存代理用户 UGI 防内存泄漏、修正 metric 上报逻辑、修复 MR 任务不退出等问题。
- 0.8.0（2023-12）：新增 Apache Tez 支持；引入 Netty 数据传输；改用堆外内存存储 Shuffle 数据；引入集群管理 REST API 与命令行工具。

### 2024
- 0.9.0（2024-07）：引入 Dashboard 控制台；引入 Rust 实现的 Shuffle Server；支持 Spark 3.5；Netty 传输模式达到生产可用。
- 0.9.1（2024-12）：Dashboard 优化；简化 MR/Tez 的 block id 布局限制；修复日志、启动脚本与编译脚本等问题。
- 0.9.2（2025-01）：为满足 Apache 基金会合规更新 NOTICE、LICENSE、DISCLAIMER 等。

### 2025
- 0.10.0（2025-09）：支持 Scala 2.13 构建；K8s Operator 支持为 Shuffle Server 挂载 PVC；服务端引入可动态调整的配置；继续完善 Dashboard 与客户端依赖 shade。

## 版本 知识点 论文

Uniffle 官方没有以自身为主题的学术论文，其核心技术点可对应到 Shuffle 与分布式数据处理领域经典：

- 远程 Shuffle（push 型） -> 把 pull 型 shuffle 改为集中式写入远端聚合存储的 push 模式 -> "MapReduce: Simplified Data Processing on Large Clusters"（Dean、Ghemawat，OSDI 2004）
- 计算引擎与数据交换解耦 -> RSS 以独立服务承载 Spark、MapReduce、Tez 的洗牌数据 -> "Resilient Distributed Datasets"（Zaharia et al.，NSDI 2012）
- 存算分离与弹性存储 -> Shuffle 数据按内存/本地盘/HDFS 分层写入，支持生产环境混合存储 -> "The Snowflake Elastic Data Warehouse"（Dageville et al.，SIGMOD 2016）

总结：Uniffle 的价值在于以独立 Remote Shuffle Service 重造 Spark 类引擎的 shuffle 环节，做法上与 MapReduce 的 shuffle 机制、Spark 的内存容错模型和 Snowflake 的存算分离思想一脉相承。

