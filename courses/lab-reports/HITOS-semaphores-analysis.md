# HITOS Linux 0.11 信号量与生产者／消费者

历史实验四已在 Ubuntu 与 Linux 0.11 Bochs 客体通过公开自学验收。远端分支 `edidada/hitos-semaphores` 的 `e2a0774bfdd12e065153012c799d26bccdc79194` 与终态成功运行的 `head_sha` 一致。人工报告评分和课程提交仍待完成。[历史指导书](https://deathking.github.io/hit-oslab/chap3_sec4.html) · [实验代码](https://github.com/edidada/hit-oslab-starter/tree/edidada/hitos-semaphores) · [最终 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49131517726)

`pc.c` 使用同一个十项环形缓冲区布局。Ubuntu 使用 POSIX 命名信号量，客体使用 74–77 号 `sem_open`、`sem_wait`、`sem_post`、`sem_unlink`。一个生产者依次写入 0–500，四个消费者在持有互斥信号量时取数、更新队列并立即输出，保证输出与取数顺序一致。生产者最后放入四个结束标记，父进程回收五个子进程。缓冲区文件在 `fork` 前创建并取消目录链接，所有子进程通过继承的打开文件访问同一份数据，最后一个描述符关闭后由文件系统回收。

0.11 通过不复用的非零编号标识信号量，表中同时最多 32 个名称，每个名称最多 31 字节。重复打开同名信号量返回同一编号，沿用已有计数。`sem_wait` 扣减计数或把调用者放入 FIFO 并阻塞。`sem_post` 优先把一个许可直接交给队首等待者，没有等待者就增加计数。`sem_unlink` 删除名称，并让仍在队列中的调用者以 `ENOENT` 返回。按历史题目实现这四个接口，删除语义和容量均由本实验约定。

## 报告问题

移除信号量后，消费者可能在生产者写入前读取空缓冲区，生产者也可能覆盖尚未消费的元素。共享打开文件的偏移，以及队列头、尾、元素数的读改写，都可能在进程切换后被其他进程改变。验收单独编译同一份 `pc.c` 的 `PC_UNSYNC` 版本，保留容量检查，观察实际出现的缓冲区错误。

先取互斥锁，再等待空位或产品会形成死锁。例如消费者拿到互斥锁后在空缓冲区等待 `full`，生产者需要同一把锁才能放入产品。满缓冲区时角色互换，同样会卡住。实现先等待 `empty` 或 `full`，获得资源后才进入互斥区。

## GitHub Actions 记录

`644eaf3` 的首轮及 `6d41a2f` 的第二轮均已终态失败。两轮的原 Ubuntu、Bochs 日志都记录了完整的 0–500 序列，客体容量峰值 10、结束时剩余 0。客体也输出了 `SEM_FIFO_AND_UNLINK_PASS` 和 `SEM_API_PASS`。无同步对照实际出现溢出和下溢，旧客体 shell 的 `if` 却走了成功分支。首轮等到 300 秒才退出，第二轮记录了 `PC_UNSYNC_UNEXPECTED_SUCCESS` 并及时退出。[首轮工件](HITOS-semaphores-evidence/49130656532/download-verification.json) · [第二轮串口](HITOS-semaphores-evidence/49130950580/serial.log)

`e2a0774` 给 C 样本增加 `PC_STATUS`，报告父进程检查子进程之后的结果。远程检查要求正常样本显式报告 0、输出所有 501 项并清空缓冲区。无同步样本必须报告 1，且出现实际容量错误。两轮历史工件的整包 SHA256 与 API 一致，所有 ZIP 条目的 CRC 已核验。[修正后运行](https://github.com/edidada/hit-oslab-starter/actions/runs/49131517726)

| 最终运行 | 顺序消费 | 四个消费者各自消费数 | 峰值 / 剩余 | 无同步对照 |
| --- | ---: | --- | --- | --- |
| Ubuntu POSIX | 501 | 133 / 125 / 122 / 121 | 5 / 0 | 下溢，`PC_STATUS 1` |
| Bochs Linux 0.11 | 501 | 126 / 126 / 138 / 111 | 10 / 0 | 溢出和下溢，`PC_STATUS 1` |

客体测试验证同名打开忽略新初值、等待计数递减、FIFO 顺序、单次 `post` 只唤醒一个进程、删除时唤醒剩余等待者、容量上限及旧编号失效。原系统调用 C 八用例 50%、shell 三用例 30%、边界检查和 15 tick 进程轨迹验收均通过。最终同一份 `pc.c` 的 SHA256 为 `8f1dac1dc5e4e8fdbdab38daf58d952bd786b7fb82b3c830f2223d159e9c0e5b`。[信号量结果](HITOS-semaphores-evidence/49131517726/semaphore-result.json) · [原串口记录](HITOS-semaphores-evidence/49131517726/serial.log)

最终工件 `16683452136` 共 76473 字节，整包 SHA256 `add4067f582d2021245b95755ccb877fa96147021c2da670f382bb712ce0c1d2` 与 GitHub API 一致。所有 ZIP 条目 CRC 通过，内核镜像字节哈希与远程验收摘要一致。所有编译和运行均在 GitHub Actions 完成。[完整工件核验](HITOS-semaphores-evidence/49131517726/download-verification.json)
