# CS420 KECC HW4：RISC-V汇编与端到端执行

独立starter分支 `edidada/cs420-hw4-asm`，起点 `1aa18bce300b40a213c540988a4c4234d73244cb`，导入前置打印器、IR生成、优化与解析。最终提交 `618392e6b66f56458786ef1208335990765b01c7`，[Actions47658053977](https://github.com/edidada/kaist-kecc/actions/runs/47658053977) completed/success。本地HEAD、远程分支与run headSha一致。全部编译与执行位于GitHub Actions Ubuntu24.04/Rust1.85.0，安装RISC-V GCC及QEMU user-static；本地仅rustfmt/Git静态检查。

后端为每个SSA值分配栈槽，局部分配按实际大小/对齐布局，栈帧向16字节对齐，保存/恢复ra。地址和较大栈偏移用li/add构造，避免局部对象或帧尺寸受12位立即数限制。整数运算、比较、移位、指针偏移、load/store、类型转换与函数调用落为框架已有指令类型，按IR结果类型完成窄整数截断/扩展。每条边单独生成复制块，先暂存所有phi来源再写目的，覆盖swap/lost-copy；聚合undef与phi暂存区分开。

浮点栈槽保存原始位模式，运算时移入浮点寄存器，使用单/双精度算术、比较、符号取反及转换指令。浮点到整数使用向零舍入；浮点布尔转换比较零；<=/>=由小于与相等合成，保持NaN无序语义。调用使用独立整数/浮点参数寄存器序列，寄存器溢出落到栈参数区。参考[官方RISC-V psABI](https://riscv-non-isa.github.io/riscv-elf-psabi-doc/)核对基础调用约定。

聚合SSA栈槽按实际跨度保留完整数据，load/store/Value与phi执行逐字节复制。大于16字节结构体参数通过调用方副本地址传入，被调用方复制到自己的值槽；大返回值使用保存的隐式结果地址。当前小聚合按一个或两个整数寄存器块处理。全局整数、浮点、数组及结构体初始化按类型布局生成字节，结构体字段偏移与填充保留，默认全局使用zero指令。

原始test_examples_asmgen_small、test_examples_asmgen_large及test_examples_end_to_end全部通过。small/large逐个比较IR解释器与静态RISC-V可执行文件的QEMU退出值；端到端比较系统clang、优化IR解释器及生成汇编在QEMU中的结果。原tests/test_examples.rs及src/tests.rs与starter一致，未修改忽略名单或失败处理；辅助程序退出102会让cargo测试失败，不算通过。

另有14个公开IR回归（整数/指针/循环/递归/phi复制/浮点/全局数组）。新增独立8组C程序检查10个整数参数、混合浮点参数、16字节结构体返回、大结构体传值返回且保留原值、全局数组尾项零、700元素数组的大栈帧、浮点条件以及递归；均执行原生clang/优化IR/QEMU三方对照。最终HEAD的5组测试步骤全部成功，证据包含5份测试日志、run元数据、Actions原始日志及SHA256审计。

本次完成公开样例和上述独立程序的汇编/端到端验证，不能推断任意输入或完整外部ABI兼容。尤其含浮点字段的小结构体当前未按硬浮点ABI展开到浮点寄存器，尚无与另行GCC编译对象的双向链接测试；超大聚合复制的指令立即数范围也未全面验证。CS420在清单中仍保留未完成，继续核对课程要求与这些边界；私有grader、正式评分及全清单目标未完成。

## 大聚合复制回归（2026-12-07）

最新提交 `8a0552378a05d8e1e545f59d7d89eb9d5568cbb7`，[Actions47671515117](https://github.com/edidada/kaist-kecc/actions/runs/47671515117) completed/success，远程分支与run HEAD一致。复制及undef清零按2048字节分段构造基址，使每条load/store偏移保持0至2047；保留原来源和目的寄存器。原small/large/端到端和独立9组全部通过，新增2400字节结构体的完整初始化、传值、副本修改、返回和原值保留检查，clang/IR/QEMU均返回56。该案例用显式嵌套数组花括号，尚未修复C聚合初始化的省略括号形式。证据见CS420-hw4-evidence/47671515117，旧run保留但final_head=false。前文超大复制立即数边界已由本修正及该案例覆盖，任意尺寸/重叠复制与外部硬浮点小聚合ABI仍未全面验收。

## GCC 双向链接基础 ABI（2026-12-07）

最新提交 `63dfbf10d78035710df985e35784ec4f59845385`，[Actions47672146033](https://github.com/edidada/kaist-kecc/actions/runs/47672146033) completed/success，HEAD、远程分支和run一致。新增独立测试分别将KECC函数与GCC调用方、KECC调用方与GCC函数以 `-static -O2` 链接，再由带10秒超时的QEMU执行并断言退出0。覆盖10个long参数的栈溢出、int/double/int/float混合参数和double返回、16字节整数结构体传值/返回、24字节结构体隐式返回及原值保留。链接错误、超时和非零退出均直接失败，不使用跳过路径。

原有五组步骤和新增外部链接步骤全部通过，证据目录 `CS420-hw4-evidence/47672146033` 包含6份测试日志、完整Actions日志和run元数据，并记录SHA256；上一run保留为历史证据。含浮点字段的小聚合、寄存器耗尽时的聚合分类、窄无符号整数ABI及省略初始化括号仍需继续检查，不能据本次基础测试宣称完整外部ABI兼容。

## 硬浮点小聚合与寄存器耗尽（2026-12-07）

最新提交 `e222c0d10e6bcb29ff98fce69e867a45f61a9551`，[Actions47672678730](https://github.com/edidada/kaist-kecc/actions/runs/47672678730) completed/success，本地HEAD、远程分支和run一致。按照[官方psABI第2.2节](https://riscv-non-isa.github.io/riscv-elf-psabi-doc/#_hardware_floating_point_calling_convention)递归展开结构体与数组字段；单个浮点、两个浮点，以及一个浮点加一个整数的聚合在所需寄存器全部可用时按字段传递，否则整个聚合使用整数调用约定。返回值按首个参数的规则分类。接收参数/调用结果和产生返回值均共用分类逻辑，浮点原始位模式使用相应32/64位加载和存储，避免相邻float字段被8字节写入覆盖。

扩展原GCC双向链接程序，增加单float、双float、float/int混合、嵌套double数组的传值和返回，并检查7个double参数后双float聚合整体回退及后续float参数、8个long参数后混合聚合落栈。两个编译方向均在QEMU退出0；此前整数聚合、大返回值、混合标量与栈参数检查继续保留。6个远程测试步骤全部成功，原测试文件与starter一致；证据目录 `CS420-hw4-evidence/47672678730` 已记录日志与SHA256，前一run降为历史证据。

以上覆盖已列举的硬浮点聚合和耗尽路径，仍不是完整C/ABI证明。窄无符号整数的寄存器扩展、任意聚合布局、省略初始化括号仍需继续审计。另核对starter的 `scripts/grade-asmgen.sh` 与 `scripts/grade-all.sh`，官方脚本要求fmt、Clippy和Release模式测试；当前Debug测试不能代替这些尚待完成的检查。CS420及总清单继续保持未完成。

## 课程脚本 fmt、Clippy 与 Release 验收（2026-12-07）

最终提交 `3205696e43624ba00c05261f4a99b42712a2b7a4`，[Actions47673262920](https://github.com/edidada/kaist-kecc/actions/runs/47673262920) completed/success，两个job均成功，本地HEAD与远程分支一致。本地仅编辑、rustfmt及Git静态检查，编译、Clippy和运行均位于远程Ubuntu24.04/Rust1.85.0。原 `scripts/grade-asmgen.sh`、`tests/test_examples.rs` 和 `src/tests.rs` 与starter一致。

独立lint job执行 `cargo fmt --all -- --check` 和 `cargo clippy --locked`；保留库中 `deny(clippy::all)`，没有添加allow或降低规则。首次run [47673095213](https://github.com/edidada/kaist-kecc/actions/runs/47673095213) 的fmt和asm job成功，Clippy在IR生成的整数宽度比较上报comparison_chain；修复为Ordering的三路match，行为保持原类型提升逻辑。该首次失败run不作为最终验收证据。

最终HEAD再次通过fmt/Clippy和原有6个Debug测试步骤，并执行课程脚本的Release过滤命令（额外加 `--locked`）：`cargo test --locked --release test_examples_asmgen -- --nocapture`。原small/large两测试均通过，结果为2 passed、0 failed。证据目录 `CS420-hw4-evidence/47673262920` 含7份测试日志、fmt与Clippy日志、完整Actions日志和run元数据，共11个文件的SHA256。fmt日志包含rustup同步/组件信息，无格式差异；成功状态另由run步骤确认。

本节完成HW4集成分支的课程脚本检查，不代表前置独立分支的相同检查已补齐。核对 `scripts/grade-write_c.sh`、`scripts/grade-irgen.sh`、`scripts/grade-all.sh` 后发现HW1/HW2还要求 `tests/fuzz.py` 固定种子22、`-n80`，这些检查仍待远程执行；不能以已有手写独立样例替代。窄无符号整数ABI及省略初始化括号等边界继续保留，CS420和总清单未完成。

## RV64窄整数ABI与局部初始化合并验收（2026-12-07）

最新提交 `3a2731923c22a04c20c1178727f5da0fe6f167be`，[Actions47842906304](https://github.com/edidada/kaist-kecc/actions/runs/47842906304) completed/success，两个job均成功，本地HEAD、远程分支与run一致。修正参数/返回值边界的窄整数扩展：保留表达式内部按C类型的截断/扩展，在ABI边界将低32位符号扩展到64位，包括unsigned int。规则参考[官方psABI第2.1节](https://riscv-non-isa.github.io/riscv-elf-psabi-doc/#_integer_calling_convention)。该修正同时作用于整数参数寄存器、溢出栈参数及标量返回值，不改变小聚合的原始字节块传递。

新增独立手写RISC-V汇编探针，直接检查0x80000001U的完整参数寄存器、0xffffffffU的第九参数栈槽、unsigned char 255、unsigned short 65535、signed char -1，以及调用KECC unsigned int返回函数后a0的高32位；另由外部汇编返回符号扩展的unsigned int，检查KECC调用方恢复C类型语义。它避免普通C调用方截断掩盖错误。所有探针、原GCC双向链接均在最终HEAD成功，external日志2 passed、0 failed。

同时导入HW2提交100056b的局部省略花括号初始化修正。2400字节结构体案例从显式嵌套 `{{0}}` 改为此前失败的 `{0}`，继续验证副本修改、返回及原值保留；另加二维数组扁平初始化及结构体数组字段/尾字段，独立端到端共11组，逐例clang/优化IR/QEMU一致。原small/large、端到端、整数/浮点IR回归、Release原始汇编两测试及fmt/Clippy全部成功。

证据 `CS420-hw4-evidence/47842906304` 含11个文件的SHA256：7份运行测试日志、2份lint日志、完整Actions日志及run元数据；原测试与starter一致。编译和运行全部远程，本地只编辑、rustfmt及Git静态检查。先前47673262920保留为历史。已修复这里列出的窄整数与局部初始化问题；全局常量聚合的另一条初始化转换路径、完整课程范围及任意C/ABI输入不据本节宣称全部验收，总目标继续。

## 全局聚合与完整公开脚本集成验收（2026-12-07）

最终提交 `387b0430a994d7df44e6b1c791efa597c9fb7a20`，[Actions47844896427](https://github.com/edidada/kaist-kecc/actions/runs/47844896427) completed/success，lint、asm、course-grade-all三个job均成功。导入HW2的全局Value转换与校验统一修正，独立端到端从11组增为16组：全局二维数组、结构体数组字段/尾字段、2400字节全局结构体 `{0}`、显式与省略括号混用/标量花括号、浮点字段布局均由clang/优化IR/QEMU对照成功。原GCC双向链接及窄整数寄存器/栈/返回探针继续通过。

最终HEAD的 `cargo test --locked --release --test test_examples -- --nocapture` 完整执行原始12项测试，12 passed、0 failed、0 ignored、0 filtered；包含打印器、IR生成small/large、IR解析、CFG/Mem2reg/死代码/GVN/O1、汇编small/large及端到端。另一个job以原样 `bash scripts/grade-all.sh` 完成fmt、Clippy、各阶段Release和两轮原始fuzz，日志以All tests successful结束。Csmith固定2.3.0提交30dccd73；printer 81例/跳过0，IRgen 81例/跳过36，保持原脚本-n80的实际行为，未将跳过项计入通过。该job有20分钟外层超时，未触发。

原始测试、辅助、AssertSupported、fuzz/安装及grade脚本共15个文件与starter Git对象逐字一致。集成分支的10个前置实现文件与已验收来源逐字一致，详见source-integrity.json。证据 `CS420-hw4-evidence/47844896427` 共18个文件的SHA256，保留完整日志、run元数据、lint/运行日志、原grade-all产物及其最后生成输入。所有编译和执行远程完成，本地只编辑、rustfmt及Git静态核验。完整要求映射与边界见 `CS420-scope-audit.md`；据此完成固定starter的公开脚本范围，不宣称私有评分、完整C标准兼容或任意输入正确性。总清单继续。
