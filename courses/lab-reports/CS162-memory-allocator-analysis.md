# CS162 Memory 用户态分配器公开验证

> 2026-12-01状态校正：本文是用户态阶段的历史报告。后续Pintos sbrk及完整26项Memory原测试、1项边界测试已经完成，见[完整公开测试报告](CS162-memory-public-suite-analysis.md)。最终ec4f97f/run43662354240已实时复核success且远端HEAD一致。下文未实现/下一步措辞不代表当前状态。


最终提交 `1afb15c09d79c463f234a7970c2143b7fe7289cf`，分支 `edidada/hw-memory`，[最终 Actions](https://github.com/edidada/cs162-homework/actions/runs/43661255801) completed/success，远端 HEAD 一致。官方起点29e02c39bd3ee6a11db4e5c1bf57e20b2d096194，工作区 D:/develops/git/github/c/cs162-hw-memory。

[官方 Memory](https://cs162.org/static/hw/hw-memory/)现编号HW4；原模板库名仍为hw3lib.so，因此此前todo称HW3仅是模板命名，后续按Memory范围跟踪。作业包含用户态分配器及Pintos sbrk，当前只完成用户态部分，不能宣称整个作业完成。

## 实现和要求对应

按[分配器要求](https://cs162.org/static/hw/hw-memory/docs/library-functions/memory-allocator/)实现块双链表、first-fit查找、足够大空块拆分、分配前清零、free相邻空块合并。metadata与payload分离，联合体对齐基本类型；容量按header大小取整。sbrk根据实际break补齐，只有sbrk成功后才改变链表。物理地址不相邻的链表节点不会合并，避免其他堆使用者造成间隙时误吞内存。

零尺寸返回NULL，free(NULL)无操作；realloc(NULL,n)委托malloc，realloc(p,0)释放。realloc先分配，再按min(旧容量,新尺寸)复制，最后释放；溢出或增长失败保留原指针和数据。size取整、header与padding合计检查SIZE_MAX/INTPTR_MAX。无需归还break，释放块供后续复用。

原mm_alloc.h、Makefile、mm_test.c保持，原动态加载hw3lib.so的测试真实通过。没有新增Python源文件；本地未编译/执行，全部运行在GitHub Ubuntu24.04。

## 验证证据

runtime.txt及ubsan.txt分别证明普通构建和UBSan构建的边界检查及20000随机操作完成：0/NULL、SIZE_MAX与INTPTR_MAX拒绝、long double对齐、空块first-fit复用、拆分残余可用、两侧合并后12000字节复用且break不增加、返回字节清零、realloc缩小/扩大数据保留，以及64槽持续交错操作后全部活跃块逐字节校验。

测试用链接器--wrap=sbrk，仅在启用开关且increment>0时返回失败；正常sbrk及sbrk(0)调用真实系统接口。已有4096字节块保持37填充，强制1MiB malloc和realloc失败后逐字节确认原数据。该证据覆盖增长失败，不是只用大小溢出冒充系统调用失败。

首版b9c07aa的run43661230350也成功；改进随机数位选择并增加失败注入后，最终1afb15c重新完整执行。证据JSON记录原始日志SHA256，目录*-text保留Git字节。

## 限制和下一步

非线程安全；无效指针、重复free、外部brk缩堆或并发sbrk不受支持。UBSan不等于自定义堆红区检测，本轮没有ASan、Valgrind或私有grader，也未测试所有系统分配失败和全部ABI。

下一步实现[官方Pintos sbrk](https://cs162.org/static/hw/hw-memory/docs/sbrk/syscall-implementation/)：每进程heap_start/break，ELF段后页对齐初始化，增减页映射、负增量边界、分配失败回滚及用户syscall封装，并以真实QEMU运行验证。此部分尚未实现；CS162和全课程目标继续保持未完成。
