# CS110 Lab3 进程排序与讨论题

提交 `cc2359ed24558b7ca2429c6589cae211b13da975`，分支 `edidada/cs110-labs`，[Actions 47358131536](https://github.com/edidada/cs110-legacy-starters/actions/runs/47358131536) completed/success。

材料为历史社区镜像 xuzheng465/Stanford_CS110 的 `cfb8b5e6de0c64023e00e4599382c11c0339779f`，不是当期官方发行或私有评分。讲义PDF SHA256为 `86842368089b5321739444f584b43acde70e0eb4bcacf07aa01ddd9ccc523259`。[讨论题解答](CS110-lab3-discussion.md)覆盖并行归并的同步及复杂度、虚拟地址/页/映射和调度。

原lab3已有完整教学算法，本次保留源文件，只新增独立workflow。远程编译原mergesort和bubblesort主程序，另通过重命名main把原算法引入独立harness，在原createSharedArray创建的共享mmap中排序，与独立std::sort逐元素核对。没有把测试替换成新的课程算法。

| 检查 | 结果 |
| --- | --- |
| 原归并排序 | 72组：长度1/2/4/8/16/32/64/128，各含升序、降序、全相等、INT_MIN/MAX交替及5组固定seed随机输入。 |
| 原冒泡排序 | 同上72组，加奇数长度3/5/7/17/31/127，合计78组。 |
| 子进程回收 | 每次排序后waitpid(-1,WNOHANG)返回-1/ECHILD，且/proc/self/task/PID/children为空。 |
| 源文件一致性 | 工件source.sha256的四个原文件与本地最终提交源文件SHA256一致。 |

归并调度假设正的二次幂长度；不宣称支持任意长度或空数组。冒泡额外奇数长度仅覆盖上述集合。原程序每个主函数默认10000轮压力循环未执行，仅确认可编译；150组独立排序不能表述为原压力循环通过。未进行Memcheck/Helgrind、故障注入或性能加速比验收。fork/mmap/wait错误处理仍是原教学实现的边界。

所有编译与课程运行在GitHub Actions，本地仅文件、JSON及哈希审计。[原始工件和SHA256清单](CS110-lab3-evidence/final-47358131536/audit.json)，run.json为另取GitHub元数据。其他lab和课程继续。
