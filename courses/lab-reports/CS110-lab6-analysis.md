# CS110 Lab6 多线程Python脚本服务器

最终提交 `959d27edb8c585c251769744eeba2900e53bd239`，分支 `edidada/cs110-labs`，[Actions 47361734921](https://github.com/edidada/cs110-legacy-starters/actions/runs/47361734921) completed/success。[Problem1–4讨论](CS110-lab6-discussion.md)覆盖线程池唤醒、积压、网络模型、hello-server和脚本进程设计。

历史社区镜像 xuzheng465/Stanford_CS110 的 `cfb8b5e6de0c64023e00e4599382c11c0339779f`，非当期官方发行/私有评分。Lab6原来仅含PDF，本次新增lab6/script-server.cc及独立workflow，复用已实现的assign6线程池，不另写线程池替代品。讲义PDF SHA256 `1802faaa32967698dd5a66ed2d503f73f7e2152703b8f6d2fd7d91e579d45f48`。

默认监听80，16 worker加1 dispatcher，主线程accept。逐字节读取首行而不预读头/body；脚本名取URL的path，原URL保留查询参数交给脚本。拒绝非.py、缺失脚本和含..路径。fork前构造参数，子进程dup2客户socket到stdin/stdout，Linux close_range关闭其余fd，execvp python3；父worker waitpid重试EINTR并最终关闭client。不用system或信号handler。

| 最终远程验证 | 证据 |
| --- | --- |
| 62次实际请求 | GET、POST、深层路径、查询字符串、分片首行，method/完整URL/protocol与脚本实际argv一致。 |
| 二进制请求体 | 256 KiB全字节模式，脚本收到的头和body逐字节精确比对；不是只检查长度。 |
| 拒绝路径 | missing.py、非.py及两种含..路径连接关闭且无响应。 |
| 32并发慢请求 | 实际脚本子进程峰值16；服务器任务数18，即main+dispatcher+16worker。 |
| fd隔离 | 被检查的脚本中3–255无打开fd，完整并发批次每个脚本均检查；未宣称此采样范围单独证明任意fd不存在，源码另用close_range清理。 |
| 回收 | 结束前fd恢复基线4、所有worker的children文件为空；第62次请求触发可选有界服务模式，pool.wait排空、进程退出0且已记录脚本PID均不存在。 |

CI用可选端口0自动分配非特权端口，默认80由源码提供但未在本次运行单独绑定测试。可选请求数仅用于正常排空验收；默认无限接收。脚本测试夹具在Actions中生成，没有在课程仓库新增本地Python文件。测试源码、服务器ELF、build.log与checks.json均归档。

本实现面向讲义Linux环境，依赖accept4、SOCK_CLOEXEC及close_range；没有跨平台声明。没有Memcheck/Helgrind、故障注入、慢客户超时、HTTP保活、资源配额或生产部署验收。脚本目录受信任，字符串路径检查不是对不可信脚本/符号链接的安全沙箱。脚本成功的假设遵循题目，服务器不解读脚本退出码；异常/资源耗尽不声称得到成功HTTP响应。

Problem1–3是讨论题，未伪称复现myth上的hello-server输出或1000秒排队实验。全部编译和服务器/脚本运行均在Actions，本地仅文本、JSON及哈希审计。[原工件与SHA256](CS110-lab6-evidence/final-47361734921/audit.json)，run.json另取GitHub元数据。Lab7和其他课程仍继续。
