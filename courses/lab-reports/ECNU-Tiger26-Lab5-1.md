# ECNU Tiger 26sp Lab5-1：逃逸、帧及IR公开验收

2026-11-07，最终提交`6f6bd440a590ccc8631c5ca51df03b15ee55408f`，分支`edidada/lab5-1`，独立`.github/workflows/lab5-1.yml`。[最终Actions](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42380946883)成功，报告提交后的HEAD再次Release构建、运行并下载产物77/77；本地/远端/run SHA一致。工作区D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab5-1。本地没有编译、运行实验或模拟器。

## 实现

承接本人Lab4词法/语法/语义代码，保留Lab5新增接口。逃逸分析按函数深度判断捕获；初始化器与for上下界使用外层环境，let和参数遮蔽正确入出作用域。帧实现逃逸内存与非逃逸临时寄存器、前六形参寄存器和后续栈参数、view shift、callee-save和outgoing空间。虚拟FP为入口RSP，FrameSize按16k+8保证调用前对齐。按仓库NewLevel约定，内部隐藏静态链位于参数尾部。

IR补齐Ex/Nx/Cx及回填、条件短路、顺序/赋值/循环/break、INT_MAX终止边界、记录/数组与引用相等、字符串比较和函数调用、类型及互递归声明、跨多层静态链。外部helper使用init_array/alloc_record/string_equal等运行时命名。

## 远端验证

| 类别 | 数量 | 证据范围 |
| --- | ---: | --- |
| 原始逃逸AST | 17 | 逐字匹配原refs-part1，编译并执行翻译入口 |
| 原始程序输出 | 20 | 16普通程序及merge的4组标准输入，按原diff -w -B容差比较 |
| 独立严格IR执行 | 30 | 解释生成tree/ProcFrag，不执行源AST；检查stdout/返回值与0次未映射读 |
| 语义拒绝 | 8 | 未绑定、跨函数break、只读循环变量、类型/参数错误等在语义阶段拒绝 |
| 帧布局 | 1 | 覆盖形参搬移/栈偏移、局部独立、outgoing最大值和调用前对齐 |
| 原qsort严格边界 | 1 | 严格模式必须拒绝原程序未映射读取 |

所有77项通过；test_lex/test_parse/test_semant/test_translate、IR及帧测试均完成Release构建。原testdata、grade.sh和lab5_test解释器与上游Git blob一致，没有改动参考结果。[完整JSON](ECNU-Tiger26-Lab5-1-results.json)、[失败及修复历史](ECNU-Tiger26-Lab5-1-history.json)、[最终分支证据](ECNU-Tiger26-final-ci.json)。

## 官方qsort内存边界

原程序在判定left<right之前执行key=list[left]，递归边界出现一次未使用的list[16]读取。原StateTable.load_mem对未映射地址返回0xbaadbeef；独立IR解释器默认严格拒绝，因此新增官方输出检查首次75/76。现仅对官方输出显式启用同一内存策略并记录次数：qsort恰好1次，其他官方程序0次；30自建有效程序仍严格且必须0次，另要求原qsort在严格模式报错。此为原运行时语义的明确适配，不是越界安全证明。

Lab5-1只验收逃逸/帧/IR，不代表原生x86代码生成、完整运行时或Lab5-2/6完成。string_compare和完整字符串库当前由IR测试运行时验证，后端仍需实现相应能力。本项目仍为不同学校补充材料，不替换SJTU当期starter，不减少20门未确认来源数，也不加入83门主课程的63项记录。

## 下一阶段

Lab5-2独立工作区已从上游d2aeaa89a8efddf713d09bac4dcfb187e6bfb3d8建立：D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab5-2，分支edidada/lab5-2。仅完成准备，指令选择/后端未实现。
