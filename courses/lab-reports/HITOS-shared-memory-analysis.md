# HITOS Linux 0.11 地址映射与共享内存

历史实验五已通过公开自学验收。源码提交 `371d44bd8de41805cc052aec00047c5738a45457` 的最终运行完成 Ubuntu、Linux 0.11、两次地址翻译及原实验回归。[最终 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49219422560)

历史实验五包含两次段页地址翻译、Ubuntu 共享内存工作负载，以及 Linux 0.11 的 `shmget`、`shmat` 与移植。分支 `edidada/hitos-shared-memory` 继承前一项信号量实现。所有编译与运行在 GitHub Actions 执行。[历史指导书](https://deathking.github.io/hit-oslab/chap3_sec5.html) · [实验源码](https://github.com/edidada/hit-oslab-starter/tree/edidada/hitos-shared-memory)

两个独立启动的程序按同一个 key 连接。生产者在初始化缓冲区后发出就绪信号，消费者用另一份进程地址空间打开相同的共享页。缓冲区直接位于共享页中，容量为十个整数。双方用空位、占用和互斥信号量协调，消费者检查并输出 0 到 500，最后通知生产者缓冲区可清理。Ubuntu 使用 SysV 共享内存，结束后删除段并关闭命名信号量。Linux 0.11 使用新增加的 78 和 79 号调用。

内核保留 32 个具名页面，每个 key 对应一个 4 KiB 零初始化页。表项持有一个引用，进程复制或退出时沿用页表的引用计数。内核在每个进程的数据段内从 48 MiB 起保留 32 个映射槽，并在这一边界限制堆增长。页表软件位标识可写共享页，fork 复制映射时保留写权限，普通页沿用原写时复制规则。重复 attach 返回同一个已映射地址。按指导书的子集忽略地址提示与 flags，内核登记的页面以重启为回收边界。

地址跟踪程序先输出变量 `i` 的逻辑地址，随后通过 Bochs 调试断点停在用户态。验收从调试器读取段寄存器、CR3、GDT/LDT 描述符和实际页目录、页表内容。逐级计算得到物理地址后读取 `0x12345678`，使用物理写命令置零再继续，客体必须自行退出。连续运行两次都要保留实际调试记录和结果。

首轮 `79a66c8` 已通过 Ubuntu SysV 独立程序与完整内核编译。Bochs 已从软盘引导，但 90 秒内没有到达地址探针断点，客体验收失败。工件 `16684067100` 的整包 SHA256 与 API 一致，所有 ZIP 条目 CRC 通过。后续修正页分配器内联汇编的寄存器声明，并在调试异常时保留客体截图。[首轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49132390638) · [工件核验](HITOS-shared-memory-evidence/49132390638/download-verification.json) · [job 日志尾部](HITOS-shared-memory-evidence/49132390638/job-log-tail.txt)

第二轮 `71f3ab0` 的串口确认操作系统和原共享前置实验正常运行。客体编译 `producer.c` 时，由于旧头文件已经包含 `unistd.h`，后来定义的 `__LIBRARY__` 无法启用系统调用宏，旧 GCC 也拒绝新版内联汇编的 `memory` 约束。后续把兼容头文件放在最前，并使用 `volatile` 访问共享缓冲区。[第二轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49132924672) · [原始串口](HITOS-shared-memory-evidence/49132924672/serial.log)

第三轮 `f77ef28` 到达第一个真实用户态断点，读得 DS 选择子 `0x0017`、段基址 `0x14000000`、CR3 为零、变量逻辑地址 `0x00004004`。Bochs 2.7 的选择子按 `ds:0x0017` 输出，解析器原来只接受指导书示例的 `ds:s=0x0017`，因此该轮未完成物理页表读写。第四轮只扩大调试器文本解析格式。[第三轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49133550580) · [调试器输出](HITOS-shared-memory-evidence/49133550580/bochs-console.log) · [第四轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49133713571)

第四轮两次断点均完成物理置零，独立程序也在 Bochs 中处理了全部 501 项，随后卡在旧客体 shell 的 `wait`。最后一轮用现有的 `DONE` 握手衔接后续检查。生产者只有在消费者读完并刷新输出后才结束，验收仍检查双方结束标记、整个序列和空缓冲区。[第四轮串口](HITOS-shared-memory-evidence/49133713571/serial.log)

## 最终地址翻译

1. 在用户态读取 DS=`0x0017` 和 LDTR=`0x0078`。GDT 基址 `0x5cb8`，对应 LDT 描述符位于 `0x5d30`，解码出的 LDT 基址为 `0xfc02d0`。
2. DS 选择 LDT 第 2 个描述符，基址为 `0x14000000`。两次变量偏移都是 `0x00004004`，因此线性地址均为 `0x14004004`。
3. CR3 为零，目录项地址均为 `0x140`。两次页目录项分别为 `0x00fbb027`、`0x00fa0027`，页表项分别为 `0x00fad067`、`0x00f9f067`。
4. 两次对应物理地址分别为 `0x00fad004`、`0x00f9f004`。Bochs 都读到 `0x12345678`，`setpmem` 写零并读回后，两次运行均打印 `MAP_EXIT value=0`。[段描述符和页表记录](HITOS-shared-memory-evidence/49219422560/address-probes.json) · [Bochs 命令与输出](HITOS-shared-memory-evidence/49219422560/bochs-console.log)

同一份程序的变量偏移固定。这两次运行复用了相同任务槽，因此段基址和线性地址也相同。进程重新执行时，页表及数据页按实际内存分配重建，两个物理页框不同。PID 从 105 变为 106，第二次依然从初始值运行。

## 最终工作负载与回归

Ubuntu SysV 和 Bochs Linux 0.11 都由独立进程连接同一 key 和段 ID，两侧各按序消费 501 项，队列峰值 10，结束时剩余 0。客体还通过申请上限、无效 ID、不同 key 隔离、重复 attach、跨 `fork` 共享写入和段表容量测试。原系统调用、15 tick 进程轨迹和信号量回归均通过。[机器验收摘要](HITOS-shared-memory-evidence/49219422560/shared-memory-result.json) · [完整串口](HITOS-shared-memory-evidence/49219422560/serial.log)

最终工件 `16720013971` 共 83138 字节，整包 SHA256 为 `e1a1ff35beb02e8ae1a62df105751d0410e7b9d53b0be8b57f57358135270099`，与 GitHub API 一致，所有 ZIP 条目 CRC 通过。五轮工件均已按各自运行编号归档。当前 MOOC 验收和课程提交仍待完成。[工件核验](HITOS-shared-memory-evidence/49219422560/download-verification.json)
