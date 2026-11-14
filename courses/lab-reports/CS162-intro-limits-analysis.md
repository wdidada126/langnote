# CS162 HW0 Limits / 32位GDB与编译链接记录

最终1346dcfc12dad38ef65b29c3f13c6d498b6a9d09与远端edidada/hw-intro-limits一致；[run43591010994](https://github.com/edidada/cs162-homework/actions/runs/43591010994) completed/success。本地无编译运行，无新增Python源文件。

## 软限制

按[官方要求](https://cs162.org/static/hw/hw-intro/docs/user-limits/)读取getrlimit的rlim_cur，保留三个标签。RLIM_INFINITY输出-1，有限值以uintmax_t打印，失败perror/非零退出。32位实际输出stack=16777216、NPROC=55514、NOFILE=65536，与父进程Python resource独立读取相等。仅对子进程下调软限制后，实际输出4194304/256/128，逐项相等；没有修改runner全局配置。无限值分支未在本次真实执行中覆盖，不把静态代码当运行证据。

## GDB命令及观察

按[课程GDB步骤](https://cs162.org/static/hw/hw-intro/docs/gdb/)保留原i386-gdb-map.sh不改，在规定路径执行；适配器运行qemu-i386 -g与gdb-multiarch batch。工具链是Ubuntu24.04/GCC13.3，并非原课程i386工具包，具体地址不能当课程容器标准答案。日志有QEMU系统DSO字符串表警告，但main/recur符号、断点、栈回溯和正常退出全部取得。

| 目的 | 命令/本次证据 |
|---|---|
| 起点断点 | break main; continue |
| argv | print/x argv，0x41000de4，是指向参数字符串指针数组的指针；x/s argv[0]显示map字符串位于0x41000ed5 |
| recur地址 | print/x &recur，0x40121f |
| 首次调用 | break recur; continue，i=3 |
| 寄存器与汇编 | info registers; disassemble /m recur；batch用混合反汇编代替交互TUI切换 |
| 条件断点 | 删除旧断点后break recur if i == 0; continue |
| 深层调用栈 | backtrace依次recur(0)、recur(1)、recur(2)、recur(3)、main |
| 返回main地址 | recur(3)的调用者main恢复地址0x40120d；main自身frame的saved eip 0x4106ac75是返回libc，二者不能混淆 |
| 逐层返回 | frame 0; 删除断点; 四次finish，到main后continue，exited normally |

递归参数地址依次1090522352/1090522320/1090522288/1090522256，层间各下降32字节，证明本次32位栈向低地址增长。返回0对应mov $0x0,%eax，随后恢复ebx、leave、ret；递归调用前取i、减1、压参，再call recur，返回后恢复参数栈。

## 源码到可执行文件练习说明

依据[课程练习](https://cs162.org/static/hw/hw-intro/docs/executable/)保留汇编、目标文件符号和链接反汇编。以下答案关联本次证据，不是记忆中的固定地址。

1. recurse.S中递归调用为call recur，调用前构造i-1实参；链接反汇编中调用目标定位到recur。
2. .text保存机器指令，.data保存有初值的可写静态数据。map-symbols显示main是.text，stuff是.data。
3. objdump -t查看符号表，objdump -x -d查看头信息和反汇编。
4. g为全局可见符号，O为对象，F为函数，*UND*表示本目标文件尚未定义/待链接解析。
5. 独立map.o中的recur是*UND*；链接后成为.text全局函数，具有0x121f链接时地址。malloc仍可由动态链接解析，不要求所有UND消失。
6. recur属于.text所在的可执行载入段；最终文件链接地址0x121f，运行地址0x40121f相差加载基址0x400000，与PIE重定位相符。
7. foo为未显式初始化的静态存储，符号位于.bss，最终0x4010；stuff=7位于.data，最终0x4008。运行时同样需要考虑加载基址。
8. 堆和栈不是存于ELF里的完整运行时数据区；它们由加载器/内核运行时建立。ELF的GNU_STACK描述权限等属性，不代表保存整个运行时栈内容。
9. 本次map与QEMU递归打印均证实栈向低地址；地址具体值受工具链、启动环境、布局影响。
10. Makefile加入CPPFLAGS+=-DCS162并用于两个编译规则，原map/printer不改；map-run实际打印CS 162且无CS 362。预处理输出map.i保留用于核对宏条件分支。

## 范围

此次取得limits运行、32位GDB批处理及源码到ELF证据和说明；未执行交互TUI切换，未在课程原容器复现地址，未提交Gradescope/私有grader。words已在独立分支另验，不能把两个分支混称单一最终HW0提交。下一步HW1 Pintos list及多线程wordcount；继续保留HW0课程环境/交互/校内提交缺口和CS149设备待验项。全课程目标未完成。
