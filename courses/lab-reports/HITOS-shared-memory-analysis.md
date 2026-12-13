# HITOS Linux 0.11 地址映射与共享内存

历史实验五包含两次段页地址翻译、Ubuntu 共享内存工作负载，以及 Linux 0.11 的 `shmget`、`shmat` 与移植。分支 `edidada/hitos-shared-memory` 继承前一项信号量实现。所有编译与运行在 GitHub Actions 执行。[历史指导书](https://deathking.github.io/hit-oslab/chap3_sec5.html) · [实验源码](https://github.com/edidada/hit-oslab-starter/tree/edidada/hitos-shared-memory)

两个独立启动的程序按同一个 key 连接。生产者在初始化缓冲区后发出就绪信号，消费者用另一份进程地址空间打开相同的共享页。缓冲区直接位于共享页中，容量为十个整数。双方用空位、占用和互斥信号量协调，消费者检查并输出 0 到 500，最后通知生产者缓冲区可清理。Ubuntu 使用 SysV 共享内存，结束后删除段并关闭命名信号量。Linux 0.11 使用新增加的 78 和 79 号调用。

内核保留 32 个具名页面，每个 key 对应一个 4 KiB 零初始化页。表项持有一个引用，进程复制或退出时沿用页表的引用计数。内核在每个进程的数据段内从 48 MiB 起保留 32 个映射槽，并在这一边界限制堆增长。页表软件位标识可写共享页，fork 复制映射时保留写权限，普通页沿用原写时复制规则。重复 attach 返回同一个已映射地址。按指导书的子集忽略地址提示与 flags，内核登记的页面以重启为回收边界。

地址跟踪程序先输出变量 `i` 的逻辑地址，随后通过 Bochs 调试断点停在用户态。验收从调试器读取段寄存器、CR3、GDT/LDT 描述符和实际页目录、页表内容。逐级计算得到物理地址后读取 `0x12345678`，使用物理写命令置零再继续，客体必须自行退出。连续运行两次都要保留实际调试记录和结果。

首轮 `79a66c8` 已通过 Ubuntu SysV 独立程序与完整内核编译。Bochs 已从软盘引导，但 90 秒内没有到达地址探针断点，客体验收失败。工件 `16684067100` 的整包 SHA256 与 API 一致，所有 ZIP 条目 CRC 通过。后续修正页分配器内联汇编的寄存器声明，并在调试异常时保留客体截图。[首轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49132390638) · [工件核验](HITOS-shared-memory-evidence/49132390638/download-verification.json) · [job 日志尾部](HITOS-shared-memory-evidence/49132390638/job-log-tail.txt)

第二轮 `71f3ab0` 的串口确认操作系统和原共享前置实验正常运行。客体编译 `producer.c` 时，由于旧头文件已经包含 `unistd.h`，后来定义的 `__LIBRARY__` 无法启用系统调用宏，旧 GCC 也拒绝新版内联汇编的 `memory` 约束。后续把兼容头文件放在最前，并使用 `volatile` 访问共享缓冲区。[第二轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49132924672) · [原始串口](HITOS-shared-memory-evidence/49132924672/serial.log)

第三轮 `f77ef28` 到达第一个真实用户态断点，读得 DS 选择子 `0x0017`、段基址 `0x14000000`、CR3 为零、变量逻辑地址 `0x00004004`。Bochs 2.7 的选择子按 `ds:0x0017` 输出，解析器原来只接受指导书示例的 `ds:s=0x0017`，因此该轮未完成物理页表读写。第四轮只扩大调试器文本解析格式。[第三轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49133550580) · [调试器输出](HITOS-shared-memory-evidence/49133550580/bochs-console.log) · [第四轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49133713571)
