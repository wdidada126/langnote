# vitess

解决方案
京东使用Vitess对大规模数据库服务进行可伸缩的管理，并支持MySQL服务在线扩容。“我们在Kubernetes的容器环境中运行MySQL数据库，并使用Vitess进行可伸缩的集群管理和处理大量复杂的事务数据。”海锋说。

影响
通过Vitess，京东看到了数据库集群的扩展性方面的改进，资源利用率和效率的提高，以及操作和运维职能的自动化也降低了运维和资源成本。

 https://vitess.io/ 



 A database clustering system for horizontal scaling of MySQL 

CNCF



云原生数据库vitess简介



 https://blog.csdn.net/yevvzi/article/details/102935764 





Vitess:这个中间件是Youtube生产在使用的，但是架构很复杂。 与以往中间件不同，使用Vitess应用改动比较大要 使用他提供语言的API接口，我们可以借鉴他其中的一些设计思想。

https://www.zhihu.com/question/352256403/answer/878523206



https://zhuanlan.zhihu.com/p/50608438





https://zhuanlan.zhihu.com/p/26676711





vitess支持分库分表吗？

支持，需要做实验测试

https://blog.csdn.net/weixin_41715077/article/details/103480970

## 按照年份的更新历史

Vitess 2020–2022（约 v8~v13 时期）主要围绕 MySQL 8.0 兼容、VReplication（为 MoveTables/Reshard/Online DDL 提供统一底座）与查询规划器重写推进，本文按官方发布日期只记录可核实版本；自 v22 起改为每半年一个大版本。2018-02 进入 CNCF 孵化，2019-11-05 毕业。

### 2023 年

- v17.0.0（2023-06，GA）：VTTablet settings 连接池默认启用；基于拓扑服务的 Tablet Throttler GA；查询规划与执行引擎重写（虚拟机引擎实验）；支持 Prepare/Execute/Deallocate 等语句；binlog 支持 noblob row image 与 MySQL 8.0 事务压缩。
- v18.0.0（2023-11，GA）：实验性支持分片内外键；查询规划器大改，支持复杂聚合/子查询/派生表；CLI 迁移到 cobra，vtctldclient 全面取代旧 vtctl；免 binlog server 的时点恢复（PITR）。

### 2024 年

- v19.0.0（2024-03）：停止支持 MySQL 5.7；查询兼容性增强：分片 keyspace 支持 AVG()、非递归 CTE、多表 DELETE；Tablet Throttler 仅走 gRPC；重写 Tablet 连接池（无锁栈）与分片哈希、跨分片聚合优化以提升性能；Online DDL 支持锁冲突下的退避重试与强制切换。
- v20.0.0（2024-06）：增强分片 update/delete 兼容性与 Vindex hints；多租户导入（实验，MoveTables --shards/--tenant-id）；放弃捆绑 gh-ost，聚焦自带 Online DDL。
- v21.0.0（2024-10）：实验性原子分布式事务重做上线并实验性支持递归 CTE；引用表（Reference Table）物化命令化；节流器支持多指标；实验 mysqlshell 备份引擎；VTOrc 增加 errant GTID 指标；vexplain 提供执行追踪。

### 2025–2026 年

- v22.0.0（2025-04，GA）：首次按半年节奏发布；prepared statements 管道重写；分片视图 GA；原子分布式事务功能完整；VTOrc 增加 stalled-disk 恢复与半同步监控；gRPC Codec v2 与归一化管线合并带来约 3% QPS 与可观内存分配下降。
- v23.0.0（2025-11，GA）与 v24.0.0（2026-04，GA）：延续半年节奏（截至 2026-10，最新为 v24.0.4 / v23.0.7 维护线），继续打磨查询服务与集群管理。

## 版本 知识点 论文

论文情况：检索官方站点与公开资料，未见 Vitess 以自身为主题的同行评审学术论文（也未找到题述 VLDB 论文），其"论文资产"主要是官方文档、RFC 设计文档与发布说明；技术思想源于 YouTube 自 2011 年起的生产实践，相关经验多见于工程演讲与博客。

核心技术知识点：

- VTGate 分片路由 -> 应用连 VTGate 形如连一个 MySQL，路由层用 Vindex 规则把 SQL 定向到目标分片并在 gate 层聚合跨分片结果 -> 自动分片思想可与《Slicer: Auto-sharding, Request-level Routing and Load Balancing for Datacenter Applications》，Adya 等，OSDI 2016 对照。
- vttablet 连接池与 rowcache -> 把海量应用连接收敛到少量 MySQL 连接，热点行缓存与相同查询合并 -> 属工程实现，无直接经典论文。
- Online DDL / VReplication -> 基于 MySQL binlog 的虚拟流迁移实现近零停机 schema 变更、数据搬移与重分片 -> 思想可与《Online, Asynchronous Schema Change in F1》，VLDB 2013 对照。
- 故障自愈（VTOrc）-> 持续探测 primary 健康并自动转移，识别并隔离 errant GTID 副本防止脑裂 -> 其早期主选举基于租约，租约思想经典为《Leases: An Efficient Fault-Tolerant Mechanism for Distributed File Cache Consistency》，Gray & Cheriton，SOSP 1989。
- 原子分布式事务（v21/v22）-> 跨分片事务经 2PC 协调，配合 VReplication/OnlineDDL 的两阶段提交语义 -> 经典为《The Transaction Concept: Virtues and Limitations》，Jim Gray，VLDB 1981。

总结：Vitess 是"代理层分片 + binlog 流水线 + 强运维自动化"的代表实现，学术著述虽少，但其开源组件（gh-ost、Orchestrator 血统的 VTTablet/VTGate 架构、Vindex 抽象）已成为 MySQL 规模化领域的重要工程参照。