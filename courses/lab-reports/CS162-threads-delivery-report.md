# CS162 Project 2 公开交付报告

按官方[Report](https://cs162.org/static/proj/proj-threads/docs/deliverables/report/)的Changes、Reflection、Testing组织。配套[实现设计](CS162-threads-design.md)、[五问概念题](CS162-threads-concept-check.md)与本轮终审结果共同限定交付范围。本报告是自学仓库的中文Markdown，未声称是校内Dropbox/Gradescope模板提交或TA评审记录。

## Changes

没有编码前正式设计文档，不能倒置时间线把本轮实现说明称为事前计划。可核实的实现演进如下：

1. timer_sleep原yield轮询改为有序截止队列及独立信号量，增加alarm-block检查真实阻塞状态。
2. 就绪/同步队列动态选择有效优先级，增加held_locks/waiting_lock与迭代捐赠；新增prio-transfer检查剩余等待者对新holder的捐赠及释放抢占。
3. 用户同步按进程、用户地址和类型登记，错误返回保留原用户库处理；新增sync-bound检查容量/同初值不同地址/无效存储和持锁退出。
4. 用户线程采用持久join记录、可复用独立栈、finished/detached分离；PCB保存PID/父引用，允许worker完成最终清理。新增用户返回取消检查，等所有共享资源使用者脱离后再清理。
5. 首版主线程pthread_exit与exit_owner共用计数通知，原join-exit-2真实超时。改为state_lock下条件变量广播，保留原检查器和超时，修复后FIFO/PRIO均通过。失败构建/提交/output/result已有[pthread证据](CS162-threads-pthread-results.json)。
6. 补充进程children发布/领取的锁保护，load成功后才公开节点；退出前先解除用户锁在TCB中的持有链接。加入全部23个任务C/H文件的固定版本格式检查和概念题的单点错误负对照。

## Reflection

本次是用户授权下的自动化实现、源码审查、中文文档和远端验证；没有可核实的校内组员姓名/分工或TA讨论，不编造这些经历。用户给出的实际约束包括本地不编译运行、Ruby/Java项目跳过、不新增Python源文件以及保留并行笔记。实现和测试运行由此会话完成，构建/测试执行环境为GitHub Actions的Ubuntu24/QEMU。

做得有效的是保留原检查器、把测试输出纳入交付而非只记录绿色状态，并将概念上的状态区分映射成可检查的资源所有权。首轮join-exit-2揭示了“已经up过通知”不等于“正确等待者会消费通知”；共享计数通知的设计推理不足，改为条件谓词与广播后更容易核对。

可改进点是更早将主线程逻辑退出、实际detach及进程清理的三个阶段写成明确状态表，并在实现前逐项审阅原测试。Pintos单项.output/.result有利于定位，但重复矩阵会产生同内容副本；本项目在清单中单独计数，避免以文件数冒充独立执行数。后续文件系统项目应继续沿用同样的资源所有权和最终HEAD证据约束。

## Testing

### alarm-block

目标是区分“睡眠期间真正阻塞”与“持续yield但时间满足”。父线程先等待started；子线程通知后timer_sleep(100)。FIFO使父线程恢复执行时可在关中断区检查子TCB状态为THREAD_BLOCKED；随后等待finished，子线程检查至少经过100tick。

实际成功核心输出：

```text
(alarm-block) begin
(alarm-block) PASS
(alarm-block) end
```

原始[output](CS162-threads-final-audit-evidence/threads-priority-evidence/src/threads/build/tests/threads/alarm-block.output)与[result](CS162-threads-final-audit-evidence/threads-priority-evidence/src/threads/build/tests/threads/alarm-block.result)由本轮最终提交重新产生。

两个非平凡潜在缺陷：

- 如果内核在等待时间时反复thread_yield，子线程状态将是READY而不是BLOCKED，父线程断言失败，输出PANIC且缺失PASS。
- 如果入队/阻塞间允许中断造成通知丢失，或到期处理没有移除并up该waiter，finished无法被通知，测试会超时而非输出PASS/end。

第二种是机制推导，没有执行该故障变体。计时检查不是CPU利用率性能基准，也没有覆盖全部中断交错。

### prio-transfer

main10持锁，medium30和high40依次阻塞并捐赠；main释放后high先取得锁，把base降至20，仍应因medium等待而保持effective30。high释放后medium应立即先完成临界区，再恢复high，此时high应为20；main最终恢复10并等待两线程结束。

实际成功核心输出：

```text
(prio-transfer) begin
(prio-transfer) PASS
(prio-transfer) end
```

原始[output](CS162-threads-final-audit-evidence/threads-priority-evidence/src/threads/build/tests/threads/prio-transfer.output)及[result](CS162-threads-final-audit-evidence/threads-priority-evidence/src/threads/build/tests/threads/prio-transfer.result)。

两个非平凡潜在缺陷：

- 如果剩余waiter的捐赠只应用于旧holder，high降base后会得到20而非30，优先级断言失败、缺失PASS。
- 如果lock_release只是unblock而不检查立即抢占，high会在medium执行之前观察medium_finished为false，断言失败而非PASS。

这两项是潜在缺陷分析，不伪称已跑对应变体。原测试priority-donate-sema的“base而非effective”单点变体另在远端隔离构建实跑，见概念题与终审负对照。

### sync-bound

初始化代码只读/内核地址和负信号量初值应返回false；随后正常登记每类256个（锁含入口已有console lock），下一次容量失败；仍能操作所有已登记对象。静态数组初始字节相同，要求按地址区分身份。get_tid应为稳定正数。最后持有一把用户锁直至进程退出，检查TCB链接清理。

实际成功核心输出：

```text
(sync-bound) begin
(sync-bound) PASS
(sync-bound) end
sync-bound: exit(0)
```

两个配置分别保存[FIFO output](CS162-threads-final-audit-evidence/user-threads-fifo/src/threads/build/tests/userprog/multithreading/sync-bound.output)、[FIFO result](CS162-threads-final-audit-evidence/user-threads-fifo/src/threads/build/tests/userprog/multithreading/sync-bound.result)、[PRIO output](CS162-threads-final-audit-evidence/user-threads-prio/src/threads/build/tests/userprog/multithreading/sync-bound.output)和[PRIO result](CS162-threads-final-audit-evidence/user-threads-prio/src/threads/build/tests/userprog/multithreading/sync-bound.result)。

两个非平凡潜在缺陷：

- 如果初始化把相同用户字节错误解释为同一内核锁索引，多个静态数组项将别名，后续批量获取出现重复获取失败exit(1)，而非PASS/exit(0)。
- 如果负初值初始化在拒绝前消耗计数，后续256个合法信号量会提前遇到容量错误，sema_check_init触发测试失败，而非PASS。

持锁退出还可暴露TCB持有链残留，但该附加覆盖不能当作一般内核内存安全证明。两个列出的故障同样属于分析，不是注入记录。

### 完整公开范围与结果状态

最终矩阵包含31原始用户线程+sync-bound在FIFO/PRIO各32项；26项内核；额外双调度18次同步；Project1原95+2报告；独立20轮生命周期。共205次正向测试执行，另有生命周期压力和概念错误负对照；源目录的9份prio同步镜像不重复计数。没有把模板fair/mlfqs测试或未执行的源码文件并入通过总数。

最终提交`19ffa8ee545c773c2765abd951179d4e9378a83e`的[43865557131](https://github.com/edidada/cs162-pintos/actions/runs/43865557131)六任务全部completed/success，远端HEAD一致。205次正向执行和20轮生命周期再次通过；23文件格式独立检查通过；隔离负对照由原检查器产生预期FAIL，并实际输出M先完成、缺失L downed。逐文件SHA256/计数与范围见[终审清单](CS162-threads-final-audit-results.json)。不能据此声称已获得校内评分。

## 正式交付差异

| 官方条目 | 可核实状态 |
| --- | --- |
| 核心功能及测试源码包含在Git仓库 | 独立edidada/proj-threads已推送，最终SHA由终审清单锁定 |
| 设计的数据/算法/同步/理由、五问概念题 | 中文实现后文档已写，不能替代事前计划的时间要求 |
| 新测试、原始output/result、两种潜在缺陷 | 本报告覆盖三项新增测试，原始证据随最终HEAD归档 |
| 格式与源码边界 | pinned clang-format18.1.8、原src/.clang-format、23任务C/H，远端结果见终审 |
| Dropbox官方模板与15页设计排版 | 未采用/未验证；Markdown不能证明满足版式要求 |
| 编码前提交与TA设计评审 | 未发生，没有追认或虚构 |
| Gradescope导出提交、官方autograder build | 未提交/未运行；官网Code页明确其评分使用同一公开测试、没有hidden tests，不将“未参加官方评分”等同于发现隐藏测试缺口 |
| 小组互评/口试/校内最终成绩 | 没有证据，不声称完成 |

上述外部课程环节未完成，不阻止继续推进其他自学实验；全课程目标仍保持未完成。
