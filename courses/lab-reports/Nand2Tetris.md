# Nand2Tetris 验收

实验模板为官方nand2tetris/projects，HDL归类目录verilog，不表示使用标准Verilog语法。运行器来自官方Java模拟器固定SHA327b7e4337b31efb815e1c1e3913c0efd299bcf2，JDK17编译后在Actions headless执行。

| 项目 | 提交 | 原测试 | Actions | 报告 |
| --- | --- | --- | --- | --- |
| Project01 | 05da9f8 | 15/15 Comparison ended successfully | [成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41455917075) | [报告](https://github.com/edidada/nand2tetris-projects/blob/edidada/project01/reports/project01.md) |
| Project02 | 940c403 | 6/6（含ALU完整状态和nostat） | [成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41456204908) | [报告](https://github.com/edidada/nand2tetris-projects/blob/edidada/project02/reports/project02.md) |

所有原.tst/.cmp保留，未将待实现HDL替换成BUILTIN。其余Project未完成，本地未编译或运行实验。

Project03：d566068，[完整Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41457825485)，8/8原测试比较成功，涵盖Bit/Register/RAM8/RAM64/RAM512/RAM4K/RAM16K/PC。详见[报告](https://github.com/edidada/nand2tetris-projects/blob/edidada/project03/reports/project03.md)。

Project04：`9bffa43`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41467128585)，原Mult与FillAutomatic两项通过，分别验证非负整数乘法和键盘按下/松开后的屏幕填充。人工交互Fill.tst未作为无界面自动验收。

Project05：`dad0e4f`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41468021193)，CPU、Computer Add/Max/Rect内部及external共8项原测试通过；Memory-headless保留全部RAM/Screen检查，仅将两次人工K/Y按键刺激调整为无按键0。原Memory.tst/cmp未修改，人工按键尚未验收，首次挂起已取消，后续每个模拟器120秒超时。

Project06：`d47d44d`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41468265720)，Python双遍Hack汇编器6组测试通过，原Add/Max/Rect与原机器码逐行一致，Pong等符号与数值版一致，覆盖dest/jump组合、前向标签、变量及非法输入。原示例未改。

Project07：`e11dd73`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41470995774)，5项原CPU测试及18组有符号溢出边界比较通过。真实翻译VM并运行汇编，非仅运行原VM。

Project08：`1e079e0`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41471060868)，6项原CPU测试全部比较通过，覆盖程序流、递归、嵌套调用、帧恢复及跨文件静态变量隔离。早期runner标签错误造成的排队运行已取消，以上为修正后最终分支HEAD的完成结果。

Project10：`cb2020c`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41472064887)，14份XML参考对比及边界测试通过。SquareGame的语法XML已同步当前Jack，token参考仍旧；仅token比较在内存中移除新增的3行来适配，当前完整语法树与原参考直接比较。原Jack/XML未改。

Project11：`8c7bdca`，[Actions成功](https://github.com/edidada/nand2tetris-projects/actions/runs/41472329094)，编译原Project11 Jack示例，并将原Project12 MathTest/MemoryTest/ArrayTest的Main.jack编译后运行原VM测试/cmp，另通过13项自编集成RAM结果（构造器、对象方法、递归、数组、静态状态、局部遮蔽、字符串空格/转义）。OS由官方内置实现提供，未将其算作Project12本人实现；Square/Pong/Average交互流程仍仅编译，未完成人工验收。
