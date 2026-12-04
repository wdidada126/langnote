# CS110 Assignment 3 多进程、系统调用跟踪与任务农场

最终提交 `3b5cf1e1401a95fb88d43d686a970b98322cbc15`，分支 `edidada/cs110-labs`，[Actions 47338212688](https://github.com/edidada/cs110-legacy-starters/actions/runs/47338212688) completed/success。四个要求 pipeline、subprocess、trace、farm 均已实现并在 Ubuntu 24.04 Actions 验证；本地没有编译或执行课程程序。其他 CS110 作业与总课程目标仍继续。

来源是[历史 starter 社区镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，不是当前官方发行。13 页题目 PDF 标注 2017 年 10 月 23 日，SHA256 `763f428d9be24a7b55eadddc221677f35bc97d9931675a6aa9f4b8fe5486cbc6`。保留原始接口、五个 simple-test、pipeline/subprocess 原测试和 Makefile；没有访问 Stanford 私有评分、myth/rye 或参考二进制。

| 要求 | 实现与远程证据 |
| --- | --- |
| pipeline | 两次 fork、pipe/dup2/execvp、父进程关闭两端且不等待。原测试运行；两个 sleep 同时执行，返回约 0.00017 秒、总耗时约 0.502 秒；1 MiB producer→consumer 得到准确字节数。 |
| subprocess | 可选 stdin/stdout 管道，关闭无用端；额外 CLOEXEC 错误管道将 child setup/exec 错误传播给父进程并回收失败子进程。原 sort 输出逐行匹配；四种模式、1 MiB 全双工、缺失可执行文件、100 次启动回收和文件描述符数量检查通过。 |
| trace | TRACEME/初始停止、TRACESYSGOOD、syscall 进入/返回配对、exec 事件与信号区分；读取 x86-64 寄存器及 tracee 字符串，打印整数/指针、errno 名称与 strerror、无返回退出调用，并传递 tracee 状态。五个原例 simple 模式通过；完整模式验证三个 EBADF、execve、exit_group 和退出 18。 |
| farm | 按 sched_getaffinity 允许 CPU 集合创建并绑定 worker，以阻塞 SIGCHLD 与 sigsuspend 避免丢失唤醒和忙等。handler 仅写 sig_atomic_t，waitpid/WUNTRACED 和容器更新在主线程完成；worker 停止后可分配，写入任务再 SIGCONT；输入结束等待全闲，关闭 stdin、继续并回收全部 worker，异常路径杀死回收。双核空输入及 64 项结果 multiset/素因子乘积校验通过；测试直接读取各存活 pid 的实际 affinity，退出后检查 pid 已不存在。 |

trace 使用仓库已有 `extra/include/string-utils.h`，修复原 helper 对 const 字符串调用可变 trim 的编译问题。原 `/usr/src/linux-source-3.13.0/linux-source-3.13.0` 路径作为默认值保留，增加 `CS110_KERNEL_SOURCE` 覆盖；Actions 从 kernel.org 下载 Linux 3.13 源码，用原解析器重建 297 个签名并验证下一次运行读取缓存。不是手写测试专用签名表。现代运行时可能使用历史源码没有的 syscall；未知签名以六个原始寄存器显示，不能据此声称准确知道其参数数量。原解析器的类型简化规则保持，例如 unsigned long 作为指针；只对 brk/mmap 返回值按指针显示。

独立 trace 边界程序分别在 full/simple 下处理 SIGUSR1 与 SIGTRAP 后返回 23，验证普通信号不破坏 syscall 配对。字符串最后一个 NUL 位于可读页末、下一页 PROT_NONE，仍正确打印 `"edge"`；地址 0x1 打印地址并报告 EFAULT，不使 tracer 崩溃。字符串读取有 65536 字节上限，未声称无限长、非终止字符串或完整 strace 语义；只跟踪直接 tracee，不递归跟踪 fork 子进程，符合原例要求。

原 factor.py 从 Python 2 迁移到 Python 3：range/input/print 与整数除法，结果及时 flush；保留原试除算法及每次读入前 SIGSTOP 协议，不缓存分解。worker 数量使用当前允许 CPU 而非假定可绑定主机全部在线 CPU；本次运行限制在两个实际可用 CPU。未把有限 64 任务测试称为无限流压力验证，也未执行题目中的 Stanford 八核机器演示。

构建使用 C++11 以兼容原动态异常规格，日志仍含其弃用警告、原测试故意无效 read 参数警告及原 helper 警告，不称零警告。未验证所有资源耗尽注入场景或关闭标准 fd 的调用环境，也不宣称当前全部 Linux syscall/RFC 级调试器能力。

历史中 `47336007008` 因测试自身读取文件的 ifstream 尚未关闭，末尾 fd 计数断言失败；修复测试后 `47337414007` 成功。farm 首轮 `47337677228`、trace 首轮 `47337908243` 成功工件保留，最终完整验证以 `47338212688` 为准。

[最终原工件与 SHA256](CS110-assign3-evidence/final-47338212688/audit.json)；[farm 首轮](CS110-assign3-evidence/farm-47337677228/audit.json)；[trace 首轮](CS110-assign3-evidence/first-trace-47337908243/audit.json)。原工件按字节归档，run.json 是另行获取的 GitHub 状态元数据。
