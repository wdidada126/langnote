# CS162 Project 3 文件系统范围审计

2026-11-16读取当前官方[Introduction](https://cs162.org/static/proj/proj-filesys/)及各任务页。官方要求回到Project User Programs起点开发，而不是依赖Project Threads；因此新建独立工作树D:/develops/git/github/c/cs162-proj-filesys，分支edidada/proj-filesys，起点c6e7e8e9af4b4877d32b7a4c028856f7e9ae4335。Project2分支19ffa8ee545c773c2765abd951179d4e9378a83e完整保留。没有执行官网示例里的rm -rf，也没有覆盖已有源码目录。

## 必做范围与验收证据

| 要求 | 应证明的具体行为 | 当前状态 |
| --- | --- | --- |
| [Buffer cache](https://cs162.org/static/proj/proj-filesys/docs/tasks/buffer-cache/) | 总容量最多64 sectors；clock或更好局部性策略；write-back；dirty在evict/关闭落盘；所有文件系统设备数据/元数据访问经过缓存；去掉bounce buffers | 未实现，当前inode直接block_read/write并保留bounce |
| 缓存并发 | 正使用/加载项不可驱逐；同sector不会重复装入两项；未装完不可读；不同sector的磁盘IO可并行 | 未实现，需要入口预约/pin/逐项锁及等待通知 |
| [Extensible files](https://cs162.org/static/proj/proj-filesys/docs/tasks/extensible-files/) | 取消连续extent依赖；索引支持8MiB文件/整个分区扣除元数据；root和普通文件可增长；seek不扩容，EOF外read返回0，跨EOF write补零 | 未实现，当前inode_disk只有start/length，固定连续extent |
| 资源失败 | malloc/空间耗尽保持一致，回滚未提交扩展，不泄漏块/内存 | 当前Project1只验证创建超大尺寸失败，不是Project3增长回滚证明 |
| [Subdirectories](https://cs162.org/static/proj/proj-filesys/docs/tasks/subdirectories/) | 绝对/相对路径、重复斜杠、`.`/`..`、长路径；每进程cwd，exec继承后独立；chdir/mkdir/readdir/isdir/inumber | 未实现；原根目录和14字符组件可保留，整条路径不能限制为14 |
| 目录语义 | open/close目录可用，read/write目录不支持；readdir不返回`.`/`..`；仅移除空非root目录；打开/cwd目录移除策略明确 | 未实现；若允许移除在用目录，必须拒绝其后在已删目录中open/create |
| [Synchronization](https://cs162.org/static/proj/proj-filesys/docs/tasks/synchronization/) | 移除包围整个FS的process_fs_lock；不能持全局cache锁阻塞IO；不同sector、包括同文件不同sector的独立操作可并行；同sector/同文件扩展可串行 | 当前继承Project1全局FS锁，不能作为Project3最终同步方案 |
| [Testing](https://cs162.org/static/proj/proj-filesys/docs/tasks/testing/) | 从官网三类缓存测试中至少实现两类，通过新syscall观察指标，并加入extended raw_tests和各自persistence检查器 | 未写。优先冷/热读取命中率、至少64KiB逐字节写读的合并写计数；整块写免读优化仍应实现，但第三项测试可选 |

异步read-ahead和周期write-behind为官网可选；不能将关闭时flush替代必要write-back，也不能将可选项列成已完成。缓存free-map的特殊常驻副本按官网不计入64-sector限制，其余缓存副本必须纳入设计审查。

## 测试入口与源码入口

src/filesys/Make.vars默认包含userprog、no-vm、filesys/base和filesys/extended。当前extended raw_tests有23个原测试（逐项解析raw_tests确认），并为每个执行后重启、通过tar导出原磁盘，再运行对应-persistence检查器；没有VM测试默认启用。必须保留重启持久化和原检查器，不把只在当前boot能读回当作落盘成功。

inode.c是原始文件系统设备直接IO及bounce主要入口；directory.c和free-map.c通过inode/file间接访问设备。fsutil.c中还有针对scratch设备的block_read/write，不能不区分设备就将其当作绕过文件系统缓存的证据或错误套用fs_device缓存。

下一步先实现可用于元数据/数据的64项write-back cache，审查加载预约、驱逐和锁释放后的IO窗口，再接入索引inode/增长回滚及目录/cwd系统调用，去除全局FS锁后执行完整原始和新增缓存/持久化测试。该顺序是实施分解，不缩小最终范围；当前没有Project3编译/运行或通过结论。

本地仅范围/源码静态审计及Git工作树操作，继续遵守不本地编译运行、不新增Python源文件、Ruby/Java项目跳过。后续构建与运行全部在GitHub Actions执行。
