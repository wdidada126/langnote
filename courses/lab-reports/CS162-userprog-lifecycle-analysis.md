# CS162 Project1 子进程生命周期压力补验

最终提交 `db9b6734326fc8bf867108285dd65e77a2204e5a`，edidada/proj-userprog，[run43704570327](https://github.com/edidada/cs162-pintos/actions/runs/43704570327) completed/success；local/remote/artifact HEAD一致。内核exec/wait实现与03ffdb3保持，本轮增加两份独立用户态C夹具和CI断言，不改原22个测试及期待值。本地未编译执行，所有QEMU运行在Actions。

## 检查内容

life-parent执行20轮：每轮创建8个normal子进程并按逆序wait，要求每个返回73，再次wait立即-1，共160次有效等待。另启动middle进程，该进程exec leaf后把leaf pid作为退出码返回；根进程wait middle取得pid，再wait该孙进程必须-1，验证直接子边界。leaf进行有限syscall循环后退出9999，父进程另有限循环让leaf完成。每轮exec不存在程序必须-1，最后再exec/wait正常子进程73确认失败装载后仍可继续运行。

CI检查root成功退出、summary标记、20次leaf9999退出，并解析原始事件顺序，确认20轮middle退出均早于对应leaf完成。最终有161次normal73退出、20次middle退出、20次leaf完成；child pid区分记录在原日志。

原22项参数/exec/wait/QEMU测试同HEAD重跑全部PASS。未将新增夹具混入原评分列表，只添加独立PROGS和单独运行命令。日志逐轮保留原始输出，可复核状态与次序。

## 为什么新增顺序断言

首版f85cbf4/run43704389700在summary/次数断言下CI为绿，但下载日志后发现部分leaf先于middle完成；该记录不足以证明孤儿场景。没有把原绿灯当成所需证据。最终延长有限用户调用循环以增加调度窗口，并将退出顺序本身写成CI硬断言，db9b673完整重跑通过。

循环等待是调度窗口工具，不是同步屏障，也不保证所有机器都得到相同顺序；CI根据实际输出判断是否满足本次父先退出场景。因此只声称本次观察到20轮，并不把固定延时当普遍正确性证明。

## 边界与后续

运行成功说明所测次序中父引用释放后子进程能完成、非子wait被拒绝、连续退出/失败后还能继续创建进程；没有测量空闲页/内核堆回到精确基线，不能称无内存泄漏或任意耗尽恢复。没有随机调度/所有交错、特殊分配失败或多线程同PCB wait竞争证明。

后续继续实现文件接口、全局FS锁、可执行文件写保护及fork共享文件位置，再完整原套件/设计/概念题/报告；整个Project1仍未完成。证据JSON保存全部原始artifact SHA256，*-text，并核对磁盘与Git blob字节。全课程目标保持未完成。
