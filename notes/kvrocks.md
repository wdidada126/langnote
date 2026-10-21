# kvrocks

sonarcloud的报告我们只作为参考，不作为流程的一部分，clang tidy的报错会block pr的合并。

https://kvrocks.apache.org/

A distributed key value NoSQL database that uses RocksDB as storage engine and is compatible with Redis protocol


https://kvrocks.slack.com/join/shared_invite/zt-p5928e3r-OUAK8SUgC8GOceGM6dAz6w#/shared-invite/email


这是 Kvrocks 进入 Apache 孵化器的第一个 Release, 距离上一个版本也有半年了。里面有挺多有意思的特性，比如类似 MySQL 的 GTID, Kvrocks 也增加了唯一的复制 ID 来解决主从切换过程可能导致数据不一致问题，具体发布日志见: github.com/apache/incubator-kvrocks/releases/tag/v2.1.0

## 按照年份的更新历史 年份 版本 功能点

近年演进主线：Kvrocks 于 2022 年 4 月底进入 Apache 孵化器，2023 年 6 月 28 日毕业为顶级项目（TLP），版本从 2.1.0-incubating 演进到 2.17.0（截至 2026 年 9 月），主线是 Redis 兼容命令覆盖（含 RediSearch 兼容/KQIR 查询引擎）、复制与高可用加固、RocksDB/jemalloc 等依赖升级，以及 kvrocks-controller 不中断运维工具链。

### 2022
- 2.1.0-incubating（2022年8月）：进入孵化器后首个版本；引入类似 MySQL GTID 的库级唯一复制 ID，避免主从切换后数据不一致；异步复制直接基于 RocksDB WAL。

### 2023
- 2.2.0-incubating（2022年11月发布，覆盖至 2023 年初）：命令兼容与内部重构持续推进。
- 2.3.0-incubating（2023年2月）/2.4.0-incubating（2023年4月）：支持 LOAD RDB 加载 Redis 快照、动态调整 Worker 线程数、Namespace 复制、RESTORE 命令；6月28日 ASF 正式宣布毕业为 TLP。
- 2.5.0（2023年7月）/2.5.1（2023年8月）/2.6.0（2023年9月）/2.7.0（2023年12月）：去除 incubating 后缀后连续发版，持续扩展 Redis 协议覆盖，贡献者超过 100 人。

### 2024
- 2.8.0（2024年3月）/2.9.0（2024年7月）/2.10.0（2024年10月）/2.10.1（2024年10月）：社区发布 KQIR 查询引擎（同一引擎同时支持 SQL 与 RediSearch 查询语法），高可用与命令兼容继续增强。

### 2025
- 2.11.0（2025年1月）/2.11.1（2025年2月）/2.12.0（2025年4月）/2.12.1（2025年4月，补丁版）：发布节奏化维护；kvrocks-controller 持续演进（2025年12月发布最新版）。
- 2.13.0（2025年8月）/2.14.0（2025年11月）：继续扩展命令与可观测性。

### 2026
- 2.15.0（2026年2月）：新增 TimeSeries 命令并扩大 TDigest 支持。
- 2.16.0（2026年6月）：依赖升级 RocksDB v11.1.1、jsoncons v1.7.0、jemalloc v5.3.1；Redis 兼容性与可观测性加强。
- 2.17.0（2026年9月）：INFO 支持 JSON 输出、TDIGEST.CDF 命令、可配置客户端输出缓冲区；Hash Field Expiration 结构保留但未启用。

## 版本 知识点 论文

论文情况：Kvrocks 及其前身（源自奇虎 360，2019 年开源，设计受 rocksplicator 与 blackwidow 启发）没有以自身名义发表的数据库论文；其基石是 RocksDB 生态，RocksDB 的空间放大优化发表于 CIDR 2017，而其存储模型建立在 LSM-Tree 经典之上；KV 层之上的 Redis 协议兼容与 Namespace 机制均为工程实现。

- LSM-Tree 存储引擎 -> 将内存 memtable 层层 compaction 落到磁盘，用磁盘容量换内存成本，天然适合以 RocksDB 存放 Redis 数据 -> 《The Log-Structured Merge-Tree (LSM-Tree)》，P. E. O'Neil 等，SIGMOD，1996。
- RocksDB 空间/写放大权衡 -> 借由 RocksDB 的 compaction 策略（含其空间放大优化工作）获得磁盘友好与低开销 -> 《Optimizing Space Amplification in RocksDB》，S. Dong 等，CIDR，2017。
- WAL 异步复制 -> 主从复制直接消费 RocksDB 的 WAL 并附带序号校正，属于日志推送（log shipping）思路 -> 《Notes on Data Base Operating Systems》，J. N. Gray，LNCS 60（Operating Systems: An Advanced Course），1978。
- Redis 协议兼容与 Namespace/哨兵故障转移 -> 工程层面把 RESP 协议、数据结构编码和 Redis Sentinel 集成进来，未见直接对应的经典论文。

总结：Kvrocks 说明了一个国产开源存储的典型路径：像 Redis 一样对外兼容，像 LSM 系统一样对内换性能与容量，其技术根基是 1996 年的 LSM-Tree 与 2017 年的 RocksDB 工程优化论文。