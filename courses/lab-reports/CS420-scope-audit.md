# CS420 KECC：公开实验范围验收审计

审计日期：2026-12-07。公开脚本范围完成；总仓库清单未完成。

## 要求来源与版本

官方[课程索引](https://github.com/kaist-cp/cs420/tree/13bf5c78363c3579191fd713cbacd3d31e1671b5)只有README，实际实验位于[KECC starter](https://github.com/kaist-cp/kecc-public/tree/1aa18bce300b40a213c540988a4c4234d73244cb)。本轮重新查询两个官方仓库HEAD，均仍与上述固定提交一致。课程索引说明实验为KECC翻译和优化，正式成绩由在线平台给出；本审计只验收可公开复现的代码和脚本，不涉及校内身份、提交或考试。

以starter原 `scripts/grade-*.sh`、`scripts/grade-all.sh` 和 `tests/test_examples.rs` 推导要求。没有以新增独立测试替换原测试，也没有把Debug结果代替Release，或把各分支成功拼成最终集成分支的成功。

## 要求与证据

| 要求 | 最终独立分支/证据 | 集成检查 |
|---|---|---|
| HW1 C AST打印、全仓fmt/Clippy、原Release测试、固定种子fuzz | af72f80 / [47840702899](https://github.com/edidada/kaist-kecc/actions/runs/47840702899)，独立16组；fuzz81例/跳过0 | 最终grade-all原样再执行 |
| HW2 IR生成、fmt/Clippy、原small/large Release、固定种子fuzz | 3e370d1 / [47844101203](https://github.com/edidada/kaist-kecc/actions/runs/47844101203)，独立18组C/IR对照、3组过量初始化拒绝；fuzz81例/跳过36 | 最终grade-all原样再执行 |
| HW3 CFG、Mem2reg、死代码、GVN的四份grade脚本及O1 | 27cb667 / [47841219021](https://github.com/edidada/kaist-kecc/actions/runs/47841219021)，各项Debug/Release、fmt/Clippy及独立8组运行/固定点 | 最终grade-all及全量原Release再执行 |
| IR文本解析/往返 | 2beb0bd / [47656408200](https://github.com/edidada/kaist-kecc/actions/runs/47656408200)，原始及独立往返 | 最终12项原Release包含IR解析 |
| HW4 RISC-V汇编、fmt/Clippy及原small/large Release | 387b043 / [47844896427](https://github.com/edidada/kaist-kecc/actions/runs/47844896427) | 原grade-all、全量原Release及分项测试 |
| 完整公开grade-all | 同一最终HEAD 387b043 的独立course-grade-all job | 原样bash scripts/grade-all.sh，All tests successful |
| 额外集成回归 | 最终HEAD的asm/lint job | 原始12项Release全部通过、16组clang/IR/QEMU、GCC双向ABI及手写窄整数探针 |

HW1/HW2均原样保留 `-n80 --seed 22`。脚本以i>num_iter结束，实际有效检查为81例。IRgen另有36例按原流程退出102或超时后跳过，日志未逐例记录原因；这些输入不算通过，也不能断言全部是已确认UB。固定Csmith2.3.0提交 `30dccd73b78652c4719f36572994778a5b233a4e`，不使用easy模式。集成job整体20分钟超时未触发。

## 源码和交付核验

各作业从固定starter建立独立分支，后续阶段导入前置实现。最终集成分支 `edidada/cs420-hw4-asm`，HEAD为 `387b0430a994d7df44e6b1c791efa597c9fb7a20`；HW2最终HEAD为 `3e370d1159b59ebd24803e2f875189d848632e61`。本地HEAD、远程分支、对应completed/success run的headSha逐一一致。

最终证据 `CS420-hw4-evidence/47844896427/source-integrity.json` 核验15个原始文件与starter Git对象逐字一致：原测试/辅助、支持范围检查、fuzz与安装脚本、10份grade脚本。另核验10个前置实现文件与验收来源一致。解释器的全局Value转换属于实现修正，不是测试修改。证据audit.json对18个文件记录SHA256，提交前再次对暂存Git blob校验；HW2本轮14个文件同样校验。全部编译、Clippy、原生C、解释器及QEMU执行位于GitHub Actions，本地仅编辑、rustfmt和Git静态检查。

## 完成边界

完成固定公开starter及其原始脚本、原始测试和已列独立回归的范围。框架原有忽略名单及AssertSupported约束保留；union、位域、指定初始化器等框架未支持特性不因本结果变为支持。完整C常量表达式、任意ABI/语法输入、性能最优寄存器分配及形式化正确性均不由这些有限测试证明。私有grader、课程平台成绩、正式提交和学分未验收。

清单的CS420项据上述公开范围勾选；仍需继续其他未完成课程，安全相关Lab继续按用户要求跳过，Ruby/Java顺延规则保留。
