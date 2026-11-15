# CS162 Project1 实现后设计说明

源码：edidada/cs162-pintos，edidada/proj-userprog；本文对应包含审查修正和报告测试的实现，最终提交以交付结果JSON为准。原始基线8baa8f6f9f5e3071b51b28c1a81f80150128af56。本文是实现后as-built记录，不是事前设计或TA批准记录。

[官方设计要求](https://cs162.org/static/proj/proj-userprog/docs/deliverables/design/)要求每项结构/算法/同步/理由，以及事前设计、模板和评审；这里提供可审查Markdown内容。官方Dropbox Paper链接目前只返回JS提示，未验证原模板字段和15页排版，不称校内格式验收。未创建外部共享文档或发送消息。

## 共同结构和所有权

```c
struct child_status {
  struct list_elem elem;
  pid_t pid;
  struct semaphore loaded, exited;
  struct lock lock;
  int refs, status;
  bool load_ok;
};
struct descriptor { int fd; struct file *file; struct list_elem elem; };
```

PCB增加children/descriptors列表、next_fd、exit_status和executable引用；TCB增加自身child_status指针。file增加references；process_fs_lock是文件系统唯一外层互斥锁。以上定义正文只摘必要成员，完整定义以源码process.h/process.c/file.c为准。

| 对象 | 拥有者 | 释放条件 |
|---|---|---|
| 用户页/页表 | 子PCB pagedir | process_exit/pagedir_destroy |
| 命令页、argv内核表、launch | 装载线程 | 完成装载/失败前释放 |
| child_status父引用 | 父children或wait调用 | wait完成、父退出或exec装载失败 |
| child_status子引用 | 子TCB | 子完成页表/文件清理并发布退出码 |
| descriptor节点 | 单个PCB | close或进程退出 |
| file对象 | open/fork所得引用 | references归零 |
| executable引用 | 存活PCB | 退出；fork共享最后引用才解除写保护 |

父列表和描述符节点不与子共享；共享的是child_status及file对象。子状态只存PID/状态，不保留父TCB指针，因此父先退出不需要悬挂访问父线程。

## 参数传递

结构/函数：process_execute的独立命令页、start_process的动态argv表、argument_stack、单页用户栈。

算法：拒绝命令行长度超过单页；先复制后创建线程，线程名只取程序名。子在副本按空格分词，load argv0；计算字符串总量S、指针/入口字节W=4(argc+4)，再计算使最终esp模16为12的精确padding。S+W+padding超过页容量即失败。逆序复制字符串，再压NULL、argv地址项、argv指针、argc和fake return。指针均指向子用户栈，不指向待释放内核页。

同步：命令页交给子独占，父不得提前释放；父只通过loaded获知最终装载结果。PCB calloc使pagedir默认NULL，避免定时中断看到垃圾页目录。

理由：动态内核表避免大argv数组压爆4KiB内核线程栈。单页栈符合当前项目，时间O(命令字节+参数数)，额外临时空间O(命令字节)。未加入shell引号/环境变量语法。审查把最坏15字节保守估算改为实际padding，避免拒绝本可放入一页的尾部边界。

## 用户内存与syscall分发

结构/函数：check_buffer、check_writable、check_string、terminate、pagedir_is_writable和syscall_handler。

算法：先校验syscall号四字节，再按调用校验整数参数范围；地址0/PHYS_BASE以上、加法越界或任一页不映射都终止-1。check_buffer跨页迭代，不只检查首地址。read写入目标必须每页PTE_W；write只需可读映射。零长度不解引用buffer。字符串逐字节验证到NUL；exec另外限制一页命令长度。

同步：所有用户访问验证在取得FS锁前完成；当前Project1单用户线程地址空间，无并发unmap的TOCTOU。未来多用户线程/VM需要重新设计pin/unmap同步，不能直接沿用本假设。

理由：预检路径易审查且避免内核故障恢复汇编。读取字符串多次页表查询有常数开销，尚未优化为每页扫描；合法映射可保证，不能靠地址大小猜映射。完整坏指针/跨页原测试验证常见路径，特殊故障注入未穷尽。

## exec、wait、exit

结构/函数：child_status双引用、loaded/exited、父children；process_execute/start_process/process_wait/process_exit/release_child。

算法：创建前分配命令、launch和状态，失败则回收。发布线程后父登记直接子并等loaded，子完成ELF/栈装载后发信号。失败父移除引用并返回-1；子仍拥有一引用负责清理。wait先从父列表移除匹配节点，再等exited，保证第二次wait不能找到。退出默认-1或显式状态，先关闭文件和子引用、销毁页表/PCB，再发布退出码并通知等待者。

同步：loaded/exited建立结果发布顺序，refs使用自身lock。父先退出只drop父引用；子先退出只drop子引用；最后drop在释放lock后free对象。父列表只由当前Project1进程线程访问。不得持有FS锁等待子装载或退出，也不得持有child lock调用sema_down。

理由：每子状态替代单全局信号量，支持任意等待顺序、子先退出和父先退出；不需僵尸TCB长期驻留。wait查找O(直接子数)，退出回收O(未wait子数+描述符数+页数)。不实现进程树收养，孙进程不能wait。20轮夹具是观察到的次序证据，不是任意调度证明。

## 文件操作与可执行保护

结构/函数：PCB descriptor链表/next_fd/executable、file.references、file_share、process_fs_lock、9个文件syscall。

算法：open返回新file和独立offset，fd从2开始单调分配。exec不继承父表；close只删除本PCB节点并drop file引用；进程退出批量关闭。stdin用input_getc，stdout用putbuf，其他读写交给底层固定长度文件系统。create的unsigned尺寸先确认能转为off_t非负范围，避免窄化为负值触发内核断言。load成功保留并deny_write可执行文件，最后引用close时解除。

同步：文件系统操作、file_share/close/offset、ELF装载及退出关闭共用FS锁。读写用户页在锁前验证。锁粒度允许不同用户进程计算并行，但任一时刻只有一个文件临界区；不在磁盘调用内另建反序锁链。

理由：链表简单、无任意固定fd数量限制，查找O(fd数)；后续大规模fd可改哈希/数组。全局FS锁是本项目允许的简化，不是高并发文件系统设计。单调fd在INT_MAX拒绝而不溢出。没有实现Project File Systems的文件增长/目录等功能。

## fork

结构/函数：fork_launch保存parent PCB和用户intr_frame，pagedir_copy，file_share，start_fork/process_fork。

算法：父保存frame创建子并等待loaded，在此期间父PCB/页表/描述符保持有效。子建空PCB/页目录，遍历用户present PDE/PTE，分配新物理页并复制，保留只读/可写属性。失败经统一exit释放已复制资源。复制fd节点和编号，但共享原file对象/offset；executable也增引用。frame.eax=0，intr_exit使子从fork后继续；父成功返回PID，失败-1。

同步：父等待完成才继续修改自身表；file引用变化置于FS锁内；子失败/正常退出复用双引用状态。子不继承父children列表，避免错误wait兄弟。当前父单用户线程假设意味着复制期间地址空间稳定。

理由：eager copy清晰且无需COW页故障路径，代价O(页数)内存/复制时间；不会把独立file_reopen误作共享offset。部分页复制失败由pagedir_destroy回收，不尝试复制内核高地址页。后续Project2并发fork需要冻结进程或额外同步。

## 已知限制及审查边界

当前设计不覆盖多用户线程、VM动态unmap、网络/持久化/生产服务，未做逐分配点失败注入。公开默认95项与生命周期压力、报告两测试以最终CI为准。原目录存在但当前Make.vars未选入的浮点源文件不自动纳入验收。事前提交、Dropbox模板排版、TA评审/私有grader/口试未发生，不伪造课程经历。


## 终审补充

后续最终源码c6e7e8e将inode扇区数取整改为uint32_t运算以消除INT_MAX附近的有符号加法溢出；ro-target同时检查UINT_MAX和INT_MAX创建失败后恢复。13个任务文件固定clang-format18.1.8检查、95原+2报告测试和生命周期最终重跑通过，见[终审证据](CS162-userprog-final-audit-analysis.md)。事前设计/官方模板和校内评审边界保持不变。
