# HITOS 历史 Linux 0.11 系统调用实验

更新：2026-12-13。源码仓库为 [edidada/hit-oslab-starter](https://github.com/edidada/hit-oslab-starter/tree/edidada/hitos-labs)。`202f5b1` 的 `iam/whoami` 已通过完整 Linux 0.11 编译、Bochs 客体原 C 八用例 50%、原 shell 三用例 30% 及补充边界检查；人工报告分数与正式提交未评，不计该课程或整套实验完成。

## 来源与版本

起点 `f604b8ee5fe416b180d37185c13498343465d55a` 是 DeathKing/hit-oslab 的 2014 环境脚本、2018 归档版。采用该环境作者发布的[系统调用实验指导](https://deathking.github.io/hit-oslab/chap3_sec2.html)，不是 2026 当期官方发行。[MOOC](https://www.icourse163.org/course/HIT-1002531008) 概述说有 12 项实验；历史指导概述为 8 项，而[蓝桥课程](https://www.lanqiao.cn/courses/115) 公开目录为 9 个经典实验加一篇说明，三者不合并编号。

历史指导的实验二是系统调用；蓝桥依次为熟悉环境、引导、系统调用、进程跟踪、基于内核栈的切换、信号量、地址映射与共享、终端控制、proc。蓝桥正文接口未登录返回 401；未尝试登录或绕过。作者历史引导页只有标题，因此引导实验的完整原要求仍待核实。目录快照与来源核对见 [source-audit](HITOS-syscalls-evidence/source-audit/source-audit.json)。

## 实现与原测试

从原 `common/linux-0.11.tar.gz` 展开 103 个文件，Git 将 CRLF 规范化为 LF；排除行尾后，98 个原文件保持，修改 5 个：顶层 Makefile 明确 `as --32`，内核 Makefile 链接 `who.o`，其余为注册 72/73 号系统调用及把调用数量改为 74。新增 `kernel/who.c`。保留原压缩包与磁盘；差异核对见 [source-preservation](HITOS-syscalls-evidence/source-audit/source-preservation.json)。

`iam` 从用户 FS 段读取至多 23 字节，验证全部长度后才提交共享名字，过长返回 `-EINVAL` 并保留旧值。`whoami` 验证容量包含结尾零字节，再通过 `verify_area/put_fs_byte` 写回。原 `_syscallN` 包装器负责转换负返回值与 `errno`。两个应用分别启动，符合跨进程保存名字的要求；源码仓库内 REPORT 回答原两项报告问题。

验收将未改动的 `testlab2.c/testlab2.sh` 注入原磁盘的一次性副本，客体内使用原 GCC 编译原 C 评分程序和两个应用。要求八个 C 用例通过、原 C 分值 50%、原 shell 分值 30%，另检查空串、23/24 字节边界、容量是否包含零字节、目标缓冲哨兵和错误保留旧值。原脚本得分与课程人工评分分开记录；报告的 20% 不冒称取得分数。

## 远程运行

全部编译和客体执行在 GitHub Actions；本机只进行源码差异、AST、JSON、原磁盘字节读取、工件哈希和实际截图的格式转换。

| 源码 / Actions | 已确认结果 | 证据 |
| --- | --- | --- |
| `0b2f85f4a7103c7c8a4618455e5b9adbd9d19a2b` / [49090788840](https://github.com/edidada/hit-oslab-starter/actions/runs/49090788840) | completed-failure；完整内核编译成功，QEMU PC/486/16 MiB 在硬盘控制器初始化停机，未到评分；串口为空、5 个验收条件均未通过 | [result](HITOS-syscalls-evidence/49090788840/result.json)、[实际 VGA 截图](HITOS-syscalls-evidence/49090788840/screen.png)、[完整 job 日志](HITOS-syscalls-evidence/49090788840/job-151006584192.log) |
| `93f8782e6532aa9b294f6557c0fe2de77ed17735` / [49091471494](https://github.com/edidada/hit-oslab-starter/actions/runs/49091471494) | completed-failure；Bochs、原 BIOS 与 204×16×38 几何已启动 Linux 并挂载根文件系统；验收误用了现代 4:64 串口节点，未取得输出，300 秒后五条件均失败 | [result](HITOS-syscalls-evidence/49091471494/result.json)、[实际截图](HITOS-syscalls-evidence/49091471494/bochs-screen.png) |
| `202f5b13a30e0f16f0508df3e71de0d09d89d4c8` / [49092182930](https://github.com/edidada/hit-oslab-starter/actions/runs/49092182930) | completed-success；修正为原 `/dev/tty1`（4:1/COM1），原 C 八用例 50%、shell 三用例 30%、边界检查全部通过，五验收条件均真 | [result](HITOS-syscalls-evidence/49092182930/result.json)、[原始串口输出](HITOS-syscalls-evidence/49092182930/serial.log)、[完整 job 日志](HITOS-syscalls-evidence/49092182930/job-151010975728.log) |

首轮完整工件 `16667030184`，44080 字节，整包 SHA256 `53a48d9af0f29b3b243677b7d05b393c80b4f287051bd95253ccbc0e49f5ee75` 与 GitHub API 一致，所有 ZIP 条目 CRC 通过；原始日志与 JSON 已归档。内核 Image SHA256 为 `ce10cffe7db6029d6e3fbf38d2e40b4313d9b9315c91cd9b4beddf7fc53f34c5`。这里保留失败，不将编译成功写成原 grader 已通过。

第二轮工件 `16666637481`，72223 字节，SHA256 `a7af1dc61369796a22c1e1bef504fcd8753c5cd871337a2027d06cff967191af`；最终工件 `16667201744`，72828 字节，SHA256 `c9af8b304a26b88cc52961bdee33fe2b09987fc7b5955c493361d49bf370eb5c`。二者均整包/API/全部条目 CRC 通过。三轮内核 Image 哈希完全一致，证明两次验收环境修正未改动内核；最终分支远端 SHA 与成功 run 的 `head_sha` 一致。原评分文件注入后逐字节读回校验，未降低分值、替换用例或执行主机系统调用冒充客体。

## 尚未完成

本项实现、报告问题答案与公开原评分已有证据，人工报告的 20% 不冒称取得分数。引导完整原要求、后续进程/信号量/内存/设备/文件系统实验仍未实现或验收；当期 MOOC 与正式提交未做。继续跳过安全及 TS/JS 主实现 Lab，HITOS 本项是 C，不属于跳过项。
