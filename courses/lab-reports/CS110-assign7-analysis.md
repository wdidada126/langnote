# CS110 Assignment 7 HTTP 代理、缓存和代理链

最终提交 `5c292dd587042bf160eae67a2cb54a80ae55a677`，分支 `edidada/cs110-labs`，[Actions 47345029130](https://github.com/edidada/cs110-legacy-starters/actions/runs/47345029130) completed/success。首轮 73d1751/run47344649401 也成功；最终轮补充 chunked trailer 保留、不缓存请求串行化与 FD 回收验证。

材料为[历史社区 starter 镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，题目截止日期历史11月29日。PDF SHA256 `d6daf211c9e8f0780ab735edd5da048a4fc5e029af4654f3201b996fa5abe325`。实现目录 assign7；相似的 assign7-1 未修改。不是当期官方发布或 Stanford 私有评分。

一个 scheduler/handler/blacklist/cache，复用已验证的 Assignment6 ThreadPool，固定64 worker加1 dispatcher，主线程负责 accept。缓存内部997个 mutex，按完整序列化请求哈希取模，从缓存查询到源站获取再到写缓存始终持同一分片锁；不同分片并发。shared_timed_mutex 允许所有正常事务共享访问配置，clear/max-age/proxy配置改变独占等待活动事务，不将整个网络请求变成全局串行。

直连使用路径形式请求行，代理链保留完整绝对 URL；追加 x-forwarded-proto 和 x-forwarded-for。拆分转发链、去空白并检查重复 IP，循环返回 HTTP/1.0 504，端口变化不能绕过重复IP检测。黑名单返回403/Forbidden Content；连接失败502，坏请求400。缓存策略沿用题目提供的 GET/200/Cache-Control/max-age 判断及磁盘格式。HEAD跳过响应正文读取；204/304也跳过。chunked转发保留二进制、扩展和trailer。

| 最终远程检查 | 证据 |
| --- | --- |
| 二进制与POST | 256KiB 全字节范围响应逐字节一致，二次GET仅访问源站一次；带NUL/0xff的POST往返一致。 |
| chunked | 两个chunk含NUL、chunk extension及trailer；客户端解码正文一致，二次GET命中缓存。 |
| HEAD与阻断 | HTTP/1.1源站保持连接且HEAD带非零Content-Length，代理立即返回空正文；berkeley.edu返回403且未访问源站。 |
| 相同请求 | 80并发GET源站仅1次；8并发private响应全部重新获取但同资源源站并发峰值1。 |
| 不同请求 | 100个不同URL全部成功，源站全局并发峰值63（要求大于1且不超过64）。 |
| 线程/FD | 进程实际66线程=64worker+dispatcher+main；该批100请求前后FD为[4, 4]。只证明此运行区间，不扩大为内存泄漏完整验收。 |
| 缓存策略 | private及404各两次源站访问，默认max-age=1等待2.1秒后重取；命令行max-age=0每次重取，max-age=1截断源站60秒TTL并实际过期。 |
| 代理链 | 两代理实际转发，源站看到路径与两层forwarded字段；双代理循环返回504且源站请求数0；输入重复IP也返回504。 |

全部编译/课程程序/HTTP fixture在GitHub Actions，使用Ubuntu24.04的g++、libsocket++和仓库extra支持源码；旧Makefile的g++-5/AFS专用链接路径未改，workflow直接构建并链接Assignment6实现。本地只检查源码、PDF、JSON和工件哈希。原支持代码的动态异常规格和readdir_r等旧接口警告仍在。

边界：题目假设合法HTTP客户端和源站，本次未实现HTTPS CONNECT、任意恶意报文/资源耗尽防御、现代完整HTTP规范或私有grader。沿用原parser/cache限制，含无Content-Length的关闭定界正文等情况没有覆盖。缓存mutex在单进程内生效；同主机多代理共享旧的home目录磁盘缓存不具备跨进程锁，代理链测试对链路进程关闭缓存并使用独立URL，不能用本结果宣称跨进程缓存安全。按题意IP重复就视作循环，同IP多个合法代理链也会被拒绝。服务仍按题目允许强制结束，没有完整生产级优雅停机验收。

[最终原工件及SHA256](CS110-assign7-evidence/final-47345029130/audit.json)。run.json为另取的GitHub状态，其他下载工件保持字节。Assignment1及课程总目标继续。
