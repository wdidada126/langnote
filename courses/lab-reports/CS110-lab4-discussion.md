# CS110 Lab4 Problem1：subprocess、farm 与 trace

对应历史 `Lab Handout 4: assign3 Redux and Threads` 的讨论题。以下为协议和源码分析；不以文字推理代替程序运行证据。Problem2 的两种并行 quicksort 另有源码及 Actions 报告。

## 1. 为什么双向通信使用两条 pipe

普通 pipe 是单向字节流，读端不能变为相反方向的写端。即使父子都保留同一条管道的读写端，也只是在竞争消费同一条流：发送者可能读走自己刚发出的字节，接收方也无法知道哪些字节属于哪一方向。两条 pipe 分别固定父写子读和子写父读，协议才有清楚的方向与 EOF 条件；每边必须关闭不用的端点。需要单个全双工抽象时可使用 socketpair，不能把普通 pipe 当成它。

## 2. 为什么有 dprintf，而没有标准 dscanf

格式化输出可先把参数转换为一段已知长度的字节，再写往 fd。格式化输入需要读取到足够字节才能判断 token 边界或转换失败；还可能多读后保留未消费字节，供下一次解析继续使用。`FILE*` 有缓冲、状态及回退机制，裸 fd 本身没有属于这次格式解析的缓冲对象；pipe/socket 也不能靠 lseek 把多读内容退回。

这不是说 dscanf 在理论上无法实现。可以设计保留每个fd解析状态的库，或以低效的逐字节读取减少预读，但接口会涉及缓冲所有权、混合read调用和失败恢复。实际可用 `fdopen` 建立有明确生命周期的流，再用有宽度限制的 fscanf；也可读完整记录后解析。注意 fclose 会关闭相应fd；若调用者还需拥有原fd，可先dup，并避免在同一open file description上混合互不协调的缓冲读取。[scanf(3)](https://man7.org/linux/man-pages/man3/scanf.3.html)、[fdopen(3)](https://man7.org/linux/man-pages/man3/fdopen.3.html)。

## 3. spawnAllWorkers 的发布竞争

`workers[i] = worker(...)` 的右侧先创建子进程，随后才把PID、管道与available状态赋给容器元素。子进程可能很快 exec 并自停，SIGCHLD handler 在父进程发布对应元素前执行，就找不到该PID，甚至读到尚未初始化的成员；处理过的子状态不能指望重新自动出现。

在创建/登记worker之前阻塞SIGCHLD，构造完有效成员并登记PID后才恢复原mask。若一次发布整组，就在整组初始化完成后恢复；所有元素的无效PID也应明确初始化。子进程如不需要继承屏蔽，应在exec前恢复原mask。handler恢复后必须循环排空可报告子状态，因为普通信号可合并，不能按“一次SIGCHLD只代表一个worker”处理。

## 4. waitForAvailableWorker / getAvailableWorker

### 4.1 SIGCHLD 什么时候被阻塞

按题设原mask为空：执行SIG_BLOCK前未屏蔽；执行后在检查numWorkersAvailable时屏蔽。每次 `sigsuspend(&existing)` 原子地换成原mask并睡眠，因此等待期间允许SIGCHLD投递；handler返回后，sigsuspend恢复调用前那个屏蔽SIGCHLD的mask。循环重查及helper返回后仍屏蔽。getAvailableWorker找到并认领worker、减计数后，最后SIG_SETMASK才恢复原mask。[sigsuspend(2)](https://man7.org/linux/man-pages/man2/sigsuspend.2.html)。

### 4.2 为什么不能传 &additions

additions本身包含SIGCHLD。把它当成sigsuspend的临时mask，就会在本来需要接收worker通知的时候继续屏蔽通知。即使子状态已经产生，handler也不能更新可用数；没有别的信号解围时会一直睡眠。sigsuspend参数是完整替换mask，不是“希望等待的信号列表”。

### 4.3 为什么不能省略 sigaddset / 屏蔽

没有屏蔽时，主流程检查可用数为0后、调用sigsuspend前，handler可能已把数改为正并返回。主流程仍继续进入睡眠，且这次通知已经消费；如果没有下一次信号就会丢失唤醒。先屏蔽、检查谓词、再原子换mask睡眠，才封闭这个窗口。

### 4.4 为什么 -- 比 Boolean 赋值敏感

`numWorkersAvailable--` 是读、计算、写回；handler对同一计数执行++，交错后可能丢失更新。例如主流程读到1，handler新增一个可用worker把计数改为2，主流程再把旧值减1得到的0写回，本应剩1却变为0。

对已经选定并处于停止状态的worker，认领后尚未恢复执行/分配新任务，handler不会凭空再次收到这个worker的新“完成任务”通知；此期间handler更新的是其他worker的available。因而本题协议下，把选中元素置false不会覆盖同一元素的新完成事件。这个结论来自worker状态协议，不是“所有Boolean赋值都能无条件在signal handler之间安全共享”的声明。真实C++异步信号处理仍须遵守信号安全及共享对象访问限制；课程示意容器代码不是通用生产级handler实现。

## 5. 为什么 unblock + pause 仍有问题

先SIG_UNBLOCK、后pause不是原子操作。通知可能在两者之间投递，handler完成并使可用数大于0，随后主流程却继续pause，等待一条可能永不再来的信号。while外形相似不能弥补这段窗口；sigsuspend的关键就是原子地替换mask并等待。原示例还没有完整保存/恢复旧mask与返回值，不应原样当成可复用函数。

## 6. 为什么不能直接 cout 子进程的 char*

寄存器中的指针值属于被跟踪进程的虚拟地址空间。把数值转成tracer自己的char*，解引用访问的是tracer的映射，可能读错内容或崩溃，而不是自动读到子进程。必须通过ptrace等受权限控制的接口把目标内存读到本地，再寻找NUL并输出，且要处理错误与跨页边界。[ptrace(2)](https://man7.org/linux/man-pages/man2/ptrace.2.html)。

讲义这段把PEEKDATA/PEEKUSER的用途写反了：PEEKDATA/PEEKTEXT读取tracee地址空间中的机器字，PEEKUSER读取其user区域（可包含寄存器）；GETREGS也可取寄存器。一次读取宽度是平台相关的机器字，x86-64常为8字节，不能把“8”推广到所有平台。
