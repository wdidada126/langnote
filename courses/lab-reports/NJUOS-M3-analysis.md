# NJU OS 2026 M3：系统调用耗时分析器

最终提交 `9ba7792beec646ade7f0ce4c9c27f24e6c7dce1f`，独立分支 edidada/M3，[运行](https://github.com/edidada/nju-os2026/actions/runs/44100280864) completed/success。沿用用户对同一仓库AI约束的明确覆盖；约束文件未修改。

根据[官方要求](https://jyywiki.cn/OS/2026/labs/M3.md)，命令行形式为sperf COMMAND [ARG]，目标限单进程单线程。实现手工解析PATH并用execve启动strace -T，未使用其他exec包装器。目标绝对/相对路径及PATH搜索、原始参数传递均验证。

trace经独立fd3管道传给父进程，目标标准输出和错误重定向/dev/null，保留目标stdin。避免目标伪造trace污染统计，但本实现不会透传其输出。父进程poll每100ms检查，按行解析系统调用名和行尾耗时，只接受有限非负数，识别resumed行；从最后一个小于号读取耗时，避免参数字符串中的伪造尖括号值。累计按总耗时排序，最多五项且每项只出现一次，每帧输出整数百分比、80个NUL并fflush。只在有新统计时更新，退出时补最后一帧，等待并传播strace退出状态。

远端源码-Wall/-Wextra/-Werror编译；ASan/UBSan单元覆盖含伪造耗时字符串、resumed、7种无效行和累计/排序，精确比较66%/33%及80NUL。五个真实strace运行覆盖绝对路径、PATH、空PATH下绝对路径、参数和相对路径。两个1.2秒持续调用程序检查8–16帧及clock_nanosleep出现，并在stdout/stderr注入HOSTILE文本确认不混入统计；另验证缺失命令127、目标退出7和用法错误1。

工件实际帧数：{"absolute": 2, "arguments": 13, "empty-path": 1, "path": 1, "relative": 13, "unit": 1}。原始sperf/tests.c只有注释，没有公开测试，不声称官方用例通过；新增检查为自学验证，不是私有OJ。未执行多线程/多进程追踪要求以外的扩展；未声称终端性能或生产工具完备性。原始二进制输出、构建产物与SHA256已归档，本地没有编译或运行。
