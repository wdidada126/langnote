# ETH DDCA Spring2026

已核实当期官方9次Lab安排，Lab8分两次。Lab1-5手册要求自行搭建电路，公开Lab6-9代码包已导入verilog/eth-ddca-s26并记录哈希，含MIPS汇编与Verilog。课程要求Basys3实板、Vivado和现场展示，不能以模拟通过替代这些要求。

Lab6软件功能验证：`195a7ff`，[完整Actions成功](https://github.com/edidada/eth-ddca-s26/actions/runs/41643390488)，[报告](https://github.com/edidada/eth-ddca-s26/blob/edidada/lab6-alu/reports/lab6-alu.md)。原12组填空输入+175边界+1000随机，共1187组，修正ALU零错误，原故障版661错误（原12组中7错误），Yosys无锁存器。按Lab5表1保留slt=(A-B)[31]的课程定义，未改为完整MIPS溢出修正比较。

原bad_ALU和不完整向量保留reference副本；测试失败$fatal，不能仅打印错误仍成功。本地未编译/模拟；Vivado时序和FPGA/现场TA验收未完成。
