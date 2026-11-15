# CS162 Project1：exec/wait与子进程状态所有权

最终提交 `03ffdb38a83ff13bd5d74ed9c4bdcfef7dddd40e`，edidada/proj-userprog，[run43704142072](https://github.com/edidada/cs162-pintos/actions/runs/43704142072) completed/success，local/remote/artifact HEAD一致。源码工作区D:/develops/git/github/c/cs162-proj-userprog；本地仅编辑、静态检查和artifact阅读，全部构建/QEMU测试在GitHub Ubuntu24.04。

根据[官方进程控制要求](https://cs162.org/static/proj/proj-userprog/docs/tasks/process-control-syscalls/)，本阶段实现exec/wait；官方同时要求fork，尚未完成，不能称全部进程控制或Project1完成。

## 状态与同步

去除全局temporary信号量。每次exec创建独立child_status，含loaded/exited两个信号量、load_ok、退出码、pid及锁保护refs；父和子各持一引用。父pcb拥有children列表，子TCB持自己的状态引用，避免PCB分配失败时无法通知父进程。

process_execute复制命令行并分配状态/launch，thread_create失败立即释放全部尚未发布资源。成功创建后父把child加入自己的列表，等待loaded；装载/参数栈任一失败返回-1并释放父引用，子稍后通过自己的引用完成清理。正常exec只等待装载，不等待执行终止。

wait仅查询当前pcb的直接子列表。匹配后立即移除列表节点，将父引用转移给等待者，再等待exited；读取退出码并释放该引用。重复wait和非子pid因为不在列表而立刻-1。子先退出时信号量计数保留，之后wait仍能读状态；父先退出时释放全部子引用，子状态仍由自身引用保活。最后一个引用在锁外释放状态，避免free仍持有的锁。

子进程通过calloc初始化PCB及NULL页表，防止定时中断激活未初始化页目录；缺省退出码-1，显式exit覆盖。正常/装载失败都经process_exit清理页表/PCB和未wait的子引用，之后发布自身status并通知exited、释放子引用。装载失败路径相比上轮不再提前free PCB而遗留已建页目录。

退出行统一由process_exit打印一次。load期间使用进程级全局FS锁，未来文件syscall将复用；目前尚未实现文件描述符和可执行写保护。exec的用户命令行逐字节验证映射及单页长度，syscall栈整数仍跨页检查；没有用单次地址上界判断代替映射检查。

## 远端原测试

22项原C/Perl检查器逐一PASS：上轮12项参数/栈/基础回归，加exec-once、exec-arg、exec-multiple、exec-missing、exec-bad-ptr、wait-simple、wait-twice、wait-killed、wait-bad-pid、multi-recurse。wait-killed的child-bad主动换非法esp进入syscall，当前用户内存验证使其退出-1，父能取得该状态。

原测试/期待值未改，没有以构建成功代替运行。22项证明公开场景，不涵盖所有调度、内核分配失败和孤儿存活次序；父先退出引用释放有实现与静态分析，但尚无专门孤儿/资源耗尽压力实验，不能宣传为已运行证据。

## 剩余要求

fork、文件描述符/共享文件位置、全局文件同步、可执行文件deny_write、文件读对只读用户页保护和完整syscall集合尚未实现。原异常处理器还有诊断输出，后续需结合完整异常/坏指针测试核对退出格式。没有完成Project1设计、概念题、报告、私有grader和口头考核。

下一步增加孤儿/反向退出和资源回收压力，再实现文件接口与fork，最后跑完整原套件并审计官方每项交付。不把本阶段22绿灯当作全项目完成。JSON含原始artifact SHA256，*-text保持字节，归档后核对Git blob。全课程目标继续保持未完成。
