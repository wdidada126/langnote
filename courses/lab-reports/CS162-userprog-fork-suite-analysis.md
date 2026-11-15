# CS162 Project1 fork与完整95项公开测试

最终提交 `0ebbb67ff88871c6f5ae43b165186278283c699d`，分支edidada/proj-userprog，[run43726336570](https://github.com/edidada/cs162-pintos/actions/runs/43726336570) completed/success，local/remote/artifact HEAD一致。工作区D:/develops/git/github/c/cs162-proj-userprog；源码fork实现于7cafa29，最终仅扩展完整套件运行。所有编译/QEMU只在GitHub Ubuntu24.04，本地不编译执行，无新增Python源文件。

## fork实现

按[官方进程控制规范](https://cs162.org/static/proj/proj-userprog/docs/tasks/process-control-syscalls/)增加SYS_FORK。父保存用户intr_frame及PCB引用到内核堆launch，创建子线程后等待该子的loaded信号。父在此等待期间保持地址空间/描述符有效，成功后返回子pid，失败返回-1，复用既有直接子wait和引用状态模型。

子分配零初始化PCB及页目录，遍历源用户PDE/PTE，仅对present映射分配PAL_USER新页，整页复制并保留PTE_W。失败已装入页由process_exit/pagedir_destroy统一回收；本轮是eager copy，不是COW。复制用户frame并将eax置0，intr_exit从fork之后继续执行；不重跑ELF入口，也不与父共享可写物理页。

描述符复制保留fd编号及next_fd。新file_share增加struct file引用计数并返回同一file对象，共享pos而非file_reopen创建独立位置；普通open仍新建references=1。file_close减引用，最后一引用才解除deny_write、关闭inode并free。所有共享/关闭操作沿用全局FS锁。可执行对象也共享引用，任一fork后代存活时保护不会过早解除。

## 原测试范围

7cafa29/run43705438737先通过80个分组原测试，含fork-simple/nested/bad/tree/file/fd/offset，随后最终提交增加原Make.vars默认完整make check。未删改原TESTS列表；自定义life-parent/child只增加独立PROGS，不计入95原测试。

最终95个result全部PASS，full-suite.txt明确All 95 tests passed：81项userprog、1项no-vm/multi-oom、13项filesys/base；kernel_TESTS当前为空。原目录里存在但未被当前Make.vars选中的浮点等源文件不在95内，不能宣称这些也已运行。

fork-offset检查父子继承位置共享而各自随后open位置独立；fork-file/fd覆盖继承对象和关闭行为；fork-bad子进程触发异常后父wait取-1。其他原项覆盖参数、syscall栈/缓冲跨页、文件、rox、异常及exec/wait。

multi-oom真实递归到资源耗尽并重复10次，原检查器PASS，输出包含success. program forked 10 times及退出51。这里“forked”是原测试文案，该测试实际主要调用exec，不应用它替代fork压力证明。其异常子进程消耗文件资源并终止，提供公开资源回收场景证据，但不等于所有分配失败路径或数学无泄漏证明。

同HEAD独立20轮life夹具再次通过，含反向wait、父先退出后孤儿完成的实际顺序断言、装载失败恢复及最后正常创建。完整原测试和自定义压力分别保存，未合并夸大计数。

## 尚未交付

公开编码测试完整绿灯，仍不等于整个Project1课程交付。设计说明、官方概念题、最终报告、格式/源码审查及私有grader/口头评审尚未完成。没有系统级逐点故障注入、随机调度模型或fork中父为多用户线程进程的保证；后者属于后续Project2范围。

下一步审计当前官方Design/Concept Check/Report要求，结合最终源码编写中文设计和概念题，记录实现权衡、资源所有权、同步顺序及95项证据；必要的额外测试需针对审查发现的问题，不盲目重复已有绿灯。全课程目标保持未完成。

JSON SHA256覆盖原始build/full-suite/lifecycle、95个output/result与commit，*-text保留字节，并核对磁盘和Git blob。
