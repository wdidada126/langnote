# llvm

@wdidada126 ➜ /workspaces/github_codespaces_compile (zig/zig/linux/0_15_2) $ tar -xJf LLVM-20.1.8-Linux-X64.tar.xz 
@wdidada126 ➜ /workspaces/github_codespaces_compile (zig/zig/linux/0_15_2) $ cd LLVM-20.1.8-Linux-X64/
@wdidada126 ➜ /workspaces/github_codespaces_compile/LLVM-20.1.8-Linux-X64 (zig/zig/linux/0_15_2) $ find . -name "liblld*"
./lib/liblldWasm.a
./lib/liblldb.so.20.1.8
./lib/liblldbIntelFeatures.so.20.1
./lib/liblldCommon.a
./lib/liblldCOFF.a
./lib/liblldbIntelFeatures.so
./lib/liblldb.so
./lib/liblldMinGW.a
./lib/liblldb.so.20.1
./lib/liblldELF.a
./lib/liblldMachO.a

 dpkg -L libclang-cpp20-dev 
/.
/usr
/usr/lib
/usr/lib/llvm-20
/usr/lib/llvm-20/lib
/usr/lib/x86_64-linux-gnu
/usr/share
/usr/share/doc
/usr/share/doc/libclang-cpp20-dev
/usr/share/doc/libclang-cpp20-dev/changelog.Debian.gz
/usr/share/doc/libclang-cpp20-dev/copyright
/usr/lib/llvm-20/lib/libclang-cpp.so
/usr/lib/llvm-20/lib/libclang-cpp20.so
/usr/lib/x86_64-linux-gnu/libclang-cpp20.so


zigger编译
liblldCOFF.so


triton
zigger
都依赖llvm

## llvm
https://llvm.org/docs/tutorial/MyFirstLanguageFrontend/index.html

https://github.com/Hanseltu/kaleidoscope-tutorial

llvm win预编译库文件clang+llvm-18.1.8-x86_64-pc-windows-msvc.tar.xz
需要手动设置libxml2库文件

## 代码对应llvm版本很老的
https://llvm.gnu.ac.cn/docs/GettingStartedTutorials.html

主要还是企业的推动，基中最大的是苹果和谷歌。苹果发起了建立在llvm后端之上的clang前端项目。同时也给llvm社区大量的捐款和贡献代码，让llvm项目从此起飞。苹果发起clang项目的原因是之前的xcode集成的GCC编译器非常难以适应xcode的需求，苹果期望在xcode前端构建非常复杂的代码分析和性能分析工具，但是GCC主要还是因适配Linux系统而设计的编译器，同时因为GPL协议让苹果把编译器部分代码集成到接口与IDE进行对接过程中会遇到严重的协议问题，因此苹果发起了clang项目同时组织了大量的研发力量对整个llvm社区提供代码，可以查看当时的社区邮件，cfe社区可以说是因苹果而兴起。之后谷歌深度参与进来，谷歌的贡献主要在后端和系统特性的加入，比如并行优化器，运行时动态profile的xray等等。目前从架构上看llvm体系远比GCC现代得多，整个Linux和BSD的内核和工具编译都在逐渐切换到llvm上。

在macOS和FreeBSD系统中，C标准库的实现有所不同，但它们都遵循C标准，提供了标准C库的功能。

macOS系统
在macOS系统中，C标准库的实现通常与Xcode开发环境紧密相关。Xcode是Apple提供的集成开发环境（IDE），它包括了Clang编译器和LLVM工具链，以及针对macOS优化的C/C++标准库。对于C标准库，macOS使用的是基于LLVM项目的一部分，特别是与Clang编译器紧密集成的C标准库实现。然而，具体实现细节可能因macOS版本而异，且Apple可能会使用自己的定制版本来优化性能和兼容性。

FreeBSD系统
在FreeBSD系统中，C标准库的实现通常是GNU C Library（glibc）的一个替代品，因为glibc主要是为基于GNU/Linux的系统设计的。FreeBSD使用自己的C标准库实现，如libc，它提供了与标准C库兼容的API，但针对FreeBSD系统进行了优化。libc是FreeBSD操作系统的基础组件之一，它提供了广泛的系统调用接口和C标准库函数，支持FreeBSD系统的稳定运行和应用程序的开发。

总结
macOS：使用基于LLVM项目的C标准库实现，与Xcode开发环境紧密集成。
FreeBSD：使用自己的C标准库实现，如libc，针对FreeBSD系统进行了优化。
需要注意的是，虽然这些系统使用不同的C标准库实现，但它们都遵循C标准，提供了标准C库的功能，因此开发者可以编写可移植的C语言程序，并在这些系统上进行编译和运行。然而，在实际开发中，可能还需要注意不同系统之间的细微差别，如系统调用、线程库、网络库等方面的差异，以确保程序的兼容性和稳定性。


Clang（一个C/C++/Objective-C编译器）、LLVM（编译器和工具链技术的核心库）、LLDB（一个调试器）、libclc（OpenCL的C库）、libcxx（一个C++标准库）、libcxxabi（一个C++ ABI库）、libunwind（一个用于确定函数调用关系的库）、lld（一个链接器）等。

https://github.com/llvm/llvm-project/blob/d76a1233f7d7923d056a53cfa6f89735e9cda86e/libcxx/include/__memory/shared_ptr.h#L833


clang是前端

谷歌跟苹果在维护
苹果是因为oc

谷歌因为提案没进去，所以没有向以前投入资源

非常希望在有生之年能看懂v8
回复: 易读不是大部分项目的追求……
不过，话说回来，LLVM的libc++可读性是相当好的，至少比GCC和MSVC的标准库实现容易理解多了。

brew install llvm

If you need to have llvm first in your PATH, run:
  echo 'export PATH="/usr/local/opt/llvm/bin:$PATH"' >> /Users/ibqo/.bash_profile

For compilers to find llvm you may need to set:
  export LDFLAGS="-L/usr/local/opt/llvm/lib"
  export CPPFLAGS="-I/usr/local/opt/llvm/include"

LLVM编译器实战教程 第二版

一步步掌握LLVM
https://www.zhihu.com/column/c_1250484713606819840

Swift官方就是用llvm，在LLVM IR上面也有一层SIR的东西。毕竟两个的爹都是Apple。感觉llvm以后要一统江湖啊，原先每个编译器企业自己做技术栈，以后估计都要整合到llvm的框架里了。

http://releases.llvm.org/8.0.0/docs/CMake.html

mac

```shell
/Users/ibqo/mybuilddir
cmake -version
cmake --build .
cmake -DLLVM_BUILD_EXAMPLES=ON ../llvm-8.0.0.src

$ cmake -DCMAKE_INSTALL_PREFIX=/usr/local/llvm -P cmake_install.cmake
```

编译

带example

归功于整个AI产业吧，目前AI芯片需要大量编译器背景的人，同时AI框架也是很多采用LLVM，需要有编译器背景的人。另外，在安全，区块链，数据库等很多行业都开始采用LLVM，所以这是做编译器，尤其是LLVM的人，很好的一个时机
知乎 蓝色 阿里巴巴

llvm支持的后端有：

添加后端

https://www.zhihu.com/question/315440674/answer/683641589

LLVM从一个学术研究项目进化成C、C++和Objective C编译器的通用后端。成功的关键是性能和适应能力，两者都得益于LLVM独特的设计和实现。
传统的编译器架构为：
Source Code -> [ Frontend & Optimizer & Backend ] -> Machine Code
对比，LLVM的架构为：
Source Code @ x -> [ x Frontend ] -> [ LLVM Optimizer @ IR ] -> [ LLVM m Backend ] -> Machine Code @ m
其中，x为C/C++, Objcect C等多种语言；m为x86，PowerPC，ARM等多种CPU架构。

不同的前端后端使用统一的中间代码LLVM Intermediate Representation (LLVM IR)
优化阶段是一个通用的阶段，它针对的是统一的LLVM IR，和具体语言无关；
扩展性好：如果需要支持一种新的编程语言，那么只需要实现一个新的前端；如果需要支持一种新的硬件设备，那么只需要实现一个新的后端


## 源代码

llvm-project
https://github.com/llvm/llvm-project


https://libcxx.llvm.org/BuildingLibcxx.html

git clone https://gitcode.com/pollyduan/llvm-project.git

https://gitcode.com/pollyduan/llvm-project/overview

### 源代码编译

git clone -b llvmorg-17.0.6 https://gitcode.com/pollyduan/llvm-project.git
cd llvm-project
mkdir build && cd build
cmake -DLLVM_ENABLE_PROJECTS=clang -DCMAKE_BUILD_TYPE=Release -G "Unix Makefiles" ../llvm
make -j5

## releases/version/版本

https://releases.llvm.org/

版本号 发布日期
LLVM
22 2026.02
21.1.5 2025-11-04
21.1.0 2025-08-26
20.1.0 2025-03-04
19.1.1 2024-10-01
19.1.0 2024-09-17
19.1.0-rc1 2024-07-26
18.1.8 2024-06-20
18.1.7 2024-06-06
18.1.6 2024-05-18
18.1.5 2024-05-02
18.1.4 2024-04-17
18.1.3 2024-04-04
18.1.2 2024-03-19
18.1.1 2024-03-08
18.1.0 2024-03-05
17.0.6 2023-11-28
17.0.5 2023-11-14
17.0.4 2023-10-31
17.0.3 2023-10-17
17.0.2 2023-10-03
17.0.1 2023-09-09
16.0.6 2023-06-13
16.0.5 2023-06-02
16.0.4 2023-05-16
16.0.3 2023-05-03
16.0.2 2023-04-19
16.0.1 2023-04-05
16.0.0 2023-03-17
15.0.7 2023-01-12
15.0.6 2022-11-29
15.0.5 2022-11-16
15.0.4 2022-11-02
15.0.3 2022-10-18
15.0.2 2022-10-04
15.0.1 2022-09-20
15.0.0 2022-09-06
14.0.6 2022-06-24
14.0.5 2022-06-10
14.0.4 2022-05-24
14.0.3 2022-04-29
14.0.2 2022-04-26
14.0.1 2022-04-12
14.0.0 2022-03-25
13.0.1 2022-02-07
13.0.0 2021-10-04
12.0.1 2021-07-08
12.0.0 2021-04-14
11.1.0 2021-02-25
11.0.1 2021-01-14
11.0.0 2020-10-12
10.0.1 2020-08-06
10.0.0 2020-03-24
9.0.1 2019-12-20
9.0.0 2019-09-19
8.0.1 2019-07-19
7.1.0 2019-05-10
8.0.0 2019-03-20
7.0.1 2018-12-21
7.0.0 2018-09-19
6.0.1 2018-07-05
5.0.2 2018-05-16
6.0.0 2018-03-08
5.0.1 2017-12-21
5.0.0 2017-09-07
4.0.1 2017-07-04
4.0.0 2017-03-13
3.9.1 2016-12-23
3.9.0 2016-09-02
3.8.1 2016-07-11
3.8.0 2016-03-08
3.7.1 2016-01-05
3.7.0 2015-09-01
3.6.2 2015-07-16
3.6.1 2015-05-26
3.5.2 2015-04-02
3.6.0 2015-02-27
3.5.1 2015-01-20
3.5.0 2014-09-03
3.4.2 2014-06-19
3.4.1 2014-05-07
3.4 2014-01-02
3.3 2013-06-17
3.2 2012-12-20
3.1 2012-05-22
3.0 2011-12-01
2.9 2011-04-06
2.8 2010-10-05
2.7 2010-04-27
2.6 2009-10-23
2.5 2009-03-02
2.4 2008-11-09
2.3 2008-06-09
2.2 2008-02-11
2.1 2007-09-26
2.0 2007-05-23
1.9 2006-11-19
1.8 2006-08-09
1.7 2006-04-20
1.6 2005-11-08
1.5 2005-05-18
1.4 2004-12-09
1.3 2004-08-13
1.2 2004-03-19
1.1 2003-12-17
1.0 2003-10-24

## 按照年份的更新历史

近几年 LLVM 生态的主线非常清晰：一是发布节奏稳定为约半年一个大版本（.0 版本加若干 .x 修补版），自 2020 年的 10.0 到 2025 年的 21.1 基本按期兑现；二是项目治理上由 LLVM Foundation 主导、以单仓库 llvm-project（GitHub llvm/llvm-project）统一管理 LLVM/Clang/MLIR/Flang/lld/libc++ 等子项目，苹果、谷歌、AMD、Arm、Intel、索尼等企业仍是主要贡献者；三是技术重心从传统 CPU 优化扩展到异构计算（OpenMP target offload、AMDGPU/NVPTX/SPIR-V/DirectX 后端）与 MLIR 多层 IR，同时 IR 本身完成 opaque 指迁移与新 Pass Manager 替换。

### 2020
- 10.0.0（2020-03）：C++20 协程/概念等支持继续打磨；AMDGPU、NVPTX 等 GPU 后端增强；视觉上大量 IR 基础设施优化启动。
- 11.0.0（2020-10）：OpenMP target offload 显著增强（可生成到 NVPTX、AMDGPU 目标）；Clang 继续提高 C++20 一致性，调试信息（DWARF5/调试设施）继续完善。
### 2021
- 12.0.0（2021-04）：新一代 libomptarget/offload 架构改进，AMDGPU 的 OpenMP offload 进入可用状态。
- 13.0.0（2021-10）：New Pass Manager 成为 opt 优化管线默认；Flang 作为 LLVM 子项目首次纳入正式发布；Clang 的 C++20 模块实现继续完善。
### 2022
- 14.0.0（2022-03）：Flang 首次能编译部分真实 Fortran 程序；OpenMP 主机与设备 offload 能力持续增强。
- 15.0.0（2022-09）：New Pass Manager 成为 clang 优化管线默认；opaque 指针（typed pointer 弃用迁移）全面推进。
### 2023
- 16.0.0（2023-03）：Clang 默认语言标准改为 C++17（gnu++17）；OpenMP target 代码生成与 GPU 后端继续增强。
- 17.0.0（2023-09）：新增实验性 SPIR-V 与 DirectX (DXIL) 后端；typed pointer 彻底移除，IR 全面 opaque 化。
### 2024
- 18.1.0（2024-03）：优化器质量与编译速度提升（如新增 dedicated if-conversion 流水线）；KCFI 类安全特性扩展到 x86。
- 19.1.0（2024-09）：AMDGPU/NVPTX 后端与 SPIR-V、DirectX 后端继续演进，OpenMP offload 与向量化改进。
### 2025
- 20.1.0（2025-03）：SPIR-V 后端转为正式 target（面向 OpenCL/SYCL 一致性）；Clang 补齐 C23（如 N3029 改进的普通枚举）并启动 C2y 工作。
- 21.1.0（2025-08）：IR 变更（nocapture 让位 captures(none)、移除常数表达式 mul、澄清 callbr 语义）；AMDGPU COV6/GFX1250、AArch64 execute-only；Clang 21 开始支持 C++2c 与 C2y 早期特性（如 P2719R5 类型感知分配函数），Intel AVX10 仅保留 512 位。
- 22.x：按半年节奏推进的 2026 年版本（llvm.md 上方版本表记 2026.02）。

## 版本 知识点 论文

论文情况：LLVM 最核心的历史论文是 Chris Lattner 与 Vikram Adve 的 "LLVM: A Compilation Framework for Lifelong Program Analysis & Transformation"（CGO 2004），这是 LLVM 架构与 SSA IR 的奠基文献；2026 年 7 月 Adve 与 Lattner 又在 Communications of the ACM 发表回顾性文章 "The LLVM Compiler Infrastructure"。MLIR 的代表性论文为 "MLIR: Scaling Compiler Infrastructure for Domain Specific Computation"（Lattner、Amini、Bondhugula、Cohen 等，CGO 2021，DOI 10.1109/CGO51591.2021.9370308），其主张是"面向领域特定计算的多层可扩展编译基础设施"，主要用于 ML/AI、张量与异构硬件（谷歌 TensorFlow 生态），不宜概括为 SDL/IoT 取向；关于"某作者在 OOPSLA 2012 的 LLVM 论文"，未能检索到可确认的对应文献（OOPSLA 2012 无 LLVM 架构经典论文），故不采信。

- LLVM IR（SSA 形式）-> 全程以单赋值 SSA 表示，phi 节点承载 use-def 关系，类型系统支撑布局与验证 -> Cytron 等，"Efficiently Computing Static Single Assignment Form and the Control Dependence Graph"，TOPLAS 1991（对应 POPL 1989 会议版）。
- Passes/PassManager -> 以 Analysis/Pass 缓存与依赖管理组织优化管线，新版（NPM）显式声明依赖并缓存分析结果 -> Lattner & Adve，CGO 2004（基础设施设计思想的直接延续）。
- MLIR dialect -> 用可自定义 operation/type 的多层 IR（dialect） 在不同抽象层渐进 lowering -> Lattner 等，"MLIR: Scaling Compiler Infrastructure for Domain Specific Computation"，CGO 2021（Halide 相关的经典其实是 Ragan-Kelley 等 SIGGRAPH 2012 论文，CGO 2021 的 Halide 组合论文标题另有出处，引用 MLIR CGO 2021 更稳妥）。
- Codegen（指令选择与寄存器分配）-> SelectionDAG/GlobalISel 两条指令选择路径，寄存器分配基于 liveness/PBQP -> 代表论文 Poletto & Sarkar，"Linear Scan Register Allocation"，PLDI 1999（LLVM 早期线性扫描分配的算法基础）。
- clang AST 与诊断 -> 前端先行生成精细 AST 与 SourceLocation，再驱动诊断/重写与 libclang 工具 -> 无单一经典论文，以官方 Clang Internal Manual（架构文档）与 CGO 2004 论文的协同叙述为准，如实注明。
 综上所述，LLVM 的知识体系以 CGO 2004 论文为起点、以 Cytron SSA 与 MLIR CGO 2021 为两翼，版本演进文档（releases.llvm.org）是其"活论文"。