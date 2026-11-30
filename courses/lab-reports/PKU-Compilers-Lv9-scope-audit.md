## 2026-11-23 前端与布局里程碑回填（不是Lv9验收）

独立edidada/lv9-array已从最终Lv8建立；b86f64b/run45172234909 completed/success，30单元与CLI通过。AST支持维度/索引/递归初始化/数组形参；src/arrays.rs实现官方混合初始化对齐补零，含误对齐、溢出、零长度与表达式保存。IR仍明确拒绝数组，尚未实施数组代码生成或官方Lv9。下文“未建立分支”是历史，完整要求仍待实现。

# PKU Lv9 数组范围审计（2026-11-23）

已读取[官方总规范](https://github.com/pku-minic/online-doc/blob/master/docs/lv9-array/README.md)、[一维数组](https://github.com/pku-minic/online-doc/blob/master/docs/lv9-array/1d-array.md)、[多维数组](https://github.com/pku-minic/online-doc/blob/master/docs/lv9-array/nd-array.md)、[数组参数](https://github.com/pku-minic/online-doc/blob/master/docs/lv9-array/array-param.md)及[测试](https://github.com/pku-minic/online-doc/blob/master/docs/lv9-array/testing.md)。Git blob依次2be87de94e15245b21755db94a2d14cf9ad5633e、30f8a355032c9ceb05f4d4b07cb4ef29ef539e29、4b014ce9042d7a75b55644b5f2cd26ac1ab0baa9、379b2cd7d25d6cb5f12c93b6f9518e8573825ffb、f24241bdcc49655bb0d290a52312bf753950eb15。

Lv8最终验收后建立独立edidada/lv9-array和workflow。当前尚未建立Lv9分支或实现数组；本文件只定义完整范围。

AST需维度列表、递归初始化器、任意索引左值、首维省略的数组形参和后续常量维度。维度表达式编译期求非负值并检查尺寸乘法/目标地址溢出。数组const表示只读内存，不把常量数组解引用当标量编译期常量；标量与数组/指针不可互换。局部初始化允许运行期表达式，全局及const初始化必须恒定；全局缺省全0，显式部分初始化补0，局部未初始化保持未定义。

多维初始化必须遵循SysY子数组边界，不能只把数字无条件展平：{{},{3,4},5,6}及{1,2,{3},5}需要正确补0；遇嵌套列表按当前对齐所对应最长子数组递归，未对齐或过多初始化报错。官方说明a[2][3][4]={1,2,3,4,{5},{6},{7,8}}的布局，及int[2][2][2]={{},1,{}}非法；以独立C参考和逐元素/校验和验证，不能只测首元素。

Koopa使用嵌套数组类型、global aggregate/zeroinit、局部alloc及元素store、getelemptr和getptr。RV32类型大小与指针宽度固定4，布局按行主序/子数组步长计算；全局.data/.zero/.word，局部数组空间不能与指针临时值/出参区/ra重叠。大数组偏移和帧调整不能假定12位立即数。每轮局部初始化须执行，不能因alloc入口提升漏掉初始化。

数组形参接地址，允许a[1]子数组退化传给一维参数，首个索引用getptr、后续用getelemptr；实参剩余维度必须匹配。参数可修改原数组，const限制应保持，递归与超8参中数组地址遵循同一ABI。实际getarray/putarray运行时I/O也须验证，不能只保留decl却不支持调用。

全部实验仅Actions：官方Lv9两模式及不指定章节的全套两模式，保留所有旧自有回归；新增GCC参考一/多维/全局/局部/const/部分与混合初始化、数组参数/子数组/别名修改、递归/超8参/大帧、实际getarray/putarray输入输出。比较完整i32/逐字节stdout、sp/12保存寄存器和对齐；步长/地址/补零故意破坏负例须被拒绝。数组越界未定义行为不作为合法正例。最终报告HEAD再次CI并归档原始文本/源码SHA256、结果和catalog。Ruby/Java/cs61b-fa26跳过，全目标active。
