# PKU 编译实践Lv4：常量与变量（公开范围通过）

最终3f69c28c6824986375c62c10a7209b70564e7596已推送至独立edidada/lv4-const-n-var，独立lv4-const-n-var.yml；[Actions 44919450824](https://github.com/edidada/pku-sysy-rust/actions/runs/44919450824)completed/success，远端HEAD一致。本地没有编译或运行实验。

[官方Lv4规范](https://github.com/pku-minic/online-doc/blob/master/docs/lv4-const-n-var/README.md)的文档blob为0ab12f56163b9c745f030a25d059d3a108a31c6c。基于已验Lv3实现平坦块的声明序列、逗号多定义、标识符表达式与赋值。变量与常量可命名main；FuncDef按IDENT支持任意合法单函数名，修正了旧等级只接受main的限制。源程序内函数调用仍未实现。

符号表区分编译期Constant和运行期Variable。常量初始化只能依赖先前常量，检查算术溢出/除零并编译期求值；变量单独分配存储，初始化/赋值store，引用load。重名、先用后定义、常量赋值及变量参与常量初始化被拒绝。首return后仍做语义检查，但不输出终止指令之后的IR；未初始化变量不被擅自补零，其读取不承诺结果。

共享IR增加alloc/load/store，两个后端共同消费。RV32临时槽与局部槽不重叠、16字节帧对齐，li加寄存器寻址覆盖大偏移；800局部变量程序在真实RV32通过。常量表达式不产生运行期存取/算术，而直接返回正确字面量。

最终工件逐项核对：官方Lv4两模式各14/14，Lv1各7/7、Lv3各28/28回归；Rust十一单元及CLI通过。新增366程序（181声明/赋值与185常量折叠）由GCC UBSan给独立参考，再分别用RV32/QEMU和官方Koopa→LLVM/native执行，完整i32均一致。53例使用命名函数入口；RV32还检查sp恢复和全部12个callee-saved寄存器，两链均拒绝同低字节错误负例。13非法源码在两模式验证诊断及旧输出文件保留，共26检查。既有234常量和185表达式双后端回归保留，官方测试及期望未改。

PKU-Compilers-Lv4-results.json给出原始工件大小/SHA256，日志、全部源码/参考/IR、最后汇编/LLVM、ELF头及源码快照在PKU-Compilers-Lv4-evidence。Docker镜像按此前实测摘要固定，所有tee管道保留pipefail。初版f052ac4已通过181例，9f8c918补常量折叠通过，2caf901修正函数标识符通过，文档归档后3f69c28再次完整通过。

这是公开自学结果，未提交校内OJ。嵌套块、分支、循环、函数调用及数组未实现，Lv5及后续仍待；下一步见PKU-Compilers-Lv5-scope-audit.md。Ruby/Java与cs61b-fa26继续跳过，无新增Python源文件，不代表完整SysY或整门课程完成。
