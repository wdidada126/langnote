# ETH DDCA Spring2026

已核实当期官方9次Lab安排，Lab8分两次。Lab1-5手册要求自行搭建电路，公开Lab6-9代码包已导入verilog/eth-ddca-s26并记录哈希，含MIPS汇编与Verilog。课程要求Basys3实板、Vivado和现场展示，不能以模拟通过替代这些要求。

Lab6软件功能验证：`195a7ff`，[完整Actions成功](https://github.com/edidada/eth-ddca-s26/actions/runs/41643390488)，[报告](https://github.com/edidada/eth-ddca-s26/blob/edidada/lab6-alu/reports/lab6-alu.md)。原12组填空输入+175边界+1000随机，共1187组，修正ALU零错误，原故障版661错误（原12组中7错误），Yosys无锁存器。按Lab5表1保留slt=(A-B)[31]的课程定义，未改为完整MIPS溢出修正比较。

原bad_ALU和不完整向量保留reference副本；测试失败$fatal，不能仅打印错误仍成功。本地未编译/模拟；Vivado时序和FPGA/现场TA验收未完成。


Lab7汇编及报告附加题：`a71004a`，[最终HEAD Actions成功](https://github.com/edidada/eth-ddca-s26/actions/runs/41659226653)，[报告](https://github.com/edidada/eth-ddca-s26/blob/edidada/lab7-mips/reports/lab7.md)。独立 lab7-mips.yml，课程原Mars.jar，关闭伪指令，CompactDataAtZero，分别启用/关闭延迟分支。80求和范围、60组3×3 SAD、578标量绝对差、200六参数RGB、50递归向量，共968逻辑案例全部通过。检查全部27内存字、保存寄存器、栈平衡及保护字；报告题使用O32入口sp+16/+20取第5/6参。原始空starter负向检查失败，正式输入sad_array为九个1、t2=9。

首轮程序已算出9，但验证器采用了MARS内存dump错误上界，只导出26字；根据JAR附带源码确认上界排他，修正后完整27字及所有其他检查通过。测试副本仅将生产程序终端无限循环替换为退出syscall，未修改计算路径。本地未模拟；正式现场TA展示与Moodle评分未完成，不标为课程已正式验收。
