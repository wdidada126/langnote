# cert-manager

cert-manager 是 Kubernetes 上最主流的 X.509 证书自动化管理项目，负责证书的签发、续期与全生命周期管理，支持 Let's Encrypt（ACME）、Vault、自建 CA 及 AWS Private CA、Google CAS 等外部签发方。项目 GitHub 地址：https://github.com/cert-manager/cert-manager。它由英国公司 Jetstack（后被 Venafi 收购）于 2017 年创建并开发，2020 年 11 月捐入 CNCF Sandbox，2022 年成为孵化项目，2024 年 11 月（KubeCon NA 2024）宣布成为 CNCF 毕业项目。

## 按照年份的更新历史 年份 版本 功能点

演进主线：cert-manager 早期目标是用声明式 CRD（Issuer/ClusterIssuer/Certificate/ACME Order/Challenge 等）替代手工证书管理；2020 年 9 月发布 1.0 正式承诺 v1 API 稳定兼容；此后持续扩展'签发源'生态（ACME、Vault、Venafi、外部 issuer）、对接 Gateway API、下沉密钥格式（JKS/PKCS12）与信任链能力（trust-manager、istio-csr），2022 年进孵化、2024 年毕业后进入 1.16–1.19 的常态化迭代期，重点转向内存/性能优化、供应链安全与企业级合规（美国 DoD 算法要求等）。当前月下载量约 5 亿，86% 的新建生产集群默认安装 cert-manager。

### 2020

- v1.0.0（2020 年 9 月）：发布 v1 稳定 API 并作出兼容性承诺；新增 `kubectl cert-manager status` 排障子命令；切换到新的稳定版 Kubernetes API；改进日志输出与 ACME 细节。
- v1.1–v1.4 系列：维持小步快跑；1.4 起逐步废弃旧的 v1alpha2/v1alpha3/v1beta1 API 版本。
- CNCF 动态：2020 年 11 月由 Jetstack 捐入 CNCF Sandbox。

### 2021

- v1.5（2021 年 10 月）：Gateway API 自动签发支持进入 alpha 阶段。
- v1.6.0（2021 年 10 月）：移除已废弃的 v1alpha2/v1alpha3/v1beta1 API；推出独立命令行工具 cmctl（含 shell 补全等）；新增 Certificate 续期相关 Prometheus 指标。

### 2022

- v1.7–v1.8：v1.8 引入 Server-Side Apply 能力拆分 feature gate、支持 Kubernetes CSR 的 `spec.expirationSeconds`、校验 `rotationPolicy`；完成从 Bazel 到 Make 构建的迁移。
- v1.9.0（2022 年 9 月）：alpha 支持保留 X.509 Subject RDN 顺序（LiteralSubjects）；改进 ingress-shim 注解能力。
- v1.10.0（2022 年 11 月）：显著降低内存占用；升级 Gateway API 至 v1beta1；若干核心指标增加 issuer 维度标签；支持 Kubernetes 1.26 测试矩阵。
- CNCF 动态：2022 年 9/10 月成为 CNCF 孵化项目。

### 2023

- v1.11（2023 年 3 月）：大幅降低运行时内存占用（cainjector 重构等）；AKS 集成改进。
- v1.12（2023 年 5 月）：支持 JSON 日志格式；继续降低内存占用（SecretsFilteredCaching alpha、不再缓存全部 Pod/Service）；支持使用临时 Service Account Token 无秘密直连 Vault（secretless）；HTTP-01 solver 支持 `ingressClassName`；控制器新增 /livez 健康探针。
- v1.13.0（2023 年 9 月）：ACME DNS01 自检支持 DNS over HTTPS；控制器配置可从版本化配置文件加载；StableCertificateRequestName、SecretsFilteredCaching 升级为 Beta。

### 2024

- v1.14–v1.15：常规迭代与修复（如 v1.14 修复 Let's Encrypt `preferredChain` 证书链选择问题）；v1.15 为后续 Prometheus/Helm 生态改进打底。
- v1.16（2024 年 10 月）：cainjector 与 webhook 新增 metrics server；Vault issuer 支持客户端证书认证；Route53 DNS01 支持 IRSA/Pod Identity webhook 的环境变量区域探测；Helm values 引入 JSON Schema 校验；`renewBeforePercentage` 等比例续期窗口字段；输出格式与安全强化。
- v1.17（2024 年 11 月）：按 RSA 密钥长度自动选择签名哈希算法（3072 位用 SHA-384、4096 位用 SHA-512）以符合美国国防部合规备忘；PKCS#12/JKS keystore 支持在 Certificate 中直接配置字面量密码；CAInjectorMerging 升级为 Beta（合并而非替换 CA）；停止发布 OperatorHub 包。
- CNCF 动态：2024 年 9 月毕业条件达成，11 月 12 日在 KubeCon NA 2024 正式宣布毕业（CNCF 第 28 个毕业项目之一），此前完成安全审计与治理整改。

### 2025

- v1.18.0（2025 年 6 月）：支持 ACME profiles 扩展；`Certificate.Spec.PrivateKey.RotationPolicy` 默认值改为 Always（潜在破坏性变更）；CertificateRequest 历史默认 revisionHistoryLimit 设为 1；新增 `--extra-certificate-annotations` 把 Ingress/Gateway 注解复制到 Certificate；Vault issuer 支持 TLS server-name 校验；允许自定义签名算法；新增禁用 HTTP-01 challenge RBAC 的 Helm 选项以减小攻击面。
- v1.19.0（2025 年 9 月）：默认 Network Policy 补充 IPv6 双栈规则；Helm 新增 `global.nodeSelector`、`global.hostUsers`（实验，支持 K8s 1.33 用户命名空间）；ACME 挑战授权超时延长至 2 分钟；新增 `certmanager_certificate_challenge_status` 指标；Issuer/ClusterIssuer 的 short name 与 solver pod Template 资源配置等改进；v1.19.1 修复 v1.19.0 中可能导致证书被不必要重签的缺陷。

## 版本 知识点 论文

cert-manager 项目本身没有发表过自研顶会论文，其依赖的是协议与密码学社区的公开标准：ACME（RFC 8555）、X.509 PKI（RFC 5280）、Let's Encrypt 公开论文等。

- ACME 自动签发 -> cert-manager 的 ACME Issuer 实现 RFC 8555 定义的资源模型与 DNS01/HTTP01 challenge，完成域名校验后自动签发与续期 -> RFC 8555 "Automatic Certificate Management Environment (ACME)"，R. Barnes、J. Hoffman-Andrews、J. Kasten、E. Wright，IETF，2019。
- X.509 生命周期 -> Certificate CRD 抽象证书生成、用途、续期窗口与 keystore 输出，底层符合 X.509 v3 证书标准 -> RFC 5280 "Internet X.509 Public Key Infrastructure Certificate and Certificate Revocation List (CRL) Profile"，D. Cooper 等，IETF，2008。
- 全国自动化 CA -> Let's Encrypt 证明了全自动化 ACME CA 在 Web 生态的可行性，cert-manager 将其普适化到私有证书与混合 Issuer 场景 -> "Let's Encrypt: An Automated Certificate Authority to Encrypt the Entire Web"，J. Aas 等著，ACM CCS，2019。
- CSI/密钥挂载 -> cert-manager-csi 通过 CSI 接口把证书以卷的形式挂载进 Pod，避免直接读取 Secret -> Kubernetes CSI 规范（Kubernetes CSI Documentation，SIG-Storage 维护，2019 起持续演进）。

总结：cert-manager 本质是一套把 ACME、X.509 与 Kubernetes 声明式 API 拼合起来的证书自动化标准实践，学理上是"协议标准 + CRD 声明式对象 + 旁路组件（cainjector/webhook/CSI）"的组合范本。
