# CS162 Memory：Pintos sbrk 真机模拟验证

最终分支edidada/hw-memory，提交 `29446e4e34f07bbde428829229d9eaecbcf4fbc4`，[Actions 43661792045](https://github.com/edidada/cs162-homework/actions/runs/43661792045) completed/success；已核对远端HEAD。工作区D:/develops/git/github/c/cs162-hw-memory。本地仅编辑、静态检查、下载和读取日志，所有构建/测试在GitHub Ubuntu24.04，以gcc-multilib及qemu-system-i386运行。

## 官方要求与实现

依据[官方sbrk说明](https://cs162.org/static/hw/hw-memory/docs/sbrk/syscall-implementation/)，在struct thread添加heap_start/heap_break。ELF load每个PT_LOAD成功后更新最高段结束地址的页对齐值，初始break等于固定heap_start，初始堆映射为零页。

用户态已有sbrk占位直接改为syscall1，syscall枚举尾部添加SYS_SBRK，保留既有编号；内核分发读取一个intptr_t参数。正增量以减法检查用户地址上界，负增量以无符号减法计算绝对量，避免INTPTR_MIN的有符号取负溢出，并拒绝低于heap_start。成功返回旧break，零增量不改变映射。

扩堆仅从ceil(old_break)到ceil(new_break)逐页PAL_USER|PAL_ZERO分配并建立可写映射；遇已存在映射、分配或页表设置失败，撤销并释放本次新建映射，break保持不变。缩堆释放ceil(new_break)到ceil(old_break)之间的整页，保留仍含堆数据的末页。最后才提交break。没有额外人为堆硬上限，栈等已有映射通过碰撞检测保护；不实现延迟分配。

## 远端原测试

15个原始C/Perl检查器未改：page/small/none/multi/zero/rv/large/mebi/fail-1/fail-2/dealloc/many/counter/oom-1/oom-2，每个result逐一断言为PASS。

- page/small/multi/mebi等验证跨页写读和返回地址；zero检查新页清零。
- none、fail-2验证无映射访问触发预期进程exit(-1)，不能将该预期异常误报为测试失败。
- fail-1大请求失败后仍可申请1MiB；fail-2大请求失败后堆未被遗留映射。
- dealloc收缩后仍保留区域有效、已释放整页访问失败；counter执行301个不对称增减并检查内容和越界异常。
- oom-1执行25轮，oom-2完成1000轮耗尽/回收，检查每轮容量不衰减，最后回到相同break并确认堆页实际解除映射。oom-2输出明确Completed all 1000 iterations，之后预期exit(-1)，原Perl检查器PASS。

同一最终提交的allocator job再次运行原mm_test和普通/UBSan各20000随机操作及sbrk增长失败注入，均通过。用户态分配器源代码与上轮保持一致。

## 失败历史和证据范围

4a07cb2/run43661464438在老squish-pty缺stropts.h处失败，调整为只构建QEMU所需setitimer-helper。f93a7e0/run43661551753发现我新增wrapper与原文件末尾sbrk占位重复定义，修正为替换原占位。e965e76/run43661641368构建成功但Memory子目录未创建，因首次构建仍选默认测试集；最终首次构建也选择TEST_SUBDIRS=tests/memory，29446e4完整通过。均未修改检查器、放宽断言或把超时当通过。

报告JSON的SHA256覆盖原始输出、result及同HEAD分配器日志；证据目录*-text，归档同时核对磁盘和Git blob字节。

仍未执行私有grader。原Pintos库包含课程提供的stdlib.S分配器，本轮只运行15个sbrk测试，未运行其余11个malloc/realloc测试，也不能把该汇编的行为当作我们mm_alloc.c的实现证据。尚无自定义INTPTR_MIN/低于heap_start测试或专门页表分配失败注入；这些是补充验证缺口，不能以原绿灯宣称全部边界已证。Pintos完整userprog/filesystem能力也不属于本轮证明范围。

下一步补充内核边界测试并核对Memory完整验收项，再推进HTTP等未实现作业；CS162、CS149硬件验收和全课程目标均未结束。
