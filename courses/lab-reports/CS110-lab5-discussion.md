# Lab 5 讨论题：进程、线程、读写锁

对应本目录历史 Handout 的 Problem 1–3。以下为源码与操作系统语义分析；Problem 4 的 EventBarrier 运行证据另见工作流。本文不将讨论结论冒充运行测试。

## Problem 1：Threads vs Processes

1. **私有地址空间**：进程的虚拟地址由自己的映射解释。同一个数值地址在不同进程中可对应不同物理页，普通写入不会直接改变另一进程的私有内存；共享映射是显式例外。
2. **优点**：故障和数据隔离，模块无需默认信任彼此，独立分配/释放内存，避免普通指针写坏别的进程。
3. **代价**：交换数据需要 IPC、共享内存或复制/序列化；还需管理进程生命周期。fork 通常借助写时复制，不意味着立刻复制全部物理内存。
4. **此前如何跨越隔离**：pipe、重定向后的文件描述符、socket、共享 mmap；ptrace 允许在权限检查下观察/修改目标状态。dup/fork 共享的 open file description 还可共享文件偏移，但不会使普通堆内存共享。
5. **谁能决定**：程序通常主动创建共享映射、读写 IPC、允许被追踪；但操作系统权限模型也允许有权限的调试器介入，子进程继承的描述符也不需要再次同意。不能把地址空间隔离等同于绝对保密。
6. **farm/stsh 如何通信**：farm 用管道交任务/结果，以 SIGSTOP/SIGCONT 和 waitpid 协调工作状态；stsh 用 fork/exec、管道、进程组、终端控制和子进程状态协调。不能把普通全局变量当成进程间队列。
7. **同一进程能否 exec 两次**：可以先后运行不同程序映像，但第一次成功 exec 不返回旧代码。原程序中的第二条 exec 只有第一次失败才有机会执行；若新程序再次 exec，PID 仍可相同。
8. **轻量进程**：线程也有程序计数器、寄存器、栈和独立调度状态，但共享进程的地址空间及大量资源，建立通信通常比建立隔离进程简单。不是承诺任何线程操作都比进程操作快。
9. **虚拟进程**：调度器把有限 CPU 时间复用成多个看似独立推进的执行流；单核并发仍靠交错执行，多核才可能同时执行。
10. **共享地址空间利弊**：直接传指针和共享数据方便，复制少；代价是数据竞争、锁顺序问题、对象生命周期协调和故障传播。每个线程的栈在同一地址空间中，也并非内存保护意义上的私有区域。
11. **复用 PID/TID 抽象**：可复用内核任务调度、身份管理、监控及亲和性接口。Linux 主线程 TID 等于 TGID/getpid，其他线程有独立内核 TID；pthread_t/std::thread::id 不应直接当成内核 TID。Handout 举例的连续数值不是通用保证，其他任务分配和 ID 回收会影响数值。
12. **对普通线程 TID 调 waitpid**：不能替代 pthread_join/std::thread::join；同进程的普通线程不是可等待的子进程，通常失败并报告 ECHILD。这里不讨论 ptrace 或特殊 clone 等扩展情况。
13. **对 TID 调 sched_setaffinity**：Linux 修改该指定线程的可运行 CPU 集合，仍受 cpuset、可用 CPU 和权限限制；pid=0 表示当前调用线程。
14. **固定 CPU 的收益与代价**：可减少迁移与缓存重新预热，有利局部性和延迟；也可能造成负载不均。亲和性是运行资格约束，不能保证独占或持续获得 CPU。
15. **何时偏爱线程**：任务代码已可作为库函数调用，共享数据量大、频繁协作，且能控制同步和对象生命周期。
16. **何时偏爱进程**：需要隔离故障/权限，运行现成外部可执行文件，或避免库的全局状态在同进程并发冲突。
17. **线程调用 fork**：父进程保留所有线程，子进程只保留调用线程。内存中锁可能仍标记为由已经不存在的线程持有；多线程父进程 fork 后的子进程在 exec 前只能使用异步信号安全操作，不能随意调用 C++分配器/iostream 等库代码。
18. **线程调用成功的 exec**：替换整个进程映像，其他线程被销毁；不会仅把一个线程变为另一个独立程序。
19. **用线程实现 farm**：把分解函数做成库函数，固定 worker 从同步任务队列取工作，结果经共享队列返回，以 condition_variable 或 semaphore 协调。若只有外部 factor 可执行文件且无法重写/链接其算法，就不能仅凭线程调用它而完全不依赖进程。
20. **用进程实现 aggregate**：固定 worker 进程通过 pipe/socket 接收 URL，返回序列化文章词频/错误；主进程去重、合并并写索引。不要假设子进程对 RSSIndex 的普通内存修改会回到父进程。
21. **线程对 stsh 的帮助**：可辅助日志或独立 I/O，但运行外部程序仍需进程，终端前台进程组也仍是进程概念。随意增加线程会让 fork 前后安全、信号屏蔽与作业表同步更复杂，不能代替 fork/exec/waitpid。

以上 Linux 语义核对：[fork(2)](https://man7.org/linux/man-pages/man2/fork.2.html)、[execve(2)](https://man7.org/linux/man-pages/man2/execve.2.html)、[wait(2)](https://man7.org/linux/man-pages/man2/waitpid.2.html)、[sched_setaffinity(2)](https://man7.org/linux/man-pages/man2/sched_setaffinity.2.html)。这些资料解释系统接口，不作为本作业程序已测试的证据。

## Problem 2：同步指令

1. **单核上的 i--**：普通共享 int 的读取、计算、写回仍可能被线程切换打断，单核并不使它成为原子操作；C++中未同步的冲突访问构成数据竞争。用 mutex 或合适的 atomic 操作。
2. **mutex 与初值1的 semaphore**：mutex 有所有权，取得者负责释放；semaphore 是许可计数，可以由另一个线程 signal。某些临界区可用二元 semaphore 模拟互斥，但不能普遍互换，更不能用跨线程 unlock 实现事件通知。
3. **lock_guard**：以作用域自动加锁/解锁，正常返回及异常展开时均释放。需要条件变量等待时通常用 unique_lock，使等待操作能原子地解锁并在唤醒后重锁。
4. **busy waiting**：反复读取条件而不阻塞。极短等待、多个 CPU 且经过衡量时可能值得用自旋；单核上会与真正能推进条件的线程争 CPU。不能仅因多核就认定忙等合理。
5. **课程 semaphore(-11)**：本仓库 wait 谓词为 value>0，signal 每次加1，因此12个任务各 signal 一次后，一个协调者才可成功 wait；这是一种一次性完成倒数。不是 POSIX sem_init 允许负数的声明，也不是可直接复用的通用 barrier。
6. **signal(increase)**：在同一 mutex 内检查加法不溢出，再把 value 增加 increase；若从不大于0变为大于0则 notify_all。notify_one 不足以放行新增的多个许可。通知后每个 waiter 仍需在锁内检查并递减许可；increase=0不产生许可。对应现有实现只在跨过可用阈值时通知即可，因为原本为正时不会有因值不为正而仍睡眠的新 waiter。
7. **进程版 mutex**：共享内存中的 pthread_mutex，初始化为 PTHREAD_PROCESS_SHARED；是否需要 robust 属性取决于持有者崩溃后的恢复协议。进程间 semaphore 也可保护部分临界区。对文件加锁只保护遵守该协议的文件操作，并非任意共享内存锁的自动替身。
8. **进程版条件变量**：共享内存中的 process-shared pthread_cond 配合 process-shared mutex。管道/semaphore/信号可表达某些事件协议，但普通 UNIX signal 不自动提供“检查共享谓词并原子释放 mutex 后等待”的完整条件变量语义。

第5–6题按仓库 `extra/src/threads/semaphore.cc` 的具体实现分析，不能推广为所有叫 semaphore 的库。

## Problem 3：读写锁

1. **reader 为什么不能先释放 stateLock 再加 reader 数**：如果在两者之间 writer 把状态改为 Pending 并看见 numReaders=0，writer 可能已经开始写，而这个 reader 随后才把自己登记成读者。检查 Ready 与登记 reader 必须相对于 writer 的 Pending 转换保持原子。
2. **writer 为什么不能持 stateLock 等 reader 清空**：现有 reader 的 release 先要取得 stateLock，才能判断分支后再减少 numReaders。writer 持住该锁等待 numReaders=0，就阻断了使条件成立的 release，形成死锁。
3. **统一 release 如何区分**：按合法调用约定，Writing 时没有任何 reader 持锁，因此当前合法释放者只能是 writer；Pending/Ready 下持有者只能是 reader。实现并没有真的记录调用线程身份，非法/重复 release 不会因此被正确识别。
4. **为何两种 notify**：writer 变回 Ready 后，应唤醒等待状态的所有 reader/writer，让它们重新竞争；最后一个 reader 离开时，只存在那个已登记 Pending 的 writer 在等 numReaders=0，唤醒一个足够。notify 是提示，谓词检查仍不可省。
5. **原子升级的目的和限制**：先释放读锁再申请写锁会产生数据被别的 writer 改动的窗口，原先读取的判断条件可能失效。单个 upgrader 可先在 stateLock 下把 Ready改为Pending，停止新读者，再从 numReaders 扣除自己的读份额并等其他读者离开，最后转Writing。必须记录/确认调用者原本持读锁，不能对任意普通 writer 无条件减1。若两个 reader 都保留读份额等待升级，可能互相等死；需要显式的单upgrader协议或 tryUpgrade 失败返回，让失败者释放读锁并按新数据重试。现有零参数、无所有者记录接口不足以安全隐式处理所有这种情形。

### 原 Handout 代码的额外同步问题

纸面 acquireAsWriter 在持 readLock 时直接写 `writeState = Writing`，其他路径却在 stateLock 下读取 writeState。两把不同的锁不会自动保护同一变量：新 reader 的状态谓词可与该写入并发，因此原样复制不应被称为符合C++内存模型的实现。

可以在保持 Pending 的前提下等 numReaders=0，释放 readLock 后，再取得 stateLock 把状态转为 Writing。Pending 期间其他 writer 不能进入、新 reader 不能登记，而此时原有 reader 已全部离开，所以这段过渡不开放读写访问；所有 writeState 访问统一放在 stateLock 下。重写时还应检查锁顺序和对象销毁协议，而不是只把变量改成atomic便忽略状态转换的一致性。

本题讨论不声称提供经过独立运行验证的 rwlock 新实现，也不将“多个等待writer中严格FIFO”附加为原算法保证。
