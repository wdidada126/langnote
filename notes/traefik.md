# Traefik

Traefik（旧名 Træfik）是一个用 Go 编写的云原生反向代理/边缘网关，强调"自动服务发现、动态可热更新的路由"，支持 Docker、Kubernetes（含 Gateway API）、Consul、Nomad、ECS 等多类 provider，具备自动 TLS、中间件链、HTTP/3 等能力；主仓库为 https://github.com/traefik/traefik 。项目由 Emile Vauge 于 2015 年发起，公司侧由 Containous 孵化（2020 年更名 Traefik Labs）；需要说明的是，Traefik 常被列入 CNCF 云原生全景图的 Service Proxy 分类，但它并不是 CNCF 托管项目（2017 年曾向 CNCF TOC 做社区演示、其后申请未获接纳），区别于本系列其余 CNCF 毕业项目。

## 按照年份的更新历史 年份 版本 功能点

演进主线：2016 年 1.0 完成反向代理基本盘；2019 年 2.0 重构为 Router/Service/Middleware 三段式声明式模型并保持每个 provider 与 CRD 及时演进；2020—2024 的 2.x 逐步引入插件（Pilot）、UDP/HTTP3 等新协议；2024 年 4 月发布 3.0，随后 Gateway API 在 3.1 达到生产就绪，3.2–3.7 持续按六大功能线（安全、观测、协议、自动化、扩展性、云原生集成）迭代。

### 2016

- v1 基本盘：以 Let's Encrypt 自动化证书、多 provider 发现与零配置一键反代起家，尚无 2.x 的路由三层模型。

### 2019

- v2.0 GA（2019-09）：引入 Router/Service/Middleware 三层新概念，HTTP/TCP 路由与中间件以声明式动态配置驱动；同系公司顺势发布基于 Traefik 2 的服务网格 Maesh。

### 2020

- v2.3（2020-10）：实验性引入 UDP 支持；原生插件机制（以 Pilot 生态承载 Wasm 之前一代的扩展点）落地。

### 2021–2023（2.4–2.10）

- 2.5–2.9 期间陆续引入 HTTP/3（QUIC）与 Tailscale 等实验特性，2.x 各 minor 持续打磨路由、观测与稳定性。

### 2024

- v2.11（2024-02）作为 2.x 最后一个 minor，安全支持延续到 2026-09。
- v3.0 GA（2024-04-29）：支持 WebAssembly（WASM）插件、原生 OpenTelemetry（metrics/traces 走 OTLP）、Kubernetes Gateway API beta 支持、SPIFFE、Tailscale TLS、gRPC-Web，配套完成 Router 规则语法与 K8s Ingress API Group 的迁移指南。
- v3.1（2024-07）：Gateway API provider 达到生产就绪；v3.2（2024-10）跟进 Gateway API 标准演进。

### 2025

- v3.3（2025-01）、v3.4（2025-05）、v3.5（2025-07）按季度节奏发版，围绕规则引擎、观测与安全细节打磨；v3.6（2025-11）延续 6 个月主动支持模型。

### 2026

- v3.7（2026-05）发布：为当前最新 minor；同年上半年集中处理了 Gateway API 路由身份碰撞漏洞（CVE-2026-71327，3.6.25/3.7.10 修复）与 BasicAuth 时序旁路（CVE-2026-32595 相关）等安全修复。
- 目前尚未有官方 v4 计划，v3.x 仍是主干。

## 版本 知识点 论文

先说明论文情况：Traefik 没有自研顶会论文，其技术文档是反向代理功能事实标准的主要载体；关联"经典度"最高的是反向代理/负载均衡与网关数据面这层系统学论文。

核心技术知识点：

- 声明式动态配置（providers + 热更新） -> 配置发现即订阅（Docker/K8s/Consul 变化自动生成 Router） -> 对应 controller/reconcile 范式的经典论述 Borg, Omega, and Kubernetes（Burns et al., CACM 2016）。
- Router/Service/Middleware 三段式（管链） -> 中间件按责任链顺序纯函数式改写请求/响应 -> 对应 SEDA（Welsh et al., SOSP 2001）。
- 自动 TLS 与 ACME -> 面向 Let's Encrypt 的自动申请/续期 -> 对应 ACME 协议（Barnes et al., RFC 8555, 2019）。
- 负载均衡（WRR/一致性/最小连接等） -> 多副本后端按权重与会话粘性分流 -> 对应 Consistent Hashing and Random Trees（Karger et al., STOC 1997）。
- HTTP/3（QUIC）传输 -> 基于 QUIC 提升弱网与握手表现 -> 对应 RFC 9000（QUIC）与 RFC 9114（HTTP/3），属标准而非学术论文。

一句话总述：Traefik 是"零论文的工程主义"代表——把服务发现对接、责任链式中间件、ACME 自动证书与新型协议(QUIC/gRPC-Web/WASM)组合成开箱即用的云原生网关，沉淀在官方文档而非学术文献中。
