# HITOS Linux 0.11 进程运行轨迹与时间片对照

2026-12-13，历史实验三已通过公开自学验收。`edidada/hitos-process-trace` 的远端提交 `51fed0c883fd3387ce7f4cdb9ef520ae7db56162` 与成功运行的 `head_sha` 一致。15 tick 和 5 tick 两组都在 GitHub Actions 编译完整内核，在 Bochs 中运行同一份五子进程样本，并通过原系统调用 C 程序 50%、shell 脚本 30% 和边界回归。[历史指导书](https://deathking.github.io/hit-oslab/chap3_sec3.html) · [最终运行](https://github.com/edidada/hit-oslab-starter/actions/runs/49129957699)

`process.c` 保留原样本模板的 `cpuio_bound`，启动两个纯 CPU、一个纯睡眠和两个混合子进程。父进程打印每个 PID，逐个等待并确认退出状态。客体记录确认五个子进程的创建早于第一个退出，父进程的退出晚于或同 tick 发生于最后一个子进程的退出。每个子进程的周转均低于 30 秒。

内核在创建、调度、阻塞、唤醒及退出处按 `PID<TAB>状态<TAB>tick` 记录 N/J/R/W/E。PID 1 挂载根文件系统后打开 `/var/process.log`，内核保留文件引用。开机早期和中断中的事件先入队，`sync` 在允许睡眠的进程上下文批量写入。队列最多保留 2048 条未写记录，溢出和写入错误通过 `sync` 返回。验收使用同一份源文件 SHA256 `7f390d0cbdb9e9be59345704973eed7eb8ca2bec0d4a0ac5b0df9bbf03ae073c`。串口导出的轨迹逐字节匹配关机前已同步到 Minix 磁盘的内容前缀，允许磁盘包含后来追加的记录。

| 基础时间片 | 轨迹记录 | 平均就绪等待 | 平均周转 | 平均 CPU | 吞吐量 |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 15 tick | 1503，51 个 PID | 671.2 tick | 1286.0 tick | 340.0 tick | 0.2936 子进程/秒 |
| 5 tick | 1963，51 个 PID | 700.6 tick | 1312.0 tick | 340.0 tick | 0.2936 子进程/秒 |

一个 tick 约 10 ms。等待按 J 到下一事件的时长计算，运行和阻塞分别累计 R 和 W，周转按 N 到 E，吞吐量按首个创建至最后退出的总时间。两组五个子进程的完整结果已归档。[15 tick 逐进程数据](HITOS-process-trace-evidence/49129957699/15/trace-statistics.json) · [5 tick 逐进程数据](HITOS-process-trace-evidence/49129957699/5/trace-statistics.json)

原调度算法仍按剩余 `counter` 选进程，并以 `counter / 2 + priority` 补充预算。实验通过 `TRACE_SLICE` 设置初始任务的 `counter` 和 `priority`，fork 保留原优先级继承及计数器初始化逻辑。时间片从 15 缩到 5 tick 后，两个纯 CPU 子进程各自从 41 次调度升至 121 次。纯睡眠子进程的等待由 32 降到 12 tick，两组累计的纯 CPU 时间相同。混合子进程的等待增加，拉高了整体均值。总跨度两组均为 1703 tick，由两个 CPU 样本的最后退出决定，因此吞吐量相同。这些数值来自一次同工作负载对照。

单进程程序可以在同一控制流中依次处理工作，多进程样本需要明确父子职责、回收退出状态并处理失败。父进程的 `wait` 阻塞区间与子进程的运行和退出相互关联，可以直接从轨迹观察。纯睡眠子进程虽然被调度 7 次，运行起止可落在同一 tick，累计显示 0 tick。其他四个子进程的运行计时分别为 600、600、300、200 tick。

三次远程失败均已保留。`49129159133` 把挂载放在 PID 0，Bochs 出现 `task[0] trying to sleep`，后续恢复 PID 1 挂载。`49129413312` 已跑完客体，但旧可变参数格式化输出损坏，后续改用固定字段编码。`49129677583` 的轨迹和磁盘互证通过，但旧验收断言要求纯睡眠进程累计运行至少一 tick，修正按采样分辨率判定，并加验父进程退出顺序。[挂载失败截图](HITOS-process-trace-evidence/49129159133/15/bochs-screen.png) · [格式失败记录](HITOS-process-trace-evidence/49129413312/5/job.log) · [计时断言失败记录](HITOS-process-trace-evidence/49129677583/5/job.log)

最终 15 tick 工件 `16682751570` 共 67928 字节，SHA256 `54694178da5b8e7420fad4da77fbf7e706960f03e9a2bf620d98683a9f3e84b8`。5 tick 工件 `16682851948` 共 71075 字节，SHA256 `82659840e1e9e1fde273384432179f1098cca4812ff6fea11d358437531de16c`。四轮八份工件的整包 SHA256 均匹配 API，所有 ZIP 条目 CRC 通过。正式报告人工评分、当前 MOOC 和 HITOS 其他实验仍待完成。[实验归档](HITOS-process-trace-evidence/)
