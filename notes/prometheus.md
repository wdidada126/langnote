# prometheus
Prometheus 是目前云原生领域最流行的开源监控解决方案，由 SoundCloud 开发，现为云原生计算基金会（CNCF）毕业项目。

某公司使用
为什么说Prometheus是足以取代Zabbix的监控神器？

陈晓宇
宜信容器云架构师

云计算那些事儿：从IaaS到PaaS进阶

陈晓宇，北航硕士毕业，多年互联网以及能源和金融行业云平台的设计和研发，现任宜信基础研发部容器平台架构师，CSDN博客专家，并参与多个云计算开源软件的代码贡献。参与kubernetes用户大会并担任讲师。
https://prometheus.io/

prometheus mysql

https://github.com/prometheus/mysqld_exporter/releases

prometheus 监控之 mysql 篇（含mysql报警规则）
https://blog.csdn.net/qq_25934401/article/details/82594478

## 按照年份的更新历史 年份 版本 功能点

2020 年至 2026 年间，Prometheus 的演进主线是：TSDB 持续做内存与压缩优化、Agent 模式与 remote write 强化云原生部署形态、2024 年底的 3.x 大版本带来全新 UI 与 UTF-8 支持；自 2.37 起每年选出 LTS。

### 2020 年
- 2.19.0（2020-06）：TSDB Head chunks 支持内存映射（mmap），重启更快，内存占用普遍下降 20–40%。
- 2.20.0（2020-07）：WAL 压缩默认开启；PromQL 新增 group() 聚合器；新增 Docker Swarm、DigitalOcean 服务发现。
- 2.21.0（2020-09）：新增 Eureka、Hetzner 服务发现；Kubernetes SD 支持 EndpointSlices。

### 2021–2022 年
- 2.24.0（2021-01）：HTTP 端点支持 TLS 与 Basic 认证；promtool 可从 OpenMetrics 文件回填历史数据。
- 2.26.0（2021-03）：实验性 exemplar 内存存储，指标可关联链路 trace。
- 2.32.0（2021-12）：实验性 Agent 模式，只抓取并 remote write 转发，无本地存储与查询。
- 2.39.0 / 2.40.0（2022-10/11）：实验性乱序样本摄入（out_of_order_time_window）；实验性原生直方图（native histograms，protobuf 曝光）。

### 2023–2026 年
- 2.45.0（2023-06）：首个 LTS 版本，保证至少一年维护。
- 3.0.0（2024-11-14）：七年来首个大版本：全新默认 UI、默认支持 UTF-8 指标名、Remote Write 2.0、Agent 模式转正（--agent）、自动 GOMAXPROCS/GOMEMLIMIT。
- 3.3.0 / 3.4.0（2025）：原生直方图支持 idelta/irate；OTLP 接收 delta 指标与 NHCB 直方图转换。
- 3.5（2025-07）与 3.13（2026-07）为 LTS；截至 2026-10 最新为 3.15（3.15.1 发布于 2026-10-21）。

## 版本 知识点 论文

论文情况核实：网传的"Prometheus 于 VLDB 2016 workshop 发表论文"不成立——Prometheus 团队没有发表过 VLDB 系列论文。可查证的权威技术文献是同名演讲与 Workshop：Julius Volz、Björn Rabenstein 在 USENIX SREcon15 Europe（2015，都柏林）的 Talk 与 Workshop 材料，以及 Brian Brazil 的 FOSDEM 2016 演讲；学术引用应以 USENIX SREcon 2015 为准。

- Pull 模型与多维数据模型 -> 通过 HTTP 定时拉取、以 label 维度组织数据，思想源自 Google Borgmon -> Borg：Large-scale cluster management at Google with Borg，Verma 等，EuroSys 2015。
- PromQL 查询语言 -> 以即时/区间向量与时序算子建模，无正式论文，形式化探讨见 Brian Brazil 的 PromCon 2016《An Exploration of the Formal Properties of PromQL》。
- TSDB WAL 与时间分片 -> 样本先写 WAL 再按约 2 小时 block 压缩落盘，重启时回放恢复，类似 LSM 顺序写 -> The Log-Structured Merge-Tree，O'Neil 等，VLDB 1996。
- Exemplars 指标关联链路 -> 样本附带 trace_id，实现从指标跳转分布式追踪 -> Dapper：Dapper, a Large-Scale Distributed Systems Tracing Infrastructure，Sigelman 等，Google 技术报告，2010。

总结：Prometheus 是工程驱动而非论文驱动的系统，其设计谱系上溯至 Borgmon，并受益于 LSM、Dapper 等经典工作。
