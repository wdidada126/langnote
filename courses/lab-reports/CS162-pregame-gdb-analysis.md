# CS162 Pregame：修复后用户入口与系统调用GDB实测

最终提交 `79a9fc7b70365c3f1939e5cd3cfc144174ee0852`，edidada/proj-pregame，[run43674548506](https://github.com/edidada/cs162-homework/actions/runs/43674548506) completed/success，local/remote/artifact HEAD一致。编码实现与847c9cd保持，本轮新增GDB批处理及工作流。所有构建、QEMU及GDB运行在GitHub Ubuntu24.04，本地未编译执行。

按[官方调试任务](https://cs162.org/static/proj/proj-pregame/docs/tasks/debug/)取得修复后do-nothing执行证据；使用QEMU --gdb和原生GDB批处理，非官方Bochs交互工具。四原编码测试同HEAD再次PASS。

## 实测记录

- process_execute断点当前线程tid1、name main；线程结构含pcb=0xc010500c，backtrace已保存。
- start_process断点当前线程tid3、name do-nothing；此时pcb尚为NULL，随后本函数分配并初始化PCB；不能把入口时NULL解释为后续装载没有PCB。线程结构与backtrace原文保存。
- 条件intr_exit断点筛选即将恢复用户CS=0x1b的frame，记录eip=0x804890f，esp=0xbfffffec，eflags=0x202，ss/ds/es/fs/gs=0x23。
- 以hbreak *_start断在第一条用户指令，实际CS=0x1b，ESP=0xbfffffec；五字栈内容0、1、0、0、0，对应fake return、argc、argv及填充。iretd从frame恢复用户段选择子和用户栈，CPL低两位为3；这是从内核转入ring3的依据。
- 自动反汇编exit找到int0x30指令，硬件断点停在执行之前；用户ESP=0xbfffff98，x/2xw显示0x00000001、0x000000a2，即SYS_EXIT与162。
- 进入syscall_handler后frame vec_no=0x30、eip=0x804ab69，保存用户esp仍0xbfffff98，x/2xw同样1、0xa2。脚本同时断言两个位置的数据，证明用户栈参数确实经trap传到内核，而非只打印猜测值。
- GDB detach后QEMU正常输出do-nothing: exit(162)并退出，工作流同时断言GDB标记和QEMU退出文本。

入口与trap的寄存器全文、struct intr_frame、线程结构和backtrace见evidence/gdb-trace.txt；不要把当前运行地址当作其他构建不变常数。

## 修正历史

29a8302/run43674476295首次断点写hbreak _start，GDB按源码行跳过函数序言，记录ESP=0xbfffffd0，使初始栈断言失败。改hbreak *_start精确指令入口后最终通过；没有放宽预期ESP。此差异说明函数名断点与原始地址断点不是同一观察位置。

## 仍待完成的Project0项

没有完整all_list线程遍历、未经修复模板的初始page fault/cr2/故障指令现场、btpagefault及全部17道书面题逐项答案。部分机制可由当前代码和记录解释，但不能把推断当作缺失的原始崩溃实证。尚未校内Gradescope/口头考核，不能称Project0全部完成。

下一步保留修复分支，通过独立临时baseline构建在远端获取原始崩溃和线程列表，按官方faulting_instruction/step_through/debug问题逐项整理中文答案，并区分GCC/QEMU与官方工具差异。全课程目标保持未完成。

JSON记录artifact SHA256，目录*-text，提交后核对磁盘与Git blob原字节。
