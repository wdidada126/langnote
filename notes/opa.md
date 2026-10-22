# Open Policy Agent（OPA）

OPA 是开源的通用策略引擎，把策略作为代码对结构化数据（JSON）求值，统一实现授权、准入控制等；配套语言为 Rego。GitHub 仓库 open-policy-agent/opa，2015 年底起步、由 Styra 公司（Torin Sandall、Tim Hinrichs 等）主导开源，2018 年进入 CNCF Sandbox，2019 年进入孵化，2021 年 1 月达到毕业级别（公开公告 2021-02-04）。

## 按照年份的更新历史

演进主线：0.x 系列从 2016 年开源起持续演进 Rego 与内置函数库，2018-2019 年绑定 CNCF 与 Kubernetes 生态（准入控制、Gatekeeper、Wasm 编译目标）；2021-2022 年语言现代化（in/every/if/contains 以 future.keywords 引入）；2023-2024 年以 `import rego.v1` 过渡并在 2024 年 12 月发布 OPA 1.0，将新语言特性设为默认；此后 1.x 保持月度发布。

### 2016-2017
- 首次提交（2015-12-28），随后开源发布 0.x 早期版本，确立 Rego 语言与 topdown 求值器雏形。

### 2018
- 进入 CNCF Sandbox（3 月末接受、4 月官宣）；逐步提供 Kubernetes、Envoy、CoreDNS、Helm 等集成基础。

### 2019
- 进入孵化（04-02）；Kubernetes 准入控制生态扩展，独立的 Gatekeeper（K8s 原生准入 + 审计）项目在社区中形成；策略编译到 WebAssembly 的构建目标（`opa build -t wasm`）投入可用。

### 2020-2021
- Bundle 分发、决策日志（Decision Logs）等运行时能力持续完善；2021-01-29 达到毕业级别（官宣 02-04）；2021-12 的 v0.34.0 引入 `in` 关键字（成员判断与全称量化的表达基础）。

### 2022
- v0.38.0（03-03）：新增 `every` 关键字（显式全域判断）。
- v0.42.0（07-04）：新增 `if` 与 `contains` 关键字，规则头部表达更接近一般语言，`opa fmt` 自动改写。

### 2023-2024（0.x 收尾）
- v0.59.0（2023-12）：引入 `import rego.v1`，草定 1.0 语法基调（if/contains 强制、严格模式扩展）。
- v0.64.0（2024 上半年）：bundle manifest 携带 `rego_version`，生产者-消费者可混合运行 v0/v1 Rego。
- v1.0.0（2024-12-20）：Rego 1.0 语法成为默认（if/contains 必用，in/every 无需 import）；严格模式大部分要求转为默认；服务端默认绑定 localhost；提供 `--v0-compatible` 兼容路径与升级指南。
- v1.0.1（2025-01-21）：修复 v0 bundle 加载与 Go 运行时 CVE。

### 2025
- v1.6.0（06-30）：Rego 引用允许包含关键字；`opa test` 默认并行执行（2-3 倍提速）；内置函数上下文内存优化；官网与文档改版。
- v1.7.0（2025-08 上旬）/v1.8.0（08-28）：`io.jwt` 内置函数支持 EdDSA 签名验证，并修复 v1.7 的 Go API 回归。

### 2026
- 保持月度发布节奏；近期 1.x 版本开始引入 `and`、`or` 等新的 opt-in future keywords；官方路线图提及字符串插值、partial set functions 等语言改进。

## 版本 知识点 论文

OPA 社区没有发表以 Rego/OPA 为主题的权威顶会论文；Rego 官方文档明确其设计源自 Datalog（一种 Horn 子句的声明式逻辑语言），其思想源头可追溯到 Datalog 与基于逻辑的分布式授权的两类经典文献。

- 策略即查询数据 -> Rego 把策略视为对输入 JSON 的声明式查询，规则是带定义的虚拟文档 -> What You Always Wanted to Know About Datalog (But Never Dared to Ask)（Stefano Ceri、Georg Gottlob、Letizia Tanca，IEEE Transactions on Knowledge and Data Engineering，1989）。
- 逻辑式分布式授权 -> 用规则而非命令式代码表达多主体授权与委托，引擎自动求值 -> Delegation Logic: A Logic-Based Approach to Distributed Authorization（Ninghui Li、Benjamin N. Grosof、John Feigenbaum，ACM Transactions on Information and System Security，2003）。
- 属性型访问控制谱系 -> OPA 用于 ABAC 场景（K8s 准入、API 授权），与 XML 时代的策略标准形成对照 -> XACML 3.0（OASIS 标准，2013，规范文献）。
- 策略编译到数据面 -> `opa build -t wasm` 将策略编译为 WebAssembly，供 Envoy 等低延迟环境执行 -> Bringing the Web up to Speed with WebAssembly（Andreas Haas 等，PLDI，2017）。
- 决策与数据分离解耦 -> 应用只问决策、OPA 集中管理与版本化策略，配合 Decision Logs 审计 -> 生产监控与审计实践参考 Site Reliability Engineering（Betsy Beyer 等，Google SRE 图书，O'Reilly，2016）。

总结：OPA 以 Datalog 系的 Rego 语言实现策略即代码，把云端栈的授权决策抽象为对数据的声明式查询，并通过 Wasm、Bundle 与禁机集成落地为通用策略引擎。
