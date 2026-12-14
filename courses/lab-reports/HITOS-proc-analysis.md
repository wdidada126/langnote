# HITOS Linux 0.11 proc 文件系统

历史实验指导的公开概述列有动态读取内核状态的 proc 文件系统。蓝桥目录为 575，历史实验记录明确给出 `/proc/psinfo` 的五列、`/proc/hdinfo` 和开机自动创建要求。按该版本实现，另加一个 `inodeinfo` 节点用于观察 Minix inode 分配。当前课程平台评分正文未取得。[历史实验指导](https://deathking.github.io/hit-oslab/chap1.html) · [历史作业记录](https://github.com/TonyWriting/Linux0.11#实验八-proc-文件系统的实现) · [蓝桥课程](https://www.lanqiao.cn/courses/115)

## 实现

Linux 0.11 的 init 在根文件系统挂载后、执行 `/etc/rc` 前建立目录和三个只读 proc inode。Minix 磁盘只保存目录项和节点元数据，内核数据在打开时生成。每个独立打开使用一页内核缓冲，`dup` 和 `fork` 继承的描述符共享原打开位置与快照，最后一次关闭时回收页面。分段读取、EOF、重定位与重新打开都经过正常文件系统调用。每次重新打开可获得当时的数据。

`psinfo` 从任务表输出 PID、状态、父 PID、时间片余额和启动 tick。`hdinfo` 读取根 Minix 文件系统的区位图，统计可分配数据区的空闲与已用块。选择 `inodeinfo` 作为额外节点，是因为 inode 数与数据块数各有限额，文件系统可能在仍有空闲块时耗尽 inode。两张位图都排除保留的位 0。每次打开冻结当前内容，连续小块读取跨过字段边界时仍能拼成完整的文本，关闭重开取得新快照。[实现分支](https://github.com/edidada/hit-oslab-starter/tree/edidada/hitos-proc)

## 远程验证

首轮 `24ac28b` / `49223898151` 终态成功。第二轮 `ec0c753` / `49224309095` 扩展了对 `O_TRUNC` 的拒绝，冷启动全部测试通过。Bochs 退出后留下首轮镜像锁，导致二次启动失败。后续直接核对首轮磁盘上的节点元数据，再以首轮磁盘的同 SHA256 字节副本启动第二次。[首轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49223898151) · [第二轮 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49224309095)

### 最终结果

远端分支与终态成功的 `49225228776` 同为 `f03651f165846974e3b12fc9096f4b0e0aa90586`。Bochs 冷启动和再次启动都能用原 `cat` 读取三个节点。客体以 7／23／29 字节分段读取，校验了 EOF、seek、dup 与只读约束。子进程从 fork 到回收期间只出现在对应的新快照中，旧描述符读出的副本保持一致。二次启动后，三个节点仍为 1166、1167、1168 号 inode。[最终 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49225228776) · [冷启动](HITOS-proc-evidence/49225228776/first-boot/serial.log) · [二次启动](HITOS-proc-evidence/49225228776/serial.log) · [重启前镜像核验](HITOS-proc-evidence/49225228776/reboot-image.json)

第二次启动写入并删除普通测试文件时，空闲数据块为 38629 → 38626 → 38629，空闲 inode 为 19483 → 19482 → 19483。原系统调用、进程轨迹、信号量及地址映射和共享内存的客体回归均通过。最终工件 `16722102756` 为 90301 字节，整包 SHA256 与 GitHub API 匹配，全部 ZIP 条目的 CRC 通过。正式课程评分仍待验。[客体验收结果](HITOS-proc-evidence/49225228776/result.json) · [工件核验](HITOS-proc-evidence/49225228776/download-verification.json)

修复镜像锁的 `84f6b00` 已通过 proc 双启动，但合并后的终端回归 `49224972347` 在长按后的第 1 屏失败，VGA 保留原字母。提交 `f03651f` 在独立的 Xvfb 测试显示器关闭 X11 自动重复，保留客体键盘的扫描码处理。随后的同 SHA 终端回归 `49225229859` 成功，四份 VGA 内存的 SHA256 与已验收终端实验的四份内容相同。`linux-0.11/` 和 proc 客体夹具与 `84f6b00` 逐字节一致。[首次双启动](https://github.com/edidada/hit-oslab-starter/actions/runs/49224811146) · [失败回归](https://github.com/edidada/hit-oslab-starter/actions/runs/49224972347) · [通过回归](https://github.com/edidada/hit-oslab-starter/actions/runs/49225229859) · [终端结果](HITOS-proc-evidence/49225229859/terminal-result.json)
