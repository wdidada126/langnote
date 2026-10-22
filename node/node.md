# node

vscode调试Node.js指南
node --inspect

node.js和typescript什么关系呢？
js的语言部分（包括语法以及基础类型和函数），叫做ecmascript，下称es
让机器识别，翻译，并运行es的，叫es引擎，例如v8，gecko
v8是其中一款爆款引擎
引擎是由更贴近机器语言的语言实现的，例如cpp和rust等（因为性能好）
为es和es引擎提供运行以及相关api的所在环境，我们叫做宿主
比如浏览器就是es的宿主之一，它包含一个es的引擎，利用es引擎运行es并且为es提供bom/dom等api。
宿主提供的api大部分也不是由es实现的，同理而是由c++/c等其他更偏向硬件的语言实现的。
简单来说 语言是有基础语法api以及宿主提供的api组成
就是说javascript = es + bom/dom（浏览器提供的api）
同理 actionscript = es + flash提供的api
nodejs也是其中一个宿主，它提供一系列操作计算机以及相关软硬件的api，常用于服务器和前端相关构建服务
也就是 nodejs = es + node api
严格来说，js应该是指在浏览器宿主（们）运行的es，那么nodejs严格来说不叫nodejs，应该叫nodees。但由于我们的习惯的原因，所以一般将js等价为es
当然，除此之外，还有甚至操作硬件的宿主，感兴趣的可以去研究一下
由于es的迭代更新，所以会存在es2015，es2016，es2017等版本
比如ie9这个宿主，不支持es2016
为了解决这个问题，我们需要一个从高版本转换到低版本的工具
这个就是babel。它是一个工具，通过babel转换之后，我们也可以在低版本浏览器使用新版本的es
同理，nodejs也存在版本差异的问题，也可以通过babel去进行处理
注意的是，babel只会处理（由于es引擎版本不一样导致的）es的兼容问题，由于宿主版本差异存在的宿主api的差异，是需要自行想办法处理的
比如ie9没有blob和file api，是没法通过babel解决的，虽然它们属于js的范畴，但是不属于es的部分
而typescript，下称ts，是什么？ts既是一个工具，也是一种语言
作为语言，它是es的超集，它完全兼容es，也就是可以在.ts上写es的语法。其次，它提供了一套在es基础上实现类型检测的语法
作为工具，它提供了类似babel的转换兼容语法的功能，其次它为它的类型检测语法提供了相关检测工具
由于js是一个动态语言。类型检测的作用是能让你在开发阶段能通过静态类型的声明达到及早发现代码中存在的问题。让ide更准确给你提供开发提示指引。间接为js引擎上提供更准确的优化判断（比如v8的turbofan对bytecode转换为machine code的过程）
简单来说，你可以通过ts（语法），经过ts（工具）检测类型错误以及转换为合适版本的es，然后在不同的宿主（nodejs，浏览器）里边运行，这就是ts和nodejs之间的关系

npm设置国内账户
https://cloud.tencent.com/developer/article/1372949

js库，提供了js访问系统资源的能力

npm root -g
C:\Users\chengwu2\AppData\Roaming\npm\node_modules
npm root -g
D:\devtools\node\node_global\node_modules


npm config set prefix "D:\devtools\node\node_global"
npm config set cache "D:\devtools\node\node_cache"

https://www.jianshu.com/p/dadd0d5354d6

nodejs新建项目

mkdir -p testnodeproject
cd/d testnodeproject
npm init -y
npm install -y

node src/main.js

ts
tsc命令行

tsc xxx.ts
产生xxx.js

http://nodejs.cn/api/async_hooks.html

node 环境变量

## 按照年份的更新历史 年份 版本 功能点

Node.js 属于 OpenJS 基金会（Linux 基金会旗下），长期保持每年 4 月/10 月的双轨节奏：偶数大版本当年 10 月转入 LTS，支持约 30 个月，奇数版本仅存续 6 个月。2020-2026 的主线是从 Node 14 推进到 Node 26，重点由浏览器式 Web API（fetch、WebSocket、URLPattern）扩展到权限模型、内置测试运行器与 TypeScript 类型剥离；2026 年 10 月官方宣布自 Node 27 起改为年度发布、所有大版本进入 LTS（LTS 期仍约 30 个月）。

### 2020
- Node 14（Fermium，2020-04 发布，LTS，EOL 2023-04-30）：V8 8.1（可选链、空值合并等语法）；npm 6；AsyncLocalStorage 异步上下文（实验性引入）。
- Node 15（2020-10）：npm 7（支持 workspaces）；未处理的 Promise rejection 默认视为致命错误；AbortController 进入全局。
### 2021
- Node 16（Gallium，2021-04 发布，LTS，EOL 2023-09-11）：V8 9.0；提供 Apple Silicon（darwin-arm64）预编译二进制；Timers Promises API 稳定。
- Node 17（2021-10）：升级 OpenSSL 3.0；DNS 解析默认返回 verbatim 混合序结果。
### 2022
- Node 18（Hydrogen，2022-04 发布，LTS，EOL 2025-04-30）：内置全局 fetch（基于 undici）；node:test 测试运行器（实验性）；V8 10.1；18.11 起 node --watch 监听模式（实验性）。
- Node 19（2022-10）：HTTP/1.1 KeepAlive 默认开启；Intl.NumberFormat v3。
### 2023
- Node 20（Iron，2023-04 发布，LTS，EOL 2026-04-30）：node:test 稳定化；Permission Model（实验性）；单可执行文件应用 SEA（实验性）；V8 11.3。
- Node 21（2023-10）：undici 持续增强，新增实验性浏览器兼容 WebSocket 客户端。
### 2024
- Node 22（Jod，2024-04 发布，LTS，维护期至 2027-04-30）：V8 12.4；require() 同步加载 ESM（实验性）；WebSocket 客户端稳定；22.6 起 --experimental-strip-types 可直接剥离类型运行 TypeScript。
### 2025
- Node 24（Krypton，2025-05-06 发布，LTS 至 2028-04-30）：V8 13.6；npm 11；URLPattern 全局 API；Permission Model、test runner 与 AsyncLocalStorage 改进；undici 7。
- Node 25（2025-10，Current，2026-06-01 EOL）：奇数 Current 版。
### 2026
- Node 26（2026-05-05 发布，Current，计划 2026-10-28 转入 LTS，支持至 2029-04-30）：V8 14.6；Temporal 默认启用；undici 8。
- 2026-04-30 Node 20 EOL；2026-10 官方公告宣布发布节奏改革：Node 27 起每年一个大版本且全部进入 LTS。

## 版本 知识点 论文

论文情况：Node.js 各大版本本身几乎不存在逐版本的专门学术论文；核心学术文献集中在三块：事件驱动 I/O 的渊源（C10K/epoll）、Node 事件循环的动态分析与调试、以及事件驱动负载的微架构特性。libuv 在 Linux 上正是基于 epoll 实现，可视为 C10K 时代事件驱动路线在产品级的延续。

- libuv 事件循环 -> 以 epoll/kqueue/IOCP 等 OS 多路复用机制抽象出挂在单线程上的多阶段循环（timers/poll/check），实现非阻塞 I/O -> Dan Kegel《The C10K problem》（1999，网络著作）；T. Brecht 等《Comparing and Evaluating epoll, select, and poll Event Mechanisms》（Ottawa Linux Symposium, 2004）。
- 单线程事件循环 + 工作线程池分工 -> 事件循环执行 JS 回调与网络 I/O，libuv 工作池承接文件系统、密码学等阻塞任务 ->《Microarchitectural implications of event-driven server-side web applications》（IEEE/ACM MICRO 2015，Stanford/HP 系团队），实证事件驱动负载高度单线程化、对单核前端取指性能敏感。
- 事件循环语义与异步调试 -> 用 Async Graph 图模型描述全部回调调度，自动发现误用事件循环导致的 bug -> H. Sun, D. Bonetta, F. Schiavio, W. Binder《Reasoning about the Node.js Event Loop using Async Graphs》（CGO 2019）。
- Node 动态分析基础设施 -> async_hooks/AsyncLocalStorage 等 API 与动态分析框架（如 NodeProf）结合做异步相关 bug 检测 -> H. Sun, D. Bonetta, C. Humer, W. Binder《Efficient dynamic analysis for Node.js》（CC 2018）。
- V8 引擎宿主角色 -> Node = ES + Node API，V8 负责 TurboFan 优化执行，宿主 API 由 C/C++ 提供（libuv/OpenSSL/c-ares 等） -> 属工程实现而非学术成果，公开检索未见针对 V8-Node 绑定结构的专门经典论文。

总结：Node 的学术脉络与其工程形态互相印证——单线程事件循环源于 epoll 时代的事件驱动服务器，分析类研究（CGO 2019 等）恰好围绕这一独特调度语义展开，而版本演进（Web API、权限模型、TS 支持）则属于工程路线而非论文主题。
