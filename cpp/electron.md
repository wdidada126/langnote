# electron

https://www.electronjs.org/

## 按照年份的更新历史 年份 版本 功能点

Electron 由 Chromium + Node.js + V8 组成；归属已核实：2019-12-11 被 OpenJS 基金会接纳进入孵化计划，2020-06-23 正式毕业成为 OpenJS Foundation Impact Project（OpenJS 归属 Linux 基金会）。自 2020 年起基本与 Chromium 同步，约每两季度一次大版本，每个大版本支持约 8 个月（最新三个大版本受支持），大版本升级的核心看点是 Chromium 与 Node 内核绑定。

### 2020
- Electron 10.0.0（2020-08-25）：Chromium 85 / Node 12.16 / V8 8.5；enableRemoteModule 默认 false、app.allowRendererProcessReuse 默认 true（限制非 context-aware 原生模块在渲染进程加载）。
- Electron 11.0.0（2020-11）：Chromium 87 / Node 12.18；新增 Apple Silicon 支持；remote 模块继续走向移除。
### 2021
- Electron 14.0.0（2021-09）：Chromium 93；正式移除 remote 模块；同年还发布 12（Chromium 89）、13（Chromium 91）。
### 2022
- Electron 20.0.0（2022-08）：Chromium 104 / Node 16.15；渲染进程默认沙箱化。
- Electron 22.0.0（2022-11）：Chromium 108 / Node 16.17；引入 utilityProcess；成为最后一个对 Windows 7/8 保持兼容窗口的大版本。
### 2023
- Electron 23.0.0（2023-02）：Chromium 110 / Node 18.12；不再支持 Windows 7/8/8.1 与对应 Server 版本。
- Electron 28.0.0（2023-12）：Chromium 120 / Node 18.18；主进程支持 ESM。
### 2024
- Electron 30.0.0（2024-04）：Chromium 124 / Node 20.11；全平台引入 WebContentsView。
- Electron 33.0.0（2024-10）：Chromium 130 / Node 20.18 / V8 13.0；移除 macOS 10.15 支持；原生模块编译要求 C++20。
### 2025
- Electron 35.0.0（2025-03）：Chromium 134；Node 内核升至 22.14。
- Electron 39.0.0（2025-10）：Chromium 142 / Node 22.20。
### 2026
- Electron 40.0.0（2026-01-15）：Chromium 144；Node 内核升至 24.11。
- Electron 45.0.0（2026-10-20 发布）：Chromium 156 / Node 24.22；同日 42/43/44 三条线获安全修复；46.0.0 计划 2027-01 发布（Chromium M160 / Node 24.22）。

## 版本 知识点 论文

论文情况：Electron 本体几乎不存在权威的专门学术论文（公开检索未见成熟综述或系统性实证），其机制理解需借邻近领域经典文献锚定：浏览器多进程架构、微内核 IPC 与软件故障隔离。

- 主进程/渲染进程双进程模型 -> Chromium 多进程架构按 web program 实例隔离页面，提升容错与资源管理，Electron 将其落地为主-渲染进程分离 -> C. Reis, S. D. Gribble《Isolating Web Programs in Modern Browser Architectures》（EuroSys 2009）。
- 进程间通信（IPC）-> 主/渲染进程通过 IPC 消息交互，思想源头为微内核对 IPC 路径的极限优化 -> J. Liedtke《Improving IPC by Kernel Design》（SOSP 1993）。
- 沙箱与受限执行 -> 渲染进程沙箱化后不可信代码不直接触达 OS，理论基础为软件故障隔离（SFI） -> R. Wahbe, S. Lucco, T. Anderson, S. Graham《Efficient Software-Based Fault Isolation》（SOSP 1993）。
- Chromium/Node 内核绑定 -> Electron 大版本升级等价于 Chromium(M)+Node+V8 组合升级，安全依赖 Chromium 补丁回灌 -> 参考官方 releases 与安全公告（工程资料，无论文对应）。
- 与 Node 生态衔接 -> 渲染进程可 require Node 原生模块，但受 context-aware 与沙箱限制 -> 异步/事件循环相关经典见 Node 笔记（CGO 2019、CC 2018 等）。

总结：Electron 的学术锚点在浏览器多进程隔离（EuroSys 2009 一系）与系统 IPC/SFI 两条经典脉络上，而其高频滚动升级模式本身属工程实践，未形成专门论文阵地。
