# CS110 Lab2：多进程与Unix工具讨论

对应历史镜像中的 `Lab Handout 2: Multiprocessing and Unix Tools`；运行结果另行归档，不把下面的推导当作实测。

## Problem 1：exargs

先读完输入，把原argv从下标1开始的参数与输入tokens拼接，末尾加空指针；fork后由子进程execvp，父进程waitpid指定PID。只有正常退出且WEXITSTATUS为0才返回0，其余返回1。exec成功不会返回；失败必须让子进程以非零状态退出。父进程等待被EINTR中断时重试。

保留讲义pullAllTokens的语义：空格和换行分隔，连续空格会产生空字符串参数，tab不是分隔符；它不实现shell引号、反斜杠、变量展开或完整xargs语法。本次使用vector保存指针，所指string在fork/exec之前不再修改，末尾nullptr有效。故意错误的buggy-exargs.cc继续保留，供Problem5调试。

## Problem 2：错误重定向

终端行缓冲且四次open/fork/exec成功时，只有Publishing…one那条消息到终端。第一次publish在父进程重定向stdout后才fork，父进程也一直保留重定向，因此第二条消息写one，第三条写two，第四条写three。每个子进程在其fork时继承对应文件的开放文件描述，每个date输出写对应文件。one/two/three各有一条后续发布消息及一次date输出，four只有一次date输出。两类写入先后由调度决定，不能承诺固定行序。

上述结论依赖输出缓冲条件：若原stdout是完全缓冲的文件或管道，第一次消息也可能暂留用户缓冲，最终在父进程退出时与其他消息一起进入最后的文件；成功exec会丢弃子进程旧用户缓冲，不能把继承缓冲理解成必然再次刷新。讲义示例的终端场景和重定向场景必须区分。

修正方法：父进程打印提示后fflush(stdout)，先fork；仅子进程open目标文件、dup2到stdout、关闭多余fd，再execvp(date)。exec失败用_exit非零退出，父进程waitpid回收后处理下一个文件。这样父进程stdout保持终端，四条提示都到终端，每个文件只有自己的date输出。若open恰好返回STDOUT_FILENO，dup2后不能再关闭这个同号描述符。

## Problem 3：简答

1. **全局共用fd表的问题**：fd0/1/2及dup2/close不再是进程自己的命名空间；一个程序的重定向或关闭会破坏其他程序，另一个程序可能访问本不应获得的描述符。全局开放文件对象可以共享，但每进程fd表负责各自引用、权限入口和close-on-exec标志。
2. **不中止父进程的定点core**：fork一个子进程，让子进程abort，父进程waitpid后继续。core是否实际生成还取决于RLIMIT_CORE、dumpable、core_pattern和收集服务；多线程进程fork后有额外的异步信号安全限制，这个简短实验应放在单线程程序。core是子进程快照，fork返回值和PID等并非父进程完全相同。
3. **写时复制**：父子有独立虚拟地址空间和页表，初始可共享物理页，写入时复制对应私有页；不是共同使用同一个地址空间。大量子进程很快exec，延迟复制避免先复制马上丢弃的页；只读页也无需复制。代价是写故障、页表维护及真正写入时的复制，MAP_SHARED另按共享语义处理。

## Problem 4：strace

strace展示系统调用及结果，不等于C/C++函数调用栈；动态加载器的open/read/mmap也属于程序启动路径。现代glibc可使用openat、clone/clone3和clock_nanosleep，因此不能强求历史截图的调用名字或地址。

`-e trace=read`仅显示read，file/memory/desc类别分别筛文件、内存或描述符相关调用。目录不是普通可执行文件；普通不可执行HTML也不能作为程序exec，具体错误取决于权限/文件类型。strace嵌套会涉及ptrace的跟踪限制，不应承诺所有系统允许相同输出。

不加-f时通常只跟踪最初的exargs进程，可看到创建子进程和等待，但看不到子进程的exec搜索。加-f后跟踪派生进程，execvp按PATH候选尝试execve直到成功，因此可能出现多个失败候选再出现factor。直接提供绝对路径时不需要PATH搜索。

## Problem 5：Valgrind和GDB

buggy-exargs把exargsv初始化为NULL，随后memcpy试图写该地址；它没有为argv指针数组分配空间，修正为足够大小的数组/vector并补末尾NULL。子进程崩溃，父进程仍可从waitpid返回，按非零wait状态返回1；默认GDB跟父进程，所以设置在子分支的断点不会命中。

`set follow-fork-mode child`让GDB跟随fork的子进程；在memcpy行断下后`print exargsv`应为0x0。批处理可用`run < input.txt`把输入交给inferior。直接把tokens管道输入GDB时，GDB自身也需要读取命令，不能把它等同于把管道输入目标程序；Valgrind作为程序启动包装器没有同样的交互命令解释需求。

Valgrind在fork后继续观察子进程，故可报告NULL写入；是否跟踪exec后的新程序由其trace-children配置决定。故障样本出现仍可达内存不等于正常版有相同泄漏，必须分开看父子PID日志与正常版检测结果。
