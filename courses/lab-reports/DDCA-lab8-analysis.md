# DDCA Spring2026 Lab8：蛇形显示与四档速度

独立分支 `edidada/lab8-integration`，最终提交 `cbaaa0394e93efcd78ec3c5889246424e92416cf`，最终 [Actions 47533384853](https://github.com/edidada/eth-ddca-s26/actions/runs/47533384853) completed/success，headSha 一致。所有课程构建和运行均在 Actions 完成。

补齐 MIPS 各组件连接和 MMIO 隔离，显示寄存器为0x7ff0、两位同步开关输入为0x7ff4。汇编循环展示原十二图案，四档延迟为2000000/1000000/500000/250000；指令、数据各64字。原时钟模块每四个 FPGA 周期产生一个 CPU 上升沿，50MHz输入对应12.5MHz。

远程使用原 MARS jar 汇编并比较零填充后的完整指令/数据内存；完整 top 仿真覆盖四档速度、96次显示写入、8次图案循环、精确间隔、MMIO不污染RAM、四个显示扫描位置。另外检查 signed SLT 溢出边界及 Yosys 结构/无锁存器。仿真仅把延迟表替换为8/4/2/1以加速测试，不修改提交的实际汇编延迟。

前两轮暴露验证脚本对 MARS 稀疏导出的错误长度假设，以及测试台缺少明确复位上升沿；修正后全部断言通过。原供应商模型保留，验证使用独立 portable register RAM 模型，不宣称等价证明。完整工件、原日志、最终状态和哈希保存在 `DDCA-lab8-evidence/47533384853/`。

公开 HDL 软件范围验收完成；Vivado 综合、布局布线、时序、FPGA实体开关与显示、TA演示和Moodle提交未验收。
