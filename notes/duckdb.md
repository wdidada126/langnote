# duckdb

[远离硅谷、不靠风投！18人团队逆势搞出超人气数据库，CTO一人5年多写了15万行代码](https://www.infoq.cn/news/7jFGduJ3vkkKiV1EPd9b)

分析型关系数据库DuckDB。
DuckDB 的另一个特点就是忠于传统 SQL。虽然 NoSQL 运动仍在蓬勃发展，也有不少人希望使用 Python 和数据帧来查询数据，但Mühleisen及其团队意识到 SQL 并没有本质缺陷，所以并不需要被强行替代。

DuckDB Labs数据库背后的工程师团队身处阿姆斯特丹，远离永远忙碌喧嚣的美国硅谷。

但千万别误以为这里技术落后——阿姆斯特丹数学与计算机科学中心正是全球最受欢迎编程语言 Python 的开发团队所在地。而且 Mühleisen 坦言，走自己的路已经成为 DuckDB 的一项独特优势。

第二家 DuckDB 初创公司、总部位于华盛顿州西雅图的 MotherDuck 开发出了 DuckDB 的无服务器版本，并得到了 Mühleisen 以及 DuckDB Labs 联合创始人兼 CTO Mark Raasveldt 的支持。尽管这家企业已经筹集到 5250 万美元，并将于今年秋季迎来 4 亿美元估值，但 DuckDB Labs 这边却一分钱也没拿。

https://github.com/duckdb/duckdb
Mac电脑下载了

从Redis4.0为了解决 Redis 能支持持久存储的能力，在跟进开源 Redis 的基础上，开始全新架构自研阶段，内部称为 PegaDB，接下来我们简单来梳理下百度内存数据库的十三年沉淀和演进之路。

duckdb
sr还没实现Radix Partitioning HashJoin吧？

https://www.ihnfsa.com/

https://www.ihnfsa.com/database/radix-hash-join/

本文是对 Main-memory hash joins on multi-core CPUs: Tuning to the underlying hardware 论文 Part II 的翻译和解释。
duckdb，c++写的，最近多火，看源码学c++

李国良 huadb借鉴引用了duckdb的部分代码

## 版本version

## 构建工具
cmake

## 语言
c++ 11
## 构建文档
https://duckdb.org/docs/stable/dev/building/overview

git clone https://github.com/duckdb/duckdb.git
cd duckdb
git checkout v1.4.3
make debug


brotli
catch
concurrentqueue
fastpforlib
fast_float
fmt
fsst
httplib
hyperloglog
imdb
jaro_winkler
libpg_query
lz4
mbedtls
miniz
parquet
pcg
pdqsort
re2
ska_sort
skiplist
snappy
snowball
tdigest
thrift
utf8proc
vergesort
yyjson
zstd

## 按照年份的更新历史 年份 版本 功能点

2020-2026 年的主线：DuckDB 是 CWI 团队的单机进程内嵌入式 OLAP 数据库（“分析型 SQLite”），早期（0.1～0.3.x）完成向量化执行与自研存储格式的重写；2022-2023 年补齐扩展生态与 SQL 友好化；2024 年 1.0 做出数据库文件格式长期稳定的承诺并进入 1.x；2025 年起采用隔年 LTS 节奏；2026 年 2.0 引入 Quack 客户端-服务器协议、异步 I/O、VARIANT 与 PEG 解析器，从纯进程内走向可服务化形态。

### 2021

- 0.2.x～0.3.x（2021）：从 MonetDB 派生转向自研的向量化执行引擎重写基本完成，支持读写 Parquet，确立嵌入式分析数据库路线。

### 2022

- 0.5.x～0.6.x（2022）：落地轻量级列存压缩（Lightweight Compression，2022-10 官方博客）；0.6.0 发布于 2022-11-14。

### 2023

- 0.7.0（2023-02-13）：SQL 易用性与 Python 集成增强。
- 0.8.0（2023-05-17）：Spatial 扩展 GA、改进相关性子查询；同期 ADBC 零拷贝接口与 Scalar Python UDF 落地，AsOf Join 在此前后引入。
- 0.9.0（2023-09-26）：CSV 嗅探器增强，配合 H2O.ai db-benchmark 复测保持领先。

### 2024

- 0.10.0（2024-02-13）：支持同时 ATTACH 多个数据库文件。
- 1.0.0（2024-06-03）：宣布数据库文件格式长期稳定承诺（此后老版本可读新文件），JSON 等并入核心扩展，发版节奏规范化。
- 1.1.0（2024-09-09）：引入面向分析优化的 MVCC 新事务模型（Analytics-Optimized Concurrent Transactions）；Delta Lake 原生读取同期 GA。

### 2025

- 1.2.0（2025-02-05）：执行与窗口函数流水线优化、前缀别名等友好 SQL；1.2.x 期间引入 Parquet Bloom Filters 读取与 DuckDB Local UI。
- 1.3.0（2025-05-21，代号 Ossivalis）：新增外部文件缓存、CLI 直接查询数据文件、TRY 表达式、UUID v7、SPATIAL_JOIN 算子与 DICT_FSST 字符串压缩，几乎重写 Parquet 读写器。
- 1.4.0 LTS（2025-09-16，代号 Andium）：启动隔年 LTS 支持制度；数据库文件 AES-256-GCM 静态加密、MERGE INTO、Iceberg 写入、内存表 checkpoint 压缩、全新 k 路归并排序实现。

### 2026

- 1.5.0（2026-03-09）：引入 VARIANT 半结构化类型与新的 PEG SQL 解析器（opt-in）；1.5.3（2026-05-20）推出 Quack 客户端-服务器协议，DuckDB 可作为服务端运行。
- 2.0.0 LTS（2026-10-21，代号 Cinnamon Teal）：PEG 解析器转默认；Quack 协议完善并新增 CONNECT 语句；Parquet/CSV 异步 I/O 提升远程读取；VARIANT 成为一等公民；支持 CREATE TRIGGER、C API v2 与自托管扩展仓库；CLI 推出 agent mode。

## 版本 知识点 论文

自研顶会论文：《DuckDB: an Embeddable Analytical Database》（Mark Raasveldt、Hannes Mühleisen，SIGMOD 2019 demo 论文）首次展示系统；注：常被引用的《Data Management for Data Science: Towards Embedded Analytics》（同作者）实为 CIDR 2020 论文而非 SIGMOD 2020，其提出“嵌入式分析系统”这一系统类别。此后团队仍在 PVLDB/CIDR 持续发表 CSV 解析、运行时可扩展解析器等内核方向论文（以 duckdb.org Library 页收录为准）。

- 向量化执行 -> 以列批次（vector，约 2048 个值）为单位的算子执行替代逐行迭代器，大幅提升 CPU cache 与流水线利用 -> 《MonetDB/X100: Hyper-Pipelining Query Execution》，Peter Boncz、Marcin Zukowski、Niels Nes，CIDR，2005（旧迭代器模型对比可参《The Volcano Optimizer Generator》，Goetz Graefe、Kevin McKenna，ICDE，1993）。
- Morsel-driven 并行 -> 查询切分为细粒度 morsel 任务动态调度到多核，具备 NUMA 感知与负载均衡 -> 《Morsel-Driven Parallelism: A NUMA-Aware Query Evaluation Framework for the Many-Core Age》，Viktor Leis 等，SIGMOD，2014。
- 进程内嵌入式架构 -> 以库形态嵌入宿主进程，消除网络与序列化开销，内存不足时自动落盘外排 -> 《DuckDB: an Embeddable Analytical Database》，SIGMOD，2019（进程内数据库思想可对标《SQLite: Past, Present, and Future》，Kevin P. Gaffney 等，PVLDB 15(12)，2022）。
- 列存轻量压缩 -> 在 Block/segment 级按列自适应选择字典、FSST、位打包等压缩方式，兼顾解压后执行速度 -> 《Integrating Compression and Execution in Column-Store Database Systems》，Daniel J. Abadi 等，VLDB，2006。

总结：DuckDB 的技术内核是 “X100 向量化 + Morsel 并行 + 进程内嵌入式 + 列存轻量压缩”，学术产出以 SIGMOD 2019 demo 与 CIDR 2020 论文为标志并持续至今。
