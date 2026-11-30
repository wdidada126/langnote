## 2026-11-23 进度回填（覆盖下文待开始状态）

已在独立edidada/lv7-while实现本审计范围。4b0b318/run45076704100全部通过，实际官方Lv7两模式各12/12，186程序双链、6计数/两链活性负例和旧回归均通过。报告与README已推送8ce1d52，最终报告HEAD run45077185923已completed/success；最终工件复核完成，以下为原始实施要求。

# PKU Lv7范围审计（2026-11-22）

已读取[官方while规范](https://github.com/pku-minic/online-doc/blob/master/docs/lv7-while/README.md)。下一独立edidada/lv7-while从最终验收Lv6建立，单独lv7-while.yml。需while/嵌套循环、break和continue，不可只实现循环关键字。

解析while条件与Stmt循环体，break/continue只接受分号。CFG建立条件、循环体和出口，先检查条件再执行循环体；循环体未终止时回条件块。维护循环上下文栈，break去最近循环出口，continue回最近条件重检；return终止当前块。循环外的break/continue在死代码中也应报错，内层跳转不能误跳外层。

沿用词法作用域和基本块终止/目标检查。逻辑短路每轮重置结果槽和重新读取条件，避免上一轮值泄漏；循环体局部槽入口提升仍需每轮执行初始化store。嵌套块与循环上下文分别管理，不能因退出块丢失循环目标。

验证官方Lv7两模式及全部旧回归；新增GCC参考程序覆盖零轮/一轮/多轮、非0条件、嵌套break/continue、if与return组合、遮蔽/初始化、循环条件短路及较大循环体。两个执行链比较完整i32，RV32核验sp/保存寄存器；设置超时并以故意丢失更新/错误跳转的受控负例核验活性检查，不把超时当通过。

当前未建立Lv7分支或实现Lv7；Lv8函数/全局和Lv9数组仍待。全部编译实验仅Actions，Ruby/Java/cs61b-fa26继续跳过。
