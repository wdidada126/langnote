# PKU 编译实践 Lv2：目标代码生成（公开范围通过）

独立工作树D:/develops/git/github/rust/pku-sysy-lv2，分支edidada/lv2-code-gen，从已验Lv1 d9d9d40继续。当前8d1b3f6718e541e17e264074e3500012ab592d6c，[Actions 44720896190](https://github.com/edidada/pku-sysy-rust/actions/runs/44720896190)completed/success。

重新读取[官方Lv2文档](https://github.com/pku-minic/online-doc/tree/master/docs/lv2-code-gen)：目标是在内存IR上生成RISC-V，并运行autotest -riscv -s lv1；不是增加表达式语法。官方允许自定义内存Koopa表示。

现有Lv1虽有直接AST拼接汇编，但没有中间IR和RISC-V官方运行证据。新增Program→FunctionIr→BasicBlock→Return(Integer)；两后端共同遍历内存IR。前端语法范围不变：单main/非负32位整数return。

验证包含既有4096×三进制词法单元、IR结构与后端独立性、CLI错误保留输出，官方Koopa与RISC-V Lv1两模式。独立运行检查使用GNU RV32汇编/链接和qemu-riscv32；_start在程序内比较完整a0后再exit，覆盖0/255/256/2048/最大正数及确定性散列值的三进制表示。另将最大值改为相同低8位的错误值作负对照，必须被检查器拒绝。

最终运行completed/success，官方Koopa与RISC-V各7/7，Rust六单元及CLI通过。下载核对234条RV32完整寄存器记录，负例2147483647→255（同低8位）被拒绝，ELF头确认32位RISC-V。源码快照、两模式日志与完整运行日志SHA256已归档；Lv2公开自学范围通过。Lv3表达式及后续等级仍未实现；不提交校内OJ。所有编译/运行仅在Actions，本地仅静态编辑，没有新增Python源文件。
