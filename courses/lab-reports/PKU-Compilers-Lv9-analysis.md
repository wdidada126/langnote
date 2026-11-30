# PKU 编译实践 Lv9：数组与完整公开套件

最终 `f0c9818e93ce48f11d44ab7fa5d0744ae5cf25d9`，[Actions 45410379169](https://github.com/edidada/pku-sysy-rust/actions/runs/45410379169) official/runtime 均success。下载读取18份最终官方日志，Koopa/RISC-V全套各130/130，Lv9各22/22；两个Brainfuck性能用例通过，未修改官方限时。

多维数组、递归初始化/补零、数组形参和子数组、索引及类型诊断均已实现。通用局部槽与临时寄存器分配、补零循环、相邻块直落和有距离上界的直接跳转用于解决历史性能超时。源码和阶段记录见归档final-source/reports/lv9-array.md。

实现提交e5d7089/run45407607709原始记录实际逐项检查：99数组和99函数各在RV32与Koopa/LLVM比较，共396条完整i32匹配；RV32检查入口对齐、sp和12保存寄存器。8组真实SysY I/O在C参考、Koopa/LLVM、RV32均return0且stdout逐字节匹配。数组/函数诊断、ABI受控破坏及布局负例日志保留。

实现提交到最终提交仅改报告，已git diff确认src/scripts/workflows/Cargo均一致。最终runtime job成功由API复核；其大工件仍在下载，本次明确使用同源码实现提交runtime和最终official原始工件，避免混淆证据来源。SHA256逐项见results.json。

验证为公开自学范围，非校内私有评分或完整C语言；本地仅静态处理工件，没有编译运行实验。全课程其他待办仍继续，Ruby/Java及cs61b-fa26跳过。
