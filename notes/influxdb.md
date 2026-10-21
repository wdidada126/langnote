# influxdb

https://github.com/influxdata/influxdb

go语言写的

InfluxDB是一款专门处理高写入和查询负载的时序数据库，用于存储大规模的时序数据并进行实时分析，包括来自DevOps监控、应用指标和IoT传感器上的数据。

## 按照年份的更新历史（年份 版本 功能点）

近年演进主线：InfluxDB 从 Go 编写、TSM 引擎驱动的单机时序库（1.x/2.x，主打 InfluxQL/Flux），在 2020-11 公布基于 Rust + Apache Arrow + 对象存储的下一代引擎 IOx；2023-04 将 IOx 定版为 InfluxDB 3.0 产品线，2025-04 开源 3 Core/Enterprise 正式 GA，进入 SQL/InfluxQL + Arrow Flight SQL + Parquet 的新一代架构，2026 年保持约每两周一版（至 3.12）的迭代节奏；1.x/2.x 作为长期支持线仍在出补丁。

### 2020
- InfluxDB 1.8（2020-04）：1.x 与 2.0 之间的桥接版本，写入/查询 API 与 2.0 保持兼容，便于平滑迁移。
- InfluxDB 2.0 GA（2020-11-10）：Flux 函数式查询语言；统一 API/CLI/UI（原 Chronograf 并入）；bucket、组织与 token 鉴权模型；tasks 与告警；底层仍为 TSM 引擎。
- 2020-11 官方公布 InfluxDB IOx 设计：Rust 实现、Apache Arrow 列存、以对象存储和 Parquet 为持久层的下一代引擎。

### 2021
- InfluxDB 2.1（2021-11）：influx CLI 拆分为独立仓库；Notebooks、注释与可视化更新；VS Code Flux 扩展。

### 2022
- InfluxDB 2.2（2022-04）：OSS 到 Cloud 的数据复制（技术预览）；SSRF 加固选项（--hardening-enabled）；Flux 升级 0.150。
- InfluxDB 2.4（2022-08）：复制功能转生产就绪；新增 InfluxQL shell（REPL）；Flux 升级 0.171。
- InfluxDB 2.5/2.6（2022-11/12）：UI 更新、fields.idx 增量修改等工程改进。

### 2023
- InfluxDB 2.7（2023-04）：2.x 引擎线的稳定版本，此后 2.7.x 补丁持续维护多年。
- 2023-04-26 官方宣布将开源项目 IOx 定版为 InfluxDB 3.0 产品线（新增 Cloud Dedicated 等），确立 3.x 架构。

### 2025
- InfluxDB 3 Core 与 Enterprise GA（2025-04-15 发布，开源版 3.0.0 于 2025-04-16）：WAL + Parquet 快照的对象存储优先写入路径；SQL 与 InfluxQL 双查询接口（经 Arrow Flight SQL 与 HTTP 返回）；内置 Python Processing Engine；Enterprise 增加高可用与生产规模能力；随后 3.1-3.4 在 5-8 月快速迭代。

### 2026
- InfluxDB 3.9/3.10（2026-04/2026-06）：按月迭代的功能版本。
- InfluxDB 3.12（2026-10-01）：Enterprise 分布式 compaction（beta）；数据库级显式 schema 模式（explicit/implicit）；用户认证与 RBAC 正式 GA；支持直接从对象存储 bulk import Parquet；WAL 缓冲上限开始强制并返回 429。
- 2.x 长尾维护：2.8（2025-12，可选项：token 磁盘哈希）、2.9（2026-05，token 哈希默认开启、备份压缩）；1.x 线亦有小版本（1.13 等，2026 年仍在更新）。

## 版本 知识点 论文

论文情况：截至 2026-10，未检索到 InfluxData 或其与 CMU 合著的 TSM/LSM 主题顶会论文（“2025 年与 CMU Dave 教授团队”一说未能证实），系统设计主要经官方博客与架构文档传达；可确认的相关学术脉络如下。

- TSM（Time-Structured Merge）存储引擎 -> WAL 加按键排序的只读压缩文件、后台合并，本质是 LSM-Tree 的时序化变体 -> O'Neil 等, “The Log-Structured Merge-Tree (LSM-Tree)”, Acta Informatica, 1996。
- 时序浮点压缩 -> TSM 的 float 块编码直接实现了 Facebook Gorilla 的 XOR delta 方案 -> Pelkonen 等, “Gorilla: A Fast, Scalable, In-Memory Time Series Database”, PVLDB 8(3), 2015。
- 早期引擎选型 -> 项目曾顺序尝试 LSM（LevelDB）与 B+Tree（BoltDB）再自研 TSM，体现了写优化与读优化的权衡 -> Comer, “The Ubiquitous B-Tree”, ACM Computing Surveys, 1979。
- 3.x 查询栈 FDAP（Flight/DataFusion/Arrow/Parquet） -> 复用开源列式向量化查询引擎 -> Lamb（InfluxData）等, “Apache Arrow DataFusion: A Fast, Embeddable, Modular Analytic Query Engine”, SIGMOD 2024（工业）；Boncz 等, “MonetDB/X100: Hyper-Pipelining Query Execution”, SIGMOD 2005。
- 高基数与监控负载评测 -> 第三方对 TSDB 的系统性基准 -> Leveau（eXascale Infolab）等, “TSM-Bench: Benchmarking Time Series Database Systems for Monitoring Applications”, PVLDB 16(11), 2023。

总结：InfluxDB 的演进是把 LSM-Tree、Gorilla 压缩、列式向量化等经典数据库成果逐步工程化、再叠加 Arrow 开放生态的产物；其学到 3.x 完成“时序库走向对象存储+向量执行”的架构转身，学术侧仍以官方工程文档输出为主。