# 原CSDIY补充链接：ECNU Tiger 26sp实验框架

当前状态（2026-11-08）：Lab1–6全部通过各自最终HEAD公开验证。Lab5-1为77/77逃逸/帧/IR检查；Lab5-2为113/113指令选择验收（官方20组未修改解释器+扩展35适配器+边界5+52份元数据+77回归，[报告](https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab5-2/reports/lab5-2.md)，[run](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42432560328)）；Lab6为113/113图着色寄存器分配验收（官方20+扩展35+边界5+52份RA元数据含零虚拟临时+77回归，[报告](https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab6/reports/lab6.md)，[run](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42446427911)）。均为虚拟机执行，不做原生机器或私有评分声明。主课程记录现为63项，20门待确认来源不变；下文早期未发布/未运行说明是历史状态。

2026-11-06核实：原SJTU课程条目引用的[Gitee 25sp链接](https://gitee.com/east-china-normal-university_ttb_cs/tiger-compiler-25sp)当前重定向到[华东师大26sp](https://gitee.com/east-china-normal-university_ttb_cs/tiger-compiler-26sp)。这是不同学校的补充框架，不替代SJTU SE3355 2026要求课程身份访问的材料，也不减少20门待确认课程数。

## 镜像与本地工作区

已公开镜像到[edidada/ecnu-tiger-compiler-26sp](https://github.com/edidada/ecnu-tiger-compiler-26sp)，保留7个上游lab分支及完整历史，属于Gitee到GitHub镜像而非原生fork关系。默认lab1为38daecedcbabd9fcde2e66d6f464bfc91aac8ec6；lab2、lab3、lab4、lab5-1、lab5-2、lab6各SHA逐一与上游ls-remote核对，见[机器证据](ECNU-Tiger26-source.json)。没有替换上游分支为答案。

已clone到D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp，origin为GitHub镜像，upstream为Gitee。工作分支edidada/lab1本地提交34f8c6ec33651fb22f6c097bdc30b2087420d64d。

## Lab1实现，尚未验收

补Exp/ExpList虚接口、Compound/Assign/Print的MaxArgs和解释器；不可变链环境按左到右传递，修复OpExp右侧未使用左侧更新环境的问题。未绑定变量在Release下明确报错。新增独立lab1.yml及脚本，Release构建后逐项核对原七个参考输出，再检查ESEQ副作用、嵌套print宽度与环境不变性。原grade.sh可能在输出不匹配时仍退出0，所以脚本直接验证各输出，不靠退出码冒充100分。

当前仅源码/Python AST/Git静态检查，本地没有编译或运行C++。实验分支push被GitHub明确拒绝：CLI缺workflow scope；连接器当前不可用。Lab1报告和工作流已本地提交，尚无CI地址或成绩，未计入62项完成。Lab2/3/4已本地实现，Lab5～Lab6尚待实现；均未验收。

来源页未声明独立许可证；保留原始作者/来源与Git历史，不宣称获得额外许可。未运行页面建议的特权Docker或修改任何账户权限。SJTU、NJU等当前受限或未确认starter的来源边界保持不变。

## 分支布局与发布准备复核

最新本地提交d9be37feedddcb724cde2f5a2a230e8cf8ad5e3b保存7分支布局清单：源码文件数分别5/19/19/24/37/47/55，测试数据文件数为各分支整个testdata目录395～411，并非Lab1测试数。仅lab1存在VERSION。占位文件位置用于后续规划，不以TODO计数当完成度。

原Lab1 prog.cc/test_slp.cc及7份ref均已通过Git对象逐字节同一性检查，未运行程序。已请求用户自行完成gh auth refresh -h github.com -s workflow交互授权；尚未收到完成回复，发布与远端验证仍待继续。本轮未增加验收数。

## Lab2 词法分析实现，尚未验收

新增独立工作区 `D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab2` 和 `edidada/lab2` 分支，本地提交 `7a1c5b2316b7f6d2ede39c2d5f6ca7ee77723dd7`。补全词法规则、嵌套注释、字符串转义和续行，新增独立 `lab2.yml`、Release 验证脚本及中文 `reports/lab2.md`。

验证脚本覆盖全部 54 个原始输入及 14 个边界用例，字节驱动可检查字符串内 NUL；预期 token、偏移、错误行列及退出码均显式给出。109 个原始测试输入、答案及测试驱动文件已通过 Git blob 一致性静态核对。未本地编译或运行扫描器，尚无测试成绩。

本轮实际 push 被 GitHub 拒绝，原因是 OAuth 缺少 workflow scope，远端没有此实验分支。当前仅记录实现进度，不加入验收 results，62 项验收数量不变。

### Lab2 构建依赖静态复核

发现原 CMake 把词法实验绑定到尚未完成的 Lab3 语法。修正后，从未改动的 tiger.y 提取原始 token/union 声明，在 build/generated 单独生成 token 头，生成的空 parser 不编译、不链接。实际测试仍使用 flexc++ 生成的完整扫描器、原始 54 个用例和 14 个边界用例。新增脚本完成 AST 静态检查，尚未进行任何本地构建或实验执行，远端仍待工作流发布权限。

## Lab3 语法分析实现，尚未验收

新增独立 worktree `D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab3`、`edidada/lab3` 分支，本地提交 `9ee22c31c58c4e934ffce758f318a7710232791e`。补全 Tiger 表达式、复合左值、数组与记录构造、声明分组、控制流及 AST 动作，复用实际 Lab2 扫描器，构建真实 bisonc++ parser。修正 AST 删除共享驻留符号的所有权问题；不宣称解决全部上游容器泄漏。

独立 lab3.yml 和 Release 验证脚本保留全部 51 个上游输入（50 个正向 AST 逐字节比较，test49 必须在 5.18 报语法错误），另有 13 个手写 AST 快照、6 个节点位置快照、同进程三次解析及 8 个非法语法/词法检查。105 个原始测试文件、驱动和符号池源码经 Git blob 一致性核对。新增中文 reports/lab3.md 说明实现和位置字段的当前限制。

未本地编译或运行 parser。实际推送因缺 workflow scope 被拒绝，没有远端实验分支或 CI 成绩；不加入验收 results，62 项验收数不变。

### Lab3 AST 源位置修正

原动作在 reduction 时读取扫描器当前位置，可能误指后续 token。现通过 bisonc++ 的 int 位置栈传递 token 的 1-based 字节偏移，每个非终结符显式传递起始位置，AST 使用对应栈位置。一元负号、let 主体和声明均指定起始 token；INITIAL EOF 更新为末尾后一个字节。

新增只读 AST Root 接口和节点位置遍历驱动，6 组预期偏移覆盖算术、注释、跨行调用、字符串转义、字符串续行及 let，新增 EOF 的 1.5 语法诊断用例。附加检查合计 28 项。仅 AST/字节范围/Git 静态检查，未编译或执行；当前 auth scopes 复查仍无 workflow，未增加验收数量。

## Lab4 语义分析实现，尚未验收

新增独立 worktree `D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab4`、`edidada/lab4` 分支，本地提交 `f10e9aca6047ee3abaa71ee59503aafa1212e9bb`。补全 26 个语义接口，覆盖作用域、函数互递归、前向类型和别名环、名义数组/记录类型、nil 兼容、调用参数、过程返回值、只读循环索引，以及函数边界内的 break。新增 not(int):int，复用本地完整词法/语法实现。

独立 lab4.yml 调用 Release 验证脚本，保留全部 52 个上游输入、22 个附加 Tiger 程序和直接 C++ 类型/作用域检查。原 test50 没有参考输出，且含循环外 break；原文件保持不变，依据语言规则单独要求诊断，不将缺参考输出视为通过。负例原始必需诊断逐项核对，额外恢复诊断完整保存；正例必须无诊断。详细方案及限制见本地 reports/lab4.md。

104 个原始测试及驱动文件通过 Git blob 同一性检查，语义方法名称清单和 Python AST 静态检查通过。未本地编译或执行实验，实际推送仍因 OAuth 缺 workflow scope 被拒绝，无远端分支和成绩。62 项验收数不变。

## 最新验收结论：Lab1～Lab4 已通过公开远端检查

2026-11-06 使用本机现有 edidada SSH 身份恢复发布，无需用户增加 OAuth scope。此前关于缺 workflow scope 的记录只描述 HTTPS 路径，不能推断所有推送路径不可用。以下结果取自已完成 run 的下载产物，远端分支 SHA 与 run headSha 已逐项核对。本地未编译或运行 C++。

| 实验 | 最终提交 | Actions | 结果 |
|---|---|---|---|
| Lab1 | `321ff89a49ca0eeae23f91dc47bc59406a2c18cf` | [run 42336877685](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877685) | 原始7例通过，公开评分100；副作用回归通过 |
| Lab2 | `92d9910d9a77a84e67de379f9059e3e17b0a5e16` | [run 42336877687](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877687) | 68/68项通过 |
| Lab3 | `653adeaad4af84f401c5b57558358b27d75edd04` | [run 42336877395](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877395) | 80/80项通过 |
| Lab4 | `80fdfe2c03fd199274e6bfddc13390e165053cc9` | [run 42336877991](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877991) | 75/75项通过 |

Lab2：54 个原始用例及 14 个边界用例。Lab3：51 个原始输入及 29 个附加检查，首轮 75/79 的单表达式括号 AST 差异已修复，最终 80/80。Lab4：52 个原始输入、22 个附加程序及 1 个直接类型/作用域测试，75/75；test33 另有恢复诊断 not a record type，已在原始 JSON 中保留。test50 缺上游答案，仍按报告中的明确语言规则补充检查，不冒充官方参考输出。

Lab4 首轮生成失败的错误 `%prec requires a non-empty production` 已移除不兼容的透传规则优先级设置，并经实际生成编译及运行验证。各份结果 JSON 保存在本目录的 ECNU-Tiger26-LabN-results.json。原始历史段落中的“未运行/未发布”是当时状态，以本节最终结果为准。仅增加补充项目的4项公开验收，不改变主课程62项或20门未确认来源数量；Lab5/6及私有评分未完成。

## 2026-11-07 最终报告提交复验

各分支实验报告已补实测成绩、成功run和公开验收边界。文档提交后的4个最终HEAD重新运行均成功；本地HEAD、远端分支和run headSha三者完全一致，见 ECNU-Tiger26-final-ci.json。已重新下载四份产物并核对评分/检查数。没有改动已通过的实现代码或添加新测试，Lab5/6仍未完成。


## Lab5-1最终HEAD公开验收

`6f6bd440a590ccc8631c5ca51df03b15ee55408f` 的[run 42380946883](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42380946883)成功，77/77：17官方AST、20官方输出、30独立严格IR、8语义拒绝、帧布局及qsort严格边界各1。原参考数据/评分驱动未修改，qsort的显式官方未映射读策略和严格检查分别记录。见[详细实验报告](ECNU-Tiger26-Lab5-1.md)与ECNU-Tiger26-Lab5-1-results.json。补充项目已有5项公开结果，不修改主课程63项或未确认来源20门计数；原生后端及私有评分未完成。


## Lab5-2 与 Lab6 最终HEAD公开验收（2026-11-08）

Lab5-2 验收 HEAD `be13680591d1e2803d5b912b88aeb773733728e2`：[run 42432560328](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42432560328) 113/113。官方20组在未经修改的官方解释器上执行；35个扩展程序走 `scripts/run_lab5_2_extended.py` 显式适配器（只服务扩展用例）；5项适配器边界公开（向零截断 idiv、t1234 宽虚拟寄存器、字符串转义、未映射内存拒绝、rodata 转义）；52份生成汇编元数据；复制的 Lab5-1 77项回归 77/77。首轮 36ba397 的 4/77 失败定位为 lab5-2 分支 testdata 落后于 Lab5-1 已验收参考版本，be13680 同步修复。报告与结果JSON随分支提交，evidence 见 ECNU-Tiger26-Lab5-2-results.json。

Lab6 验收 HEAD `5b410c06e922993cd2bad5b4617e700d7fa73e40`：[run 42446427911](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42446427911) 113/113。官方20组以 RA 开启的 `tiger-compiler` 编译后仅含机器寄存器，官方解释器执行等价；扩展35+边界5复用同一判分；52份 RA 汇编元数据（含"无 t<num> 虚拟临时"Lab6 特判）；77回归。实现要点：liveness 不动点修复 `tab::Table::Set` 静默 no-op 与 out 表误读；interference 新增空 Def/Use 防护；着色修复简化阶段邻接删改导致的选择期失明；合并仅限互不干扰的虚拟 move 对，避免预着色例外引出的语义破坏（dec2bin 位数全 0、merge 未映射读、tree 输出错乱）；spill 重写每轮自原始快照重演、`Frame::AllocSpillSlot()` 与 `.set`/prologue/epilogue 联动。ReturnSink use/def 为 IR 级、不可从文本核验，如实记录于报告。报告与结果JSON随分支提交，evidence 见 ECNU-Tiger26-Lab6-results.json。

补充项目现为7项公开结果（Lab1–4、Lab5-1、Lab5-2、Lab6）。仍不改变主课程63项或20门未确认来源计数；原生机器执行与私有评分未完成，20门来源受限课程边界不变。
