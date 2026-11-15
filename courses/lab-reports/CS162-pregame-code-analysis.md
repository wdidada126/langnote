# CS162 Project0 Pregame 编码公开验证

最终提交 `847c9cd8ea5e3355b19fef75aa05c76812dcf888`，edidada/proj-pregame，[run43674243887](https://github.com/edidada/cs162-homework/actions/runs/43674243887) completed/success，local/remote/artifact HEAD一致。工作区D:/develops/git/github/c/cs162-proj-pregame，官方起点29e02c39bd3ee6a11db4e5c1bf57e20b2d096194。本地无编译/执行，GitHub Ubuntu24.04构建并QEMU真实运行。

## 官方范围与修改

[官方交付要求](https://cs162.org/static/proj/proj-pregame/docs/deliverables/)包括四个编码测试、17个书面题和文档阅读/答辩；本轮仅编码范围，未完成全部Project0。按[practice要求](https://cs162.org/static/proj/proj-pregame/docs/tasks/practice_syscall/)在syscall_handler将SYS_PRACTICE的args[1]+1写回eax。

setup_stack保留PAL_USER|PAL_ZERO单页，初始esp=PHYS_BASE-20（0xbfffffec），零页提供fake return与argv零值，esp+4处显式写argc=1。包含8字节额外填充，适配本模板无命令行参数的Pregame测试；不构造有效argv[0]和字符串，不是Project1完整参数传递。其他syscall、用户指针校验等未实现，不应运行整套userprog后宣称全部通过。

## 原测试与反汇编

四个原C测试/Perl检查器不改，逐一要求result为PASS：do-nothing返回162、do-not-much返回argc1、stack-align-v返回8、practice-rc调用practice161返回162。证据包含每项output/result及完整build日志。

首版0be4dcd/run43674111216把esp设PHYS_BASE-12，通过前两个测试但stack-align-v实测0而非8。修正为减20后最终四项完整重跑通过，未改期待值。

最终objdump记录stack-align-v main在0x8048094，_start在0x804891c。_start先push ebp减4，再sub0x18减24，call main减4，main入口push ebp再减4；读esp相对初始累计下降36字节。初始esp模16为12，12-36模16为8，与原断言一致。fake return/argc/argv相对初始esp偏移0/4/8，argc可从_start的ebp+8读出；argv虽为NULL但此阶段测试未使用。此为反汇编和QEMU结果证据，不是GDB单步记录。

## 未完成项与下一步

未完成17书面题、从崩溃开始的GDB walkthrough、线程/PCB地址、intr_exit切换、用户int0x30前栈字和内核args关联等现场证据；不拿静态推断冒充GDB观察。未执行校内私有grader/Gradescope或口头考核。下一步远端QEMU/GDB批处理取得实际断点/寄存器/栈及syscall参数，按官方题目逐项整理中文答案并注明工具适配差异。

JSON SHA256覆盖原始artifact，*-text保持字节，提交后比对磁盘与Git blob。全课程目标和CS162其余项目均未完成。
