# CS162 Project 2：用户同步系统调用阶段

## 要求与状态

依据官方[Implementation requirements](https://cs162.org/static/proj/proj-threads/docs/tasks/implementation-req/)和[Pthread library](https://cs162.org/static/proj/proj-threads/docs/tasks/pthread/)，新增用户lock_init/acquire/release、sema_init/down/up和get_tid。用户库原有失败后exit(1)行为保持；没有修改原检查器、console_init或关闭同步打印。

这是用户线程工作的前置阶段。pthread_create/join/exit、共享PCB多线程所有权、独立用户栈、进程级终止协调仍未实现；本阶段不能证明多线程锁竞争、唤醒、进程隔离压力或多线程资源无泄漏。

## 数据与实现

PCB新增user_sync链表、注册表锁及分别的用户锁/信号量计数。每个内核注册节点记录用户地址、类型及内核lock/semaphore联合体，每类最多256个。用户地址加类型是登记身份，不把用户未初始化的char内容作为可信内核对象或索引，也不将内核地址写入用户空间。不同地址即使初始字节相同也分别创建对象。重复初始化同地址同类型返回false；官网将此情况定义为undefined behavior，这里选取显式拒绝。

初始化要求地址非NULL、低于PHYS_BASE、已映射且可写；sema初值必须非负。失败返回false，不终止进程，因此调用者可继续正常初始化。操作要求有效映射和相同地址/类型的已登记对象。锁获取拒绝当前线程重复获取，释放拒绝非当前拥有者，用户库据false执行已有exit(1)。信号量down/up转发到内核同步原语。get_tid返回实际当前内核线程TID。

注册、查询、计数更新由进程私有user_sync_lock保护；查到对象后先释放注册表锁，再进行可能阻塞的lock_acquire/sema_down。节点不在运行中删除，因此持有指针稳定，其他线程可以查询同一对象并执行release/up。查找O(n)，空间O(注册对象数)。

userprog_init、start_process及start_fork的PCB构造均初始化注册表。当前单用户线程的process_exit先释放仍由当前线程持有的用户锁、移除TCB持锁链接，再释放注册节点。否则后续child-status锁操作重算有效优先级时可能访问已释放节点。后续接入多线程时必须先等待所有背后内核线程退出/不再使用对象，再释放注册节点和PCB；本阶段的清理不能直接当作多线程安全证明。fork保留原单线程测试行为，新PCB注册表为空；官方明确不要求多线程fork集成。

## 验证

从原multithreading套件选择无需创建其他用户线程的8项：lock-simple、lock-init-fail、lock-dbl-acq、lock-dbl-rel、lock-acq-fail、sema-simple、sema-init-fail、sema-up-fail。覆盖基本调用、NULL/负初值、未登记对象和重复锁操作的既有退出结果。

新增sync-bound（10字符）：get_tid正数/稳定；内核地址及代码只读地址不能初始化；负初值初始化失败后同地址合法初始化仍可用；测试入口已有console lock，因此再登记255把锁达到256上限，下一次返回false；登记256个信号量后下一次返回false；最终获取/逆序释放全部255把锁，对全部256个信号量up/down，确认容量失败没有破坏已有登记。最后重新取得一把用户锁并持有至进程退出，覆盖清理时的持锁链接移除。数组为静态零初始化，所有初始字节相同，从而同时覆盖按地址区分身份。

若错误地信任未初始化字节，则多个对象会别名或错误通过未登记检查；若在失败路径先消耗计数，则负初值后的容量断言会提前失败。这些是潜在缺陷分析，没有执行故障变体。

上述8项原始同步测试+1项新增测试分别在FIFO和严格优先级下各执行一次，共18次；按调度配置分目录保存output/result。相同最终提交重跑前阶段26项内核测试及Project1原95项，合计139次执行。src/threads/build中的9个同步result为最后一次prio运行的副本，不重复计入139次。本地仅编辑、格式化与dry-run/Werror、diff和Git，没有编译运行实验，没有新增Python源文件。

最终提交`45de7ced74ddbebae9dfcac83b4a93d51a173d82`，远端[43862542179](https://github.com/edidada/cs162-pintos/actions/runs/43862542179) completed/success，分支远端HEAD一致。139次执行全部PASS；148份result中的9份prio镜像与配置目录逐字节一致，未重复计数。原始output中的-sched=fifo/prio已逐项核对，full-suite.txt明确All 95 tests passed。[原始证据](CS162-threads-user-sync-evidence/)及[SHA256清单](CS162-threads-user-sync-results.json)归档。此前071ef83/b4c8aaa及7a8de39的运行也成功，最终以上述最终提交验证为准。
