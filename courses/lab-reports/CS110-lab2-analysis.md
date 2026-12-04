# CS110 Lab2 exargs与进程调试

最终提交 `ad412e020acb2b0a342e987693d71affd55637d5`，分支 `edidada/cs110-labs`，[Actions 47359552729](https://github.com/edidada/cs110-legacy-starters/actions/runs/47359552729) completed/success。[Problem1–5讨论题](CS110-lab2-discussion.md)覆盖exargs、重定向、写时复制、strace与fork调试。

使用历史社区镜像 xuzheng465/Stanford_CS110 的 `cfb8b5e6de0c64023e00e4599382c11c0339779f`；不是当期官方发行或Stanford私有评分。讲义正常版已有实现，但exec失败时exit(0)，违反返回状态约定。本次改用vector构造NULL结尾argv，exec失败_exit(127)，父进程按WIFEXITED/WEXITSTATUS判定并处理waitpid的EINTR，缺少命令和fork失败返回1。保留讲义token解析及故意错误的buggy-exargs.cc。

| 远程检查 | 结果 |
| --- | --- |
| 13项功能检查 | 6组参数精确JSON比对，6组退出状态检查，以及讲义factor完整输出与独立factor直接调用逐字节一致。 |
| 参数集合 | 未换行末尾token、原命令参数、空输入、多行、连续空格产生空参数、tab留在token内。 |
| 退出状态 | true为0，false/退出37/SIGTERM/不存在命令/无命令均为1。 |
| Memcheck | 正常exargs父进程9次分配/9次释放、78168字节，退出0字节0块，0 errors。fork子进程成功exec前日志只有启动信息；没有开启trace-children，不扩大为factor本身的Memcheck验收。 |
| 故障对照 | 原buggy-exargs在Valgrind下出现Invalid write，父进程返回1；故意错误未修掉。 |
| GDB | follow-fork-mode child，带factor参数，子进程在第48行断下，argc=2、exargsv=NULL。 |
| strace | -f记录真实创建、exec/PATH搜索及等待过程，原日志保存。 |

首轮run47359169567同样success，功能/Valgrind通过，但GDB的run重定向覆盖了原factor参数，日志argc=1。最终修正为run factor < input.txt并断言argc=2及NULL；首轮原工件保留，不把绿色状态代替日志审阅。

未做完整shell/xargs兼容、参数大小分批、fork故障注入；讲义假设的成功系统调用之外仅增加必要错误返回。Problem2发布程序为讨论推导，未伪称已运行；Stanford myth/AFS实验未执行。本地无课程编译/运行，全部在GitHub Actions。[最终原工件与SHA256](CS110-lab2-evidence/final-47359552729/audit.json)，run.json为GitHub另取元数据。源码SHA256按git提交原字节核对，避免Windows换行误差。
