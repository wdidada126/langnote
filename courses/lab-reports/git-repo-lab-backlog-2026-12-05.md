# Git 仓库代码 Lab 后续清单（Codex/agy 提交审计）

生成日期：2026-12-05

执行范围更新（2026-12-13）：按用户要求，后续跳过 TypeScript（TS）/JavaScript（JS）相关 Lab，包括以 TS/JS、React、React Native、Node.js 为主要实现内容的作业；目前明确包括 CS571 HW0–HW11、mitweb Catbook/skeleton、fullstackopen，以及 CS142 的剩余 TS/JS 项目与补验。已有源码、报告和验收证据保留；未完成项标记为“跳过”，不计为完成，也不再推进实现、补验或重新运行 CI。其他课程仅因配套页面、工具或依赖使用 JS/TS，不自动排除；仍按 Lab 的主要实现内容判断。安全相关跳过及 Ruby/Java 顺延规则继续生效。

上述四门课程及其仓库已同步写入 `courses/csdiy-lab-catalog.json` 的 `execution_policy.status=skipped`；台账的历史实现与验收记录保留，跳过不会改写为已完成。

执行更新（2026-12-05）：按用户要求跳过安全相关 Lab（MIT6.1600、MIT6.858、CSE365、CSE466、SEEDLabs）。CA Lab1/Lab2 公开自学范围已实现并完成远程验收，详见 `CA-lab1-analysis.md`、`CA-lab2-analysis.md`；物理 UPMEM、私有 grader、bonus 未验收。DDCA Lab8/9 软件验证完成，FPGA/Vivado 另算。

后续进展：CA Lab1 `06b9193` 已集成 L2/DRAM/写回/刷新，Actions `47518401274` 完成成功：四种宏组合各 95 个原输入架构回归，以及缓存/周期/刷新/MSHR 断言。对照数据已归档；独立时序终审和 PDF 报告尚未完成，继续保留未完成状态。
审计范围：`langnote` 仓库 Git 提交记录 + `courses/csdiy-lab-catalog.json` 机器台账 + 本机课程实验仓库目录
本次操作：只读审计并新增本文件；未运行、未修改任何课程代码。

## 1. 结论摘要

- **Codex/agy 归档阶段提交**：作者 `aaabbbcc`，`2026-11-06` 至 `2026-12-05` 共 **444** 个提交；最新提交 `561bd29a Correct CS161 archived run count to include internal suite rerun`。
- **课程台账规模**：83 门课程，**107 个已验证 Git 仓库/实验起点**，**241 条课程 Lab 结果**，另有 4 个附加项目（rCore、cs224n_gpt、ECNU-Tiger26、CS148 自学库）。
- **已有远程验收证据**：**28 门课 / 52 个仓库**有 `lab_results`；其中 CS61B、Algo、6.006、CS110、N2T、CS61C、CS162、MIT6.824、CS50AI、PKU-Compilers 等已形成较完整证据链。
- **完全未做**：**35 门课 / 55 个仓库**已克隆或已导入 starter，但 `lab_results` 为 0。
- **无公开 starter / 身份受限**：**20 门课**，不应算作“有 Git 仓库但没做”，需要先解决获取渠道。
- **局部未做**：部分已完成课程仍有未覆盖仓库或 Lab（CS169 两个 Ruby 作业、DDCA 实体硬件、CS149 asst5、CS168 2026 transport 等）。
- **现行过滤**：安全相关和 TS/JS 相关 Lab 跳过；Ruby/Java/cs61b-fa26 继续顺延。本清单保留历史条目与证据，跳过项不进入后续执行队列，也不标为完成。

> 根目录下 132 个 `*.git` 目录是个人仓库镜像，与本清单统计的课程 Lab 仓库不是同一集合；本清单按台账中的 107 个课程仓库判定。

## 2. 判定口径

| 状态 | 判定 |
|---|---|
| 已完成/有证据 | 台账有 `lab_results`，且包含远端 CI/Actions、报告或原工件哈希 |
| 未做 | 仓库已 clone/fork/导入 starter，但课程 `lab_results` 为空 |
| 部分完成 | 课程有结果，但 `labs_status` 明确仍有“待/未/其余”项，或同课程存在零结果仓库 |
| 不可做/受限 | 无公开 starter、需校内身份、需专用硬件或课程平台发放 |
| 跳过 | 按用户要求排除的安全或 TS/JS 相关 Lab；保留历史记录，不进入执行队列，不计为完成 |
| 完成边界 | 只代表公开源码与公开测试范围；不代表私有 grader、校内提交、正式 DUE 或课程学分 |

## 3. Codex/agy 提交记录审计

### 3.1 最近 10 条归档提交

| 日期 | 提交 | 内容 |
|---|---|---|
| 2026-12-05 | `561bd29a` | 修正 CS161 归档运行计数 |
| 2026-12-05 | `a85f4548` | CS161 加密共享设计、最终测试与内部规范修正 |
| 2026-12-05 | `d86d955a` | CS170 最近点对原测试与独立 oracle |
| 2026-12-05 | `89233821` | CS170 HW04 DFS 原测试与独立验收 |
| 2026-12-05 | `667d3add` | CS110 Assignment8 TCP MapReduce / 葡萄酒数据 / Makefile |
| 2026-12-04 | `9eddcb81` | CS110 Assignment8 框架与 Odyssey 源清单 |
| 2026-12-04 | `f278d3cb` | CS110 Lab7 mapper/reducer 部分验收 |
| 2026-12-04 | `c3f6e067` | CS110 Lab6 脚本服务器 |
| 2026-12-04 | `4189eec0` | CS110 Lab1 描述符实验 |
| 2026-12-04 | `7fcb8534` | CS110 Lab2 exargs 与调试 |

### 3.2 最近阶段覆盖的课程

CS161、CS170、CS110、CS168、CS50AI、CS162、CMU 10-414、CS142、CS148、CS224n、PKU 编译、GAMES101/202、NJUOS、CS61C、CS61B、N2T、CS144、MIT 6.824、CS149、CS122、CMU 11-785 等。

结论：Codex/agy 近期主要在做 **已有 starter 的收尾与证据归档**，而不是新仓库开工；因此下一阶段的主要增量在“完全未做”的 55 个仓库，以及部分完成课程的剩余 Lab。

## 4. 完全未做的 Git 仓库（35 门课 / 55 个仓库）

路径基准：`D:\develops\git\github\`。表中只写相对路径。

### 4.1 系统与安全（7 门 / 8 仓库）

| 课程 | 仓库 | 下一批 Lab（按仓库目录/官方结构） |
|---|---|---|
| CA | `c\eth-ca-f26` | Lab1 Memory Hierarchy → Lab2 Processing-in-Memory |
| HITOS | `c\hit-oslab-starter` | 历史 Linux 0.11 的[系统调用](HITOS-syscalls-analysis.md)、[进程运行轨迹](HITOS-process-trace-analysis.md)、[信号量](HITOS-semaphores-analysis.md)和[地址映射与共享内存](HITOS-shared-memory-analysis.md)已通过远程验收。共享内存 `371d44b` / `49219422560` 完成两次物理翻译和 Ubuntu、Bochs 各 501 项。其余实验待完成 |
| MIT6.1600 | `py\mit-61600-labs` | `bad-random` → `escape` → `fuzz` → `hash` → `merkle` → `ssh` → `timing` → `wasm` |
| MIT6.858 | `py\mit-6566-lab-2026` | 官方 Lab1–5，代码在 `zoobar` |
| CSE365 | `c\cse365-dojo` | `access-control`、`binary-exploitation`、`cryptography`、`intercepting-communication`、`reverse-engineering`、`web-security`、`integrated-security` |
| CSE466 | `c\cse466-system-security` | `kernel-security`、`race-conditions`、`sandboxing`、`speculative-execution`、`system-exploitation` |
| CSE466 | `c\cse466-program-security` | `program-exploitation`、`return-oriented-programming`、`dynamic-allocator-misuse`、`reverse-engineering` |
| SEEDLabs | `py\seed-labs` | 先选一条线：`category-software` / `category-network` / `category-web` / `category-crypto` |

### 4.2 数据库（4 门 / 6 仓库）

| 课程 | 仓库 | 下一批 Lab |
|---|---|---|
| CS186 | `java\cs186-fa26-proj0` | Proj0 Java（按过滤规则延后） |
| CS186 | `py\cs186-fa26-proj1` | Proj1 SQL（16视图已验收） |
| CS186 | `java\cs186-fa26-rookiedb` | RookieDB 底座与后续 query/join/concurrency/recovery |
| 15445 | `cpp\csdiy-bustub` | Bustub Project0 → Project1 → Project2 → Project3/4（以当前学期页为准） |
| CS346 | `cpp\cs346-redbase` | RedBase 分阶段：存储 → 索引 → 查询 → 事务 |
| 15799 | `py\csdiy-noisepage-pilot` | Noisepage pilot 实验，先跑通构建与 smoke |

### 4.3 编译与程序语言（3 门 / 4 仓库）

| 课程 | 仓库 | 下一批 Lab |
|---|---|---|
| CS420 | `rust\kaist-cs420` | KAIST CS420 框架实验 |
| CS420 | `rust\kaist-kecc` | KECC 编译器实验（`src`/`tests`/`examples`） |
| USTC-Compilers | `cpp\ustc-compiler-warmup` | 仅 Git warm-up；主体编译 starter 尚未取得，**阻塞** |
| CS242 | `py\cs242-f19-assignments` | `lab1`、`lab2` → `assign1`–`assign8` → `final` |

### 4.4 软件工程与程序分析（2 门 / 2 仓库）

| 课程 | 仓库 | 下一批 Lab |
|---|---|---|
| NJU-SoftwareAnalysis | `java\csdiy-tai-e` | Tai-e Assignments，按 `src`/`java-benchmarks` 进度逐项 |
| PKU-SoftwareAnalysis | `java\pku-sa-2020` | `project1` → `project2` |

### 4.5 图形、Web 与前端（6 门 / 18 仓库）

| 课程 | 仓库 | 下一批 Lab |
|---|---|---|
| GAMES103 | `csharp\games103-official` | Unity `HW1` → `HW2` → `HW3` → `HW4` |
| 15462 | `cpp\csdiy-scotty3d` | Scotty3D `assignments` 顺序推进 |
| USTC-CG | `cpp\ustc-cg-2026` | 已核对 2026 `Homeworks`：明确要求私有仓库；待私有验证渠道，不发布公开解答，未完成 |
| mitweb | `js\mit-weblab-catbook` | **跳过（TS/JS）**：Catbook 系列 Lab |
| mitweb | `js\mit-weblab-skeleton` | **跳过（TS/JS）**：课程 skeleton 基线，配合 Catbook |
| fullstackopen | `js\fullstack-routed-anecdotes` | **跳过（TS/JS）**：routed anecdotes 及后续 part |
| CS571 | `js\cs571-s26-hw0` … `hw11` | **跳过（TS/JS）**：HW0–HW11；已有证据保留，未完成项不再推进 |

### 4.6 数据科学与机器学习（13 门 / 17 仓库）

| 课程 | 仓库 | 下一批 Lab |
|---|---|---|
| Data100 | `py\data100-fa26` | `hw` → `proj` → `disc`/`lec` 配套 |
| NeuralNets-ZeroToHero | `py\nn-zero-to-hero` | `lectures` 视频跟做；无正式 grader，按 notebook/脚本自测 |
| CS189 | `py\cs189-fa26` | 仓库仅 `lecture`；需先从课程页取得 HW |
| CMU15-442 | `py\mlsys-assignment1` | Assignment1 |
| CMU15-442 | `py\mlsys-assignment2` | Assignment2 |
| CMU15-442 | `py\mlsys-tirx-gemm` | TIRx GEMM |
| CMU15-442 | `py\mlsys-distributed-training` | 分布式训练实验 |
| EML | `py\mit-65940-f26-lab1` | Lab1 GPU Basics → Lab0/2/3/4 notebooks；Lab5 官方 DOCX 完整校验，五项 x86 内核已实现，原始远程内核/单轮聊天/PDF与ZIP已验，各技术端到端性能对比待做 |
| EML | `py\mit-65940-f26-notebooks` | Lab0、Lab2、Lab3、Lab4 notebook |
| MLC | `py\mlc-notebooks` | `assignment` → `tutorial`；`mlc-llm` 为依赖 |
| CSE234 | `py\cse234-w25-pa` | PA1 → PA2 → PA3 |
| LHY | `py\ntu-ml-2026` | HW1–HW10 官方 Colab |
| NYU-DLSP21 | `py\nyu-dlsp21` | 仓库仅 `docs`/`res`；需从课程页补 notebook |
| CS231 | `py\cs231n-2026` | Assignment1 → Assignment2 → Assignment3 |
| CS224w | `py\cs224w-f26-templates` | HW1–HW3 书面模板；Colab 编程实验待核实 |
| CS285 | `py\cs285-spring2026` | HW1 → HW5；`final_project_*` 后置 |
| MIT6.S184 | `py\mit-6s184-diffusion-labs` | `labs` 顺序推进；`solutions` 仅参考 |

## 5. 部分完成：还剩代码 Lab 的课程/仓库

| 课程 | 已有结果 | 剩余代码 Lab / 验收点 |
|---|---|---|
| CS169 | 7 项 Ruby 作业 | `cs169-hw-http-intro`、`cs169-hw-agile-iterations`（Ruby，现行过滤，顺延） |
| DDCA | Lab6–9 软件范围 | Vivado/FPGA 环境另算 |
| MIT6.S081 | util/syscall/pgtbl/traps/cow | `net` 首版待 CI/独立验证；之后 `lock`/`fs`/`mmap` 等 2026 其余实验；仓库注明 AGENTS 禁止 AI 解答，需先确认规则 |
| CS149 | asst1–asst4 公开范围 | asst1 prog6 官方数据/PCA/myth；asst2 ARM 性能；asst3 GPU 运行；asst4 Trainium；asst5 需 H100/Trainium，**硬件阻塞** |
| CS168 | Traceroute、Transport、Routing | `cs168-fa26-transport` 台账无本地路径；2026 transport 需确认仓库/分支 |
| CS144 | check0–3、5–7 单机 | Checkpoint4 完整测量；Check7 真实多人/大拓扑/PDF；Check0 最终 SHA 独立 HTTP 验证 |
| topdown | RDT 模拟器 | 其余网络实验尚未导入；先补官方 lab 包 |
| CS122 | HW1–7、Challenge1/2 SF0.01 | 更大 SF；私有评分/TPC 认证不冒充 |
| CS142 | Project1–8 功能 | **跳过（TS/JS）**：剩余项目与补验不再推进；保留历史证据，Project8 讲解视频、提交链接及课程形式/校内提交仍未完成 |
| CS148 | HW3/5/6/7/8 自学范围 | HW1/HW2/HW4、最终项目、现场问答；无官方 fork，使用自建 `cs148-labs` |
| CMU10-414 | HW0–HW4 CPU/notebook | HW3 GPU 运行与性能；HW4 真实 GPU；私有评分 |
| CS224n | W26 A1/A2/A3 | A4 真实 Vertex 评测/人工审查/红队；GPT2 Quora、完整分类评估与消融 |
| CS162 | HW0–HW2、Memory/HTTP/RPC/Rust、Pintos Project1–3 | Project2 交付终审、Project3 正式课程形式；其余 HW/私有 grader |
| CS110 | Assignment1–8、Lab1–7 | 公开代码基本收口；剩余是 myth/AFS/私有评分等环境验收 |
| CS61B | 19 项（lab02/03/05/06/07/09/10、proj1–4、HW） | GUI/私有 grader/其他项目；当前过滤，低优先级 |
| CSAPP | 7 个 Lab | Malloc 11 条官方评分 trace；Arch CPE 8.30 未达 9；校内评分边界 |
| CS61C | lab00–06、proj1–3 | 个人机器/账号配置、Hive、AutoRemind、Gradescope 等课程形式 |
| NJUOS | M1–M4、M5–M9 公开范围 | M5 稀疏空间比例；M8 仍 24 图未恢复；M9 未实测断电 |

## 6. 无公开 Starter / 受限课程（20 门，不计入“仓库未做”）

| 类型 | 课程 |
|---|---|
| 需校内/课程平台身份 | 6.031、CS143、SJTU-Compilers、CS229、CMU11-785、MIT6-7960、CMU10-708、STA4273、CS229M、17803、AICS、ML（Coursera Labs）、CS230（Coursera Labs）、EECS498-007 |
| 无独立公开 starter / 期次待核实 | 6.046、topdown_ustc、NJU-Compilers、Cambridge-Semantics、STAT8201 |
| 特殊：无官方 fork 但有自学结果 | CS148（自建 `edidada/cs148-labs`，非官方 fork） |

处理原则：先补来源审计，不把社区答案、课程讲义、LaTeX 模板或旧期次材料冒充当期 starter。

## 7. 后续执行顺序（可勾选清单）

### P0：本地已就绪、单 Lab 成本低，先做“能最快形成证据”的仓库

- [x] CA `eth-ca-f26`：Lab1 `7bc7a60` / `47518934637`；Lab2 `6fde50b` / `47519890746`，完整矩阵和PDF验收；限公开模拟器范围
- [x] DDCA `eth-ddca-s26`：Lab8 `cbaaa03` / `47533384853`；Lab9 `8cc520f` / `47521295117`，公开软件范围；Vivado/FPGA未验收
- [ ] CS169：`hw-http-intro`、`hw-agile-iterations`（Ruby，过滤生效则顺延）
- [ ] CS242：Lab1–2、Assignment1–8非安全部分及Lean final必做已归档；4最终 `7a43a53` / `47553696054` 通过；extra credit和其他可选final未做
- **跳过（安全）MIT6.1600**：`bad-random`、`escape`、`fuzz`、`hash`。
- **跳过（安全）MIT6.858**：Lab1、Lab2（`zoobar`）。
- **跳过（安全）CSE365**：`access-control`、`web-security`、`cryptography`。

### P1：系统/数据库/编译主线，形成第二组完整证据链

- [ ] CS186：SQL Proj1 `7e8b5a1` / `47553080429` 原17项输出+18独立断言已归档；Java Proj0与RookieDB按过滤规则延后
- [x] 15445：Fall2026 P0 Robin Hood `885a8c7` / `47585221452` 双配置原16+独立2/ASan/格式lint-tidy已归档；P1 ARC `2e8dc7e` / `47585463440` 双配置原14+独立2/ASan/性能/格式lint-tidy已归档；P2 B+树 `92fb956` / `47585472222` 双配置原18+独立5/ASan/格式lint-tidy/短基准已归档；P0–2严格clang-tidy15补验完成；P3 `5e8f089` / `47586070957` 双配置22原SQL+99独立对照/ASan/完整tidy/文件磁盘回收断言已归档；P4 `576de18` / `47587809163` 双配置28原+独立4/ASan/完整tidy/双Terrier短基准已归档；私有grader与正式评分未验收
- [x] CS346：RedBase `5ae39de` / `47589245094` 原67+独立2、PF/RM/IX、24次SQLite SQL及EX有界块哈希连接验收；45份证据归档，正式课程审批评分未验收
- [x] CS420：固定公开starter范围已验收；HW1 af72f80 / 47840702899；HW2 3e370d1 / 47844101203；HW3 27cb667 / 47841219021；IR文本2beb0bd / 47656408200；最终集成387b043 / 47844896427原样grade-all、12项原Release、16组端到端和外部ABI全部通过；fuzz各81例、跳过0/36分开记录，详见[范围审计](CS420-scope-audit.md)；私有grader/正式评分未验收
- [ ] NJU-SoftwareAnalysis：Tai-e 前两项
- [ ] PKU-SoftwareAnalysis：`project1`
- [ ] CS149：先补 asst1 prog6 官方数据；asst5 等硬件
- [ ] MIT6.S081：确认 AGENTS 规则后处理 `net` 收尾

### P2：Web/图形/ML 大批量仓库，按课程批量推进

- **跳过（TS/JS）mitweb / fullstackopen**：Catbook、skeleton、routed anecdotes 及相关后续 Lab 不再进入执行队列。
- **跳过（TS/JS）CS142**：已有 Project1–8 功能证据保留，剩余项目与补验不再进入执行队列，不将未完成项改记为完成。

- **跳过（TS/JS）CS571 HW0–HW11**：以下仅保留历史验收记录；HW0 `175e0fb` / `47852339081` JSON字段与hw0/me.json提交ZIP已验收；HW2 `c9358c5` / `47853854548` 六项功能及44项浏览器断言通过；HW1 `a4fa344` / `47933778242` 25项浏览器断言通过；HW3 `05d26fb` / `47934476983` 生产构建/组件lint/79项浏览器断言通过；HW4 `feb17b4` / `47936049218` 36项浏览器断言、HW5 `5a4608f` / `47936062178` 24项浏览器断言及各生产构建通过；HW6 `e36c916` / `47939593826` 原生产构建/任务组件lint/75项浏览器断言通过（显式模拟接口，无真实论坛写操作）；HW7 `1de4f28` / `48600173474` 原Android生产导出及33项原生UI断言通过，四图/演示录屏归档；HW0–7公开功能已有证据，真实ID/API/Gradescope/Canvas未验收，HW10 e2a8478 / 48702168480 生产构建/lint/61项浏览器断言已通过并归档；HW11 bc1dc3c / 48703354469 构建/任务lint/342项浏览器断言、截图/28秒录屏已归档；HW8–9未完成，按新范围跳过，不再继续原生验收
- [ ] CMU15-442：Assignment1 `64e9b9f` / `47847133672` 七项必做、原28+独立13、原100轮digits准确率96.1111%已归档；Assignment2、TIRx GEMM和分布式训练继续；分布式task01–11最终`5e8a708`/`47850966309`原33+独立7、ZeRO训练90.5%及三种全量训练通过；A2 `f7dc387` / `47934579766` 手工结构等价与64 trace/12配置通过，GPU数值/调优/性能/最佳trace仍待验收
- [ ] Data100：HW01 1984889 / 48705220576 原50项公开测试通过并归档；Q5/Q6、本人录音及正式提交未完成。HW02 6d4410d / 48922084016 全部13个编程题、53项原公开断言通过并归档，Q4f1232行；书面AI辅助草稿未人工评分，正式PDF/Pensive提交未完成；HW03 875f043 / 48923386413 原36项断言及真实模型低置信度检查通过，图像/书面草稿已写并归档，未人工评分或正式提交；HW04 454f69c / 48925163412 远程执行和独立数据检查通过，四张图最终目视核对并归档，全部人工评分及Pensive提交未完成；HW06 0719e36 / 48925268150 仅三项明确允许LLM帮助的可视化远程通过、目视核对并归档，其他受限题、问卷及手写未完成；Project A1 e44b906 / 48926056535 仅获准实现已写：Q2aii真实数据原3项测试通过，后续函数/图仅合成夹具验证；受限题、前置清洗及真实后续结果未完成，已归档；其余HW/proj继续。
- [ ] CS231：assignment1
- [ ] CS285：HW1–3公开自学交付已验收，正式提交未做。HW3原矩阵中11组成功，Pacman由 `a628038` / `49089540282` 续训至百万步并实载终态，最高十回合平均2615。`868586d` / `49220728479` 远程验证12个完整工件和74个ZIP条目，六页PDF及22.75 MB ZIP已归档。[HW3交付](CS285-hw3-analysis.md)；HW4 `2f8bd2b` / `48951044847` 十项独立检查通过，完整模型训练及交付待验；HW5 SAC+BC及IQL已验百万步和α对照，FQL cube α100最终96%且达标，soccer调参及HW5交付待验。[HW5进展](CS285-hw5-analysis.md)
- [ ] EML：Lab1 → Lab0 → Lab2
- [ ] CSE234：PA1
- [ ] GAMES103：HW1–HW4及各bonus算法已实现；最终70ed6bd的HW1/HW2/HW3回归49088136073/49088177928/49088183378分别9/12/13项成功，HW4十四项49088136222成功，含四组原100×100网格各360帧；全部完整工件SHA256/API/CRC已验。保留HW1穿透、HW2较大应变、HW4双向下沉与大瞬态波幅限制；真实Unity场景导入/交互仍未验收，整套未完成。详见[HW1](GAMES103-HW1-analysis.md)、[HW2](GAMES103-HW2-analysis.md)、[HW3](GAMES103-HW3-analysis.md)、[HW4](GAMES103-HW4-analysis.md)
- [ ] 15462：Scotty3D 第一个 assignment
- [ ] USTC-CG：2026 作业规范已核对；必须私有仓库，待私有验证渠道；HW0 五项 C++ 练习及后续 Homeworks 未实现

### P3：先补来源或环境，暂不作为代码 Lab

- [ ] HITOS：历史 BIOS 引导、系统调用、进程轨迹、信号量、地址映射与共享内存、终端设备控制和 proc 文件系统已验收。基于内核栈的切换、历史指导的交换分区与页面置换及当前 MOOC 验收仍待完成。[引导实验](HITOS-boot-analysis.md) · [终端实验](HITOS-terminal-analysis.md) · [proc 实验](HITOS-proc-analysis.md)
- [ ] USTC-Compilers：取得主体 starter 后再开工
- [ ] CS168 2026 transport：确认仓库/分支
- [ ] NYU-DLSP21：补 notebook
- [ ] CS189：补 HW
- [ ] NeuralNets-ZeroToHero：按视频自学，不设正式 lab
- [ ] CS148：HW1/HW2/HW4 与最终项目
- [ ] 其余身份受限课程：只做来源复核，不冒充 starter

## 8. 每个 Lab 的归档规范（沿用现有证据链）

1. 在对应仓库建独立分支：`edidada/<course>-<lab>`，不覆盖原 starter。
2. 原测试必须保留；新增独立 oracle/边界测试放在单独目录，不修改课程测试。
3. 所有构建和运行在 GitHub Actions 远程执行；按现行约定本地不运行课程。
4. 归档三件套：
   - `courses/lab-reports/<COURSE>-<lab>-analysis.md`
   - `courses/lab-reports/<COURSE>-<lab>-evidence/<run-id>/`（run.json、audit.json、原始日志/哈希）
   - 更新 `courses/csdiy-lab-catalog.json` 的 `verified_repositories` / `lab_results`
5. 同步在 `todo.md` 追加一条中文摘要，写明：commit、run id、通过项、未覆盖边界。
6. 不声称私有 grader、校内提交、正式 DUE、课程学分或生产级安全；失败和未完成项保留原始证据。

## 9. 复现审计命令

```powershell
# Codex/agy 阶段提交范围
git log --author='aaabbbcc' --format='%ad' --date=short | Sort-Object | Select-Object -First 1
git log --author='aaabbbcc' --format='%ad' --date=short | Sort-Object | Select-Object -Last 1
git rev-list --count --author='aaabbbcc' HEAD

# 课程/仓库/结果统计：PowerShell here-string 写入临时脚本后执行
@'
import json
d = json.load(open(r'courses/csdiy-lab-catalog.json', encoding='utf-8'))
g0 = [c for c in d['courses'] if c.get('verified_repositories') and not c.get('lab_results')]
g1 = [c for c in d['courses'] if c.get('verified_repositories') and c.get('lab_results')]
g2 = [c for c in d['courses'] if not c.get('verified_repositories')]
print('courses/g0/g1/g2:', len(d['courses']), len(g0), len(g1), len(g2))
print('repos:', sum(len(c.get('verified_repositories', [])) for c in d['courses']))
'@ | Set-Content "$env:TEMP\catalog-stats.py"
python "$env:TEMP\catalog-stats.py"
```


- CS285 HW2 公开自学交付完成：40bc56a / 48948623395，18组完整训练、五项条件通过；六页报告含全部命令，2.13MB ZIP含18组完整目录和源码，89文件字节比对通过。详见 CS285-hw2-analysis.md；正式提交未做，HW3–5及全目标仍未完成。

- EML Lab1 已开始：4a0abae同步实现两notebook的GEMM/attention/GeLU数学核心，新增远程独立检查；roofline、GPU profiling/性能及完整lab仍未完成，详见EML-lab1-analysis.md。


- EML Lab0：8ab874b / 48955721682结构与梯度通过；bd9480c已配置原20轮完整CIFAR训练及恢复checkpoint，准确率与预测图待验收，不计完成。


- EML Lab2 c2b8537开始实现幅度/Wanda/通道剪枝核心；仅配置独立数学检查，真实PPL/微调/性能尚未验收，详见EML-lab2-analysis.md。Lab0完整20轮训练仍观察原48955837566。


- EML Lab2 真实模型基线：3bc76dd / 48989946294 已实际加载原 Gemma，但 Hugging Face 返回401 gated repo，真实PPL/剪枝训练仍待授权访问；同SHA独立检查48989946151成功。未用其他模型替代，其他Lab继续。

- EML Lab3：80b29c4 / 48991553956原准确率数据40000训练/10000验证、10epoch完成，MAE约0.175个百分点；48991553974七项独立检查与同SHA Lab0/2检查成功，checkpoint及完整ZIP已核验。Q2–Q7代码补齐，真实VWW NAS/完整书面题未完成，详见[Lab3报告](EML-lab3-analysis.md)。
- EML Lab5：2026-12-12复查[官方Fall2026页面](https://hanlab.mit.edu/courses/2026-fall-65940)已出现[Lab5 Drive文件夹](https://drive.google.com/drive/folders/1ZA9ZpLFHnEXr8sJ-e4lkJyMGvtoQ55A0)链接；旧“未公开”为11月快照，不能据此排除后续Lab5。两份官方DOCX完整artifact哈希/CRC已核验；指定tinychat-tutorial五项x86 W4A8内核已实现，原始远程内核评价48996382323全通过、组合7.15倍；原聊天48996840002成功，最终AMD组合内核6.23倍，8页PDF/26文件ZIP已验；各技术端到端性能对比待做，详见[Lab5报告](EML-lab5-analysis.md)。

- EML Lab3真实VWW NAS：d639c31 / 48993964834已completed-success，完整4030张真实VWW验证：随机92.134%/53.769M/250KB，进化92.878%/59.802M/250KB，均满足Q9三条件；原图像包与完整结果artifact哈希/CRC通过，其他探索/书面题未完成。

- EML Lab0完整产物：16620131649全包103130515字节SHA256与GitHub API一致、全部ZIP CRC及8项文件哈希已核验，详见Lab0报告。
- EML Lab4：6ed80e3补齐量化/显著通道保护/自动缩放实现；首次独立检查48994382406失败，后续修正通过，详见下条；完整Lab未完成，详见[Lab4报告](EML-lab4-analysis.md)。

- EML Lab4最新验收：7edbf02 / 48994626203八项独立检查及原两项公开测试通过；同SHA Lab0/2、Lab3检查成功。真实OPT基线PPL已通过，量化比较和完整Lab仍未完成。

- EML Lab4真实基线：17ca673 / 48994892910已completed-success，原OPT-1.3B FP32、40×2048 WikiText窗口PPL=14.468928；完整artifact哈希/CRC已验。后续完整八组量化比较首次48997087713因缺zstandard解压依赖失败，c3a56f4已补依赖，48997286033运行中；HW5续训48989377163已完成百万步、最终16%/最好28%。

- EML后续实验：Lab3 Q10 A经90f37de / 49012479826原API实测8.302128M MACs/72KB，有可行见证；Q10 B的27组必经层下界核对49012705990、Q1的11组完整4030图像评价49012598948运行中。Lab5六种实现完整聊天端到端对比c04dbaa / 49012373804运行中；未以旧内核加速替代聊天加速。

- EML Lab3 Q10终态：c97ecf3 / 49012705990通过27组必经层形状核对及原源码审阅；A有8.302128M/72KB可行见证，B因不可跳过的1×1扩展卷积需要至少72KB>64KB而不可行；答案同步da59c44。Q1/Q8及整份Lab仍未完成。

- EML Lab3 Q8：743b2e0 / 49013185415已启动原四约束×弱/调参配置共8次搜索及完整4030图像验证；同SHA三个数值检查成功，真实比较待终态。Lab5当前c04dbaa / 49012373684原六项内核+单轮聊天回归成功且完整artifact哈希/CRC已验，六种聊天比较49012373804仍运行。


### 2026-12-13 新实验终态与完整性补验

- 范围继续跳过安全和TS/JS主实现Lab，跳过不计完成；Ruby/Java继续顺延。
- EML Lab3：Q1十一组原4030图像评价49012598948、Q8四约束双配置八次评价49013185415均completed-success，全工件SHA256/API及CRC通过，答案和cell62调优参数同步5f901d5。四组Q8调优实际准确率92.2829/93.1266/92.4814/93.4739%，单seed联合配置比较不推断单参数因果。原cell57另需四约束×300候选随机搜索，49067075208已启动，整份Lab继续未完成。
- EML Lab4：48997286033八组完整40窗口量化比较success，显著1%17.143986、随机1%120.051231、scale2 18.933119、auto20点17.922625 PPL；保留实际FP32伪量化边界。c477b3c / 49066598633五张原图success且全工件已验、书面答案补齐；181MB量化工件还在下载核验，最终公开交付审计待做。
- EML Lab5：c04dbaa / 49012373804六种完整聊天比较success、完整工件哈希CRC通过。同runner组合内核约6.286倍，整轮879.730→152.785秒；输出和步数不同，5.758仅记观察比。九页PDF和41文件ZIP已更新、渲染及逐文件核验，所选x86公开自学范围完成，无正式身份提交。详见[最终Lab5报告](EML-lab5-analysis.md)。
- CS285 HW3：58b7eee完整checkpoint保存replay/Adam/target/LR/环境/RNG并通过实际Atari及训练循环split-resume逐值比较。49065342690恢复检查gate成功、segment1运行中，按原seed1及百万步预算从头训练；未冒充续接旧408k，1500门槛及PDF/ZIP待验。旧49065237274已确认cancelled，被修正版替代。
- CS285 HW5：原六组工作流48954437862现全部终态failure，IQL/FQL不再标记运行或排队；须读取各自实际checkpoint/日志区分训练预算和后处理失败。已有SAC+BC cube审计及soccer成功续训证据保持有效，不把原失败workflow改写为成功。


- EML Lab3最终补验：5f901d5 / 49067075208四约束×300候选及4030图像评价全部成功，完整16MB工件SHA256/API及CRC已验。Q1–Q10每项代码/原预算/书面答案已[终审](EML-lab3-evidence/public-requirement-audit.json)，公开自学范围完成；无正式评分。50M随机92.3573%略高于进化92.2829%，报告保留该结果，不宣称进化普遍占优。
- CS285 HW5：763c996 / 49067559281四组只读审计成功，真实checkpoint均running：IQL cube600001/soccer500001，FQL两组700001；部分最好成功率80%/20%/0%/0%，不冒称正式预算或门槛完成。四个完整审计工件哈希/CRC通过。a148c7e / 49067882061已严格校验原SHA和步数后仅续训这四组，IQL两组运行/FQL排队；当前独立八项检查49067881933成功。原workflow后处理缺torch已修复且改手动触发，不重复原六组。
- EML Lab4最终归档：181MB完整量化工件API SHA256/CRC及实际校准特征SHA通过，八组原预算PPL、五张原图、原公开测试及完整书面答案逐项终审通过，公开编号题范围完成；保持CPU FP32伪量化/无正式评分边界。


### 2026-12-13 HW5完整对照与CSE234执行渠道

- CS285 HW5：5f4ac79 / 49070186263配置八组原百万步alpha对照，SAC+BC cube30/300、IQL cube1/10、FQL cube30/100及soccer3/10，350k/270分钟分段但总预算仍原1M。十项检查及连续/分段实际FQL更新的checkpoint/Adam/RNG/CSV逐值比较成功；SAC+BC cube 三值对照已核验，α30/100/300 最终4%/100%/92%，后两组过75%门槛。两个新百万步工件整包已验，IQL cube α1/3/10 的百万步最终72%/84%/92%，均过60%，两个新增工件均已整包核验。FQL 的其余组合和交付包待完成。原HW3及HW5续训保持运行。
- CSE234 PA1已实现本地代码；首轮53项51通过、2个原LayerNorm用例将3×4输出指定为normalized_shape=[3]，保持原测试和合法形状语义，不记全部通过；完整20epoch MNIST及原性能benchmark未启动。复核[官网](https://haoailab.com/cse234-w25/assignments/)发现明确不允许公开解答，已撤回本次新建公开实现分支/失败运行，本地源码和原证据保留。当前凭证无账单读取权限，私有验证等待免费额度确认；不是TS/JS跳过项，也不计完成。详见[CSE234 PA1进展](CSE234-PA1-analysis.md)。
- 15462 Scotty3D的README同样明确要求私有仓库；目前仅只读核对，未修改或推送解答。其主实现是C++，配套Maekfile.js不触发TS/JS过滤；后续须使用合适私有验证渠道。
- USTC-CG 2026：官方源码 `504732e0764aaf3445670e6e578edc61ff9f08fa` 的 [Homeworks 规范](https://github.com/USTC-CG/USTC_CG_26/blob/504732e0764aaf3445670e6e578edc61ff9f08fa/Homeworks/README.md) 要求 private fork，并明确“设为私有的，不要公开”。已确认 `project` 为起点、`documents` 为要求、`samples` 为参考；HW0 是五项依次完成的 C++ 练习，须先实现再读对应参考。本轮只读核对，未发布公开实现；私有 Actions 免费额度仍待确认，未使用付费资源。该限制不属于 TS/JS 跳过，不计完成。

- GAMES103 HW1：b7f977a / 49073378717 completed-success，7项解析/机制检查和双算法各29416原OBJ顶点×360帧通过；完整artifact的API SHA256/CRC及仅替换两个脚本的Unity包已核验归档。形状匹配最低y=-0.09330657、最高x=2.1073022，保留实际离散穿透；适配器不执行Unity引擎，HW1不标完整完成。后续按官方2021 HW2讲义继续C#布料模拟，仍跳过安全和TS/JS主实现Lab。
- GAMES103 HW2：6fbb058 / 49076243761 completed-success，8项独立解析/机制与4组原441顶点×360帧数值检查通过；保留原32迭代及所有控制参数，工件完整SHA256/API/CRC与仅双脚本替换包核验归档。固定点误差0，最小自由顶点球心距2.6999996；最大边长相对误差隐式0.6671、PBD1.5380，未冒称低应变或完整验收。原CSV/末帧网格图详见[HW2报告](GAMES103-HW2-analysis.md)。同SHA HW1回归49076243600成功，真实Unity交互/渲染仍待补。
- GAMES103 HW3：cd863c3 / 49077464237 completed-success，13项涵盖独立能量梯度、力/力矩、平滑/积分/摩擦及原400节点1389单元×360帧的双应力落下/Space四轨迹。基本StVK与原SVD signed-stretch bonus均实现，原参数/10子步及原SVD不改；四轨迹最小det(F)约0.75437、翻转0，完整工件SHA256/API/CRC通过。首轮5261e55 / 49077249181为9通过3失败，根因测试适配器Max NaN语义，按Unity官方源码修复且失败证据保留。同最终SHA的HW1/HW2回归成功，指标与原运行相同；三份原场景引擎验收仍未完成。详见[HW3报告](GAMES103-HW3-analysis.md)，下一个为HW4。
- GAMES103 HW4：70ed6bd / 49088136222 completed-success，10项解析/机制和四组原100×100网格×360帧共14项通过；保留原CG、rate/damping/gamma及八子步，必做和可切换双向bonus均实现。前三轮8/13、11/13、10/13失败已归档；修正导出并按Neumann总量恒等式补偿float量化，未放宽原水量门槛，最终最大总高度漂移1.8161e-6、最大单列补偿2.7338e-6。完整工件和仅单脚本替换Unity包的SHA256/API/CRC已核验；同SHA HW1–HW3回归全部成功。双向仍有较大下沉/波幅，真实Unity与正式提交均未验，不标整套完成；详见[HW4报告](GAMES103-HW4-analysis.md)。安全和TS/JS跳过规则持续生效。
- CS285 HW5 IQL：a148c7e / 49067882061的两个IQL job已success，远程重载均completed/1000001；cube最终84%/最好96%、soccer最终8%/最好20%，达到各自原60%/5%最终门槛。两个完整工件SHA256/API/CRC及checkpoint字节SHA通过；保留旧CSV重复610k/620k与510k/520k/530k，另存101行有效视图。FQL α1 两 job 已在远程重载完成，各跑满百万步，cube 最终 0%、soccer 最好 4%，均未过原门槛。FQL 两完整工件的 SHA256/API/CRC 已验，49067882061 整体成功。α 对照、PDF/ZIP 和整份 HW5 仍未完成，详见[HW5报告](CS285-hw5-analysis.md)。
- CS285 HW3 Pacman：a628038 / 49089540282 已终态成功，四段从279406续训到原百万步，最终远程重载 completed/1000000。840000步最高十回合平均2615，通过1500门槛，990000步最后平均1186。第一段322MB整包及内层checkpoint已验，最终553MB工件的小记录已逐项CRC核对，整包下载及PDF/ZIP待完成。详见[HW3报告](CS285-hw3-analysis.md)。
- CS285 HW3 已完成公开自学交付：`868586d` / `49220728479` 成功核验原12组工件全部字节数、SHA256和CRC，包含最终553 MB Pacman整包。六页PDF已逐页目视检查，22.75 MB ZIP含74项，均与工件或源码字节匹配。Pacman训练图使用明确标注的30回合训练均值及原十回合评估均值。正式提交未做，安全及TS/JS Lab继续跳过。[PDF](CS285-hw3-evidence/delivery/CS285-hw3-report.pdf) · [ZIP](CS285-hw3-evidence/delivery/submit.zip)
- HITOS 终端设备控制 `8c7954d` / `49223011904` 已通过原 Bochs 内核与客体验收。三次 F12 切换覆盖四屏原 VGA 和截图，输入字节、反色、标点、数字、串口和普通文件均核验，工件 SHA256/API/CRC 通过。同 SHA 回归 `49223197619` 成功，当前 MOOC 正式提交待验。[终端报告](HITOS-terminal-analysis.md)
- HITOS 历史 BIOS 引导 `81536a2` / `49224190127` 已通过 16/32 MiB Bochs 验收。独立软盘镜像从启动扇区进入 SETUP 并停在实模式，实际 BIOS 参数与 VGA 显示逐项一致。整包 SHA256/API/CRC、两张截图和可启动镜像已归档。[引导报告](HITOS-boot-analysis.md)
- HITOS proc 文件系统 `f03651f` / `49225228776` 已通过两次 Bochs 引导及客体验收。三个节点跨重启的 inode 编号相同，进程快照随重新打开更新，普通文件分配和释放实测恰好改变三块和一个 inode。原系统调用、进程轨迹、信号量、地址映射和共享内存回归通过，同 SHA 终端回归 `49225229859` 成功，两份整包 SHA256/API/CRC 已核验。[proc 报告](HITOS-proc-analysis.md)
- CS285 HW5 FQL cube 的 α=1/30/100 三组均完成百万步，最终成功率分别为 0%／40%／96%，α=100 达到官方 >80% 终点门槛。两组新终态 checkpoint 与完整工件 SHA256/API/CRC 已核验。soccer α=3/10 在原 `49070186263` 中运行，整份 HW5 的 PDF 和 ZIP 仍待交付。[FQL 对照](CS285-hw5-analysis.md)
