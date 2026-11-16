# CS162 Project 2 概念题

按2026-11-16官方[Concept Check](https://cs162.org/static/proj/proj-threads/docs/tasks/concept-check/)五问逐项回答。源码对应edidada/cs162-pintos的edidada/proj-threads；以下区分源码机制推导与远端实测。

## 1. thread_exit的TCB/内核栈页何时释放

thread_exit在关中断下从all_list删除当前线程，设置THREAD_DYING并调用schedule。switch_threads完成栈切换后，新运行线程的thread_switch_tail(prev)检查旧线程为DYING且不是initial_thread，才palloc_free_page(prev)。新线程首次运行也经switch_entry进入该收尾路径。

TCB和内核栈位于同一个4KiB页。thread_exit仍在该页中的栈上执行；若在那里先释放，局部变量、返回地址、保存寄存器及后续schedule调用都会访问可被重新分配的内存。必须在另一线程的栈上释放。initial_thread由启动栈转换而来，不由palloc分配，因此该路径特别排除它。

源码：src/threads/thread.c的thread_exit、schedule、thread_switch_tail及src/threads/switch.S。这是源码机制说明，没有额外声称做过GDB释放断点实验。

## 2. timer中断中的thread_tick使用哪个栈

使用被中断线程的内核栈。如果中断发生在内核态，CPU和中断入口继续使用当前内核栈；如果发生在用户态，x86根据当前TSS中的内核栈指针切换到该线程内核栈，保存用户SS/ESP等中断帧，再进入中断桩和timer_interrupt/thread_tick。process_activate中的tss_update使每次线程切换后TSS对应新的线程。

timer中断没有单独的“计时器线程栈”，也不会默认借用idle线程的栈。源码：src/devices/timer.c、src/threads/intr-stubs.S、src/userprog/tss.c及src/threads/interrupt.c。

## 3. A按A→B、B按B→A获取锁的死锁调度

一种顺序为：A获取lockA；切换到B，B获取lockB；B尝试lockA而阻塞；切换到A，A尝试lockB而阻塞。此时A持有A等待B，B持有B等待A，双方都到不了release，构成循环等待。优先级捐赠只能改变可运行线程的调度优先级，不能使这两个阻塞线程自动释放锁或打破循环。

统一获取顺序，例如两线程均按lockA再lockB，可排除此特定环；原题代码没有这样的约束。这里是给定调度的机制推导，不是已有测试通过所能证明的“无死锁”。

## 4. 从ready队列删除B并直接释放其栈会遗留什么

B虽在switch.S等待恢复，但可能已经持有锁、出现在all_list、被其他线程通过lock.holder或捐赠链引用。仅删除ready节点和free栈会留下悬空TCB指针，后续遍历、优先级重算或释放锁可能访问回收内存；等待B所持资源的线程也不会被正确唤醒。若B此前还有未完成的操作，其清理路径会被跳过。

对用户线程还会遗留PCB.live_threads、join完成通知、用户栈、父子进程引用等问题。这正是本实现没有直接从ready队列强杀线程的原因：取消通过用户trap返回边界的协作detach完成，进入内核的操作按官方有限阻塞假设收尾，最后一个协调者再清理PCB。该机制不等同于支持任意内核线程的安全强制取消。

## 5. 区分sema_up按base/effective优先级唤醒

原始priority-donate-sema已构造合适场景，无需改变其他调度或捐赠逻辑：L基础优先级32，持有锁后阻塞在信号量S；M基础34也阻塞在S；H基础36尝试L持有的锁，将L有效优先级提升至36；main基础31对S执行up。

正确选择应唤醒L（effective36），不是M（effective34）。L继续后释放锁，H获得锁并再次up S，才让M继续。原检查器期待的核心输出为：

```text
(priority-donate-sema) begin
(priority-donate-sema) Thread L acquired lock.
(priority-donate-sema) Thread L downed semaphore.
(priority-donate-sema) Thread H acquired lock.
(priority-donate-sema) Thread H finished.
(priority-donate-sema) Thread M finished.
(priority-donate-sema) Thread L finished.
(priority-donate-sema) Main thread finished.
(priority-donate-sema) end
```

错误地只按base选择时，M34先于L32被唤醒。M打印完成并退出；L仍阻塞在S，H仍等待L的锁。main打印完成，测试结束，缺失L downed/H acquired等关键行。该预期来自控制流；远端negative-control任务另外只替换sema_up的比较器，以原检查器验证真实错误输出，保留mutation.patch，确保没有同时破坏调度器和锁捐赠。

最终提交`19ffa8ee545c773c2765abd951179d4e9378a83e`的同一[运行43865557131](https://github.com/edidada/cs162-pintos/actions/runs/43865557131)中，正式[output](CS162-threads-final-audit-evidence/threads-priority-evidence/src/threads/build/tests/threads/priority-donate-sema.output)/[result](CS162-threads-final-audit-evidence/threads-priority-evidence/src/threads/build/tests/threads/priority-donate-sema.result)为PASS；隔离变体的[实际output](CS162-threads-final-audit-evidence/threads-concept-negative-control/src/threads/build/tests/threads/priority-donate-sema.output)/[result](CS162-threads-final-audit-evidence/threads-concept-negative-control/src/threads/build/tests/threads/priority-donate-sema.result)为原检查器明确的FAIL，包含M finished且缺失L downed。实际顺序与上面的机制推导一致。[mutation.patch](CS162-threads-final-audit-evidence/threads-concept-negative-control/evidence/mutation.patch)只有局部基础优先级比较器和sema_up调用替换，未改正式提交源码。负对照任务因成功检测错误而为success，不能把其FAIL记作正式测试失败或正向PASS。
