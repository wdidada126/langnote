# CS110 Lab4 并行 quicksort 与信号讨论

最终提交 `2352839cef4b4282ddd25f01201e299c37fc324e`，分支 `edidada/cs110-labs`，[Actions 47357409387](https://github.com/edidada/cs110-legacy-starters/actions/runs/47357409387) completed/success。完成Problem2两种线程递归排序；[Problem1讨论题](CS110-lab4-discussion.md)另行回答双向管道、格式化输入、worker发布竞争、SIGCHLD屏蔽与sigsuspend、pause丢失唤醒和tracee地址空间。

材料为[历史社区starter镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，不是当期官方发行或Stanford私有评分。Lab4 PDF SHA256 `5032da156c00e321ef1bf3edd5276e9409f38ac100b277cacd3799f36d4cf0f2`。修改lab4/quicksort.cc并新增独立workflow，保留原partition、随机输入器、128元素及每模式1000轮CLI。

aggressive每次非平凡分区创建两个独立线程分别递归左右段，均join后返回；conservative仅为左段创建线程，右段在调用者中递归，再join左段。没有改为线程池、设置阈值或静默顺序回退，因此保留题目要求的无限制线程实验。两个线程只访问不重叠的vector元素，vector存储不扩容；partition在分支线程启动前完成。空vector的上界先转换为有符号值再减1。

线程体捕获exception_ptr，经join后传播。第二个线程创建失败也join第一个，调用者递归失败也join已启动的左分支，最终main对system_error输出错误并返回失败。不同分支的exception_ptr独立，由各自join建立同步；并不宣称排序在失败时完成或保留原顺序。

| 最终远程验证 | 证据 |
| --- | --- |
| 原CLI | sequential/aggressive/conservative各1000轮128元素，全部SUCCEEDED且无FAILED；非法flag和多余参数失败。 |
| 独立精确排序 | 1548次排序与std::sort逐元素一致：长度0–5全部三值向量、升/降序、全相等、INT_MIN/MAX、0–128边界及100组固定seed随机输入，三种模式都检查，不只检查is_sorted。 |
| 实际线程结构 | 三元素输入[2,1,3]的pthread_create成功次数依次为[0,2,1]，即顺序/aggressive/conservative。harness动态截获实际pthread_create并调用真实库函数，没有替换课程std::thread实现。 |
| 线程回收 | 每次调用返回时所有子线程回调已退出；/proc/self/task经有界轮询后恢复主线程1个。观察到回调最大活跃数127，即时/proc快照最高2，22次需要等待内核条目消失。不是性能加速比或所有调度证明。 |
| 创建失败 | 在实际pthread_create入口对两模式分别于0/1/3次后注入EAGAIN，共6组；system_error传播，所有成功启动的线程回收，进程仍只有主线程。 |
| Valgrind | 较小独立集合246次排序，仍含三模式、边界、随机及6次失败注入；退出0字节0块、全部堆释放、0 errors。不是1548次完整集全套Memcheck。 |

### 真实线程资源限制实验

在子进程设置RLIMIT_NPROC=128，对1024元素降序数据运行两模式，故意触发系统线程创建失败。检查system_error被接收、退出码77且最后只剩主线程：

| 模式 | 累计创建成功 | 子线程回调活跃峰值 | 创建尝试 | 最终任务数 |
| --- | ---: | ---: | ---: | ---: |
| aggressive | 157 | 79 | 159 | 1 |
| conservative | 157 | 79 | 158 | 1 |

128是实验主动设置的每UID资源限制，不是普遍系统最大线程数；累计创建数可以高于同时存活数，RLIMIT_NPROC还包括同UID其他任务，所以不把该峰值宣称为机器精确上限。降序第一元素为最大值，使大分支在新线程递归、祖先持续等待；升序对conservative会让新线程只处理空左段、很快退出，不能用于保证饱和的限制实验。/proc回收检查的轮询上限为1000次、每次请求休眠100微秒，实际墙钟时长会受调度影响，不承诺严格100ms截止时间。

### 失败记录与边界

run47350562351：原三模式1000轮均通过，独立harness对join后立即/proc/task==1的断言失败；随后把回调退出断言与内核可见条目分开，并加100次普通线程join对照和有界轮询。run47351219530：1548次独立排序及Memcheck成功，真实限制实验的conservative升序输入未触发耗尽（累计1023线程、活跃峰值3），整个run为failure。最终改用降序输入，两次失败原工件保留。

这里没有对不加资源限制的宿主线程容量进行破坏性探测；实验只在Actions子进程受限运行。CLI及完整独立测试使用正常线程创建；测试的注入/统计状态仅存在远程生成harness。未证明任意大输入不会耗尽线程或栈；题目本就要求观察该无限制递归策略的资源代价。未进行排序算法Helgrind/TSan验收，不复用Lab5检测结论。

所有编译/课程程序/Valgrind/资源实验均在GitHub Actions，本地仅源码、PDF、JSON和哈希审计。原Makefile保留AFS随机库路径，workflow直接链接仓库extra随机源码；随机数生成只在主线程完成。[原工件与SHA256](CS110-lab4-evidence/final-47357409387/audit.json)，run.json另取GitHub状态，其余下载字节保持。其余lab及总目标继续。
