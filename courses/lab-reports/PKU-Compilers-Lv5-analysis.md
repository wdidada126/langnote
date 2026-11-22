# PKU Lv5：语句块与作用域（公开范围通过）

最终dede93306c7f75a6d24b65274292746724b3a3f4已推送至独立edidada/lv5-block-n-scope，独立lv5-block-n-scope.yml；[Actions 45021064167](https://github.com/edidada/pku-sysy-rust/actions/runs/45021064167)completed/success，远端HEAD一致。本地没有编译或运行实验。

[官方Lv5规范](https://github.com/pku-minic/online-doc/blob/master/docs/lv5-block-n-scope/README.md)文档blob4aad5b2d9304876d7004b3503596afda2b4a378b。基于Lv4 3f69c28新增递归块、普通表达式和空语句；单等号窥视区分赋值与相等比较等表达式。表达式求值后丢弃结果，空语句不分配存储。

作用域栈反向查最近绑定，仅当前层检查重复；进入/退出块压栈/弹栈，变量和常量可以互相遮蔽。常量初始化先占位，避免误取同名外层值；赋值按最近绑定判断只读，退出后恢复外层可写性。局部槽整函数唯一，800个兄弟块不会错误共享外层状态。

嵌套return记录首个全函数终止位置，后续源码仍做词法可见性和只读检查，生成IR在首return后截断。当前源程序没有条件控制流；Lv6需要改按基本块终止，不可沿用此截断点代替CFG。

最终工件核对：官方Lv5两模式各7/7，Lv1各7/7、Lv3各28/28、Lv4各14/14回归；Rust十四单元/CLI通过。182 GCC UBSan参考作用域程序在真实RV32/QEMU和官方Koopa→LLVM/native逐项比较完整i32，含26命名入口、128层嵌套、800兄弟块、遮蔽/退出恢复/嵌套return/表达式及空语句。RV32核验sp与12保存寄存器，两链均拒绝同低字节错误负对照。20非法源码×两模式检查诊断和旧输出保留，共40次。旧366声明/折叠、185表达式双链和234常量回归保留，官方测试及期望未改。

原始日志、全部源码/参考/IR、最后汇编/LLVM、ELF头和源码快照位于PKU-Compilers-Lv5-evidence；results.json给出大小/SHA256。初版7504191/run44920295381通过；报告/README归档后的dede933/run45021064167再次完整通过。工具镜像摘要固定，所有tee保留pipefail。

这是AI辅助公开自学，未提交校内OJ。Lv6条件/短路、Lv7循环及后续函数/全局/数组仍待；下一步按PKU-Compilers-Lv6-scope-audit.md实施。Ruby/Java/cs61b-fa26继续跳过，没有新增Python源文件，不代表整门课程或全目标完成。
