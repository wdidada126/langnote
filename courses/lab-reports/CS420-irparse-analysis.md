# CS420 KECC：IR文本往返解析

独立starter分支 `edidada/cs420-irparse`，起点 `1aa18bce300b40a213c540988a4c4234d73244cb`，导入已验收HW1/HW2/HW3实现作为前置。最终提交 `2beb0bd98d1fb57a5118ed23f3dbbd79d6d47821`，[Actions47656408200](https://github.com/edidada/kaist-kecc/actions/runs/47656408200) completed/success；本地HEAD、远程分支和run headSha一致。编译/运行仅在GitHub Actions Ubuntu24.04/Rust1.85.0执行，本地仅rustfmt及Git静态检查。

修复打印与解析的格式差异：局部分配名称允许省略；空白接受CRLF；出口接受原有unreachable及打印器的带注释<unreachable>；全局初始化表达式接受C打印器输出的外层括号。IR整数操作数直接按u128读取，避免128位常量经过usize造成溢出；块号和寄存器索引仍使用usize。沿用原有类型注解恢复整数/浮点/全局地址类型的逻辑。

原始test_examples_irparse通过：遍历examples/c，经IR生成后写出/读回并比较完整IR，再依次对SimplifyCfg、Mem2reg、Deadcode、GVN处理结果做文本往返等值检查。原tests/test_examples.rs及src/tests.rs与starter一致，未放宽断言或修改样例。该测试验证文本与结构，不替代原生C/IR运行语义或RISC-V执行。

新增tests/irparse_independent.rs覆盖五类输入：未命名分配与load/store、u128最大值、打印器形式的unreachable注释、原有unreachable、负浮点数。每例分别用LF和CRLF重新解析打印结果并比较结构，最终HEAD远程全部通过。前一轮全局负数初始化器无法解析的错误由括号规则修复。

证据CS420-irparse-evidence/47656408200保存2份测试日志、run元数据、Actions原始日志及SHA256审计。该阶段仅修补当前公开样例与上述独立案例暴露的格式缺口；框架保留的占位语法与其他未覆盖输入不因此宣称完整语言支持。汇编生成、端到端运行与私有grader仍未验收，CS420和全清单目标保持未完成。
