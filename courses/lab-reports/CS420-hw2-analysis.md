# CS420 KECC HW2：IR生成

独立starter分支 `edidada/cs420-hw2-irgen`，起点 `1aa18bce300b40a213c540988a4c4234d73244cb`；导入已验收HW1作为输出前置。最终提交 `68c448fc27e5c88e3ca1a66ae6a69b25b04aa82e`，[Actions47651751039](https://github.com/edidada/kaist-kecc/actions/runs/47651751039) completed/success。Rust1.85.0，RUST_MIN_STACK=33554432。全部编译/运行位于GitHub Actions，本地仅rustfmt和Git静态核验。

实现参数初始phi到局部地址的存储、分层变量作用域、声明与初始化、左值寻址/读取、算术转换、函数调用、递归与返回。if/三类循环/switch生成基本块，break/continue指向对应出口/继续块；for初始化变量位于循环作用域。终结后的源语句放入无前驱块，保持已终结路径不执行后续代码。

逻辑与/或及条件表达式使用分支控制执行，临时局部地址汇合结果，避免急切执行未选择表达式。处理复合赋值与前后自增、数组退化/多维下标、元素大小缩放的指针加减、结构体成员与返回结构体的临时存储。数组/结构体列表初始化递归落盘，未列出的尾项清零。sizeof/alignof按类型布局产生常量，sizeof操作数的类型推导代码位于不接入运行路径的块。

远程测试推动修复窄无符号整数先提升到signed int、比较/逻辑非在C层返回int、IR逻辑非先接收一位布尔值、补码降为异或、指针自增按元素大小偏移，以及结构体返回值的成员访问。未修改原test_examples.rs或测试辅助src/tests.rs，保留原课程忽略名单（包括side_effect.c）；没有将整个C语言或框架原本不支持的特性写成完成。

原test_examples_irgen_small及test_examples_irgen_large均成功，实际逐例比较系统C编译器和KECC IR解释器结果。独立tests/irgen_independent.rs另执行8组对照：短路副作用、条件分支、for/do循环跳转、sizeof自增不执行、数组尾项零、结构体返回值成员与switch。三组测试均在最终HEAD运行通过；这不等于优化或汇编流水线成功。

完整run元数据、原日志与3份测试产物位于CS420-hw2-evidence/47651751039；audit.json保存SHA256。最终本地/远程/run HEAD一致，原始测试对象与starter一致。优化各阶段、IR文本解析补全、RISC-V汇编与端到端编译仍继续，CS420及全仓库目标保持未完成。私有grader与正式课程评分未验收。

## 独立分支完整脚本与固定种子 fuzz（2026-12-07）

最新提交 `4ee275db001a307bf079d285a5a88acde9b15f69`，[Actions47840871309](https://github.com/edidada/kaist-kecc/actions/runs/47840871309) completed/success，本地HEAD、远程分支和run一致。补齐fmt、Clippy及Release模式原small/large两测试，Debug原测试与独立8组也继续成功。同步使用HW4已验收的Ordering三路match消除整数宽度比较的comparison_chain，未修改lint规则或原始测试。

运行课程 `scripts/grade-irgen.sh` 要求的原始 `tests/fuzz.py --irgen -n80 --seed 22`，预先显式构建locked Release二进制并用 `--skip-build`，不使用easy模式。固定Csmith2.3.0提交 `30dccd73b78652c4719f36572994778a5b233a4e`；远程安装并保存版本，CPATH补充对应头文件。原fuzz脚本未修改，其终止判断使-n80实际完成81例。

日志共117次尝试：81例有效检查成功、36例按原脚本跳过。原脚本对辅助程序退出102或单例超时继续生成；日志没有逐例跳过原因，不能把36例归因于已确认UB，也不能算作通过。15分钟外层超时未触发。未改忽略名单或跳过处理。该证据证明原课程公开脚本成功，不是全部生成输入均可编译的证明。

证据 `CS420-hw2-evidence/47840871309` 保存10份步骤日志、完整Actions日志、run元数据和最后生成/预处理C输入，共14个文件的SHA256。未逐份保留117次输入；固定种子与工具版本支持复现。编译、Clippy、解释器和原生C对照全部远程，本地只编辑、rustfmt和Git静态检查。上一run保留为历史。省略聚合初始化括号等边界仍待后续处理，CS420及总目标未完成。

## 局部聚合初始化省略花括号（2026-12-07）

最新提交 `100056bef70517bd8f5499f62d126cb955675440`，[Actions47842531108](https://github.com/edidada/kaist-kecc/actions/runs/47842531108) completed/success，本地HEAD、远程分支和run一致。将局部初始化的字段布局提取为公共遍历逻辑，初始化列表按游标递归消耗：显式内层花括号限定当前子对象，省略花括号时顺序填充子字段，剩余元素补零，过量元素报错。相同结构体类型的表达式作为整体复制，类型推导放在不接入执行路径的块，避免重复执行初始化表达式。

独立C/IR对照从8组扩为13组，新增二维数组扁平初始化、结构体数组字段与尾字段、600元素数组字段的 `{0}`、结构体成员的整体表达式复制，以及含一次自增的初始化。原small/large Debug与Release、fmt/Clippy均成功；原固定种子fuzz再次完成81例、跳过36例，跳过不计成功且未改变脚本。所有编译运行远程完成。

证据 `CS420-hw2-evidence/47842531108` 含14个文件的SHA256，保存步骤日志、完整Actions日志、run元数据和最后生成输入。上一run保留为历史。此修正针对局部变量初始化；全局常量聚合由starter另一条转换路径处理，未据此宣称全局省略括号或完整C初始化规则均已覆盖。

## 全局聚合初始化与过量元素校验（2026-12-07）

最新提交 `3e370d1159b59ebd24803e2f875189d848632e61`，[Actions47844101203](https://github.com/edidada/kaist-kecc/actions/runs/47844101203) completed/success，本地/远程/run一致。全局初始化校验现在直接调用实际Value转换器，避免校验规则与执行规则分叉；数组及结构体共享带游标的递归字段消费，显式子列表限制在当前子对象，省略括号时继续填充子字段，尾项补零。标量单元素花括号也被接受；顶层和显式子列表有剩余元素时返回错误，不再静默忽略。

独立有效C/IR对照增至18组，新增全局二维数组、结构体数组字段与尾字段、2400字节结构体 `{0}`、混合显式/省略括号和标量花括号、浮点数组与double尾字段。另有独立拒绝测试覆盖数组、结构体、嵌套显式数组列表的过量元素，共3组；不修改原始测试。独立测试对象2 passed、0 failed，原small/large Debug/Release及fmt/Clippy成功，原fuzz再次81例成功/36例跳过。跳过原因未逐例记录，仍不计通过。

转换代码位于 `src/ir/interp.rs`，属于解释器/后端共享实现；`src/tests.rs` 测试辅助与原始测试、fuzz及grade脚本保持starter原样。证据 `CS420-hw2-evidence/47844101203` 保存14个文件的SHA256、日志、run和最后生成输入；全部编译运行远程。前一run47842531108保留为历史。这里覆盖列出的初始化形式，不宣称字符串、指定初始化器等框架未支持的完整C特性。
