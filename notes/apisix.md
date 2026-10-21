# apisix

https://apisix.apache.org/

API Gateway, Ingress Controller, etc.
Apache APISIX provides rich traffic management features like Load Balancing, Dynamic Upstream, Canary Release, Circuit Breaking, Authentication, Observability, etc.

API网关Apache APISIX和Kong的选型对比 - 知乎

[基金交易场景下，如何利用 Apache APISIX 来稳固 API 安全](https://www.infoq.cn/article/3FUgUiSw2fL7Pjv0hrqk)

王晔倞，现任 API7 VP，Apache APISIX Committer。公众号「头哥侃码」作者，曾在好买财富、大智慧、中通服软件、东方购物任职，21 年 IT 从业经验，对技术管理和架构设计有一定的经验。TGO 鲲鹏会上海理事会成员，腾讯云 TVP，QCon 北京 2017 明星讲师，QCon 北京 2018 优秀出品人。

## 按照年份的更新历史 年份 版本 功能点

近六年演进主线：2.x 夯实 etcd v3 动态配置与插件生态（2020-2022），3.x 完成数据面/控制面分离、xRPC 四层扩展与多语言插件体系（2022-10 发布 3.0.0-beta 至今），保持月度级稳定发布。以下时间以 Apache 发布归档和官方博客为准。

### 2020
- 1.4.1/1.5（2020-07/08）：孵化器末期版本，APISIX 于 2020-07 毕业为 Apache 顶级项目。
- 2.0（2020-10）：配置存储从 etcd v2 协议迁移到 v3（仅支持 etcd 3.4+），支持多端口 HTTP/HTTPS 监听，新增 AK/SK（HMAC）、referer-restriction 等插件。

### 2021
- 2.6（2021-05）：支持以 Java、Go 等语言编写自定义插件（Plugin Runner sidecar 体系），完善 Nacos 服务发现。
- 2.10/2.11（2021-09/12）：插件生态与 Ingress Controller 并行快速扩张（2021-10 GitHub 主库贡献者超过 300）。

### 2022
- 2.13/2.15（2022-03/07）：一整年十余个月度小版本，持续增强上游、监控（SkyWalking/OTel/Prometheus）与安全插件。
- 3.0（2022-11）：数据面/控制面分离部署、xRPC 四层协议扩展框架、Consumer Group、内置 gRPC client、ARM64 完整支持、AI 平面（压测 QPS 提升约 30%）、OpenAPI/Gateway API 集成、WASM 运行时。

### 2023
- 3.2-3.7（2023-03 至 11）：Coraza WAF、MQTT 代理、ADC 声明式配置（GitOps）、可观测深化等持续迭代；3.5.0（2023-09）、3.6.0（2023-10）、3.7.0（2023-11）。

### 2024-2026
- 3.9-3.19：按月度惯例发布，持续强化安全（secret 管理）、健康检查与生态插件；当前最新 3.19.0（2026-09-28）。

## 版本 知识点 论文

APISIX 无自研顶会论文。项目由支流科技（深圳，今 API7）团队 2019-06 开源，同年 10 月进入 Apache 孵化器，2020-07 毕业为顶级项目，属于典型的工业界开源项目，技术产出集中在官方文档、博客与 CVE 响应。

- Nginx 事件驱动架构与 Lua 多阶段宿主 -> 基于 OpenResty cosocket 与 phase 钩子实现秒级热更新路由，无需 reload -> C10K 问题（Dan Kegel，1999，技术报告）。
- 动态配置分发（etcd） -> 路由/上游配置经 Raft 一致性日志广播后由数据面热加载 -> Raft（Ongaro & Ousterhout，USENIX ATC 2014）。
- 负载均衡与流量切分 -> 内置一致性哈希、金丝雀发布、动态 upstream -> 一致性哈希（Karger 等，STOC 1997）。
- Wasm 多语言插件运行时 -> 以 proxy-wasm ABI 在数据面执行编译好的插件字节码 -> WebAssembly（Haas 等，PLDI 2017）。

总结：APISIX 的技术底座来自 Nginx 事件模型、Raft 强一致配置面等经典工程与论文成果，社区以工程文档为输出载体、无顶会论文，但已成为国产开源 API 网关的全球头部项目。
