# CS162 Project1 实现报告与交付审计

最终源码 `6ab737008ff62ff837376c772eda4bd8c7261798`，edidada/proj-userprog，[run43728154289](https://github.com/edidada/cs162-pintos/actions/runs/43728154289) completed/success。local/remote/artifact HEAD一致；默认95原测试+2独立测试97份result全部PASS，另有生命周期压力回归。全部编译运行在GitHub Ubuntu24.04/QEMU，本地不编译运行。

阅读路径：[实现后设计](CS162-userprog-design.md)、[三道概念题](CS162-userprog-concept-check.md)、[结果及哈希](CS162-userprog-delivery-results.json)。本报告按[官方报告要求](https://cs162.org/static/proj/proj-userprog/docs/deliverables/report/)组织内容，未声称已提交校内系统。

## Changes：实现演进与审查修正

没有事前TA批准设计，不能虚构“与TA讨论后改为某方案”。可审计演进是：先完整参数栈和stdout/用户映射预检；以每子loaded/exited及双引用替代模板全局信号量；增加文件表、全局FS锁和executable持有；fork采用eager页复制与同file引用共享offset。各阶段的源码/CI在相应results JSON中保留。

审查进一步修正两处：参数栈从最坏15字节padding估算改为按实际地址计算，避免把刚好可装入页的参数误拒绝；create先检查unsigned尺寸不超过INT_MAX，避免转入有符号off_t时变负触发底层断言。这些修改后重新完整跑95原测试，不以旧提交绿灯代替。

本轮2d86aeb首次已跑过95原测试，但独立测试缺少Make的TEST目标变量，输出重定向到.output而非test路径，检查器无法打开文件。6ab7370补显式输出目标，最终95+2及生命周期完整重跑通过。未修改原检查器期待值。

## Reflection：工作方式与限制

本工作区没有课程小组成员、TA评审或成员互评记录；本文不编造任何人完成哪部分或已通过口试。实现、CI编排、代码审查和文档均在本自动化会话中完成，用户提供总体目标和本地不编译等约束。不能据此填造校内个人贡献评分。

有效做法是阶段性保留最终HEAD/原始输出，wait引用模型先说明所有权，再用父先退出的实际事件顺序检查，避免把“启动了进程”或“CI绿”直接等同于所需行为。此前孤儿夹具只有次数断言时曾绿但顺序不满足，补顺序断言后才认可证据。

改进项：最初若先做完整设计与故障矩阵，可减少生命周期重构；自定义测试需明确Make目标变量与输出位置，不能只假定添加源文件就自动参与评分。粗粒度FS锁简单但限制并发，后续文件系统项目需细化。静态检查与运行证据分开记录，未观察到的交错不写成已证明。

## Testing 1：ro-target

目标：已映射但只读的代码页不能作为read输出缓冲；同时超大create不能使内核因off_t窄化panic。

机制：create(0xffffffffu)应失败，随后正常创建一字节文件并open，把main代码地址作为read目标。正确输出如下，独立Perl检查器期望进程exit(-1)，且不应出现invalid read returned：

```text
ro-target: before read into code
ro-target: exit(-1)
```

实际[output](CS162-userprog-delivery-evidence/src/userprog/build/tests/userprog/ro-target.output)及[result](CS162-userprog-delivery-evidence/src/userprog/build/tests/userprog/ro-target.result)已归档，result=PASS。

潜在缺陷A：若内核只检查地址存在而不检查PTE_W，底层file_read会向只读页写入，可能内核page fault/panic；输出将缺少受控exit(-1)，与当前PASS不同。若错误地允许写入并返回，则会出现invalid read returned和exit(1)。

潜在缺陷B：若create把0xffffffff直接窄化为负off_t再交给底层，可能触发inode长度断言；before read into code之前就panic，测试不能得到当前两行。这是两个不同输入阶段，不能把PTE权限检测与整数范围混为一项。

## Testing 2：fork-keep

目标：组合验证fork私有用户页、继承fd共享offset，以及子close后父引用仍有效。

机制：创建8字节共享文件并写ABCDEFGH，seek0；fork子读取ABC将offset推进3，改自己的volatile栈变量11→99，关闭fd并exit7。父wait7，确认自己变量仍11，tell(fd)==3，继续读DE，再close。正确输出：

```text
fork-keep: exit(7)
fork-keep: private memory and shared offset survive child close
fork-keep: exit(0)
```

实际[output](CS162-userprog-delivery-evidence/src/userprog/build/tests/userprog/fork-keep.output)及[result](CS162-userprog-delivery-evidence/src/userprog/build/tests/userprog/fork-keep.result)已归档，result=PASS。父wait后打印，输出顺序不依赖固定延时。

潜在缺陷A：若fork用file_reopen复制成独立offset，父tell仍0；ASSERT失败，成功行不会出现。若子close未使用共享引用计数而直接free，父tell/read访问失效对象，可能panic或内容错误，同样不能得到当前成功行。

潜在缺陷B：若fork把父子可写用户页映射到同物理页，子修改的private_value会污染父栈，父ASSERT(private_value==11)失败。与共享文件位置相反，用户可写页必须隔离；测试同时区分两种共享语义。

## 测试框架经验

报告两测试作为独立PROGS/output/Perl检查器运行，不加入原TESTS评分列表。原make check仍明确All95 tests passed，新增两份result另查PASS，不能把97说成97原测试。生命周期压力也是独立夹具，不伪装成第98个原测试。

改进建议是为额外测试统一定义源码、PUTFILES、TEST和result依赖，减少Make隐式规则难理解的问题；每个测试都检查明确最终状态而不只grep任意日志。覆盖缺陷时先说明触发机制与输出差异，再引用实际output，避免只复述实现。

## 交付矩阵

| 项目 | 当前证据 | 尚缺 |
|---|---|---|
| 参数/进程/文件/fork公开编码 | 最终95原测试、2补充测试、生命周期 | 任意故障/调度穷尽与私有grader |
| 结构/算法/同步/理由 | 实现后design.md覆盖各功能 | 事前设计、原模板排版、15页上限验证、TA review |
| Concept Check | 三项答案含原文件行号与新增覆盖 | 校内reader评分 |
| Report Changes/Reflection/Testing | 本文，真实输出与每测试两类缺陷 | Dropbox模板合规、团队互评/口试 |
| 代码格式/质量 | diff静态检查、原测试不改、源码引用 | 课程clang-format全量符合性审计 |
| 提交 | 分支源码及langnote证据已推送 | Gradescope/课程GitHub/小组评估未操作 |

官方模板链接在文本访问中仅返回JS提示，未复制到Dropbox或声称排版符合。设计按事后现状编写，不能补造发生在编码之前的时间顺序。下一步完成源码格式与实现边界最终审查，再审计Project2；整体CS162和全课程目标继续未完成。

JSON SHA256覆盖本次原始artifact，*-text保留字节，归档后核对磁盘/Git blob。并行用户笔记不纳入本次提交。
