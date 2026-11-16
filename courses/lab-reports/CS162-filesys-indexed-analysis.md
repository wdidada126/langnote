# CS162 Project 3：索引inode、增长与回滚

## 范围

本阶段从缓存阶段044642865ae3ff1d6c5b325ef4d863ff49d321c2继续，落实[Extensible files](https://cs162.org/static/proj/proj-filesys/docs/tasks/extensible-files/)的非连续分配、文件增长、EOF语义、inumber和资源失败清理。当前仍保留全局process_fs_lock；目录/cwd尚未实现，完整extended重启/tar持久化尚未运行。这里的增长/同步原测试通过不能证明移除全局锁后的独立sector并发能力。

## 磁盘布局与访问

inode_disk恰为512字节：length、magic、预留flags共12字节；123个direct指针492字节；indirect和doubly各4字节。单个索引块容纳128个32位sector号。直接覆盖逻辑块0..122，一级间接覆盖123..250，二级间接从251开始；总索引容量大于16,384块，因此可表示8MiB数据。实现显式限制MAX_FILE_SIZE=8MiB，拒绝超限或负值，不对offset+size做易溢出的未检查加法。

零指针为空，因为sector0固定保留给free-map inode，不分配为数据/索引块。读取任意指针只经cache_read拷贝4字节标量，不在内存inode里持有完整磁盘sector。内存inode只保留长度、引用状态和增长读写锁；缓存仍是64项。

现有文件内读写走growth_lock的共享读路径，扩展升级为独占写路径，升级后重新取当前长度。索引查询和数据IO均经缓存。目录或文件原来初始化长度不再是写入上限；root目录的dir_add也能在末尾扩展。inumber返回稳定的inode sector，关闭重开同文件保持号码，存活不同文件号码不同；不承诺删除后的号码永不复用。

## 分配事务与发布

每次扩展创建局部allocation链表，记录新sector、其父sector和父指针偏移。分配前先malloc日志节点，再free_map_allocate(1)，随后cache_zero新块，记录日志，最后发布父指针。直接/一级/二级节点共用同一日志规则，避免先修改父指针、失败后却没有回滚记录。

失败时按日志逆序清父指针、释放新sector并free日志。新子先回收、其新父后回收；回滚不再申请内存，不会因第二次malloc失败无法清理。原文件长度未变，尚未复制写入payload，所以跨EOF失败不会部分覆盖旧数据。成功分配后才补零旧EOF尾部的空隙、复制payload，并最后发布新长度；全新分配块已经全部置零。这是运行中失败恢复，不是带崩溃日志的断电原子事务。

采用稠密分配：seek本身不扩容，跨EOF写为中间所有块分配并置零；EOF外读返回0。空写不扩容；越过8MiB的写返回0并保持长度。稀疏文件是官网允许的另一种策略，本实现没有选择它。

## 回收与同步

inode_discard不依赖inode_open/malloc，按直接数据、一级子树、二级子树及root顺序释放；递归深度至多2层。filesys_create记录inode是否完整创建，若dir_add失败，直接discard整个新inode；若inode_create已经回滚失败，则仅释放调用者预留的root。修复了继承代码目录插入失败后只回收inode sector而遗留数据块的路径。

open_inodes由open_lock保护，新增loading预约和条件通知：同sector不会重复构造内存inode，加载磁盘元数据不持全局注册表锁。计数增减和列表移除在锁下完成，最后一个引用移除后再做磁盘/缓存回收。deny_write更新和写入检查通过增长锁串行，避免在ASSERT内放必需的计数副作用。

free-map位图新增bitmap_lock，分配/释放/可用sector快照在锁下进行；其写回依赖已预分配的free-map文件，不再递归扩展自己。free_map_close清空已关闭指针，早期创建失败回滚在free_map_file为NULL时只恢复内存位图。当前全局FS锁尚在，因此这些内部锁的完整并发属性待后续去锁阶段验证。

新增fs_free_sectors用户syscall返回位图可用块数，用于测试真实资源恢复；不是返回模拟预计值。用户seek大于INT_MAX时不再将负off_t传给file_seek触发内核断言；不宣称支持超出off_t范围的位置。

## 验证矩阵

保留两缓存测试和97项Project1回归。新增运行9个原grow测试（除依赖mkdir的grow-dir-lg）及原syn-rw；syn-rw复制原child-syn-rw二进制，保留原检查器。它覆盖4个子进程读取父进程增长文件，但当前有全局FS锁，不拿它证明细粒度并发IO。

grow-rollback在默认2MiB设备上：

1. 创建8MiB文件应因空间不足失败，前后可用块数相同。
2. 已存在dupe文件后重复5次创建同名300,000字节文件失败，每次可用块数相同，删除原文件恢复基线。
3. 填满至只剩约20块，对同文件重复5次尝试64KiB扩展；必须返回0、长度和剩余块数不变。再检查旧尾部内容，随后512字节扩展仍成功。
4. 删除填充文件后，包括索引在内全部块恢复基线。

index-bound使用**16MiB测试设备**，为精确8MiB数据加元数据/测试程序留空间。官网所要求的≤8MiB分区本来不可能容纳整8MiB数据文件，因此这只是上限表示能力的额外测试夹具，不是放宽2MiB耗尽测试：写8MiB-1位置后检查长度，拒绝再写越界；核对逻辑块122/123/250/251/378/379/16383初值为0，在其首字节写不同标记并关闭重开验证，检查最后字节/EOF和inumber；删除后全部空间恢复，8MiB+1创建失败不漏块。

两新增测试均注册extended及-persistence.ck，但本阶段仍单独启动这些用户程序、执行普通检查器，没有执行依赖目录接口的重启tar导出。14个本阶段文件系统用户测试+97回归为111个正常源码result，另有1个隔离malloc失败恢复result；不能将未运行的27个extended persistence结果计入。

分配日志malloc失败另外在远端隔离构建验证：只在创建测试文件memory成功后给日志分配设置一次性预算260，下一次返回NULL并打印注入标记，随后自动撤销故障。测试首次192KiB扩展必须返回0且长度/空闲块数恢复；第二次同样写入必须成功并完整读回，最后删除恢复初始空间。260次新分配已跨越123直接、一级间接及二级间接头/子索引，因此覆盖多级清理。injection.patch完整保留，正式提交源码没有按文件名注入失败的行为，growth-mem仅作为独立CI helper而非正常raw_tests。

辅助脚本初版因通用返回片段匹配到两个函数而断言失败，已限定filesys_create范围；随后成功诊断文字中的FAILURE被原common_checks按FAIL子串判失败，真实程序已经exit(0)，最终改用中性MEMORY日志，未放宽检查器或断言。这是测试辅助代码修正，不是将内核失败改标PASS。

一个注入点不能证明所有malloc调用点、真正全局堆耗尽或所有并发路径；原multi-oom也不替代这些分支的直接证据。缓存write-back不提供突然断电一致性保证。

本地仅编辑、静态检查、格式化/dry-run和Git操作；没有本地编译运行，没有新增Python源文件。最终提交`bb2afbbd44c2b1d6fa8cfa2a205585be748d8e39`，远端[43884125565](https://github.com/edidada/cs162-pintos/actions/runs/43884125565)三个任务completed/success，分支远端HEAD一致。正常源码111项+隔离malloc故障恢复1项全部PASS；grow-rollback实测free=3940/recovered=3940，index-bound精确8MiB与回收通过，注入标记只出现一次且重试完整成功。缓存原始指标仍为cold19/warm0、64KiB设备写128次。

[证据目录](CS162-filesys-indexed-evidence/)和[SHA256/范围清单](CS162-filesys-indexed-results.json)归档；harness-diagnostic目录保留上一个辅助诊断FAIL/exit(0)及patch，不混入最终PASS统计。首轮正常源码948b0ce/run43883185509也通过111项；最终以上述含隔离恢复验证的提交为准。
