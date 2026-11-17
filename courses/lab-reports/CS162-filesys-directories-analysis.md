# CS162 Project 3：目录、cwd与重启持久化

## 范围

在edidada/proj-filesys索引增长阶段bb2afbbd44c2b1d6fa8cfa2a205585be748d8e39基础上，落实[Subdirectories](https://cs162.org/static/proj/proj-filesys/docs/tasks/subdirectories/)的目录类型、路径、cwd及目录系统调用。本阶段继续保留process_fs_lock，不能把功能/持久化测试通过解释为已满足[细粒度同步](https://cs162.org/static/proj/proj-filesys/docs/tasks/synchronization/)。去除全局锁和独立sector并发验收是下一阶段必做项。

## 目录与路径

inode_disk预留flags的bit0表示目录，内存inode在初始化加载时保存不可变directory标志。dir_create先建立可增长inode、设置类型，再写入`.`指向自己、`..`指向父inode；root的两者都指向root。若临时inode/dir对象分配失败，inode_discard_data无额外分配地回收所有内容块，调用者仍负责预留root sector，避免双重回收或遗留数据块。

parent_dir逐组件解析，组件最多14字符，完整路径没有14字符上限，也不递归复制完整路径。绝对路径从root开始，相对路径从当前cwd的重开引用开始；重复斜杠被跳过。`.`/`..`通过真实目录项解释，中间每一项都必须可打开为目录，因此不会把`file/..`错误地按字符串化简为其父。全斜杠路径打开root，空字符串失败。

末尾斜杠要求目标为目录；普通create不接受末尾斜杠，mkdir允许。用户不能创建或删除`.`/`..`，root无论以何种别名均不可移除。

目录可通过open/close持有普通descriptor里的file包装；readdir复用file.pos，因此fork继承的共享file对象也共享目录游标，不另建可能漂移的目录偏移。readdir跳过`.`/`..`；isdir/inumber按inode类型/sector返回。read/write目录返回-1，seek目录不改变游标，exec明确拒绝目录。readdir用户输出校验NAME_MAX+1个可写字节。

## 删除策略与资源

选择官网允许的“拒绝删除被打开或作为cwd使用的目录”策略：dir_remove临时打开目标后，目录的open_cnt若大于1，说明存在其他引用，则拒绝；还必须除`.`/`..`外为空。打开的普通文件仍保留原unlink语义，最后引用关闭后释放块。

dir_open拒绝非目录或已删除inode；dir_lookup/add/read_next也检查删除状态。当前全局FS锁保护路径查找、计数检查、目录修改及打开/删除之间的窗口。这个计数策略在全局锁移除后还需要目录级锁保护，当前不能据此宣称已经解决所有路径并发竞态。

目录dot项只是磁盘sector号，不是持久内存引用，不会让祖先inode一直占用内存。深目录遍历每步先获得子引用，再关闭上一级临时dir；没有按深度递增内核递归栈。删除只释放该inode的数据/索引块，不跟随目录项去释放父inode。

## cwd继承与生命周期

PCB新增dir* cwd。userprog_init在文件系统挂载前运行，所以启动内核PCB的cwd保持NULL，filesys_cwd_reopen在这种情况下打开root；首个用户进程启动后持有真正的root引用。

process_execute在创建线程前取得父cwd独立dir句柄，放进launch，随后释放全局锁再创建/等待子线程。子PCB接管此引用，在load之前即可解析相对可执行路径；PCB分配失败或thread_create失败都关闭该引用。父子共享inode身份，但持有独立cwd句柄，任一chdir只替换自己的引用。

fork在父进程仍等待子加载的窗口重开cwd；失败走统一退出清理。process_exit关闭全部descriptor、executable和cwd后再通知父进程。chdir先验证并取得新引用，成功后才关闭旧cwd，失败保留原cwd。

## 完整测试与真实重启

本阶段将CI从独立启动部分测试改为src/filesys/build的完整make check。原tests/Make.tests的RESULTS同时包含TESTS和EXTRA_GRADES，因此会执行所有extended普通检查及对应-persistence检查器。正常规则先建立tmp.dsk运行测试并关闭内核，再用同一磁盘启动tar程序，通过目录系统调用导出fs.tar，最后对实际归档内容进行检查。

原始23个extended测试全部保留，之前新增cache-warm/cache-merge/grow-rollback/index-bound也全部走真实重启路径。index-bound专用16MiB夹具通过目标变量控制首次建盘，GETCMD继续使用同一tmp.dsk；其他测试仍默认2MiB。没有为使精确8MiB文件通过而放宽磁盘耗尽用例。

新增cwd-inherit及cwd-child helper：父进程在/a创建marker内容data；fork子进程确认继承后切换/b创建forked，父进程仍能用原相对路径读marker；exec绝对路径/cwd-child确认继承/a，分别在/a、/b创建child-a/child-b，父进程依旧留在/a。最后用包含重复斜杠和`.`/`..`的路径再次读marker。persistence检查器要求重启归档中/a和/b的文件树及marker的4字节内容精确匹配，并包括实际child helper二进制。

计数预期：95原userprog/no-vm/base，加28个extended普通结果和28个persistence结果，共151项make check；再运行2项Project1报告测试，正常源码153项。另有隔离日志malloc故障恢复1项，不混同正式源码未修改的测试。该helper不注册普通raw_tests，故没有凭空增加一个对应持久化结果。

首轮3bf3076/run43885899983在编译阶段失败：新增inode查询原型先于struct inode前置声明，C把参数里的tag限制在原型作用域，随后定义产生conflicting types。补前置声明后重新远端构建，没有本地编译或修改原测试。该失败不是运行时目录语义通过/失败的证据。

本地仅编辑、格式化/dry-run、静态源码/清单检查、Git和归档读取，没有运行实验，没有新增Python源文件。最终HEAD、151/153项计数和重启归档内容待远端核验。

## 首轮编译错误与验证状态

3bf3076/run43885899983在编译阶段失败：新增inode_is_dir/is_removed/open_count原型位于struct inode的文件作用域声明之前，C将参数中的tag视为原型作用域类型，产生conflicting types。补充前置声明后a71122b完整运行通过；随后1606f45在新增cwd继承用例及其持久化后也通过。没有把这些早期成功替代最终HEAD验证。

最终矩阵应含原userprog/no-vm/base 95项、原extended 23普通+23持久化、新增5普通+5持久化，共151项make check，再加两个报告测试，共153个正常源码result；隔离malloc失败恢复另1项。当前28个persistence实际读取重启导出的28个tar，不是空检查：两缓存测试检查数据模式，增长回滚/边界用例检查最终清理状态，cwd-inherit检查父子进程所建目录树及marker内容，原23个检查器保持。

当前只完成目录功能及持久化阶段，不是完整Project3交付。没有移除全局FS锁，不能宣称独立sector磁盘IO并发，也没有把任意断电恢复、所有分配失败点或校内成绩纳入通过范围。

本地仅静态审计、格式化/dry-run、Git和下载后证据检查，没有本地编译或实验运行，没有新增Python源文件。最终提交`910fd12f7a44b768850b1c83346690294c3fe5d7`，远端[43983839375](https://github.com/edidada/cs162-pintos/actions/runs/43983839375)两个任务completed/success，远端HEAD一致。完整make check原文All 151 tests passed，追加2个报告共153正常源码result及隔离内存恢复1 result全部PASS；28个persistence.result全部PASS，28个实际导出tar随[原始证据](CS162-filesys-directories-evidence/)保存。对cwd-inherit.tar另做只读检查，确认a/b为目录、a/marker实际字节为data、a/child-a与b/forked/b/child-b为空普通文件，没有在本地运行实验。

缓存指标仍为cold19/warm0与64KiB测量窗口内128次设备写；grow-rollback可用块3778/3778相等（当前夹具比独立启动阶段多复制tar程序，不与旧3940绝对值混比）。最终[计数/范围/SHA256清单](CS162-filesys-directories-results.json)将首轮编译失败build/commit单列保存，不混入最终PASS统计。
