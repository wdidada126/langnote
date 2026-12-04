# CS110 Lab1 文件描述符与文件系统讨论

最终提交 `2c98c3f03d387c39ef82f2b655c39863f89ae6f5`，分支 `edidada/cs110-labs`，[Actions 47360798259](https://github.com/edidada/cs110-legacy-starters/actions/runs/47360798259) completed/success。[Problem1–4讨论](CS110-lab1-discussion.md)覆盖inode容量、stat观察边界、fd轨迹、dup/硬链接/路径解析及系统调用。

使用历史社区镜像 xuzheng465/Stanford_CS110 的 `cfb8b5e6de0c64023e00e4599382c11c0339779f`，不是当期官方材料或Stanford私有评分。仓库nonsense.cc已补齐close，本次不改课程算法，只添加独立workflow验证。泄漏对照程序从该文件注释中原始main逐行去掉注释生成，其源码也保留在工件中。

| 最终远程检查 | 结果 |
| --- | --- |
| 修正版 | Valgrind --track-fds=all退出时0 open，包含标准描述符也已关闭。 |
| 原泄漏对照 | 6 open，确认为0、1、3、4、5、6；日志包含每个open/dup/dup2调用位置。 |
| Memcheck | 修正版和泄漏对照均0次堆分配、0字节残留、0 errors；说明内存零错误不能替代fd检查。 |
| strace | 保存真实openat/dup/dup2/close轨迹，独立观察正常修正版。 |
| stat | 保存Actions Linux上/、/tmp、/usr、/usr/bin、/usr/bin/g++的stat与stat -f输出。 |
| 源码 | source.sha256与最终git提交的nonsense.cc原字节一致。 |

初始状态要求只有0/1/2。最终用Python subprocess close_fds=True去掉runner继承句柄，Valgrind通过--log-fd=2记录到标准错误，避免--log-file给目标额外留下低编号日志句柄。泄漏对照的1和5因此显示为日志文件，这是它们对stderr执行dup2的预期结果，不是新增目标文件泄漏。

失败记录：run47360229932修正版日志含3个继承fd（142、145及日志3），0-open断言失败；run47360504742关闭runner额外句柄后仍有日志fd3，断言失败。没有通过过滤日志或放宽目标fd数量掩盖问题，而是消除实验启动条件中的额外fd。两次failure和最终success原工件均保留。

原代码仍假定open/dup成功，不证明异常路径资源恢复。没有运行本地课程程序；编译、Valgrind、strace、stat全在Actions。Stanford myth13/myth32、AFS挂载与远端学校目录未访问，Actions stat不是其替代验收。[最终原工件与SHA256](CS110-lab1-evidence/final-47360798259/audit.json)，run.json另取GitHub元数据。其他lab及全课程目标继续。
