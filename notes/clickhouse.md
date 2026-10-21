# clickhouse

使用poco

## 功能
olap

## 源代码仓库

https://github.com/ClickHouse/ClickHouse

https://gitee.com/ClickHouse/ClickHouse
未同步最新代码

https://gitee.com/mirrors/clickhouse
急速下载

cmake组织
c++ 汇编代码

ClickHouse是一个用于联机分析处理(OLAP)的开源列式数据库。 ClickHouse是由俄罗斯IT公司Yandex为Yandex.Metrica网络分析服务开发的。

druid支持
spark

olap dbms
Yandex在2016年6月15日开源了一个数据分析的数据库,名字叫做ClickHouse

更让人惊讶的是，这个列式存储数据库的跑分要超过很多流行的商业MPP数据库软件，例如Vertica。如果你没有听过Vertica，那你一定听过 Michael Stonebraker，2014年图灵奖的获得者，PostgreSQL和Ingres发明者（Sybase和SQL Server都是继承Ingres而来的）, Paradigm4和SciDB的创办者。Michael Stonebraker于2005年创办Vertica公司，后来该公司被HP收购，HP Vertica成为MPP列式存储商业数据库的高性能代表，Facebook就购买了Vertica数据用于用户行为分析。

如何看待yandex开源clickhouse这个列式文档数据库

10月31日，ClickHouse将在亚洲举行第二次线上Meetup。在活动期间，Yandex的ClickHouse开发人员将讨论DBMS的新特性，社区贡献者们也将发表演讲并分享经验（包括来自快手、字节跳动以及青云QingCloud等多位ClickHouse技术专家）。可去活动行相关链接或等待群中直播链接。
17:05    EXPLAIN query in ClickHouse — Nikolai  Kochetov（Yandeх）
17:40    ClickHouse实践和贡献  “from academic to industry”—郑天祺（快手）
18:10    MaterializeMySQL database engine in ClickHouse — 张健（青云QingCloud）--将用中文展示
18:40    关于物化视图你需要知道的事—Denis Zhuravlev（revjet）
19:30   ClickHouse内部实践 —Zhaojie Niu （ByteDance）
20:00    令人惊艳的ClickHouse新功能— Alexey Milovidov（Yandex）

## 按照年份的更新历史 年份 版本 功能点

ClickHouse 2009 年诞生于 Yandex Metrica、2016 年开源，2021 年成立 ClickHouse Inc. 并持续走"月度发布 + 年度 LTS"节奏；近五年主线是：存储与执行细节持续深耕（20.x-21.x，月度化发布常态化）、运维与云化功能补齐（22.x，轻量 DELETE、内置备份恢复）、查询分析器重构与 JSON/Parquet 等新类型落地（23.x-24.x）、向量检索与全文/湖仓全量升级（25.x-26.x）。

### 2020
- 20.3 LTS（2020-03）与 20.8 LTS（2020-08）：全年保持 10+ 个次级版本的月度高频发布节奏，性能常态化优化，LTS 版本为企业提供长周期支持基线。

### 2021
- 21.3 LTS（2021-03）与 21.8 LTS（2021-08）：全年 12 个次版本，持续扩展多指令集（ARM、PowerPC）支持与生态集成，稳定性能持续优化。

### 2022
- 22.3 LTS（2022-03）、22.8 LTS（2022-08）：引入内置 BACKUP/RESTORE 备份恢复能力和轻量级 DELETE（开始实验支持），大幅提升 Kubernetes/云运维下的数据可用性。

### 2023
- 23.3 LTS（2023-03）、23.8 LTS（2023-08）：新查询分析器（Analyzer）逐步成熟、异步 INSERT 打磨与实际并行副本（parallel replicas）机制持续优化，跨集群与数据湖集成能力增强。

### 2024
- 24.3 LTS（2024-03）：新查询分析器成为默认，新 SQL 规范性持续提升。
- 24.8 LTS（2024-08）：Native JSON 数据类型引入，向 JSON 动态字段语义与新分析器组合，为后续半结构化数据能力铺路。

### 2025
- 25.3 LTS（2025-03-20）：长期稳定版本。
- 25.8 LTS（2025-08-28）：向量相似度检索进入 GA，支持二值量化，显著降低内存占用、索引构建与查询延迟。
- 25.10（2025-10-30）：QBit 向量数据类型上线，支持运行时调精度；重构全文倒排索引以支持大规模数据集可溢出磁盘、面向稀疏高频词优化。
- 25.12（2025-12-18）：启用 DeltaLake Change Data Feed 与自动并行副本调度（parallel replicas 自动决策）等实验性能力。

### 2026
- 26.x 系列（26.3/26.8 LTS，26.7/26.9 常规线）：延续月度节奏并行多个版本线，继续完善湖仓（Iceberg 双向集成）、文本/向量检索与运维企业化能力（2026-10 已持续发布 26.9.x 稳定版）。

## 版本 知识点 论文

ClickHouse 有属于自己的顶会经典论文：《ClickHouse - Lightning Fast Analytics for Everyone》（Robert Schulze、Tom Schreiber、Ilya Yatsishin、Ryadh Dahimene、Alexey Milovidov 等，VLDB 2024，PVLDB Volume 17, Issue 12, pp.3731-3744），论文系统阐述了 MergeTree 存储格式、剪枝技术、向量化 SIMD 执行以及 45+ 数据库对比基准，由 CTO Milovidov 在第 50 届 VLDB（2024 广州）现场报告。

- MergeTree 存储模型 -> 按 part 追加写 + 后台异步合并做持续数据变换（TTL/物化视图），本质是类 LSM 思想的列存演绎 -> 《The Log-Structured Merge-Tree (LSM-Tree)》（Patrick O'Neil 等，ACM Acta Informatica 1996）
- 严格列式存储 -> 按列独立读取并按列编码压缩，分析查询只接触需要的列 -> 《C-Store: A Column-oriented DBMS》（M. Stonebraker 等，VLDB 2005）
- SIMD 向量化多核/多节点执行 -> 批处理面向向量布局并压满 CPU 流水线 -> 《MonetDB/X100: Hyper-Pipelined Query Execution》（Peter Boncz 等，CIDR 2005）
- 稀疏主键索引与跳数索引（minmax/bloom）-> 以 8192 行为粒度的主索引 + 粗粒度剪枝极大减少扫描 -> 《Access Path Selection in a Relational Database Management System》（Patricia Selinger 等，SIGMOD 1979）
- 副本与元数据一致性 -> 依赖 ZooKeeper/Keeper 协同复制与 DDL 一致性 -> 《ZooKeeper: Wait-free coordination for Internet-scale systems》（Patrick Hunt 等，USENIX ATC 2010）
- 分布式查询支撑 -> Distributed 表引擎将子任务分发至各节点并行执行再聚合 -> 《Gamma - A High Performance Dataflow Database Machine》（David DeWitt 等，VLDB 1986）

一句话总结：ClickHouse 是把列存、LSM、向量化、分布式 MPP 等经典成果以"极致高性能执行器"的路线工程化推到极限的代表作，并已在 VLDB 2024 上完成自研论文的理论化总结。
