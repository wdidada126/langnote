# CS110 Lab 5 EventBarrier 实现与并发验证

最终提交 `453ca9f8c66ead73ad41597e1704c25633f3c728`，分支 `edidada/cs110-labs`，[Actions 47349303573](https://github.com/edidada/cs110-legacy-starters/actions/runs/47349303573) completed/success。本项完成Lab5 Problem4的编码任务；[Problem1–3讨论题解答](CS110-lab5-discussion.md)另行提供，包括进程/线程、同步与读写锁纸面实现中的状态锁问题。讨论解答属于源码分析，不冒充运行验收；其他lab继续。

材料为[历史社区镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，Lab5 PDF SHA256 `09a914da11692598cc92ef601c830a3cbd49111fbf6d01231cc6f96444338fce`。题目要求不只让wait等待lift：晚到consumer可加入进行中的事件，past与lift都必须等全体consumer通过后返回。

状态mutex保护participants、open和generation。wait在同一锁内登记参与者并以open谓词等待；lift串行化producer，打开当前事件并通知所有消费者。past递减当前事件参与数，最后一个past关闭事件并增加generation，通知producer和其他past调用者；其他past以generation变化为返回条件。因此旧past/lift即使在唤醒时下一轮已经开始，也不会误等下一轮结束。事件关闭后的新wait计入下一轮，空事件立即完成。所有等待用condition_variable，不忙等。事件状态均受同一锁保护，无为每位消费者保存历史集合。

| 最终远程验证 | 结果 |
| --- | --- |
| 原ebtest | 原6位minstrel源码保持；每人必须在gatekeeper raises之后detects，再has crossed，所有人crossed后才lowers。 |
| 阻挡与late arrival | 6位早到consumer在lift前不通过；事件进行中第7位consumer立即通过wait加入同一事件。 |
| past及lift等待 | 先准许6人调用past，延后第7人；前6个past和producer lift都未提前返回，最后1人past后全部完成。否定检查有100ms观察窗口，不当作所有调度交错的形式证明。 |
| generation复用 | 8位consumer连续1000轮，共8000次通过，每轮所有人crossed后past才可完成；旧past返回和下一轮wait交错，全部次数精确匹配。 |
| 空事件/并发producer | 1000次单producer空lift，加4个producer各1000次并发空lift，总5000次完成。支持producer串行化，不承诺公平调度顺序。 |
| Helgrind | 同一完整独立测试集在官方3.28.0运行两遍。未过滤报告为43 errors/8 contexts；仅对下述glibc内部栈应用一条规则后0 errors。故意并发写volatile变量的负面对照在同规则下必须检测出Possible data race并返回99，工作流才成功。不能不加限定地称未过滤Helgrind零错误。 |

最终harness用显式mutex/condition_variable保护测试门闩和计数。旧版失败保留：run47346785603（24.04/3.22）报告28 errors/12 contexts；run47346848856（24.04/3.22）报告30 errors/13 contexts，堆栈是glibc内部cond_wait的signal-lock诊断；run47347301277（22.04/3.18.1）报告41688 errors/108 contexts，含mutex内部互斥状态告警及Possible data race，整体failure。它们的普通功能测试和检测器下功能测试均输出passed，但不能据此排除竞争。不能仅靠换旧发行版消除工具兼容问题。

升级3.28.0的run47348442814仍报9 errors/7 contexts，增加负面对照后的run47348553215在到达负面对照前因42 errors/8 contexts失败，均归档。升级本身没有消除原告警。

最终回到Ubuntu24.04，从[Valgrind官方发布页](https://valgrind.org/downloads/current.html)指定的3.28.0源码包构建检测器，核对该页SHA1并另存源包SHA256、构建日志、g++/glibc/Valgrind版本；可复用相同版本的CI缓存。完整harness先不抑制运行，必须功能通过，未过滤诊断不得含Possible data race，其他有线程标题的诊断必须是cond signal/broadcast且带__pthread_cond_wait_common栈。随后应用唯一Helgrind:Misc规则，依次要求pthread_cond_broadcast_WRK、pthread_cond_broadcast@*、__pthread_cond_wait_common三层栈，重新运行同完整harness；不匹配应用自身广播，也不抑制Helgrind:Race，所有规则原文和未过滤原报告保存。负面对照在同规则下实际验证竞争检测生效。

[Helgrind官方手册](https://valgrind.org/docs/manual/hg-manual.html/index.html)说明条件变量及系统线程库建模存在限制，部分未持锁通知属于dubious而非必然错误。这里将非常窄的libc内部替代广播栈作为工具兼容例外，不能凭绿色运行声称所有库告警根因都已形式证明，也没有删除失败报告。检测结论不扩大为无条件零错误、所有调度交错证明或Memcheck内存验收。

仅改event-barrier.h/cc及新增lab5.yml。原Makefile仍为历史g++-5/AFS库路径；workflow使用g++与仓库extra/ostreamlock源码直接构建原ebtest及独立harness。本地未编译或执行课程程序，构建和运行均在Actions。

使用边界：每次成功wait必须对应同一消费者的一次past；不能销毁仍有线程访问的对象。非法状态下past会抛logic_error，但不跟踪线程身份，不能检测所有重复/越权past。若参与者不调用past或退出，事件按契约持续等待，不含取消/超时恢复。零参与者的lift不是可记住供未来wait消费的信号。

[最终原工件与SHA256](CS110-lab5-evidence/final-47349303573/audit.json)。run.json为另取GitHub状态，其余下载工件按字节保留。Assignment1–7历史验证仍各对应报告记载的SHA；本次不将全部CS110讨论题或总课程目标标为完成。
