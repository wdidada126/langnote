# CS110 Assignment 5 多线程 RSS 聚合与限额验证

最终提交 `475aafaf05407c08a9fe00606828fc2dd1a5e1d3`，分支 `edidada/cs110-labs`，[Actions 47342346940](https://github.com/edidada/cs110-legacy-starters/actions/runs/47342346940) completed/success。只修改 `assign5/news-aggregator.cc` 并新增独立 workflow；原 XML/HTML 解析器、tokenizer、RSSIndex、Article、Makefile 和交互查询保持。所有课程构建和执行在 Actions，本地仅阅读、文档和工件审计。

来源为[历史 starter 社区镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，非当期官方发行。主 handout SHA256 `367a18c1bbcf2f2e1a553b0d80621fed8317141b45e0af6018ea66972ac64dd1`，Helpful Hints SHA256 `b94b6e9db6d0dc6a31ce1cb6ed3785a2c7f906f774d5b2f67063efec117d4f6a`。按历史 11 月 8 日作业要求实现，不运行 Stanford 私有评分或原参考解答，不虚构官方分数。

| 要求 | 实现与证据 |
| --- | --- |
| feed 最多 5 线程 | 独立 feed 子线程逐个创建，调度器达到容量后条件变量等待；完成记录由其他调用线程 join 后才回收名额。实测 feed 连接峰值 5。 |
| article 全局 18、每 server 8 | feed 线程创建独立 article 线程，统一调度器在同一锁内检查全局和原 getURLServer 字符串对应的名额。两轮三服务器平衡负载实际达到全局 18，单服务器负载实际达到 8，均未越界。没有固定 worker 池，每项下载创建新 std::thread。 |
| 精确 URL 一次机会 | 同一状态锁保护 attempted 集合，在调度前先登记；预登记 feed URLs，重复 HTML URL 和失败 URL 都不重试。每轮 134 个唯一 HTTP 请求，每个计数严格为 1；重复 feed、跨 feed 重复文章、重复 404 文章及坏 XML feed 均包含。 |
| 同标题同服务器合并 | 排序 token 向量，用 set_intersection 取多重集交集，保留重复词的最小次数；成功文章中取字典序最小 URL。a/b/c 三变体得到 a×3、b×1、c×0；另一服务器同标题不合并，a×5 排在 a×3 前，URL 和词频精确核对。 |
| 线程安全与生命周期 | URL 认领和合并受 mutex 保护，网络请求期间不持状态锁；调度器使用 condition_variable，不忙等。先等待全部 feed，再等待全部 article，最后单线程写 RSSIndex；RAII 调度器异常展开也 join 已创建的线程。查询开始前索引完整。 |

远程实际使用原 libxml2 解析器从 HTTP 获取内容。固定语料含 8 个正常 feed、1 个坏 feed、120 篇独立文章、4 篇同标题变体和1个失败 URL，通过三个 loopback 地址表示不同 server key。两轮平衡分布、一轮单服务器压力，合计 402 次唯一请求机会。每轮精确检查交集、最小 URL、跨服务器区分、120 篇 common 查询及前 15 项频数、未命中词和失败恢复；同时记录服务器端请求次数、活跃连接和每 2ms 采样的 `/proc/pid/task` 数量。源代码通过 join 后才释放容量保障线程名额，采样本身不是所有调度交错的形式证明。

原 test-union-and-intersection 演示也在远程构建运行并归档输出，不将演示运行单独当成实现验收。直接构建原 aggregate 和解析器源文件，链接仓库已有 ostreamlock 等支持源码，覆盖原 Makefile 的过时 g++-5/AFS 路径；没有替换解析器为测试 mock。构建仍有原动态异常规格与旧工具库警告，不称零警告。

历史失败 `47341430151`：课程 semaphore 的 on_thread_exit 回调释放名额后，旧内核线程可能仍短暂存在；HTTP/索引检查通过，但线程采样发现25。实现改为 join 真正结束的线程后复用容量，`47341837541` 三轮成功，采样最高24；该轮 HTTP backlog 较小，没有充分施压全局18，因此又增强服务器队列及加入单服务器负载。`47342122209` 的单服务器控制文章只有一次请求，测试误要求它也出现并发而失败；修正此预期，严格容量与饱和检查保留，最终结果以本报告 run 为准。

边界：固定 loopback HTTP 数据验证真实下载路径和并发语义，不等于当前互联网 RSS/HTTPS 服务可用性，也没有依赖2017新闻源仍在线。server key 沿用原 getURLServer，不声称处理所有 URL 规范化、重定向目标或同一物理服务器的别名。未改原 tokenizer 的大小写及 UTF8 行为，未证明任意恶意输入、OOM 或系统线程资源耗尽恢复。有限并发测试不冒充私有评分或整个 CS110 完成。

[最终工件与 SHA256](CS110-assign5-evidence/final-47342346940/audit.json)。早期失败、前一轮成功工件和状态同目录保留；failed-step.log 为通过 gh 导出的日志文本，run.json 为另外获取的 GitHub 元数据。其余作业和总课程目标继续。
