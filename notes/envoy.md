# envoy
Envoy对libc有要求

c++写的

#### 竟品分析

跟nginx对比

haproxy

上述有社区版本和企业版本

Envoy为什么能战胜Ngnix——线程模型分析篇 

https://www.sohu.com/a/244966023_268033

#### 官方渠道

https://www.envoyproxy.io/

https://github.com/envoyproxy/envoy

.bazelrc

bazel组织的

envoy

centos 7安装

glibc

libstdc++

ctyun安装成功

```
sudo yum install yum-utils -y
sudo yum-config-manager --add-repo https://getenvoy.io/linux/centos/tetrate-getenvoy.repo
sudo yum install getenvoy-envoy  -y
```

## 编译

## 按照年份的更新历史 年份 版本 功能点

近五年（2020-2026）演进主线：确立并维持"每季度一个大版本"的发布节奏（官方 RELEASES 表）；完成 v2 xDS API 到 v3 的整体迁移；QUIC/HTTP3 从实验到 2026 年起正式稳定；proxy-wasm（WebAssembly）扩展体系成型；TLS 安全基线持续升级（含 2026 年默认引入后量子混合密钥交换）。治理上 Envoy 2017-09-13 进入 CNCF 孵化、2018-11-28 毕业（并非孵化中项目）。

### 2019（前奏）
- Envoy 1.10（2019-04）、1.11（2019-07）、1.12（2019-10）：确立季度节奏并延续至今；2018-11-28 为 CNCF 毕业节点。

### 2020
- Envoy 1.14（2020-04-08）：2020 首版；v2→v3 xDS API 过渡推进。
- Envoy 1.15（2020-07-07）/1.16（2020-10-08）：按季度批量演进（gRPC、访问日志与可观测性增强）；WebAssembly（proxy-wasm）扩展点在此期间引入并逐步成熟。

### 2021
- Envoy 1.17（2021-01-11）：v2 xDS 默认 fatal（仅 CLI/runtime 兜底）；废弃 OpenCensus Zipkin 配置，改用原生 Zipkin tracer。
- Envoy 1.18（2021-04-15）/1.19（2021-07-13）/1.20（2021-10-05）：季度节奏持续推进；v2 协议进入退役通道。

### 2022
- Envoy 1.21（2022-01-12）：过渡版本，为移除 v2 做准备。
- Envoy 1.22（2022-04-15）：彻底移除 v2 xDS 协议支持，仅保留 v3（下游如 Emissary 3.x 随此升级）。
- Envoy 1.23（2022-07-15）/1.24（2022-10-19）：季度迭代。

### 2023
- Envoy 1.25（2023-01-18）、1.26（2023-04-18）、1.27（2023-07-27）、1.28（2023-10-19）：全年四版；控制面兼容（如 Istio 自动跟进 Envoy 小版本），无破坏性大重构。

### 2024
- Envoy 1.29（2024-01-16）、1.30（2024-04-16）、1.31（2024-07-19）、1.32（2024-10-15）：全年四版；QUIC/HTTP3 与上游连接管理持续增强。

### 2025
- Envoy 1.33（2025-01-14）、1.34（2025-04-15）、1.35（2025-07-23）、1.36（2025-10-14）：全年四版（1.36 为 2025 年最后一版）；1.36.0 最初发布于 2025-10-14。

### 2026
- Envoy 1.37（2026-01-13）、1.38（2026-04-23）、1.39（2026-07-14）、1.40（2026-10-13）：1.40 起 Bazel 从 WORKSPACE 全面切换到 bzlmod；HTTP/3 与 QUIC（含双向 mTLS、下游/上游）宣布稳定；TLS 默认加入后量子混合密钥交换 X25519MLKEM768；新增路由后置扩展点（post-match refine/drop/synthesize）与 ORCA 负载感知就近选择（load_aware_locality）。

## 版本 知识点 论文

论文情况：Envoy 项目本身没有顶会论文（xDS、proxy-wasm 等以工程规范与官方文档形式发布）；以下知识点引用与其机制对应的经典学术文献。

1. 事件驱动线程模型 -> 每个 worker 独立事件循环完整跑 filter 链，近无锁跨线程数据移动，性能超越 Nginx 一类多进程模型 -> SEDA: An Architecture for Well-Conditioned, Scalable Internet Services，Matt Welsh、David Culler、Eric Brewer，ACM SOSP，2001。
2. 分布式追踪与可观测性 -> 请求级 stats/tag 与 tracing 上报（Sigelman 等提出的追踪模型被 Envoy tracing 借鉴） -> Dapper, a Large-Scale Distributed Systems Tracing Infrastructure，Benjamin Sigelman 等，Google 技术报告，2010。
3. TLS 安全基线 -> mTLS/SNI/证书校验，2026 起 TLS 默认加入后量子混合 X25519MLKEM768 -> TLS 1.3，RFC 8446，IETF，2018；后量子 KEM 参考 NIST FIPS 203 (ML-KEM)，2024。
4. xDS 热更新与控制面一致性 -> listener/cluster/router/secret 通过 gRPC 双向流推送，以 nonce/version ACK 保证收敛，ADS 聚合保证资源排序一致 -> 无顶会论文，属自研工程协议（规范见 Envoy 官方 xDS 文档）。
5. proxy-wasm 扩展 -> 以 WASM 字节码在 filter 链中安全热加载第三方逻辑（C++/Rust SDK） -> 无顶会论文，以 proxy-wasm ABI 规范为准。

总结：Envoy 把 SEDA 式事件驱动数据面、xDS 动态配置与 WASM 可扩展性三件事做成了事实标准，学术上虽无顶会论文，但其工程规范（xDS、proxy-wasm）已成为 Istio/Envoy Gateway 等生态的公共基础设施。
