# CS420 KECC HW1：C AST输出器

独立教学分支edidada/cs420-labs，starter 1aa18bc，最终提交 `5848a23706228a873e2c40b205ffb0b498d9fb6b`。[Actions47650217379](https://github.com/edidada/kaist-kecc/actions/runs/47650217379) completed/success。仅远程编译运行；本地只执行rustfmt与Git静态检查。

实现框架AssertSupported允许的C AST输出：全局声明、typedef/结构体、指针/数组/函数声明符、初始化列表、常量后缀、表达式结合关系、if/循环/switch/return等。表达式使用括号保持AST结构，声明符保留嵌套结构。按仓库rust-toolchain固定Rust1.85.0，原test_examples.rs保持starter原样，test_examples_write_c遍历全部examples/c样例，重新解析输出并比较AST。

独立16组输入另放tests/printer_independent.rs，覆盖结合关系、条件运算、指针限定符、函数指针、多维数组、结构体成员、循环/switch、十六进制浮点、字符转义和逗号表达式。逐组比较AST，再由远程系统C编译器编译原程序与输出程序，核对退出值。原样例及独立测试全部通过；测试转义夹具曾错误写入真实换行，已修复为保留C转义的原始字符串，未降低覆盖。

run元数据、原始日志与测试产物位于CS420-hw1-evidence/47650217379，audit.json记录SHA256。IR生成、优化各阶段、RISC-V汇编及全流水线仍未实现/验收，CS420和全部仓库清单保持未完成。未声明正式课程评分或完整编译器通过。
