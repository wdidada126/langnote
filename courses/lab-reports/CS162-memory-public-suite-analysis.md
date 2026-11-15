# CS162 Memory 完整公开测试集与整数边界补验

最终提交 `ec4f97fcb03c5895501943105b4306b642d3fd3e`，分支edidada/hw-memory，[run43662354240](https://github.com/edidada/cs162-homework/actions/runs/43662354240) completed/success；本地HEAD、远端分支及artifact commit一致。所有编译和运行在GitHub Ubuntu24.04；本地不编译运行。

## 本轮补齐范围

原26个Memory测试全部执行并逐项断言PASS：15个sbrk、7个malloc和4个realloc；另外新增sbrk-bounds，合计27个result。工作流通过make check TEST_SUBDIRS=tests/memory运行完整列表，并校验result数量27及每文件PASS，不以日志出现字符串冒充验收。此前仅运行15个sbrk的缺口已补齐。

新增边界测试检查：初始break页对齐；空堆sbrk(-1)和INTPTR_MIN拒绝；4097字节分配填充后INTPTR_MIN/MAX及收缩越过堆底均失败，break及4097字节数据保持；收缩一个字节令第二页完全释放，重新增长一字节后该页零填充；回收至堆底后再次分配8192字节全部为零，最终归还到初始break。这里检查的是真实用户syscall、Pintos页映射与QEMU执行，不是主机模拟。

首次新增测试名sbrk-boundaries超过Pintos文件名14字符限制，run43662085765的26原测试均PASS，但新增程序在fsutil_extract导入阶段失败。改为sbrk-bounds后最终完整重跑通过，未改变测试断言或内核代码。原C测试和原Perl检查器未修改，只在Make.tests追加自定义测试及源文件。

同HEAD的分配器job再次通过原mm_test，以及普通/UBSan各20000随机操作、拆分/合并、清零/对齐/数据保留和链接器注入sbrk增长失败。实现源文件与上一轮保持。

## 必须区分的证据

Pintos的11个原malloc/realloc测试链接课程提供的lib/user/stdlib.S；其通过证明该库与我们sbrk配合工作，不能归功于mm_alloc.c。我们实现的mm_alloc.c在Linux独立构建和动态库入口下验证，数据结构和错误处理见CS162-memory-allocator-analysis.md。内核sbrk实现与15个原测试的OOM/缩堆/故障解释见CS162-pintos-sbrk-analysis.md。

原始QEMU输出包含预期的exit(-1)页故障，由对应原检查器判PASS；尤其oom-2完成1000轮耗尽/回收。通过不能推广到私有grader、整个Pintos userprog/filesystem项目或所有故障注入。尚未专门注入内核页表分配失败，未运行Valgrind/ASan自定义堆红区或并发分配器测试；分配器按当前作业单线程范围实现。

结果JSON记录全部59个原始output/result和用户态日志的SHA256，*-text保留原字节，并在提交后比对磁盘与Git blob。以实际JSON文件数量为准。

Memory公开范围现在有实现及完整原测试和补充边界证据；校内私有验收仍未执行，CS162其余作业/Pintos和全课程目标尚未完成。下一步审计并实现HTTP作业文件/目录服务、代理和并发模型，保持独立分支、远端运行及中文分析。
