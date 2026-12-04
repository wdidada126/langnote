# CS110 Assignment 4 Stanford shell 实现与远程验证

最终提交 `8a56c7d0ecd2fa1533a31a0d048a237c85602446`，分支 `edidada/cs110-labs`，[Actions 47340446345](https://github.com/edidada/cs110-legacy-starters/actions/runs/47340446345) completed/success。前后台任务、进程组和终端控制、内建命令、管道与重定向已实现并完成下述公开验证。只修改原 `assign4/stsh.cc` 并新增独立 workflow，原解析器、任务类、Makefile、driver 和 11 份 trace 保持。

材料来自[历史 starter 社区镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，不是当期官方发行。题目 PDF 标注 2017 年 10 月 31 日，SHA256 `c9cd8075fcc4e11e75c2162577e30de7106526fc3ba55f5c16409d8ef13fdc63`。未运行 Stanford 私有评分或 myth 集群验收，没有使用参考解答二进制生成预期结果。

| 要求 | 实现及验证 |
| --- | --- |
| 基本执行与错误恢复 | 组装包含 argv[0] 的 execvp 参数，处理未知命令、缺失输入文件和六种非法内建调用；错误后仍能 echo recovered。扫描器保留双引号，执行参数移除外围定界符，带空格参数验证通过。quit/exit/jobs 保留额外参数忽略语义。 |
| 后台任务、进程组 | 全管道同组，组号为首进程 PID；父子双方 setpgid。所有子进程通过启动管道等候组装完成，避免首进程过早结束导致组消失。后台输出任务号与全部 PID，立即返回提示符。独立检查三个进程的实际 getpgid 相同。 |
| 信号与任务状态 | SIGCHLD handler 唯一调用 waitpid，循环使用 WNOHANG/WUNTRACED/WCONTINUED，更新进程状态并 synchronize；主线程访问 joblist 时阻塞相关信号，等待前台用 sigsuspend。SIGINT/SIGTSTP 转发给整组；子进程恢复默认 handler 与信号掩码。PTY 检查真实 Ctrl-Z/Ctrl-C 及直接发送给 shell 的 driver 式信号。 |
| fg/bg 与进程控制 | fg/bg 接受任务号，slay/halt/cont 接受 PID 或任务号加索引，校验参数及存活对象。PTY 覆盖两种寻址形式、停止/继续幂等、混合状态管道、整组前后台切换、SIGKILL 后回收。 |
| 终端控制 | 前台前 tcsetpgrp，结束或全部停止后取回终端；ENOTTY 允许 driver/管道输入运行，其他错误报告。PTY 直接检查前台组，cat 从终端读入并重定向得到准确 terminal_payload，EOF 后 shell 取回终端。 |
| 管道与重定向 | 支持任意数量命令、首命令输入和末命令输出，O_CREAT/O_TRUNC/0644，并关闭父子未用端。独立三进程传输 1 MiB，核对 wc；覆盖单命令覆盖截断、输入输出混合及不读写的三个 sleep。连续 40 次三进程 true 管道后 shell fd 数量不变，children 列表为空。 |

使用原 Makefile 构建 C++11 源码， include 路径指向仓库已有 extra/include。Ubuntu 的共享 libfl 与旧生成 C++ 扫描器 yylex 符号不匹配，改用静态 libfl.a 提供 yywrap，未改生成解析器。仍有原工具类及 string-utils 的警告，不称零警告。

原 stsh-driver 实际运行全部 11 份仓库 trace，每份退出 0；对 fg-echo、双进程 conduit 输出、两份重定向数据额外断言。其余 trace 的退出 0 只说明 driver 完成，不能独立代替 gold 比对；内建控制与状态由另一套 PTY 检查补证。原 driver 是历史镜像随附 ELF，本次未声称它是当前官方 grader，也未根据 sanity.ini 虚构分数。

历史失败保留：47339168803 是共享 libfl 链接错误；47339534500 暴露 tokens 不含命令名的参数适配错误；47339943401 原 11 份 trace 完成后，独立带空格参数因保留引号失败。修复后最终以本报告 SHA/run 为准。

边界：这是题目范围的 shell，不提供完整 POSIX shell 的变量展开、命令替换、复杂转义或内建重定向。退出按题意放弃仍运行任务。信号内使用原任务容器更新是题目指定结构，本次没有证明这些 C++ 容器操作满足生产环境严格 async-signal-safety；也未验证任意资源耗尽或关闭标准 fd 的环境。未把有限 trace/PTy 检查称为全部隐藏验收或完整课程完成。全部课程编译与执行在 Actions，本地仅阅读、文档、哈希和工件审计。

[最终原工件与 SHA256](CS110-assign4-evidence/final-47340446345/audit.json)。失败原工件及逐次 GitHub 状态同目录归档。其余 CS110 作业和总课程任务继续。
