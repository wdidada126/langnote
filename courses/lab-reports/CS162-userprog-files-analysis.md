# CS162 Project1 文件系统调用与可执行写保护

最终提交 `7798e5fa3923b4a8d735d34eab2ee7566b7876ad`，edidada/proj-userprog，[run43704991133](https://github.com/edidada/cs162-pintos/actions/runs/43704991133) completed/success；local/remote/artifact HEAD一致。工作区D:/develops/git/github/c/cs162-proj-userprog；全部编译/QEMU远端运行，本地仅编辑与静态检查、artifact验证，无新增Python源文件。

依据[官方文件接口要求](https://cs162.org/static/proj/proj-userprog/docs/tasks/file-operation-syscalls/)实现create/remove/open/filesize/read/write/seek/tell/close。每PCB动态链表保存描述符，fd从2单调分配，0/1保留输入/输出；独立open取得独立file对象及位置，不由exec继承。open分配失败关闭刚打开file，close移除并释放，退出或装载失败清理全部文件。

所有文件系统操作、装载器和退出关闭复用process_fs_lock；用户字符串、参数整数和缓冲先验证再进入锁，避免非法用户地址终止时遗留持锁。read向用户写入前逐页确认存在且PTE_W，新增pagedir_is_writable查询，不依赖“在PHYS_BASE以下”代替映射/权限。stdin通过input_getc，stdout通过putbuf，其余fd交给file_read/write。文件系统原固定长度语义保持，未自行实现增长。

load成功后持有可执行file并file_deny_write，PCB生存期间保持该引用，退出file_close解除保护。失败装载立即关闭；参数栈失败也由process_exit关闭持有引用。相关进程共享同一inode写拒绝计数，因此当前进程及子进程存活时rox测试应拒绝写入。

## 运行证据

73个原C/Perl检查器全部PASS：参数/栈、exec/wait、syscall非法栈及边界、创建/打开/关闭正常与非法参数、读写正常/跨页/零长/错误fd、exec跨页命令、父子fd隔离、rox-simple/child/multichild、用户非法读写跳转等。完整文件名可从证据目录73个result逐项复核，原期待值未改。

同HEAD重新运行20轮生命周期夹具：160反向wait/重复wait拒绝、20父先退出leaf完成、孙进程wait拒绝及失败装载恢复，退出顺序CI硬断言通过。此并非内核内存回到精确基线的证明。

## 未完成范围

fork还未实现，因此尚无父子共享同一打开file/位置的语义；下一阶段需为共享file建立引用所有权，不能用独立file_reopen错误替代共享位置。当前描述符单PCB单用户线程，未承诺Project2多线程并发。

stdin键盘、syscall超大尺寸/分配失败、特定read目标只读页的自定义运行尚未专项覆盖；权限检查有实现但不把普通坏指针测试等同于全部权限矩阵。原异常诊断仍保留，完整suite尚未跑；浮点上下文及所有fork测试也未验。设计、概念题、最终报告、私有grader和口头评审未完成，不能称Project1全部通过。

下一步fork复制用户页与intr_frame、子返回0、父返回pid及load握手、复制描述符共享file位置/引用，补fork原测试和完整套件；之后按官方交付逐项审计。JSON记录原artifact SHA256，*-text保持字节，提交后比对磁盘/Git blob。全课程目标未完成。
