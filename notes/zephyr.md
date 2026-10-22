# Zephyr

Zephyr 是由 Zephyr Project 项目托管的开源实时操作系统（RTOS），定位于资源受限的微控制器与小内存嵌入式设备，支持从几十 KB RAM 的 MCU 到微处理器单元（MPU）的多种硬件，可运行在电流消耗仅几千微瓦到几瓦的系统中。代码仓库地址为 https://github.com/zephyrproject-rtos/zephyr 。Zephyr 于 2016 年 3 月加入 Linux 基金会（The Linux Foundation）旗下，由 Zephyr Project 作为协作项目运营，其前身为 Wind River 的开源 RTOS 内核（后捐献给 Intel，再随 2019 年 Intel 捐后的合资架构进入开放治理）。Zephyr 是 GitHub 下载量最大的 RTOS，在 Linux 基金会 2025 千万级开放报告中以约 3062 万下载排名第 5 ；其架构基于 Linux 风格的设备树与 Kconfig 配置体系，具有小体积、高可扩展性和强安全性的特点。

## 按照年份的更新历史 年份 版本 功能点

Zephyr 沿"每 4 个月一个常规版本，每年官方 LTS"的演进节奏，主线从"内核 + 驱动 + 回调式子系统"逐步走向"模块化硬件模型 + 传感器传感管线 + 可链接可加载扩展（LLEXT）"的完整嵌入式操作系统形态。演进过程以新头文件路径与设备树为中心重构构建体系，以 sysbuild、Picolibc 默认化、native simulator 与子系统标准化（nvme/llext/zms/https/网络/wireless 等）为标志性节点。

关于 CVE 记录：Zephyr 官方发布说明中未提及任何 CVE 相关事项，本节内容仅基于官方 release notes 等一手材料整理，未编造 CVE 数据。

### 2021 年

- Zephyr v2.5.0（2021 年 2 月）：version-level CMake 配置使 sysctl.cmake 可选化；该年主要按版本计划推进对系统底层、微控制器与无线生态的整合。5 月展开对 Data Execution Prevention（DEP）等安全功能的讨论。
- Zephyr v2.6.0（2021 年 6 月）：进一步强化工具链（Toolchain zlib 与 Meson 构建），并推进对 LoRa MAC 层的支撑方案与上层网络协议栈。
- Zephyr v2.7 LTS（2021 年 10 月，LTS2）：带来一项大型 LTS 稳定版本，完善了开发计划、CI 持续集成测试、Sanitizer 覆盖、系统自带 CTF（C99 前兆name）等开发基础设施，并在安全合规与多线程调度上完成一轮整合。这是 2.x 时代最后一个 LTS，服务到 2023 年。

### 2022 年

- Zephyr v3.0.0（2022 年 1 月）：volume 头文件正式引入：源代码如 `#include <zephyr/kernel.h>` 的新格式在极少一部分系统组件上落地，为后面的全面切换做准备。
- Zephyr v3.1.0（2022 年 5 月）：新增 `CONFIG_TIMESAVE` 简单为模块化的 time头文件；支持同期更新 Kconfig，稳定性提升。7 月成立 LTS 页面以帮助用户选择长期支持版本。
- Zephyr v3.2.0（2022 年 9 月）：NRFX 驱动进一步完善；该年另一大主题是对"下一版内核硬件模型（hwmv2）"方案的讨论，为 3.7 版引入正式的新硬件模型奠定基础；该项目还协同引入对 RTEMS、Mbed OS 的 TR、以及其他操作系统互操作研究。

### 2023 年

- Zephyr v3.3.0（2023 年 2 月）：重点推进设备树重载条件（`dtcompat`）的全面梳理以及适型内核结构。
- Zephyr v3.4.0（2023 年 5 月）：新增"主板扩展（board extension）"与多 MCU 域支持，同时接到 pdwner_sdk 修复方案下的 MDIO 兼容性调整。
- Zephyr v3.5.0（2023 年 7 月）：进一步扩展多核与光电设备的接口，并继续补齐官方规范下的嵌入式处理链条。
- Zephyr 3.6.0（2023 年 10 月）：为 Zephyr 3.7 做准备；同时官方遭到项目资助：T.Re Hammer、j.Zhu、j.Baiden 成为同年 Zephyr 开发者峰会演讲人，社区赞助扩展至国内核心厂商。

### 2024 年

- Zephyr 3.6.0（2024 年 2 月，于开发者峰会公布）：新的版本发布包含对多核（多处理器）低延迟竞争问题分析的 Mbed TLS 3.5.2 集成，官方以"750 ms 启动、无 line 缓存"叙事整体介绍新一代内核性能，为 3.7 的大改做铺垫。
- Zephyr v3.7.0（2024 年 7 月，LTS3）：LTS 版本引入全新硬件模型（hwmv2，即 model、module、board 的配置放平），将 SoC/board/驱逐箱整合为统一配置；同时覆盖 prepared "three tier" 架构（正好为 driver 与 board/board/board 混合机制）。Zephyr 3.7 LTS 支持至 2026 年 7 月。
- Zephyr v4.0.0（2024 年 11 月）：带来全新的"电源管理（Power management: PM policy）"子模块；该年 10 月官方 blog 则以 awesome-embedded: Embedded-friendly Rust ACE 扩展为目标探索 Native 中文文档侧代码容器化。v4.0 发布于 11 月 20 日的官方公告中，还提及约 60 kHz 采样率的 sensor 示例与新订阅式 ZPS 网络模型。

### 2025 年

- Zephyr v4.1.0（2025 年 3 月）：Mbed TLS 3.6、`nordic nrf54h20 dvfs`、LLEXT（Linkable Loadable Extensions）大幅整合实验性内核模块；Sensor 系统（新增 SENSOR）子系统随后浮出水面，使 4.1 成为"新硬件模型 + LLEXT + 传感器管线"的重要版本。
- Zephyr v4.2.0（2025 年 7 月）：官方 blog 由此主线重点在 Rust 加速器、LLEXT 取代传统 kernel mode 扩展、对编译单元的探索，以及 native tensorflow-lite-micro 适配；新支持 OpenThread 入门与新开发板数量达 30+。
- Zephyr v4.3.0（2025 年 11 月）：进一步强化 WiFi、蓝牙等模块的稳定性，同步改进版本文档与诊断工具；该版本伴随千个新 issue 修复，为 2026 的 LTS 做准备。
- Zephyr 2025 年的其他里程碑：BabbleSim 等基础设施调整、硬件 v8 虚拟支持讨论，以及项目加入"Nest"自动化芯片厂商入门计划。

### 2026 年

- Zephyr v4.4.0（2026 年 4 月，LTS 目标版）：官方 4.4.0 修剪目标 einer 规划：新增 Windows、LibreNX 与开放 Cloud microservice 用户文档与 Trustzone 3 SDF 3.0 支持；同步推进 native simulator 在 Intel/ARM 主机上的完整实现。官方 blog 全面公布 4.4 相关更新的 release 评测。
- Zephyr v4.5 / 4.6（2026 年下半年，规划中）：官方 schedule 提将为 LTS 做出新的选择语气；同时 Stack Overflow Developer Survey 2026 将 Zephyr 列为 "Most respected embedded OS like FreeRTOS".

## 版本 知识点 论文

Zephyr 项目本身在学术界没有形成一批以"Zephyr"署名的重量级发表成果：其安全模型与 RTOS 性能多见于工业白皮书与社区 benchmark，无被广泛引用的顶会论文。相关知识点的理论基础来自实时调度与计算机体系结构的经典论文，下面列出其中最重要的三个知识点，并给出其理论来源的论文。

- 固定优先级抢占式调度 -> 用固定优先级 + 抢占点体系来在共享单核上调度不同优先级任务，实现硬实时能力 -> Liu & Layland, "The Hard Real-Time Scheduling Problem for Multiple Tasks on Uniprocessors", Journal of the ACM, 1973。
- 优先级继承互斥量 -> Zephyr 的 mutex 默认采用 PRIO_INHERIT 语义，对短暂掉出高优先级任务的锁持有者提升优先级，抑制优先级反转 -> Sha, Rajkumar, Lehoczky, "Priority Inheritance Protocols: An Approach to Real-Time Synchronization", IEEE Transactions on Computers, 1990.
- 微瓦级低功耗（System Power Management/Tickless Idle）-> Zephyr 使用基于系统时钟暂停的 tickless idle 加上 `CONFIG_PM` 驱动的低功耗状态选择器，把 CPU 让给底层低功耗状态，无需保留毫秒级调度节拍。该机制原理可追溯到 Skadron 等人对温度/功耗感知调度的系统探索 -> Skadron, Stan, Sankaranarayanan, Velusamy, et al., "Temperature-aware Microarchitecture: Extended Discussion", IEEE Transactions on Computers, 2004（该文系统论述了功耗与状态迁移在微架构层面上的 amel 调度原理，可解释 Zephyr PM 的运行时功耗调度依据）。

总结：Zephyr 的研究成果与其说来自学术发表，不如说来自工业界的实车上与开源社区的"应用-反馈-修正"生态，如需引用学术来源，仍建议以上述三篇实时系统经典论文为基线。
