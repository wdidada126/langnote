## 2026-11-22验收回填

本审计已落地：最终dede933/run45021064167 completed/success，官方两模式各7/7，182作用域程序双链、十四单元/CLI、40诊断通过。详见PKU-Compilers-Lv5-analysis.md与results.json。下方实施前“尚未建立/实现”由本条取代；后续转Lv6。

# PKU Lv5范围审计（2026-11-21）

[官方Lv5文档](https://github.com/pku-minic/online-doc/blob/master/docs/lv5-block-n-scope/README.md)已读取。Lv5新增嵌套语句块、可选表达式语句和空语句。当前Lv4实现仍为平坦块，不能凭Lv4测试计为Lv5完成。

下一独立edidada/lv5-block-n-scope应以最终验收Lv4为基线，单独lv5-block-n-scope.yml。解析器递归处理Block与无声明的表达式语句，区分标识符开头的赋值与普通表达式。符号表改作用域栈，同层重名拒绝，反向查找最近绑定，退出块恢复外层；不可把遮蔽当作赋值外层。

嵌套块沿用函数内唯一局部槽编号，常量无运行期槽，内外层存储不混用；首return终止后仍做词法作用域检查但不生成终止指令后的IR。表达式语句求值后丢弃结果，空语句不生成存储。

验证应保留Lv1/Lv3/Lv4两模式与全部旧差分检查，新增官方Lv5两模式；GCC参考覆盖多层同名变量/常量遮蔽、修改外层、退出恢复、同层重复/越界引用诊断、空语句、表达式语句、嵌套return与大量局部槽，并分别执行官方Koopa/LLVM和RV32/QEMU完整i32、sp/保存寄存器检查。本地不编译或运行，Ruby/Java/cs61b-fa26继续跳过。

Lv6条件/短路、Lv7循环、Lv8函数与全局、Lv9数组仍待；当前未建立Lv5分支或实现Lv5。
