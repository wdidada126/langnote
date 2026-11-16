# CS162 Project 2：用户线程生命周期

## 范围与官方语义

本阶段基于已验证用户同步的45de7ced74ddbebae9dfcac83b4a93d51a173d82，在独立edidada/proj-threads分支继续。依据[User threads](https://cs162.org/static/proj/proj-threads/docs/tasks/user-threads/)与[Implementation requirements](https://cs162.org/static/proj/proj-threads/docs/tasks/implementation-req/)，用户线程和内核线程1:1，共享地址空间、文件表及子进程关系，具有独立用户栈。fork保留单线程行为；官方不要求多线程fork集成。

pthread_join只能针对本进程其他线程、仅一次，也允许等待已结束线程或主线程。主线程pthread_exit先通知joiner，再等待其他线程完成，最终退出码0。任意线程exit终止整个进程；异常退出码-1优先于显式exit，再优先于主线程pthread_exit。官方允许假设进入内核的线程不会无限阻塞，但特别要求处理pthread_join等待者的取消。

## PCB、TCB与所有权

| 对象 | 所有者与生命周期 |
| --- | --- |
| PCB/state_lock/changed条件变量 | 所有用户线程共享；一个exit_owner在其他线程不再引用资源后清理 |
| main_state | 嵌入PCB，稳定保存主TID、join状态；主线程逻辑退出后仍可供其他线程join |
| worker user_thread记录 | PCB线程列表持有；实际退出后仍保留join信息；join完成且实际detach后可删除，否则进程最终清理 |
| TCB.user_thread/pcb | 当前内核线程到记录/PCB的引用；detach完成共享更新后清空，之后只执行不访问PCB的thread_exit |
| worker用户栈 | 分配一个PAL_USER零页；从127个总槽中选空闲槽，退出立即清映射/释放页并归还槽 |
| 主用户栈 | 保留到整个进程最终清理，允许主线程pthread_exit后的joiner读取主线程传入的栈参数 |
| parent_status | 由PCB拥有原先主TCB持有的子状态引用；即使由worker完成最终清理，也能通知父进程且只通知一次 |

finished表示join可完成，detached表示背后内核线程已放弃共享资源。这两种状态不能混同：进程取消会提前将所有记录标为finished，刚创建但尚未运行的线程其thread指针也可能为NULL。join只有在detached后才能回收worker记录，避免提前释放尚未启动线程的launch.state。

## 创建、栈与join

pthread_execute在state_lock下预留槽、映射栈页、登记记录和live_threads，然后thread_create。失败时撤销列表、计数、槽和页；成功后在释放锁前填TID，新线程通过同一锁同步。其入口切换到共享页表，将stub函数设为EIP，构造fake return/function/argument三个栈字，初始ESP为栈顶减20，使ESP模16为12。

每槽预留MAX_STACK_PAGES*PGSIZE即8MiB虚拟区间；本项目当前只映射一个栈页，没有实现自动栈增长。总槽数127，含主线程，最低编号空槽优先复用。stack_slots和页表修改由state_lock保护。

join在锁下查找同进程记录、拒绝自身/未知TID/已join，并先标记joined；随后释放锁等待该记录的独立done信号量。实际detach释放所持用户锁、解除用户栈映射、减少live_threads并清空TCB共享引用，最后在锁下通知done和changed。已退出但未join的记录保存到join或最终清理，避免只用TCB地址导致悬空。

## 进程终止与系统调用

process_terminate在state_lock下按退出优先级更新状态，选举唯一exit_owner，标记所有记录finished以唤醒joiner，并广播changed。其他线程在用户态trap返回边界执行process_check_exit，在继续任何用户指令前detach。外部中断先完成PIC应答并退出external-interrupt上下文，才允许执行可能阻塞的清理；用户返回检查前关中断，关闭“检查后被抢占、再返回用户态”的窗口，由IRET恢复用户IF。新pthread首次进入用户态也在同一关中断窗口检查取消。

内核中已开始的有限操作完成后到达外层用户trap边界；进入内核后无限阻塞的用户IO/自身锁死等遵循官方简化边界，不宣称支持一般的异步取消。exit_owner等待live_threads只剩自身，再统一关闭文件、解除可执行保护、释放子进程引用、销毁页表/同步对象/线程记录/PCB，并通知父进程。即使主线程实际先detach，PCB保存的PID和parent_status仍稳定。

主线程pthread_exit逻辑完成main_state，保留其用户栈与TCB，在changed条件变量上等待其余线程。若其他线程调用exit，则主线程醒后走取消detach；若正常只剩主线程，则以最低优先级规则设置退出码0并统一清理。

子进程列表的插入和wait领取由state_lock保护，等待退出时释放此锁。exec/fork在load成功后才公开子状态，避免多线程wait在load失败清理前领取同一节点。文件描述符列表和共享文件位置继续由原process_fs_lock保护，exec的新进程仍只有一个主线程。

## 首轮失败与修复

首轮4b09d20471ff324f72128ec1de23c8baaad76195的FIFO测试在join-exit-2超时61秒，实际输出到“Thread starting”后停住；此前24个选择项已运行完成。原方案用一个计数信号量同时通知主线程pthread_exit和worker exit_owner，worker可能消耗本应唤醒主线程的token，然后双方再次阻塞。这是真实失败，不是网络超时或日志下载问题。

修复为state_lock保护的changed条件变量：状态变化时广播，每个等待者检查自己的live_threads/exiting谓词，条件检查和入等待队列受同一锁保护；不同等待者使用各自的内部信号量，不再相互消耗通知。没有增加测试超时、修改原检查器或删除join-exit-2。修复后取消了三个已被新源码取代的运行，保留首轮失败原始output/result用于审计。

## 远端验证计划与边界

用户线程矩阵从Make.tests逐行读取所有multithreading_TESTS：31个原始测试+sync-bound，共32个，分别在FIFO/PRIO执行。包括126线程两轮创建复用、递归join、主线程join退出、exec/wait、100线程文件IO终止清理、OOM重复和PCB并发同步。其他任务重跑26项内核、双调度18次同步接口，以及Project1原95项、ro-target/fork-keep两个报告测试和独立20轮生命周期压力。

本地仅编辑、clang-format18.1.8及dry-run/Werror、diff/Git和证据读取，没有本地编译运行，没有新增Python源文件。完整课程设计/报告模板、事前TA评审、私有grader、口试等仍无证据；全课程目标仍未完成。

最终提交`ba962763def78396f51eefc9a673dce6a260f5f6`，远端[43864341433](https://github.com/edidada/cs162-pintos/actions/runs/43864341433)四个任务completed/success，远端HEAD一致。31原始用户线程+sync-bound分别FIFO/PRIO全部PASS，并对照官方模板Make.tests确认31项没有遗漏；两配置create-reuse原文均有126次first及126次second。内核26项、同步双配置18次、Project1原95+2报告共97项全部PASS，合计205次执行；214份最终result含9份prio同步镜像，逐字节核对后未重复计数。生命周期20轮实际父先于孤儿leaf完成的顺序再次断言通过。

原始证据在[目录](CS162-threads-pthread-evidence/)，逐文件SHA256和精确计数见[清单](CS162-threads-pthread-results.json)。其中initial-failure-43863861181只保存首轮失败的构建/提交/错误输出与结果，不混入最终PASS统计。原始OOM压力两配置通过，不能扩大成所有泄漏/调度交错、无限内核阻塞或私有grader已验收。后续仍需Project2完整设计、概念题、报告与格式/源码边界终审。
