# CS162 Project1 Concept Check

对应[当前三项概念题](https://cs162.org/static/proj/proj-userprog/docs/tasks/concept-check/)。行号针对本仓库原测试，原文件未修改。

## 1. 非法esp

src/tests/userprog/sc-bad-sp.c第16行将esp改为当前代码位置减64MiB，随后int0x30；这不是合法用户栈映射。第17行fail是不可到达哨兵，若内核继续执行便使测试失败。当前handler在读取args[0]前check_buffer(args,4)，pagedir_get_page返回NULL就terminate(-1)，不会先读该地址引发内核page fault。tests/main只负责外层测试输出，不修复esp。

## 2. syscall号可读但参数越界

src/tests/userprog/sc-bad-arg.c第12行设esp=0xbffffffc，在最后4个用户栈字节写SYS_EXIT，再int0x30。args[0]位于已映射页，合法；args[1]始于0xc0000000=PHYS_BASE，非法。只检查syscall号所在页会漏掉。当前SYS_EXIT分支check_buffer(args,8)检查上界与跨页范围，因此终止-1。第13行fail再次作为不可到达哨兵。

一般情况还包括参数的4字节整数跨“有效末2字节+无效首2字节”；验证整个范围而非首字节也能覆盖这种模式。原sc-boundary系列针对边界位置进一步检查。

## 3. 原测试不足与新增覆盖

在原read相关测试中，read-bad-ptr主要检查非法指针；这不等价于目标地址存在但PTE_W=0的只读代码页。新增ro-target先验证超大create安全失败，再创建一字节文件，将read目标设main代码地址；正确行为退出-1，不应返回用户态或使内核因写保护故障panic。缺失权限预检、仅检查用户上界或仅检查映射存在，都会漏掉这一差异。

另新增fork-keep将私有页隔离、继承文件共享offset及子close后父仍可读组合检查。原fork-offset本就覆盖共享位置，因此不称此特性完全未测；新增测试补的是与关闭引用、内存隔离联合的路径。测试机制、每项两个潜在缺陷与实际output/result见最终报告及其证据目录。

不能凭源码搜索未发现某种写法便证明原套件绝对没有等价覆盖；这里明确比较原read坏指针测试与指定只读目标场景，不对隐藏grader作推断。
