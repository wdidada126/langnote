# CS162 Project 2：严格优先级与锁捐赠

## 范围

在edidada/cs162-pintos的edidada/proj-threads上继续实现，基于已验证阻塞闹钟bbb6a0d0f3fb98cff585581ccdc654f0cb3de816。依据官方[任务](https://cs162.org/static/proj/proj-threads/docs/tasks/strict-priority-scheduler/)与[FAQ](https://cs162.org/static/proj/proj-threads/docs/faq/strict-priority-scheduler/)，同步原语必须优先唤醒当前有效优先级最高的等待者；锁支持多源、递归捐赠、释放撤回和新持有者继承其余等待者的捐赠。

本阶段不包含用户多线程、用户同步系统调用、进程级协同退出、Project2完整套件或正式校内验收。fair/mlfqs在当前官方任务中不是严格优先级任务的替代项，其模板测试仍未实现/执行。

## 实现与同步

TCB新增base_priority、waiting_lock及held_locks；锁新增held_elem。所有优先级和队列更新在关中断区内完成，适用于此Pintos单处理器环境。

就绪队列保持入队顺序，调度时线性选择有效优先级最高项；相等时取最早项。让出或时间片用尽的线程重新排在队尾，因此同优先级轮转。动态选择避免阻塞或就绪线程收到捐赠后因队列旧排序选错。选择复杂度O(r)，不是O(1)分桶调度器。

thread_unblock维持原来的“不立即抢占”接口约定。thread_create和sema_up在完成各自状态更新后调用thread_preempt：仅存在更高优先级就绪线程时让出；外部中断内只设置intr_yield_on_return。idle有特殊处理。相等优先级不因up立即让出，保留时间片。

锁获取在关中断下处理semaphore.value、holder和held_locks。每次资源仍不可用时，将当前线程放入等待队列并沿waiting_lock->holder传播较高有效优先级，再阻塞。传播为迭代形式，没有固定8层截断；当下一持有者已具有不低于捐赠者的优先级时停止。锁竞争方被唤醒但资源已被取得时重新入队、重新捐赠。

成功获得锁后登记held_locks，并从所有仍持有锁的等待者重新计算max(base_priority, donors)。这也使其余等待者的捐赠应用到新持有者。释放时先删除该锁的持有记录、清空holder、重新计算剩余锁的捐赠，再up及检查抢占；不会简单恢复base而丢失其他锁的捐赠。try_acquire成功也登记持有记录。

sema_up选择当前最高有效优先级等待者，相等时FIFO。信号量没有拥有者，因此不实施捐赠。条件变量的栈上waiter记录等待线程指针，signal时按线程当前有效优先级选择；不依赖其内部semaphore.waiters已经非空，覆盖释放monitor锁后、调用sema_down前就被signal的情况。broadcast继续逐个signal。

## 原始与新增验证

原始内核验证范围：6项alarm（含原alarm-priority）、14项priority-*、st-matmul与mt-matmul-{2,4,16}，合计24项。新增alarm-block保持上阶段阻塞状态检查；新增prio-transfer名字13字符，满足官方不超过14字符的要求。

prio-transfer构造：main优先级10持锁，medium30阻塞并捐赠，high40随后阻塞并捐赠。main释放后high先取得锁，将base降为20；断言有效优先级仍为30，且medium尚未执行临界区。high释放锁后medium应立即取得锁完成标记；high恢复时断言有效优先级20和标记已设置。main最终优先级回到10，并等待两线程结束。该测试补充“同一锁剩余等待者向下一持有者捐赠”的显式断言，区别于仅验证原持有者多锁捐赠撤回的原测试。

潜在缺陷对照：若只在旧holder上记录捐赠而未在新holder重新计算，high降base后将错误变为20；若release没有立即抢占，high恢复处会观察medium_finished为false。上述是控制流分析；没有实跑带这些故障的变体，不称故障注入验收。

同时在默认FIFO配置运行Project1原始95项make check，检查共享锁/TCB修改对既有用户程序路径的回归。该回归不能证明用户多线程语义，因为用户多线程尚未实现。

本地只有编辑、clang-format18.1.8及其dry-run/Werror、diff检查和Git操作，无本地编译或实验运行。没有新增Python源文件。

最终提交`0dc0488362b0d32131c8434e7d5174db9821d51c`，远端[43861122524](https://github.com/edidada/cs162-pintos/actions/runs/43861122524) completed/success，分支远端HEAD一致。实际26个内核result和95个用户程序result全部PASS，full-suite.txt明确All 95 tests passed。两个任务的build/commit/output/result在[证据目录](CS162-threads-priority-evidence/)，逐文件SHA256见[结果清单](CS162-threads-priority-results.json)。没有将此结果扩大为完整Project2验收。
