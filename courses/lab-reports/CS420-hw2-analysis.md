# CS420 KECC HW2：IR生成

独立starter分支 `edidada/cs420-hw2-irgen`，起点 `1aa18bce300b40a213c540988a4c4234d73244cb`；导入已验收HW1作为输出前置。最终提交 `68c448fc27e5c88e3ca1a66ae6a69b25b04aa82e`，[Actions47651751039](https://github.com/edidada/kaist-kecc/actions/runs/47651751039) completed/success。Rust1.85.0，RUST_MIN_STACK=33554432。全部编译/运行位于GitHub Actions，本地仅rustfmt和Git静态核验。

实现参数初始phi到局部地址的存储、分层变量作用域、声明与初始化、左值寻址/读取、算术转换、函数调用、递归与返回。if/三类循环/switch生成基本块，break/continue指向对应出口/继续块；for初始化变量位于循环作用域。终结后的源语句放入无前驱块，保持已终结路径不执行后续代码。

逻辑与/或及条件表达式使用分支控制执行，临时局部地址汇合结果，避免急切执行未选择表达式。处理复合赋值与前后自增、数组退化/多维下标、元素大小缩放的指针加减、结构体成员与返回结构体的临时存储。数组/结构体列表初始化递归落盘，未列出的尾项清零。sizeof/alignof按类型布局产生常量，sizeof操作数的类型推导代码位于不接入运行路径的块。

远程测试推动修复窄无符号整数先提升到signed int、比较/逻辑非在C层返回int、IR逻辑非先接收一位布尔值、补码降为异或、指针自增按元素大小偏移，以及结构体返回值的成员访问。未修改原test_examples.rs或测试辅助src/tests.rs，保留原课程忽略名单（包括side_effect.c）；没有将整个C语言或框架原本不支持的特性写成完成。

原test_examples_irgen_small及test_examples_irgen_large均成功，实际逐例比较系统C编译器和KECC IR解释器结果。独立tests/irgen_independent.rs另执行8组对照：短路副作用、条件分支、for/do循环跳转、sizeof自增不执行、数组尾项零、结构体返回值成员与switch。三组测试均在最终HEAD运行通过；这不等于优化或汇编流水线成功。

完整run元数据、原日志与3份测试产物位于CS420-hw2-evidence/47651751039；audit.json保存SHA256。最终本地/远程/run HEAD一致，原始测试对象与starter一致。优化各阶段、IR文本解析补全、RISC-V汇编与端到端编译仍继续，CS420及全仓库目标保持未完成。私有grader与正式课程评分未验收。
