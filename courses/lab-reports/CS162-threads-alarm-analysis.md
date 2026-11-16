# CS162 Project 2：范围审计与阻塞闹钟

## 官方范围与起点

2026-11-16核对官方[Project Threads](https://cs162.org/static/proj/proj-threads/)及其任务页。Project 2必须基于Project 1继续，不能用仅完成内核闹钟代替整个项目。

| 要求 | 当前状态与验收依据 |
| --- | --- |
| [高效闹钟](https://cs162.org/static/proj/proj-threads/docs/tasks/efficient-alarm-clock/) | 本阶段实现阻塞等待；远端测试结果见下文 |
| [严格优先级调度](https://cs162.org/static/proj/proj-threads/docs/tasks/strict-priority-scheduler/) | 尚未实现。包括立即抢占、同优先级轮转、锁/信号量/条件变量优先唤醒、多源及递归捐赠、释放撤回及新持有者继承等待者捐赠 |
| [用户线程](https://cs162.org/static/proj/proj-threads/docs/tasks/user-threads/) | 尚未实现。要求用户/内核线程1:1，共享PCB/地址空间/文件表，各自用户栈；不要求多线程fork集成 |
| [系统调用与进程语义](https://cs162.org/static/proj/proj-threads/docs/tasks/implementation-req/) | pthread_create/exit/join、get_tid、用户锁/信号量注册与操作待做；join同进程且仅一次，已退出线程可join，主线程可被join；主线程pthread_exit等待其余线程；exit终止所有用户执行并协调清理。异常退出码优先于exit，再优先于主线程pthread_exit的0 |
| [新增测试](https://cs162.org/static/proj/proj-threads/docs/tasks/testing/) | 至少一个覆盖原测试缺口且名字不超过14字符的测试；本阶段新增11字符alarm-block |
| 设计、报告及课程交付 | 后续逐项完成公开文档。事前设计评审、校内私有grader、口试与小组评价没有证据，不声称完成 |

源码仓库edidada/cs162-pintos，独立分支edidada/proj-threads，起点为已验证Project1的c6e7e8e9af4b4877d32b7a4c028856f7e9ae4335。Project1分支保留。

当前模板threads/Make.vars还列出fair与mlfqs相关测试；不能将这些条目自动等同于当前官网Project2的必做功能，也不能用部分alarm测试支持整个make check通过的结论。multithreading/Make.tests列出31个原始用户线程测试，目前未运行。

## 闹钟设计

timer_sleep正数时建立位于自身内核栈的waiter，含截止tick、独立信号量和链表节点。关中断后读取当前tick、按截止时间插入sleepers，并在保持关中断的情况下sema_down；入队与阻塞之间不会丢失唤醒。恢复执行后才恢复原中断状态，waiter生命周期覆盖整个链表驻留时间。

timer_interrupt每tick只检查有序队首，弹出全部到期项并sema_up。中断上下文不阻塞、不分配内存。无到期项时检查O(1)，唤醒k项O(k)，插入O(n)。0与负数立即返回；大正数截止时间加法饱和至INT64_MAX，避免溢出导致提前返回。timer_mdelay/udelay/ndelay的短延迟忙等待用途保持原语义。

## 验证范围

独立workflow proj-threads.yml只在本分支触发。Ubuntu24/QEMU远端编译src/threads，原始alarm-single、alarm-multiple、alarm-simultaneous、alarm-zero、alarm-negative均使用原检查器。alarm-priority需要尚未实现的优先级调度器，留待下一阶段。

新增alarm-block：父线程先在started信号量等待，子线程通知后调用timer_sleep(100)。FIFO下父线程再次取得CPU时断言子线程状态为THREAD_BLOCKED，随后等待finished，并由子线程断言至少经过100tick。原yield实现会让子线程留在READY队列，因而即使原来的计时/顺序测试能通过，该测试也应失败。它验证阻塞状态与最短等待，不是CPU利用率基准，也不是所有中断交错或INT64_MAX长睡眠的运行证明。

本地仅编辑、格式化、diff检查、Git操作和证据读取，没有本地编译或执行实验。没有新增Python源文件。

最终提交`bbb6a0d0f3fb98cff585581ccdc654f0cb3de816`，远端[43860434948](https://github.com/edidada/cs162-pintos/actions/runs/43860434948)为completed/success，远端HEAD一致。5原始测试+1新增测试的6个result全部PASS。原始build/commit/output/result在[证据目录](CS162-threads-alarm-evidence/)，逐文件SHA256见[结果清单](CS162-threads-alarm-results.json)。没有运行完整Project2套件，也没有实跑旧yield版本的反事实测试；旧版失败判断来自控制流分析。
