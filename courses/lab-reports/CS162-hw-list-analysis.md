# CS162 HW1 Pintos Lists / Pthreads 公开验证

最终754b703ee7fd72dafa12845ffba63ece98bd1674与远端edidada/hw-list一致；[run43591663850](https://github.com/edidada/cs162-homework/actions/runs/43591663850) completed/success。原targets构建、38 CLI比较（包含并发FIFO）、两版API ASan/UBSan、8线程4000共享更新与Helgrind均通过；Helgrind ERROR SUMMARY为0，存在pthread运行库抑制计数，不能把抑制等同于对所有路径证明无竞争。

## 实现与不变量

按[单线程要求](https://cs162.org/static/hw/hw-list/docs/lwords/)使用Pintos list API。word_count_t把list_elem内嵌在节点中，迭代时通过list_entry恢复节点。add_word接管输入字符串，首次插入保留它，重复词释放多余字符串；节点分配失败不保留输入。less_list用aux转接任意比较器，独立测试反向字母排序，避免把less_count写死。原list.c/h、word_count.h、helpers和对象文件、Makefile均保持。

按[多线程要求](https://cs162.org/static/hw/hw-list/docs/pwords/)每文件创建线程，在工作线程里打开/读取/关闭文件。count_words外不持全局锁，锁只覆盖列表查找/增计/插入或其他列表操作；add_word内部调用无锁查找，避免同mutex嵌套。全部join完成后才排序、输出、释放及销毁mutex。find_word返回借用节点，调用者应在join后读取变化字段，不能将它误作并发快照。线程创建失败时join已经启动的线程再清理；文件打开/读/关闭失败非零返回。

## 验证

38项包括三引擎对空/单字母/大小写标点/末词的12项，对随机12文件、5份Gutenberg、双份Gutenberg、随机混合Gutenberg的12项，12次24文件并发重试，文件错误1项及FIFO1项。原words是HW1提供的频率专用驱动，不能传HW0的-f；其计数列有前导空格，比较时只规范字段空白，词/频率/排序全部逐项对照独立正则+Counter oracle。

FIFO检查创建两个命名管道。两写者分别写入超过pipe容量的数据，写完后在屏障会合，再关闭发送EOF。两个读线程必须同时推进才能让两写者会合；若把整个count_words锁住，第一个读者等EOF、第二个写者等读取，检查超时。因此该检查不只是“结果正确”，还检验了并行读文件这一要求。

独立API测试验证空表、重复词、通用比较器、释放所有权；p版另以8线程各500次更新同词，join后严格4000次。ASan/UBSan覆盖编译源码，原预编译对象没有插桩；Helgrind单独运行共享列表压力程序，0报告错误不是所有可能调度无竞争的数学证明。

## 性能观察与书面说明

同次CI的单次wall-clock采样：五份Gutenberg lwords=2.953584s，pwords=3.644454s，pwords约慢23.4%；重复两份数据lwords=6.024281s、pwords=7.200810s。这里包含启动和读取，未重复统计分布，不能推广到其他机器。共享链表每个词需线性查找，锁争用、切换和线程创建开销可能抵消并行读取收益；没有profile证明各项所占比例。文件多、I/O可重叠且共享更新竞争较低时并行可能更好；少量短文件、单核心或竞争重时串行可能更好，不存在对任意输入都必胜的多线程实现。

按[pthread观察题](https://cs162.org/static/hw/hw-list/docs/pthread/)保留三次4线程和一次16线程输出。线程栈地址各异；本次4线程栈分别7f21795feeb0/7f21785fdeb0/7f21775fceb0/7f21765fbeb0，而common地址都为560f05480010，堆起点都为560f0aeb62a0。说明线程有独立栈而共享同一进程全局和堆地址空间。地址数值与运行布局有关，不能跨次硬编码。

threadid是将循环整数t转成void*传入的载荷值，示例再转long取回；不是指向每线程参数对象的已分配指针。这是该POSIX/Linux示例的实现约定，不应当成任意C平台整数/指针转换都可移植。输出顺序受调度影响，原common++未同步，本身存在数据竞争，因此不能把一次输出162/163/164/165当成保证。main最后pthread_exit只终止主线程，进程会等其他线程结束；若主线程return或exit则不同。本次16个worker条目全部观测到，但不是大规模资源耗尽实验。示例还用somethingshared+tid访问字符串，超大tid超出对象会有未定义行为，不能把盲目增加线程数后的结果当作可靠线程退出证明；大线程实验仍需在课程指定范围补验。

## 范围与下一步

公开代码和本次验证通过，未取得私有grader，未完成超大线程原示例实验；性能仅单次采样。首轮CI因错误沿用HW0 -f及未接受原输出字段padding失败，修正的是测试入口和解析，未改原框架。下一步HW2 shell按原要求审计tokenizer/进程/管道/重定向及job控制，继续普通CPU远端验证。HW0原容器/TUI与CS149加速器待验继续追账，全课程未完成。本地不编译运行、无新增Python源文件，Ruby/Java跳过。
