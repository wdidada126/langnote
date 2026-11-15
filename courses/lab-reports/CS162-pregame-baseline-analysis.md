# CS162 Pregame 基线崩溃、线程列表与书面题对照

最终提交 `cad3540acce67b3bdbfbb815b582c693a1c7f4fd`，edidada/proj-pregame，[run43674863782](https://github.com/edidada/cs162-homework/actions/runs/43674863782) completed/success，local/remote/artifact HEAD一致。修复实现不变，本轮仅GDB/工作流取证。远端用git archive导出官方起点29e02c39bd3ee6a11db4e5c1bf57e20b2d096194到/tmp单独构建基线，不回退或覆盖当前实现。本地无编译/执行。

[交付页](https://cs162.org/static/proj/proj-pregame/docs/deliverables/)称17题；当前三个任务页可见编号为5+7+6=18个条目，其中包含改代码任务。为避免漏项，下面按页面分组覆盖全部18条，不擅自把它们硬合并为17。不是Gradescope提交或阅读者评分。

## A：故障定位页5项

对应[原始故障任务](https://cs162.org/static/proj/proj-pregame/docs/tasks/faulting_instruction/)。实测均见evidence/baseline-gdb.txt。

1. 访问地址0xc0000008，CR2记录。PHYS_BASE来自LOADER_PHYS_BASE=0xc0000000；is_user_vaddr要求地址严格小于PHYS_BASE。该地址落内核映射，用户态无权读取。error_code=5表示present页上的user read保护错误，不是“地址完全没有映射”。
2. 故障指令EIP=0x08048915。
3. 函数_start，指令mov 0xc(%ebp),%eax。完整反汇编见下。
4. 原C入口是`void _start(int argc, char* argv[]) { exit(main(argc, argv)); }`，位于lib/user/entry.c；这段是课程模板接口代码。
5. 原初始esp=PHYS_BASE，push ebp后ebp=0xbffffffc；_start按调用约定从ebp+12取argv，即0xc0000008。装载器没有放入fake return/argc/argv，故访问越过用户上界。问题不是main返回162，也不是用户代码主动访问内核；是启动栈缺少入口参数布局。

```asm
0804890f push %ebp
08048910 mov %esp,%ebp
08048912 sub $0x18,%esp
08048915 mov 0xc(%ebp),%eax   # argv，故障
08048918 mov %eax,0x4(%esp)   # 传给main的第二参数
0804891c mov 0x8(%ebp),%eax   # argc
0804891f mov %eax,(%esp)     # main第一参数
08048922 call main          # 压入返回地址并转移控制
08048927 mov %eax,(%esp)     # main返回值作为exit参数
0804892a call exit
```

push/mov建立栈帧，sub预留调用参数/局部空间；加载参数遵循cdecl栈布局；call负责返回地址，eax传整数返回值。这是本次GCC产物，不能套用到不同优化级别而不检查。

## B：进程切换页7项

对应[进程调试任务](https://cs162.org/static/proj/proj-pregame/docs/tasks/step_through/)。本轮修复版GDB脚本手动遍历all_list，等价取证不依赖官方dumplist宏。

1. process_execute由main线程tid1、地址0xc000e000执行；另有idle tid2在0xc0104000，状态BLOCKED。完整两个struct thread已打印到gdb-trace，main的PCB为0xc010500c。地址是当前运行快照。
2. 回溯为process_execute → run_task(0xc0020a62) → run_actions(0xc0020ba4) → main(0xc0020421)，对应内核启动执行run动作，不是用户main。
3. start_process由do-nothing线程tid3、地址0xc010b000执行。all_list此时含main（BLOCKED，等temporary信号量）、idle（BLOCKED）和do-nothing（RUNNING）。当前断点在PCB分配前，因此其pcb=NULL是预期状态，不应误判没有建立用户地址空间。回溯start_process → kernel_thread → 0。
4. load后在intr_exit前记录intr_frame：eip=0x804890f，cs=0x1b，esp=0xbfffffec，ss/ds/es/fs/gs=0x23，eflags=0x202，普通通用寄存器0。完整结构原文在gdb-trace，不省略掉关键字段后冒称完整快照。
5. start_process把内核esp切到intr_frame并跳intr_exit，popal/段寄存器恢复，iret使用保存的EIP/CS/EFLAGS，特权级变化时恢复ESP/SS。CS=0x1b的RPL低两位为3，因此进入用户态；不是因为执行到了名为_start的C函数便自动切模式。
6. 精确hbreak *_start处用户CS=0x1b、ESP=0xbfffffec，与frame一致；EIP=0x804890f。寄存器全文在gdb-trace。函数名源码断点会跳过序言，不能用于断言原始入口ESP。
7. 未修复基线的page_fault回溯经intr_handler/intr_entry到_start+6，f->eip和f->esp/ebp保留故障用户现场。bt显示_start参数为垃圾并报corrupt stack，因为原始入口栈本就缺失，不能把该垃圾当作合法argc/argv。本轮未调用官方btpagefault宏，而用保存frame+用户符号+内核回溯交叉定位；这项工具操作不是完全相同的交互复现。

## C：修复页6项

对应[修复任务](https://cs162.org/static/proj/proj-pregame/docs/tasks/debug/)。

1. setup_stack保留零填充页，将初始esp放入页内，避免_start取参越界。最终使用PHYS_BASE-20。
2. 单个程序名、没有额外命令行参数，argc应为1，在初始esp+4写1。当前argv为NULL，仅满足Pregame，不能推广到完整命令行参数传递。
3. stack-align-v期望8，见原ck；main序言后的esp取模是测试点，不是_start入口取模。
4. 初始esp模16=12；_start push ebp减4、sub0x18减24、call main减4、main push ebp减4，总减36，结果(12-36) mod16=8。初始20字节含fake return/argc/argv和额外填充。首轮仅减12实测0，原断言发现此问题，最终修复后四原测试全PASS。
5. 在修复后的exit中int0x30之前，用户esp=0xbfffff98，栈两字0x1、0xa2。断点从反汇编自动找到int指令地址，未猜固定offset。
6. syscall_handler的f->esp指向同一0xbfffff98，args[0]=SYS_EXIT=1，args[1]=162；脚本断言两个观察位置完全一致。int指令使CPU经IDT切换到内核，保存用户frame，handler从保存的用户esp读取参数，返回值可经eax传递。practice把参数+1写f->eax，practice161得到162，由原practice-rc验证。

## 证据与验收范围

同最终HEAD的四原QEMU测试PASS，修复版GDB入口/syscall断言PASS，未修复起点基线页故障断言PASS。原代码测试及源文件未改以放宽结果。afdd840/run43674736599已捕获正确CR2但把其有符号GDB值直接比较，断言误失败；cad3540以32位unsigned解释修复后完整通过，故障地址条件没有放宽。

完整输出含build、基线build/QEMU/GDB、修复GDB/QEMU、反汇编、四原result/output和commit。SHA256清单覆盖全部artifact，*-text保持原字节，提交后同时比对磁盘/Git blob。

公开编码与上述逐项书面解释已有证据，但官方Bochs交互单步、dumplist/btpagefault宏操作被QEMU批处理替代；未提交Gradescope、未取得读者评分或口头考核。不得称校内完整验收。下一步审计独立cs162-pintos的Project1官方范围、基线和AGENTS，再推进实现；全课程目标继续保持未完成。
