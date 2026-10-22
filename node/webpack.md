# webpack

## 按照年份的更新历史 年份 版本 功能点

webpack 隶属 OpenJS 基金会（Linux 基金会旗下）。5.x 系列自 2020-10-10 发布以来延续至 2026（截至调研为 5.110~5.112），现按每四周一个 Thursday minor 的固定节奏发版。同期生态格局被 Vite（dev 属 esbuild+Rollup 路线）、Rspack/Turbopack（Rust 系）重塑，webpack 靠 Module Federation、插件生态与大型存量工程维持地位；官方 Roadmap 2026 提出无 loader 构建 TypeScript、跨 Node/Deno/Bun/Web 复用等方向。

### 2020
- webpack 5.0.0（2020-10-10）：Module Federation（多构建间运行时共享模块，微前端基石）；持久化文件缓存；Asset Modules（取代 file-loader 等旧扩展用例）；确定性 chunk/module id；不再自动注入 Node 核心模块 polyfill；要求 Node >= 10.13.0。
### 2021
- 常规 minor 修复窗口：围绕缓存失效、tree-shaking 与 ESM 兼容持续打磨（无重大无 break 变更）。
### 2022
- webpack 5.70（2022）：experiments.css 提供原生 CSS 出口支持；开发侧体验仍以插件生态配合为主。
### 2023
- 常规 minor 修复窗口：构建性能与内存优化、错误信息改进。
### 2024
- Module Federation 2.0 项目（2024-04 由字节跳动 WebInfra 与原作者 Zack Jackson 宣布）：动态类型提示、运行时与构建工具解耦、Node.js 支持，并扩展到 Rspack/Rollup/Vite/Metro 等（webpack 本体仍保持 5.x）。
### 2025
- RELEASE_SCHEDULE 确立每 4 周一个 minor（周四）；继续 CommonJS tree-shaking 与内存峰值优化。
### 2026
- webpack 5.110~5.112（~2026-09/10）：ESM 出口转为默认方向（output.module 随 futureDefaults 默认启用、移除 experiments.outputModule）；新增 output.copy（复制文件/目录到产物目录）；支持 import.defer() 与保留自定义 import.meta 属性；HTML/CSS 内联输出与压缩增强；shared modules 增加 include/exclude 版本过滤。
- 生态：Module Federation 2.0 于 2026-04 到达 stable；Vite/Rspack/Turbopack 继续分流 dev/build 市场。

## 版本 知识点 论文

论文情况：针对 webpack 本体的专门学术论文很少；近年研究以打包产物为对象做安全与逆向实证（CCS 2023、ICSE 2026），内部机制（缓存、联邦、HMR）仍以官方文档与 Roadmap 为准；经典文献需借编译器领域增量计算与数据流分析来锚定。

- 静态依赖图与 chunk 切分 -> 从入口出发静态扫描 import/require 建模块依赖图，再切同步/异步/共享 chunk -> J. Rack 等《Jack-in-the-box: An Empirical Study of JavaScript Bundling on the Web and its Security Implications》（ACM CCS 2023，CISPA），大规模实证 bundle 的生成结构与安全影响。
- Tree-shaking -> 依赖图可达性分析剔除未被引用的 export -> 思想对应 G. Kildall《A Unified Approach to Global Program Optimization》（POPL 1973）的数据流分析框架。
- 持久化文件缓存 -> webpack 5 将模块编译结果序列化到磁盘，下次构建复用未失效条目 -> 属增量计算范式 -> M. Hammer 等《Adapton: Composable, Demand-Driven Incremental Computation》（PLDI 2014）。
- Module Federation -> 运行时按需加载远程构建的模块并协商共享依赖版本，跨应用微前端 -> 暂无直接经典论文，属工程架构创新；对应逆向/分析方向见《Destructing JavaScript Bundles for Effective Static Analysis》（ICSE 2026，D-BUNDLR）。
- Loader/Plugin 管道 -> loader 串行链把任意资源转 JavaScript，plugin 经 tapable 钩子介入编译生命周期 -> 无对应论文，以官方插件 API 文档为准。

总结：webpack 的学术外围集中在"bundle 产物的安全性与可逆性"这一新兴方向，而其内部演进（联邦、缓存、ESM 默认化）靠的是工程实践与官方节奏，论文或经典多起"邻近锚定"作用。

