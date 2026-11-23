## 2026-11-23 最终验收回填

本范围已在独立edidada/lv8-func-n-global实现，最终99928b9/run45080297422 completed/success，官方两模式各12/12、99完整i32双链、6真实I/O三链、25单元/CLI、40诊断及ABI负例/全部旧项通过。见Lv8-analysis/results与原始工件SHA256；以下为实施前要求，旧“尚未实现”不代表当前状态。Lv9数组尚未实现。

# PKU Lv8 范围审计（2026-11-23）

已读取官方 [总规范](https://github.com/pku-minic/online-doc/blob/master/docs/lv8-func-n-global/README.md)、[函数定义和调用](https://github.com/pku-minic/online-doc/blob/master/docs/lv8-func-n-global/func-def-n-call.md)、[库函数](https://github.com/pku-minic/online-doc/blob/master/docs/lv8-func-n-global/lib-funcs.md)、[全局变量](https://github.com/pku-minic/online-doc/blob/master/docs/lv8-func-n-global/globals.md)及[测试](https://github.com/pku-minic/online-doc/blob/master/docs/lv8-func-n-global/testing.md)。对应Git blob依次为 c932d9b64558d91d432eaa4d715cf7fb2e24eed6、080307fda92153a6ae774531a061b3b8c95dcf18、eb26ab28c8ca69e68aff534be90717877ebaf468、f40946d515558ee9f86a066c86a0b646bfb5ceba、d3be79ccd19e39fc6c14816044d69f2eaa61850c。

Lv7最终验收后建立独立edidada/lv8-func-n-global与单独workflow；当前尚未实现Lv8。必须扩展编译单元至多个函数及全局声明，支持int/void返回、参数、调用、递归、裸return和void函数自然结束。完整程序恰有一个无参int main；声明从出现位置开始生效，全局函数/变量/常量共享命名约束，局部遮蔽按词法作用域处理。函数形参可放函数体层或单独层，但须固定策略并诊断同层重复。参数按值传递，调用参数数量和类型检查；不能通过只支持main加单一辅助函数替代。

全局const编译期求值，变量初始化必须为常量表达式，未初始化为0；Koopa global alloc，RV32数据段分配及地址load/store；与局部命名空间产生的IR/汇编符号冲突须避免。保留先前任意单函数名回归时，明确它作为内部编译单元测试与完整SysY main约束的区别，不能静默删去旧验证。

调用ABI包括非叶子ra保存/恢复、16字节对齐、前8实参a0-a7、第9个起caller sp+0逐字排列，callee按其帧大小读取传入栈参数。预留最大出参区，防止嵌套实参求值和call破坏此前参数及表达式临时值。测试0/1/8/9/10/更多参数、递归、互相嵌套调用、调用前后活跃值、大帧/大偏移和所有返回路径的sp/s0-s11恢复。

SysY内置函数无需源声明，Koopa需decl；getint/getch/putint/putch/starttime/stoptime及运行时签名必须核对，禁止用户定义保留库名。getarray/putarray指针签名提前声明但数组实参是Lv9范围，不能声称当前已验数组。I/O测试以固定stdin、逐字节stdout、完整i32返回比对，使用实际官方运行时；自制stub只能作隔离ABI负例，不能替代官方库验收。

全部编译实验仅GitHub Actions：官方Lv8两模式和全部旧等级回归，新增GCC参考双链、多函数/全局状态/副作用短路/递归/超8参/I/O、诊断保留旧输出，以及故意破坏ra/栈参数/调用保存的受控负例。结果和源码、官方规范快照、原始文本工件、SHA256清单归档至台账，最终报告提交之后再次验证最终HEAD。Ruby/Java/cs61b-fa26继续跳过；Lv9及其他课程仍待，全目标active。
