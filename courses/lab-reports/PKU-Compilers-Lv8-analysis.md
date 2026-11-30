# PKU Lv8 最终验收（2026-11-23）

最终源码99928b98609e7ec6c9824b9b7bd838a99e575545已推送edidada/pku-sysy-rust的edidada/lv8-func-n-global；独立lv8-func-n-global.yml，[最终报告HEAD run45080297422](https://github.com/edidada/pku-sysy-rust/actions/runs/45080297422) completed/success，远端HEAD一致。源报告reports/lv8-func-n-global.md和README已提交；本地未编译或运行实验。

官方Lv8 Koopa/RISC-V各12/12；Lv1/3/4/5/6/7各7/28/14/7/8/12全部通过。25 Rust单元及CLI成功。99完整程序以GCC/UBSan参考值比RV32及官方Koopa/LLVM完整i32，含0–160参、直接递归、递归main完整返回25、嵌套调用、全局状态、800局部大帧。各RV32函数入口实际检查16字节对齐，返回比sp及全部12保存寄存器；20非法程序×两模式40诊断保留旧输出。

受控负例：去ra恢复被-11捕获，第9参覆盖第10参被结果状态1捕获。合法基线均先通过，再仅修改测试汇编。历史探针第一次因通用sp+0片段匹配两处而失败，后限定main调用现场唯一定位，未删除断言。原始日志、修复前后脚本及汇编在historical-probe-failure。

6组真实官方libsysy输入输出经独立Clang C参考、Koopa/LLVM、RV32三链固定stdin/逐字节stdout/状态0核验。含getint、getch、putint、putch、短路副作用、递归输出、INT_MIN/MAX与计时、全局读入；实际native和RV32库SHA256在results及原始JSON中，计时stderr仅归档。首个C参考的合法用户read函数与宿主符号冲突而失败；完整程序非main函数使用内部名称并改写调用，C参考宏隔离用户名，保留read正例后两次及最终HEAD均通过。历史失败仅发生于参考执行，不声称已在该次日志复现编译器运行错误。

完整CLI检查唯一无参int main；--object/compile API保留对象片段原导出名，完整程序compile_program隔离宿主符号。参数与函数体同层、声明顺序可见、void值/调用签名/重名检查、全局恒定或0初始化已实现。数组和数组实参仍未实现，getarray/putarray指针签名保留但不能宣称已通过数组实验。未向校内OJ提交，不代表整个课程或全目标完成。

366声明/折叠、182作用域、186条件、186循环、185表达式及234常量旧回归保留；旧动态RHS/活性负例继续通过。初版及最终全部原始文本、源码快照及两次失败均归档PKU-Compilers-Lv8-evidence，results.json逐文件字节/SHA256；二进制/对象文件不入库，跨机可gh run download 45080297422 -R edidada/pku-sysy-rust。

下一步依已读取的PKU-Compilers-Lv9-scope-audit.md从最终Lv8建立独立数组分支。Ruby/Java/cs61b-fa26继续跳过，其他课程及完整长任务仍active。
