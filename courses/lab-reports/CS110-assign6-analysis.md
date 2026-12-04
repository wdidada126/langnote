# CS110 Assignment 6 dispatcher 线程池与 RSS 聚合

最终提交 `9bbefc0bd1f7c2bcb83b714369fd59d0c29dac47`，分支 `edidada/cs110-labs`，[Actions 47343173370](https://github.com/edidada/cs110-legacy-starters/actions/runs/47343173370) completed/success。实现 ThreadPool 和两个私有池驱动的 NewsAggregator；原 tptest.cc、tpcustomtest.cc、XML/HTML 解析器、RSSIndex、Article 和 Makefile 保持，Assignment 5 实现保持。只修改 thread-pool.h/cc、news-aggregator.h/cc 并新增独立 workflow。

材料来自[历史 starter 社区镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，不是当期官方发行。Assignment 6 PDF SHA256 `36d1dc6f75b3523d2941f5934a5d19fb54f76019518bae14aa69dd8f8a0a0cd2`，题目截止日期为历史 11 月 15 日。本次没有 Stanford 私有评分或参考解答比对，不虚构课程分数。

ThreadPool 按题目结构保留单独 dispatcher 和固定 worker。schedule 在锁内复制到 FIFO 队列后通知即返回；dispatcher 等待任务及空闲 worker，按队列次序分配到专属 slot；worker 在锁外执行、清理 thunk 后回到空闲状态。pending 同时计入排队、已分配及正在执行任务，wait 等待归零；所有阻塞均使用 condition_variable，不忙等。析构先排空任务，再停止 dispatcher/workers 并全部 join。构造中部分线程创建失败也回收已创建线程。

| 远程验证 | 结果 |
| --- | --- |
| 原 tptest | 1000 个 ID 的 started/finished 各恰好一次，原源码未改。 |
| 原 tpcustomtest --all | 四个原测试运行；18 次 test 文本和1次 code 文本匹配，覆盖隐式析构等待、空池双 wait 和再次使用。 |
| FIFO 与 wait | 单 worker 的1000项次序准确；4个 worker 同时阻塞时 schedule 不等待任务结束，外部 wait 保持阻塞，释放后完成。 |
| 并发生产与复用 | 两个生产者提交5000项，每项恰好一次；跨批次实际执行线程 ID 集合始终只有4个，未为每项任务创建新线程。 |
| 嵌套与生命周期 | worker 再调度100项后主线程 wait 等全部完成；异常任务在 wait 排空后传播，池可继续使用；不显式 wait 的析构完成100项，30次空池创建销毁通过。 |
| Valgrind | 同一独立完整测试集在 Valgrind 下再次通过：10741次分配/释放，退出0字节0块，所有堆释放，0 errors。只说明 ThreadPool 测试集，不扩大为 XML 聚合器整体内存验收。 |

聚合器有两个私有 ThreadPool：3个 feed worker、20个 article worker。每个池还有1个 dispatcher，因此进程总量为主线程1＋worker23＋dispatcher2＝26。三轮 HTTP 测试每轮 `/proc/pid/task` 采样峰值和累计不同 TID 均为26，数据处理期间未出现新一批下载线程；源码也只在池构造时创建固定线程。采样不是所有调度交错的形式证明。

每轮固定语料经原 libxml2 从真实 loopback HTTP 获取，134个唯一请求均恰好一次，三轮合计402次；包含重复 feed、跨 feed 重复文章、坏 XML 和重复404文章。两轮平衡负载及一轮单服务器负载都实际达到 feed连接3/article连接20，单服务器峰值20。Assignment 6 明确取消 Assignment 5 的每服务器8限制，所以这里没有残留该限额。

URL 认领与同标题同服务器多重集交集逻辑延续 Assignment 5，锁保护共享状态，下载期间不持状态锁；成功结果取最小 URL，全部 feed 调度完成且全部 article 完成后才单线程写索引。独立验证 a×3/b×1/c×0 交集、另一服务器同标题 a×5 不合并、最小 URL、按词频排序、120篇 common 及前15项准确次数、未命中词和失败恢复。

工作流直接编译原源文件及仓库支持源码，以现代 g++ 替代旧 g++-5/AFS 库路径；原动态异常规格和旧工具库警告仍保留，不称零警告。全部课程构建、测试、Valgrind 和 HTTP 运行在 Actions，本地仅阅读、文档与工件哈希审计。

边界：零 worker 和空函数以 invalid_argument 拒绝；任务异常在 wait 排空后重抛首次异常，析构仍排空并回收资源。没有承诺一个任务能调用同池 wait 等待包含其自身的工作，也不支持对象销毁期间继续被外部线程访问。固定 HTTP 数据不是当前互联网 RSS/HTTPS 可用性证明，未证明任意恶意 XML、资源耗尽或所有隐藏评分用例。其他 CS110 作业和总课程目标继续。

[最终原工件与 SHA256](CS110-assign6-evidence/final-47343173370/audit.json)。run.json 是另行获取的 GitHub 状态，其他下载工件按字节保留。
