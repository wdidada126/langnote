# WireGuard

WireGuard 是运行于 Linux 内核的第 3 层 VPN 隧道协议与配套工具（`wg`/`wg-quick`），由 Jason A. Donenfeld 自 2015 年起以个人项目形式开发，核心代码（不含密码原语）仅四千行左右，密码套件固定为 Curve25519 ECDH、ChaCha20-Poly1305 AEAD 与 BLAKE2s 哈希，只走 UDP。仓库主要托管在 git.zx2c4.com，并镜像到 GitHub，如内核实现 https://github.com/WireGuard/wireguard-linux 、用户态工具 wireguard-tools、跨平台用户态实现 wireguard-go 等。经核实（截至 2026 年 10 月），该项目从未被捐赠给 CNCF，也未出现在 CNCF 沙盒/孵化项目列表中，一直是个人维护、靠捐赠支撑的开源项目（资助方包括德国 Sovereign Tech Fund、OpenSats、NLnet、Mullvad、Tailscale 等）。

## 按照年份的更新历史 年份 版本 功能点

WireGuard 没有传统的 semantic version：内核沿 Linux 版本演进，用户态工具采用 `v1.0.YYYYMMDD` 日期版本。演进主线是：2015 年立项、2016 年年中公开发布、2017 年 NDSS 论文与 Tamarin 形式验证、2019 年获 Dave Miller net-next 接受、2020 年 1 月进入 Linus 主线并于 3 月随 Linux 5.6 正式发布，此后随内核各版本持续修复和密码库下沉，用户态工具按日期打点。

### 2016
- 6 月 28 日，Jason A. Donenfeld 在邮件列表发布 "[ANNOUNCE] WireGuard Launched!"，项目正式公开（wireguard.io、git.zx2c4.com），宣布为"下一代内核态 VPN"，核心代码少于 4000 行，提出 cryptokey routing（AllowedIPs 与公钥身份绑定）。

### 2017
- 发表自研论文《WireGuard: Next Generation Kernel Network Tunnel》（NDSS 2017），确立 Noise IK 变体握手、防 DoS 的加密 cookie、1-RTT 密钥交换等设计；同期 Donenfeld 与 Kevin Milner 用 Tamarin 完成协议符号化验证。

### 2019
- 编写 RFC patchset：11 月 20 日以单提交形式（8186 行）提交 net-next；12 月 9 日 net-next 维护者 David Miller 接受，宣布"on its way to Linux 5.6"。
- INRIA 的 Benjamin Lipp、Bruno Blanchet、Karthikeyan Bhargavan 用 CryptoVerif 完成整个协议（含数据传输消息）的机器化证明，2019 年 6 月在 IEEE EuroS&P 报告（技术报告 RR-9269）。

### 2020
- 1 月 28 日，Linus Torvalds 合并 net-next，WireGuard 进入内核主线；3 月 29 日随 Linux 5.6 发布成为内核自带实现（`drivers/net/wireguard`）。
- wireguard-tools 进入 1.0 时间线（v1.0.20200102 起，历经 20200510、20200820、20200827 等），wg-quick 支持 Android 分流白名单、DNS 搜索域、OpenBSD 内核实现。
- 6 月 OpenBSD 6.8 收入内核实现；11 月底 FreeBSD 13 内核导入；Windows 客户端 1.0 发布并被广泛回移发行版。

### 2021
- 8 月发布 Windows 原生 NT 内核驱动 wireguard-nt；9 月 14 日 tools v1.0.20210914：wg(8) 支持 WireGuardNT、适配 Android 12 内核支持、OpenBSD resolvd(8)。内核侧继续小修（如 pixels/noise 锁修正）。

### 2022
- 内核随 6.x 版本持续修复（6.0-rc6 修 UML 构建、fortify memcpy、ratelimiter 自测默认关闭），并接入各架构加速最新实现（如 5.19 的 S390 ChaCha20）；tools 保持稳定维护。

### 2023
- 10 月 wireguard-go 落地向量化 I/O 与 Linux UDP GSO/GRO 批量收发，用户态吞吐反超内核实现；内核侧持续修复（allowedips 帧栈、密码 API 适配）。该项目获德国 Sovereign Tech Fund 约 20.9 万欧元资助。

### 2024
- 3 月随 6.9-rc1 修复 KCSAN 数据竞争注记、统计由网络核心统一分配、netlink UaF 修复；9 月 Linux Plumbers 大会专题讨论 "WireGuard & GRO"（Cilium/Isovalent）。
- 11 月合并窗口中一条针对 WireGuard 的 BIG TCP 单行改动并入 6.13，报告 TCP 流性能提升约 15%。OpenSats 宣布对 Donenfeld 的长期资助（9 月）。

### 2025
- 1 月 Linux 6.13 发布，WireGuard 获益于上述 BIG TCP 优化；lib/crypto 中 BLAKE2s 等原语接口继续演化。
- 5 月 21 日 tools v1.0.20250521：Linux 支持增量 allowed-ips 更新、wg-quick 取最小 MTU、`wg-quick: use addconf instead of setconf` 等。

### 2026
- 2 月 23 日 tools v1.0.20260223：syncconf 修正 persistant-keepalive 移除、wg-quick@.service 增加 wg-quick.target 依赖、Windows 最低版本提升到 Win10；3 月增加 Windows 增量 allowed-ips 与 FreeBSD allowed-ip 标志支持。

## 版本 知识点 论文

自研论文只有一篇主线：《WireGuard: Next Generation Kernel Network Tunnel》（Jason A. Donenfeld，NDSS 2017，wireguard.com/papers/wireguard.pdf 持续修订至 2020-06-01 版）。形式化/安全分析方面，用户常说的"The WireGuard 论文的形式化分析是在 EuroS&P"多为误记，核实结论是：计算性安全分析为《A Cryptographic Analysis of the WireGuard Protocol》（Ben Dowling, Kenneth Paterson，ACNS 2018；论文自称 "formal analysis"，故曾有标题 A Formal Security Analysis 的旧版草稿，最终定名如此）；符号化验证为 Donenfeld & Milner 的 Tamarin 草案论文《Formal Verification of the WireGuard Protocol》与 INRIA 的 CryptoVerif 机器化证明（Lipp, Blanchet, Bhargavan，IEEE EuroS&P 2019 / Inria RR-9269）。核心技术知识点：

- Noise IK 握手框架 -> 基于 Noise IK（含可选 PSK）的 1-RTT 握手，长期密钥与临时密钥多重 DH 组合、公钥绑定隧道源 IP，防 MITM 与 KCI -> Noise Framework（Trevor Perrin，Noise Protocols 规范，2015-2018）；对标 Krawczyk 的 SIGMA 思想（Krawczyk，SIGMA 论文，2003）。
- Curve25519 -> 全部密钥协商仅用这一条 Montgomery 曲线，无算法协商 -> "Curve25519: new Diffie-Hellman speed records"（Daniel J. Bernstein，PKC 2006）。
- ChaCha20-Poly1305 AEAD -> RFC 7539 构造封装 IP 包，显式 96 位 nonce + 64 位滑动窗口计数器 -> RFC 8439（Y. Nir, A. Langley 等，IETF，2018；源头为 Bernstein 的 ChaCha 论文，2008）。
- BLAKE2s 哈希与 HKDF -> 转写哈希、HMAC-HKDF 密钥展开与 cookie -> "BLAKE2: Simpler, Faster..."（Aumasson 等，RFC 7693，2015）与 HKDF（Hugo Krawczyk 等，RFC 5869，2010）。
- SipHash24 -> 二级查找表/peer 表哈希键防哈希 DoS -> "SipHash: a fast short-input PRF"（Aumasson, Bernstein，Indocrypt 2012）。
- 无状态与加密 cookie（防 DoS）+ TAI64N 单调时间戳防重放、只走 UDP 避免 TCP-over-TCP 雪崩 -> 设计自述于 NDSS 2017 论文（Donenfeld）。

总结：WireGuard 以"极简协议 + 固定现代密码原语 + 形式化证明 + 4000 行内核代码"著称，其设计深度绑定上述密码学论文体系。
