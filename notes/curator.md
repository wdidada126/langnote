# curator

https://github.com/edidada/testcurator

zk客户端

dubbo的某个版本用了

dubbo中用了

## 按照年份的更新历史 年份 版本 功能点

近年演进主线：4.x 之后 Curator 只维护单一主线、不做向后移植（从 4.1.0 起只发当前版本）；5.0（2020-05）为破坏性版本，停止支持 ZooKeeper 3.4；此后 5.1~5.4 依次跟进 ZK 3.5/3.6/3.7/3.8，5.9 跟进 3.9.x，内容以异步 DSL、Recipes 稳定性修复和依赖升级为主。截至 2026-10 当前版本为 5.9.0。

### 2020
- 5.0.0（2020-05）：重大破坏性变更：放弃 ZooKeeper 3.4 支持，基于 ZK 3.5+ 最新 API 构建并精简模块。
- 5.1.0（2020-07）：提供独立模块 curator-x-async-modes 的 Java 8 异步 DSL，改进 ZooKeeper 3.6 支持。
### 2021~2022
- 5.2.0（2021-07）/ 5.2.1（2022-03）：缺陷修复与依赖升级。
- 5.3.0（2022-07）：支持 ZooKeeper 3.7。
- 5.4.0（2022-11）：升级至 ZooKeeper 3.8。
### 2023~2024
- 5.5.0（2023-04）/ 5.6.0（2024-01）：常规维护与 ZK 版本跟进修复。
- 5.7.0（2024-06）；5.7.1（2024-10）修补。
### 2025
- 5.8.0（2025-03）：修复 LeaderLatch 重连后 leaderPath 缺失时的恢复问题（CURATOR-724）；客户端关闭后停止重试；ZkPaths.mkdirs 尽量避免多余的 create 调用。
- 5.9.0（2025-07 / 最新的当前版本）：ZooKeeper 依赖升级至 3.9.3+，jackson 升至 2.18.1；修复若干 flaky 测试。

## 版本 知识点 论文

论文情况：Curator 是 ZooKeeper 的 Java 客户端库，无以其为主题的经典学术发表；其核心机制直接对应 ZooKeeper 与分布式锁服务的经典论文。

- CuratorFramework -> 对原生 ZooKeeper 客户端的高阶封装：连接状态监听、RetryPolicy 自动重试、namespace 命名空间隔离、统一连接管理 -> Hunt, Konar, Flavin, Reed, Junqueira, "ZooKeeper: Wait-free Coordination for Internet-scale Systems", USENIX ATC, 2010。
- Recipes（分布式原语） -> 将常见协调问题固化为组件：InterProcessMutex/InterProcessSemaphore 分布式锁与信号量、LeaderLatch/LeaderSelector 选主、Barrier 栅栏 -> Burrows, "The Chubby Lock Service for Loosely-Coupled Distributed Systems", OSDI, 2006（锁服务与选主机制的工程范式来源）。
- 事件与缓存（CuratorCache/TreeCache/PathChildrenCache) -> 用 watch + 本地缓存对齐 ZK 数据，规避"先通知后读"的竞态 -> Lamport, "Time, Clocks, and the Ordering of Events in a Distributed System", CACM, 1978（分布式事件排序的理论基础）。
- 服务发现（curator-x-discovery） -> 基于 ZK 临时节点实现服务注册、发现与负载选择 -> 同上述 ZooKeeper ATC 2010（服务注册即其临时顺序节点模型）。

总结：Curator 本身没有专属论文，读 ZooKeeper ATC 2010、Chubby OSDI 2006 两篇配 Lamport 事件排序经典，即可覆盖其 Framework、Recipes、Discovery 的全部设计来源。
