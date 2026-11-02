# Nand2Tetris 验收

实验模板为官方nand2tetris/projects，HDL归类目录verilog，不表示使用标准Verilog语法。运行器来自官方Java模拟器固定SHA327b7e4337b31efb815e1c1e3913c0efd299bcf2，JDK17编译后在Actions headless执行。

| 项目 | 提交 | 原测试 | Actions | 报告 |
| --- | --- | --- | --- | --- |
| Project01 | 05da9f8 | 15/15 Comparison ended successfully | [成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41455917075) | [报告](https://github.com/edidada/nand2tetris-projects/blob/edidada/project01/reports/project01.md) |
| Project02 | 940c403 | 6/6（含ALU完整状态和nostat） | [成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41456204908) | [报告](https://github.com/edidada/nand2tetris-projects/blob/edidada/project02/reports/project02.md) |

所有原.tst/.cmp保留，未将待实现HDL替换成BUILTIN。其余Project未完成，本地未编译或运行实验。

Project03：d566068，[完整Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41457825485)，8/8原测试比较成功，涵盖Bit/Register/RAM8/RAM64/RAM512/RAM4K/RAM16K/PC。详见[报告](https://github.com/edidada/nand2tetris-projects/blob/edidada/project03/reports/project03.md)。

Project04：`9bffa43`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41467128585)，原Mult与FillAutomatic两项通过，分别验证非负整数乘法和键盘按下/松开后的屏幕填充。人工交互Fill.tst未作为无界面自动验收。
