# CS162 HW2 Shell 公开实现与真实终端验证

最终分支 `edidada/hw-shell`，提交 `28a454b025f839c5cb2b345316519ffbc6a9b00c`；[GitHub Actions](https://github.com/edidada/cs162-homework/actions/runs/43592352698) completed/success，已核对远端分支 HEAD。官方起点 `29e02c39bd3ee6a11db4e5c1bf57e20b2d096194`。工作区 `D:/develops/git/github/c/cs162-hw-shell`。所有编译、执行及 sanitizer 均在远端，本地仅编辑和静态核对。

## 要求与实现

[官方说明](https://cs162.org/static/hw/hw-shell/)中的必做范围包含目录内建、执行、[手动 PATH 搜索](https://cs162.org/static/hw/hw-shell/docs/path-resolution/)、[重定向](https://cs162.org/static/hw/hw-shell/docs/redirection/)、[多级管道](https://cs162.org/static/hw/hw-shell/docs/pipes/)及[信号和终端控制](https://cs162.org/static/hw/hw-shell/docs/signal-handling/task/)。同时实现加分部分的 `&`、`wait`、`fg [pid]` 和 `bg [pid]`，未提供 pid 时选择最近仍存在的作业。

- `pwd` 使用 getcwd 动态取得目录，`cd` 在父 shell 内改变目录并校验参数，保留 `?`、`exit`。
- 使用 fork/execv。带斜杠的名称直接执行，其余逐项尝试 PATH；空项代表当前目录，不更改环境字符串，权限失败不妨碍尝试后续目录。
- 分离 argv 和 `<`/`>` 文件名，open/dup2 实现输入及创建/截断输出。缺失文件、路径和错误语法有诊断，shell 可继续执行。无需内建重定向、stderr 重定向、追加功能。
- 管道按阶段动态分配，父进程在全部 fork 前不等待；每次只持有前一个读端和下一对管道，子进程 dup2 后关闭其余端点。生产者输出超过缓冲容量仍能前进，消费者提前退出可触发生产者默认 SIGPIPE。
- 每条作业以首个进程为组长，管道成员共享同一独立进程组；父子都调用 setpgid。专用启动门让所有成员加入、前台 tcsetpgrp 完成后才执行，避免提前读终端被 SIGTTIN 暂停或组长提前退出造成竞争。
- shell 忽略交互中断/暂停和终端读写停止信号，子进程恢复默认动作。记录每个成员退出、暂停、继续状态；前台全部退出或全部暂停时恢复 shell 的前台权和 termios。fg 恢复作业保存的 termios 并发送 SIGCONT，bg 仅继续。
- wait 持续等待后台作业终止，暂停作业需要其他进程继续；退出向剩余组发送 HUP/CONT。后台回收在每次新命令处理边界及 wait/fg/bg，空闲提示符期间可能暂留僵尸，未实现异步提示通知。

原 `tokenizer.c/h`、Makefile、test.sh 与官方起点逐字节差异为空。解析能力沿用 tokenizer，不增加变量/通配符/分号等解释；特殊符号需空格。原 tokenizer 不保留引号来源，因此被引号包围的独立特殊符号也会当作操作符；空引号参数等原限制保留。单阶段内建由父 shell 执行，未实现内建管道语义。4096 字节输入边界上拒绝并排空超长行。这些限制不能被本次通过误读为完整 POSIX shell。

## 远端证据

`original-tests.txt` 证明原 test.sh 的 pwd 和 /bin/ls 比较通过。原 Makefile 以 GCC `-std=gnu99 -Wall -Werror` 构建。

`runtime.txt`：35 个非交互 case、19 个 PTY 检查通过。`sanitizers.txt`：同样 35 个非交互 case 在 ASan/UBSan、泄漏检测、halt_on_error 构建通过。数字含循环中的重复或变体，不能称为 89 项互不重叠功能。

35 个非交互 case 覆盖：空白与目录变更/错误参数、引用及转义参数、false 和不存在程序后继续、PATH 首尾/连续空项与本地可执行文件、权限失败、输出截断和输入输出组合、重定向错误、100000 行大管道、yes/head 提前退出、混合重定向、40 级 cat 管道、100 次重复管道、6 类错误语法后恢复、后台返回先于慢任务及 wait、多个后台作业、被 STOP 后由另一个后台进程 CONT 的 wait、无效 fg/bg、超长行恢复。

19 个 PTY 检查使用 pty.fork 提供真实 controlling terminal：提示符 Ctrl-C 存活、单进程/整管道 Ctrl-C、Ctrl-Z 后返回提示符、默认 bg/fg、8 次即时 cat 读取、后台 cat 经 fg 取得终端、关闭 echo 的暂停作业经 fg 恢复其 termios、显式 PID bg/fg、独立 C 辅助程序验证前台组/组长/与父组分离和五个信号默认动作、提示符 Ctrl-Z/Ctrl-\ 存活、嵌套 shell 的独立 Ctrl-C 与退出后父 shell 接回终端。原始 `pty-transcript.txt` 包含真实交互输出及 stty `-echo`，不是模拟信号单元测试。

首版 `40d34a0a53dd80567e2f2b01300574eed33ad37e` 的 [run 43592281744](https://github.com/edidada/cs162-homework/actions/runs/43592281744) 已成功；随后审阅修正 wait 对暂停作业须等终止的语义，并添加显式 PID/信号和作业组验证。最终上述 run 对最终 HEAD 全部重跑成功。没有用旧绿灯证明新提交。

## 证据边界与下一步

测试是自建公开检查及原 basic tests，不包含私有 grader，不证明所有 POSIX 行为、所有分配/系统调用失败注入或任意调度下无竞争。ASan 范围为非交互命令；真实 PTY 是普通构建，未执行 Valgrind/TSan。后台退出清理发送信号但不保证任意不响应 HUP 的外部程序已被强制终止。

`CS162-hw-shell-results.json` 记录最终提交/run、计数和原始证据 SHA256，证据目录设置 `* -text`，归档后同时校验磁盘与 Git blob 字节。下一步 HW3 memory，先审计当前官方 malloc/free/realloc 要求、接口及远端检查；CS162 其余作业/Pintos、CS149 真加速器和全课程未完成项继续保留。
