# PKU 编译实践Lv3：表达式（公开范围通过）

最终提交cd24f085709684ef66b3de71334e361368b89bcd已推送，独立分支edidada/lv3-expr与lv3-expr.yml；[Actions 44917662938](https://github.com/edidada/pku-sysy-rust/actions/runs/44917662938)completed/success，远端HEAD一致。本地未编译或运行实验。

[官方规范](https://github.com/pku-minic/online-doc/blob/master/docs/lv3-expr/README.md)覆盖一元/二元表达式、优先级和结合性，本级不要求逻辑短路。词法最长匹配，优先级爬升产生AST；共享内存IR后序降低。逻辑操作先将两边归一化到0/1。RV32IM逐临时值栈槽、16字节帧对齐，以li和寄存器寻址支持大偏移；signed比较、向零截断除法与余数。800项表达式实际覆盖3200字节帧。

最终原始工件确认：Rust七单元及CLI通过，官方Lv1两模式各7/7，Lv3 Koopa/RISC-V各28/28；既有234常量完整32位a0检查保留。185表达式由GCC UBSan独立提供参考，再分别通过真实RV32/QEMU与官方Koopa→LLVM→native执行；两链输入/期望逐项一致。比较完整i32而非退出码低8位，错误同低字节负对照均被拒绝；RV32还核验sp恢复和s0哨兵。随机子表达式有界以排除溢出/除零UB，不宣称穷举全部表达式。

审计补上tee管道的pipefail，避免失败被日志命令掩盖；官方测试与期望未改。两个job的compiler-dev镜像摘要固定5bcecbbe34b6c0874c4fe0ec7ef9b5a77e8733644045dbee260bda20623c4e70。最初81baf2e/run44721761336已有185 RV32结果；afec76c/run44917457107新增Koopa执行通过；最终文档与固定镜像后再次全套通过。

PKU-Compilers-Lv3-results.json列出证据文件大小及SHA256；原始日志/每例源码与IR/参考/最后汇编/源码快照在PKU-Compilers-Lv3-evidence。未向校内OJ提交；不支持变量、赋值、分支、循环和函数调用。Lv4及后续仍待，下一步见PKU-Compilers-Lv4-scope-audit.md，不代表完整SysY或整门课程完成。
