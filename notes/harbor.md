# harbor

Rancher私有仓库

Harbor是VMware公司开源的企业级Docker Registry项目，旨在帮助用户迅速搭建一个企业级的Docker Registry服务。Harbor提供了图形管理UI，基于角色访问控制（Role-Based Access Control）、AD/LDAP集成、审计日志（Audit Logging）等企业用户需求的功能，同时 Harbor还支持中文。Harbor的每个组件都是以Docker容器形式构建的，使用Docker-compose进行部署。

https://github.com/goharbor/harbor
Go语言写的

An open source trusted cloud native registry project that stores, signs, and scans content.

https://goharbor.io/

## 版本更新记录
v2.9.0 2023.09


## 按照年份的更新历史 年份 版本 功能点

Harbor 2016 年由 VMware 开源，2018 年进入 CNCF 孵化，2020 年从 CNCF 毕业（是首个毕业的 registry 类项目）。2020~2026 年的演进主线：从单纯的镜像仓库演进而为软件供应链平台——OCI 多类型 artifact 与签名/SBOM 安全能力、代理缓存与多源复制、再到 AI 模型 artifact（CNAI）。

### 2020
- 2.0（2020-05）：全面扩展 artifact 类型与 OCI 规范支持，成为首个 OCI 兼容的开源 registry；同期 Harbor Operator（2020-03）简化安装与 Day2 运维。
- 2.1（2020-09）：引入镜像 Proxy Cache 与 P2P 预热；支持机器学习模型 artifact。

### 2021
- 2.2（2021-03）：默认漏洞扫描器由 Clair 切换为 Trivy。
- 2.3（2021-05）：例行迭代（复制与性能改进）。
- 2.4（2021-10）：引入分布式追踪（OpenTracing/OpenTelemetry）。

### 2022
- 2.5（2022-04）：引入 Cosign 签名支持；同步开发丰富的供应链集成。
- 2.6（2022-08）：缓存层提升高并发拉取性能；CVE 数据可导出为 CSV；审计日志可定期清理并转发远程 syslog；支持 Velero 备份/恢复；自此弃用 Chartmuseum 与 Notary（v2.8.0 起移除）。
- 2.7（2022-12）：自我完备的例行发布，安全与组件持续升级。

### 2023
- 2.8（2023-04）："KubeCon 版本"（Amsterdam），完成 Chartmuseum/Notary 移除后的架构精简。
- 2.9（2023-08）：例行功能迭代与安全组件升级。
- 2.10（2023-12）：稳定性与性能优化。

### 2024
- 2.11（2024-06）："SBOM 版本"：支持手动/自动生成与管理 SBOM，并跨实例复制；支持 OCI Distribution Spec v1.1.0；火山引擎 Registry 复制；韩国语 UI；token 服务性能优化。
- 2.12（2024-11）：Robot 账户增强（设计提案 Robot-Account-Expand）；代理缓存拉取限速；ACR/ACR EE 与阿里云 ACR 复制；统计数据可导出为 Prometheus 指标；LDAP 接入性能优化。

### 2025
- 2.13（2025-04）：审计日志扩展（细分事件与查询性能）；OIDC 增强（PKCE/登出）；集成 CloudNativeAI 规范，AI 模型成为 artifact 类型；Redis TLS；增强 Dragonfly 预热（scope/cluster ID 参数细化）。
- 2.14（2025-09）：单活跃复制（避免并发跑同一策略）；代理缓存与上游清单同步（上游删除则本地清理）；GC 进度实时展示；支持 raw 格式 CNAI 模型；CVE 报告含 fixVersion。

### 2026
- 2.15（2026-03）：GC 支持 tag 删除选项；代理缓存项目可限制上游连接数；registry endpoints 支持 per-endpoint CA 证书；JFrog OCI 类型；AWS/Azure CR 支持 DeleteTag；支持 Cosign v3 Bundle 签名格式；补丁更新至 2.15.4（2026-10）。


## 版本 知识点 论文

Harbor 与多数 CNCF 基础设施项目一样，没有同行评审的顶会论文；设计沉淀于官方博客（Harbor 2.0/2.11/2.14 等版本博客）、Harbor 社区设计提案与 OCI 标准，相关机制可映射到如下经典文献。

- OCI 镜像分发与内容寻址 -> manifest/config/layer 全以 digest 寻址，push/pull 走 OCI Distribution API，签名/SBOM 以附件（accessory）形式存储 -> "OCI Image/Distribution Specification"（Open Containers Initiative，2017 规范，Distribution Spec v1.1.0 于 2021）。
- 镜像签名与内容信任 -> 早期基于 Notary 实现（v2.6 起弃用），Notary 依托 TUF 的多角色阈值签名与密钥轮换机制抵御单密钥失陷 -> "Survivable Key Compromise in Software Update Systems"，J. Samuel、N. Mathewson、J. Cappos、R. Dingledine，ACM CCS，2010。
- 无密钥签名（Cosign/Sigstore） -> v2.5 起支持 Cosign 存储/校验，v2.15 支持 v3 Bundle；Sigstore 以证书化签名 + 透明日志（Rekor）替代长期持有密钥 -> "Sigstore: Software Signing for Everybody"，Z. Newman、E. Hanchett、M. Moore、T. K. Kuppusamy 等，ACM CCS，2022。
- 漏洞扫描（Trivy 集成） -> 分层扫描 OS 包与语言依赖，比对 CVE 数据库（NVD 等）产出报告并可导出 CSV -> 该能力对应 CVE/NVD 漏洞数据库生态，无经典论文，属工程实践。
- P2P 预热与大规模分发 -> Dragonfly 集成把镜像分发压力摊到 P2P 网络，与 BT/CDN 类内容分发模型同源 -> "Incentives Build Robustness in BitTorrent"，B. Cohen，技术报告，2003。

总结：Harbor 的"学术底座"由 OCI 标准、TUF/Sigstore 安全论文与 BitTorrent 分发模型构成，属于典型的"标准 + 工程实践"型 CNCF 毕业项目。