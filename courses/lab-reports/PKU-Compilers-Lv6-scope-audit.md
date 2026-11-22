## 2026-11-22验收回填

本审计已落地：最终5e2e245/run45022857388 completed/success，官方两模式各8/8，186双链条件程序、十六单元/CLI及40诊断通过；18 RHS位置两链逐项10执行/8跳过。详见Lv6-analysis/results；下方“尚未建立/实现”已由本条取代，后续转Lv7。

# PKU Lv6范围审计（2026-11-22）

已读取官方[语法规约](https://github.com/pku-minic/online-doc/blob/master/docs/lv6-if/README.md)、[if/else生成](https://github.com/pku-minic/online-doc/blob/master/docs/lv6-if/if-else.md)、[短路求值](https://github.com/pku-minic/online-doc/blob/master/docs/lv6-if/short-circuit.md)和[两模式测试](https://github.com/pku-minic/online-doc/blob/master/docs/lv6-if/testing.md)。Lv6不仅是if/else语法，还要求&&/||短路。

下一独立edidada/lv6-if应从最终验收Lv5建立，单独lv6-if.yml。解析Stmt而非BlockItem作为if分支，else绑定最近未匹配if；条件按零/非零解释。保留块作用域规则，两个分支均做语义检查。

必须将Lv5的单全函数first_terminator改为CFG构建器：每块仅一个末尾br/jump/ret，已终止块不能继续发指令；分别处理单分支return、双分支return和后续汇合。为基本块/跳转增加内存IR，Koopa与RISC-V共同消费；标签唯一、临时值/局部槽与栈恢复保持正确。

逻辑运算通过RHS块和汇合结果实现短路，值必须归一化0/1。编译期常量求值也需短路，但不能因此漏掉未求值分支中的静态标识符/常量性错误。仅检查0&&(1/0)的返回值不足以证明RV32没有执行RHS（RISC-V除零不陷阱）；应以CFG及可控RHS执行标记/陷阱的动态正负对照验证。

运行官方Lv6 Koopa/RISC-V、全部旧官方等级及自有双链回归；新增GCC参考覆盖dangling-else、零/负/大整数条件、嵌套分支/作用域、真假两路、return组合、短路嵌套和大分支体。两个执行链比较完整i32，RV32核验sp/保存寄存器；短路用动态探针证明未执行/执行RHS。不以绿灯替代原始结果和路径证据。

当前未建立Lv6分支或实现Lv6；Lv7循环、Lv8函数/全局和Lv9数组仍待。所有编译实验仅Actions，Ruby/Java/cs61b-fa26继续跳过。
