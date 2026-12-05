# DDCA Spring2026 Lab9：处理器扩展与周期比较

独立分支 `edidada/lab9-performance`，最终提交 `8cc520f22102de5520829de182c399a9df29ee63`。最终 [Actions 47521295117](https://github.com/edidada/eth-ddca-s26/actions/runs/47521295117) completed/success；代码与远程 headSha 一致。未在本地编译或执行课程代码。

实现六位 function 解码、SRL/shamt、时钟及复位控制的 Lo 寄存器、MULTU 低32位、MFLO；修正 signed SLT 溢出比较，并阻止跳转目标低位误触发 MULTU。保留原课程测试、helper 汇编和 Xilinx 模型，Icarus/Yosys 使用独立 portable register RAM 模型。

远程验证：4096 个 ALU/Lo/复位向量；97 个区间分别执行循环和 Gauss 程序，加上跳转 Lo 防护，共195个 CPU 程序；原 MARS jar 汇编官方 helper 并与独立编码比较；课程原测试 smoke；Yosys 结构及无锁存器检查。原始工件、完整日志和 SHA256 见 `DDCA-lab9-evidence/47521295117/`。

测量包含初始 PC=0x2ffc 的 NOP：循环周期 `4*(B-A+1)+2`，快速程序12周期。0..200 为806对12，周期比67.17；区间长度1或2时快速程序反而更慢。这是模拟周期比较，未测量 Vivado 频率、布局布线、FPGA 或 TA/Moodle 验收；不声称物理时间加速或可选 bonus。
