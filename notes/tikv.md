# tikv

https://pingcap.com/blog-cn/tikv-source-code-reading-1/

Rust
tikv源码

## 按照年份的更新历史

TiKV 是 TiDB 的分布式存储层，版本号与发布节奏跟随 TiDB（每年两个 LTS，主号相同），演进主线：Raft 日志从 RocksDB 剥离到专用 Raft Engine、存储引擎走向 Partitioned-Raft-KV、事务优化（async commit）、多版本扫描提速（MVCC In-Memory Engine），以及配合 TiDB 做计算下推与资源管控。

### 2020 年

- TiKV 4.0（2020-05，随 TiDB 4.0 同步 GA）：Multi-Raft 与大规模集群稳定性打磨；同年 TiKV 从 CNCF 孵化器毕业（早期即进入 CNCF，是最早一批沙箱项目之一）。

### 2021 年

- TiKV 5.0.0（2021-04）：支持事务 async commit；支持 Raft joint consensus 配置变更；GC Compaction Filter 默认开启，降低 GC 的 CPU/IO 消耗；支持日志脱敏；Raft Engine（专用 Raft 日志存储）开始引入。

### 2022 年

- TiKV 6.1.0（2022-06，LTS）：Raft Engine 成为 Raft 日志默认存储引擎，相比用 RocksDB 存 Raft 日志最多降低 40% 写 I/O；引入 TiKV 层粒度流控，替代 RocksDB write stall，减少前台写抖动；TiKV API V2（实验）。

### 2023 年

- TiKV 6.6.0（2023-02）：首次实验引入 Partitioned-Raft-KV，每个 Region 数据独立 RocksDB 实例，同硬件下写吞吐约翻倍。
- TiKV 7.1.0（2023-04，LTS）：Partitioned-Raft-KV 持续增强并接入 TiDB Lightning/BR/TiCDC；资源管控依赖的底层隔离能力完善（资源组机制在 TiDB 侧 GA）。

### 2024 年

- TiKV 8.1.0（2024-05，LTS）：BR 快照恢复加速稳定生效；Raftstore 线程避免快照文件 I/O，提升稳定性；停机速度、线程内存监控等改进。
- TiKV 8.5.0（2024-12，LTS）：引入 MVCC In-Memory Engine（实验），把最近的 MVCC 版本缓存在内存并快速清理旧版本，显著改善频繁更新/长保留版本场景的扫描性能。

### 2025–2026 年

- 8.5.x 持续维护：当前最新为 TiKV 8.5.6（2026-04-14），以 MVCC IME、Partitioned-Raft-KV、Raftstore 稳定性修复为主。

## 版本 知识点 论文

论文情况：TiKV 自身没有独立的同行评审学术论文，其架构与价值主要通过 TiDB 团队论文体现：TiDB: a Raft-based HTAP database（D. Huang 等，VLDB 2020，含 Multi-Raft 存储层设计）；其余内核思想都对应领域经典论文。

核心技术知识点：

- MVCC 多版本 -> 每个键按事务时间戳存多版本，读按快照时间取可见版本，旧版本由 GC（含 Compaction Filter）清理 -> 多版本时间戳并发控制思想源自 D. Reed 的 MIT 博士论文（1978）。
- Multi-Raft 复制 -> 数据按 Region（默认约 96MiB）分片，每个 Region 是一个 Raft 组，由 leader 复制日志、PD 全局调度均衡 -> 《In Search of an Understandable Consensus Algorithm》，Ongaro & Ousterhout，USENIX ATC 2014。
- Raft Engine 日志数据分离 -> 把 Raft 日志从 RocksDB 剥离到 memtable + 追加式日志段构成的专用引擎，减少写放大与 I/O 竞争 -> 无直接对应经典论文，属工程实践。
- Coprocessor 计算下推 -> TiDB 把扫描、过滤、投影、部分聚合下推到 TiKV 的协处理框架在各 Region 内分布式执行，再在 TiDB 层归并 -> 数据分片模型思想源自《Bigtable: A Distributed Storage System for Structured Data》，Chang 等，OSDI 2006。
- 分布式事务 -> 事务模型脱胎于 Google Percolator 的快照隔离式提交，并在此基础上实现 async commit 等优化 -> 《Large-scale Incremental Processing Using Distributed Transactions and Notifications》，Peng & Dabek，OSDI 2010。
- LSM 存储底座 -> 借助 RocksDB（LSM-Tree）承接 KV 与元数据写入 -> 《The Log-Structured Merge-Tree》，O'Neil 等，SIGMOD 1996。

总结：TiKV 本质是把 Raft（复制）、LSM（存储）、Percolator/MVCC（事务）与计算下推组合起来的工程结晶，近六年的版本演进几乎都在围绕写放大、扫描效率与大 Region 稳定性这三大存储内核问题做减法。
