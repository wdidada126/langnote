# CS420 KECC HW3：SSA与优化

独立starter分支 `edidada/cs420-hw3-opt`，起点 `1aa18bce300b40a213c540988a4c4234d73244cb`，导入HW1打印器及HW2 IR生成作为前置。最终提交 `d2bfce0869c92d4f274c15c3a6892cb58b2d580a`，[Actions 47655830916](https://github.com/edidada/kaist-kecc/actions/runs/47655830916) completed/success。本地HEAD、远程分支和run headSha一致。全部编译与运行位于GitHub Actions Ubuntu24.04/Rust1.85.0；本地仅格式与Git静态检查。

CFG优化实现常量条件和相同目标折叠、从入口遍历删除不可达块、唯一前驱块合并及空块出口转发。合并时替换目标块phi参数，并按拼接后的指令位置重新映射寄存器。空块转发保留原块，含phi参数的块不作为空块转发。

Mem2reg先检查局部地址用途，仅提升地址未逃逸且直接用于load/store的分配；传给函数、存储地址或派生指针等用途保留内存。计算支配集合、直接支配关系和迭代支配边界，在定义汇合处按分配顺序添加phi；沿支配树重命名，初值为对应类型undef。load结果替换为当前SSA值，已提升的load/store保留nop占位，之后由死代码阶段清理。不可达块仍引用的分配保留，交由CFG先清理不可达路径。

死代码删除无使用且无副作用的指令，保留store/call；nop结果替换为unit。删除未使用局部分配、非入口phi及对应跳转实参，再同步重编号指令/分配/phi寄存器；重复直到稳定。

GVN对纯算术、类型转换和元素地址表达式做值编号，先传播相同入边值的phi及支配位置的公共表达式，再用前驱交集计算全局可用表达式。需要时在重复表达式所在汇合点添加phi，来自相同值的中间块转发已有值。保留重复表达式本体供后续死代码清理；load、store、call不当作可无条件复用的纯表达式。临时phi的别名解析与编号压缩分阶段处理，避免新旧索引重叠。

原始test_examples_simplify_cfg、test_examples_mem2reg、test_examples_deadcode、test_examples_gvn、test_examples_optimize全部通过，包括各阶段目录间的IR结构对照；原tests/test_examples.rs及src/tests.rs与starter逐字一致。新增cfg_initial.rs运行四个原始组件夹具。独立optimization_independent.rs另检查8组C程序优化前后解释结果与预先计算的期望值：菱形分支、求和循环、嵌套循环continue、地址逃逸写入、短路/条件副作用、switch、循环回边值交换及有副作用调用；每组还检查O1再次执行不再改写。switch夹具按框架要求使用复合case，未修改框架支持检查。

证据目录CS420-hw3-evidence/47655830916包含run元数据、原始Actions日志、7份测试日志及audit.json的SHA256。该验收覆盖公开优化阶段和上述独立运行检查，不代表任意输入的形式化正确性、私有grader或正式课程评分。IR文本往返解析、RISC-V汇编和端到端编译尚未验收，CS420与全清单目标继续。

## 独立分支课程 lint 与 Release 优化检查（2026-12-07）

最新提交 `27cb667e2285357094269ab67e5062ad284492ab`，[Actions47841219021](https://github.com/edidada/kaist-kecc/actions/runs/47841219021) completed/success，本地HEAD、远程分支和run一致。补齐全仓fmt和Clippy，保留deny规则；整数类型提升的宽度比较同步改为Ordering三路match。原始测试、辅助程序和四份组件grade脚本均与starter一致。

此前7个Debug测试步骤继续通过，包括原始CFG/Mem2reg/死代码/GVN/O1和独立8组结果/固定点检查。新增Release逐个执行同一原测试对象的 `test_examples_simplify_cfg`、`test_examples_mem2reg`、`test_examples_deadcode`、`test_examples_gvn`、`test_examples_optimize`，均使用 `--exact --nocapture`，每项1 passed、0 failed。前四项覆盖组件grade脚本要求，O1额外保留整体流水线检查。

所有编译/Clippy/运行均位于远程Rust1.85.0，本地只编辑、rustfmt和Git静态核验。证据 `CS420-hw3-evidence/47841219021` 包含14份步骤日志、完整Actions日志和run元数据，共16个文件的SHA256；前一run降为历史证据。本分支公开脚本检查已通过，仍不宣称任意输入形式化正确性、私有grader或正式评分。
