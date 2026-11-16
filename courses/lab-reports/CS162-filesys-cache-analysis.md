# CS162 Project 3：回写缓存阶段

## 本阶段与剩余范围

源码edidada/cs162-pintos的独立edidada/proj-filesys，从已验证Project1的c6e7e8e9af4b4877d32b7a4c028856f7e9ae4335继续，遵循[官方起点](https://cs162.org/static/proj/proj-filesys/)。本阶段实现[buffer cache](https://cs162.org/static/proj/proj-filesys/docs/tasks/buffer-cache/)的64扇区clock/write-back、加载驱逐预约和关闭flush，并接入现有extent inode。

索引inode/增长回滚、目录/cwd及新目录接口、移除全局FS锁与独立sector并发IO仍未实现，不能称完整Project3或最终缓存并发验收。原filesys_create目录插入失败时的extent回收等资源路径也须在索引inode阶段一并审查；原回归通过不等于空间失败无泄漏证明。当前不包含可选异步read-ahead/周期write-behind。

## 数据结构与算法

cache.c固定数组64项，每项唯一512字节data、独立data_lock、sector/pending两个身份、users引用数及valid/busy/accessed/dirty。除允许的free-map位图外，没有额外完整sector副本；原inode_disk内嵌副本改为start/length两个标量，创建inode时直接在缓存数据中填字段。

directory_lock只保护身份查找、clock状态、预约和pins，不跨block_read/write。命中时先在锁下增加users，再释放全局锁、获取该项data_lock。users包括正在等data_lock的调用者，因而不会在等待期间被驱逐。put先在data_lock内标脏并释放，再减少users，减少之前驱逐仍不可选择该项。

未命中时clock跳过busy/pinned项；accessed项清位给第二次机会。全部pinned/busy时在条件变量上阻塞，不反复yield。选中项被标busy且users=1，在全局锁外完成旧dirty写回及新数据读取。busy期间同时保留旧sector和pending新sector，两个身份的请求都必须等待，防止旧数据写回未完成时被重新加载、或新sector重复装入两项。装载完成后发布新身份并广播，使用者仍须获取该项锁。

整块覆盖和zero无需先读设备；部分读/写直接在缓存扇区内偏移memcpy，删除原bounce分配和复制。inode_create初始化数据块也通过cache_zero；free-map和directory的文件IO经inode访问缓存。fsutil的scratch设备传输仍是独立设备IO，不错误套用fs_device缓存。静态核对现有src/filesys中直接block_read/write(fs_device,...)仅在cache.c。

## 维护、落盘与统计

filesys_init取得fs_device后先cache_init，再初始化inode/free-map；filesys_done先free_map_close，再cache_flush。维护路径设置maintenance闸门，阻止新get并等待所有既有users/busy清零，释放全局锁后写回dirty。reset也先flush，再invalidate，最后重置测量基线；不会通过直接丢弃dirty模拟冷缓存。维护是显式全缓存操作，会暂时阻塞普通get，普通命中/未命中IO不持全局锁。

新增cache_reset/cache_flush/cache_stats三个用户系统调用，stats输出经过用户缓冲可写校验。hits/misses来自缓存查找；reads/writes最终使用fs_device自身read_cnt/write_cnt扣除reset时基线，避免只统计缓存声称发出的IO。block_get_stats在关中断区读取64位计数，block_read/write的计数增加也在短关中断区，磁盘IO本身在其外。这适用于此单处理器32位x86，未声称SMP原子性。

空间固定64*512字节数据加每项同步状态；查找与clock扫描O(64)，copy每次至多512字节，flush/reset遍历64项。关闭flush保证本实现的正常关闭落盘路径被执行，但尚无本阶段的重启归档证据，不能将其推论为已通过持久化验收。

## 两项新增用户测试

测试在filesys/extended/Make.tests的raw_tests注册，各有原始.output/.result检查器及检查完整数据模式的-persistence.ck。当前目录系统调用尚未实现，原extended执行规则的tar重启导出依赖这些接口，因此本阶段CI直接启动这两个用户程序并调用检查器，**未执行重启/tar/persistence检查器**。后续必须切回正常extended规则并通过这部分，不能用本阶段替代。

- cache-warm：创建并填入8KiB模式数据，reset并顺序读/校验，记录cold；关闭后重新打开、再顺序读/校验并记录warm。断言cold未命中正数、warm新增未命中0且有新增命中。所有工作集含元数据在64项内。真实首轮输出cold=19、warm=0，最终计数以结果清单为准。
- cache-merge：创建64KiB固定大小文件，reset排除创建/初始化的IO；逐字节写模式，flush后从原始设备计数取得写增量，要求128至140次，再逐字节读回全部64KiB校验。真实首轮写次数128。固定大小预分配是为隔离缓存指标，不是文件增长测试。

这两项没有修改原始测试和原检查器；新增检查器执行common_checks、检查数值、PASS标记及正常exit(0)。潜在错误：write-through会接近65536次写而非128；reset丢弃dirty或部分扇区覆盖破坏邻接字节会在数据模式校验失败；cold/warm仍直接读盘则warm未命中不会为0。没有执行这些故障变体，不冒称负对照。

同一提交另运行Project1原95项make check和ro-target/fork-keep两个报告测试，共97回归；加入两缓存用户测试合计99项。原filesys/extended的23项和25项重启持久化（含两新增）仍待后续功能完成，不计入本阶段PASS。

本地仅编辑/格式化/dry-run、静态源码与Git，没有编译或运行实验，没有新增Python源文件。最终提交`044642865ae3ff1d6c5b325ef4d863ff49d321c2`，远端[43881527625](https://github.com/edidada/cs162-pintos/actions/runs/43881527625)两个任务completed/success，远端HEAD一致。2缓存+95原+2报告合计99个result全部PASS，原设备计数下cold=19、warm新增=0、64KiB逐字节写=128。首轮afe9ba2的运行43881141846也成功，但最终证据以原设备计数修正后的提交为准。[原始证据](CS162-filesys-cache-evidence/)和[计数/SHA256清单](CS162-filesys-cache-results.json)归档。
