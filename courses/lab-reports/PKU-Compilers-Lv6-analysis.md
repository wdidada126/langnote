# PKU Lv6：if/else与短路（公开范围通过）

最终5e2e24526bc1e31c45205e72be983e9f9d6ff03b已推送至独立edidada/lv6-if，独立lv6-if.yml；[Actions 45022857388](https://github.com/edidada/pku-sysy-rust/actions/runs/45022857388)completed/success，远端HEAD一致。本地没有编译或运行实验。

按[官方语法规约](https://github.com/pku-minic/online-doc/blob/master/docs/lv6-if/README.md)与[短路章节](https://github.com/pku-minic/online-doc/blob/master/docs/lv6-if/short-circuit.md)实现。递归Stmt使else匹配最近未匹配if，条件零为假、非零为真；分支Stmt不能直接是声明。两个分支和未求值RHS均检查标识符/常量性。

线性Builder已替换为多基本块/当前块；每块最后且仅最后一条是br/jump/ret，目标必须存在。处理单路return、双路return和汇合，移除旧全函数截断策略。alloc提升到入口，保证跨块支配；逻辑运算使用RHS块、结果槽和0/1归一化，常量求值也短路，静态错误不因短路而消失。RV32以近距离条件加la/jr处理远目标，统一帧恢复；两个2000语句大分支分别走真假路径通过。

最终工件确认：官方Lv6两模式各8/8，Lv1各7/7、Lv3各28/28、Lv4各14/14、Lv5各7/7回归；Rust十六单元/CLI。186 GCC UBSan参考程序分别通过真实RV32/QEMU与官方Koopa→LLVM/native完整i32核验，27命名入口；sp/12保存寄存器和同低字节错误负例保持。20非法源码×两模式诊断/旧输出保留共40检查，全部旧366声明/折叠、182作用域、185表达式与234常量回归保留，官方测试未改。

另核对12原始短路程序、18个RHS位置的两链动态探针。仅在验证工件的实际RHS块入口插入RV32 ebreak或Koopa abort；两链逐项10执行/8跳过，执行状态分别-5/-6，跳过状态0且结果保持。包括简单&&/||和两种嵌套树形，不能用0&&(1/0)的返回值替代该路径证据；生产编译器没有探针或文件名专用行为，生产源程序调用尚未支持。

首次8c052a1/run45022083485的官方/186对照已通过，探针收到正确SIGTRAP但无stderr文字，被脚本误判；42a31f7改用信号状态并关闭预期异常core dump，run45022404677全部通过；最终文档后5e2e245/run45022857388再次通过。失败日志、旧探针源码和样例与最终工件一起保存在PKU-Compilers-Lv6-evidence；results.json列全部大小/SHA256，工具镜像按固定摘要、tee保留pipefail。

这是AI辅助公开自学，未提交校内OJ。Lv7循环、Lv8函数/全局、Lv9数组仍未实现，下一步见PKU-Compilers-Lv7-scope-audit.md。Ruby/Java/cs61b-fa26跳过，无新增Python源文件，不代表整门课程或全目标完成。
