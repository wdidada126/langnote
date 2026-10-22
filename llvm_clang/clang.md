# clang warn
## apple clang
这是一个很好的问题！确实存在多个 Clang 版本，这主要是由于不同的发布渠道和定制需求。让我详细解释：

1. 两个 Clang 的来源

1.1 LLVM 官方 Clang

# LLVM 官方发布的 Clang
clang version 5.0.0 (tags/RELEASE_500/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix


特点：
• 上游版本：来自 LLVM 官方项目

• 功能完整：包含所有标准功能

• 更新及时：跟随 LLVM 发布周期

• 跨平台：支持所有主流操作系统

1.2 Apple Clang

# Apple 定制的 Clang
Apple clang version 9.0.0 (clang-900.0.39.2)
Target: x86_64-apple-darwin17.3.0
Thread model: posix


特点：
• Apple 定制：基于 LLVM Clang 但深度定制

• macOS 集成：与 Xcode 和 macOS 深度集成

• 版本滞后：通常比上游版本旧

• Apple 特定功能：包含 macOS/iOS 特定扩展

2. 版本差异的原因

2.1 发布周期不同


时间线示例：
2017年9月: LLVM Clang 5.0 发布
2017年12月: Apple Clang 9.0 发布（基于 Clang 4.0）


Apple Clang 版本号策略：
• 使用独立的版本号体系

• 数字通常比对应的上游版本大

• 反映在 Xcode 中的版本

2.2 对应关系表

Apple Clang 版本 基于的 LLVM Clang Xcode 版本 发布时间

Apple Clang 9.0 Clang 4.0 Xcode 9.0 2017年9月

Apple Clang 9.1 Clang 5.0 Xcode 9.3 2018年3月

Apple Clang 10.0 Clang 6.0 Xcode 10.0 2018年9月

Apple Clang 11.0 Clang 8.0 Xcode 11.0 2019年9月

3. 功能差异

3.1 标准支持差异

// LLVM Clang 5.0 可能支持 C++17 的更多特性
#include <variant>
#include <optional>

// Apple Clang 9.0 可能缺少某些新特性
// 可能不支持 std::variant 或需要特殊标志


3.2 Apple 特定扩展

// 只有 Apple Clang 支持的特性
#import <Foundation/Foundation.h>  // Objective-C
@import UIKit;                     // 模块导入

// Apple 特定的属性
__attribute__((availability(macosx, introduced=10.13)))
void appleSpecificAPI();


3.3 诊断信息差异

// LLVM Clang 可能有更详细的错误信息
error: no matching function for call to 'foo'

// Apple Clang 可能有不同的诊断格式
No viable conversion from 'int' to 'string'


4. 如何检查和管理多个 Clang

4.1 查看系统上的 Clang

# 查看所有可用的 Clang
which -a clang
which -a clang++

# 查看版本信息
clang --version
/usr/bin/clang --version  # Apple Clang
/usr/local/bin/clang --version  # 可能安装的 LLVM Clang


4.2 macOS 上的典型布局

# Apple 系统 Clang（随 Xcode 安装）
/usr/bin/clang
/usr/bin/clang++

# 手动安装的 LLVM Clang（通过 Homebrew 等）
/usr/local/opt/llvm/bin/clang
/usr/local/bin/clang


4.3 使用 Homebrew 管理多个版本

# 安装最新 LLVM Clang
brew install llvm

# 链接到 PATH
echo 'export PATH="/usr/local/opt/llvm/bin:$PATH"' >> ~/.zshrc

# 验证版本
clang --version  # 现在使用 LLVM Clang


5. 实际影响和选择建议

5.1 编译标志差异

# LLVM Clang 5.0 可能支持
clang -std=c++17 -stdlib=libc++ main.cpp

# Apple Clang 9.0 可能需要不同标志
clang -std=c++1z -stdlib=libc++ main.cpp


5.2 库依赖差异

# CMake 中需要处理版本差异
cmake_minimum_required(VERSION 3.10)
project(MyProject)

# 检查 Clang 版本
if(CMAKE_CXX_COMPILER_ID MATCHES "Clang")
    if(CMAKE_CXX_COMPILER_VERSION VERSION_GREATER_EQUAL 5.0)
        set(HAVE_CXX17 true)
    elseif(APPLE AND CMAKE_CXX_COMPILER_VERSION VERSION_GREATER_EQUAL 9.0)
        # Apple Clang 9.0 基于 Clang 4.0，C++17 支持有限
        set(HAVE_CXX17 false)
    endif()
endif()


5.3 跨平台开发建议

# 更好的跨平台 CMake 配置
set(CMAKE_CXX_STANDARD 14)  # 使用广泛支持的 C++14
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 根据编译器能力设置特性
include(CheckCXXCompilerFlag)
check_cxx_compiler_flag("-std=c++17" HAS_CXX17)
if(HAS_CXX17)
    target_compile_options(my_target PRIVATE -std=c++17)
endif()


6. 具体技术差异

6.1 默认标准库

# LLVM Clang 通常使用 libc++
clang -stdlib=libc++

# Apple Clang 强制使用 libc++（macOS）
# 无法选择其他标准库


6.2 目标平台支持

# LLVM Clang 支持更多目标
clang -target x86_64-pc-linux-gnu
clang -target aarch64-linux-gnu

# Apple Clang 主要针对 Apple 平台
clang -target x86_64-apple-macosx10.13
clang -target arm64-apple-ios11.0


6.3 调试信息格式

# LLVM Clang 默认 DWARF
clang -g main.cpp

# Apple Clang 使用特殊的调试格式
clang -g -fdebug-info-for-profiling main.cpp


7. 如何选择使用哪个 Clang

7.1 开发环境设置

# 在 ~/.zshrc 或 ~/.bashrc 中设置
# 优先使用 Homebrew 安装的 LLVM Clang
export PATH="/usr/local/opt/llvm/bin:$PATH"
export CC=clang
export CXX=clang++

# 或者明确指定
export CC=/usr/local/opt/llvm/bin/clang
export CXX=/usr/local/opt/llvm/bin/clang++


7.2 项目特定配置

# Makefile 示例
ifeq ($(shell uname),Darwin)
    # macOS 使用系统 Clang 或指定路径
    ifeq ($(shell which /usr/local/opt/llvm/bin/clang),)
        CC = clang
    else
        CC = /usr/local/opt/llvm/bin/clang
    endif
else
    CC = clang
endif


8. 总结

为什么有两个 Clang？

1. 发布渠道不同：
   • LLVM Clang：上游官方版本

   • Apple Clang：Apple 定制版本

2. 目标平台不同：
   • LLVM Clang：跨平台通用

   • Apple Clang：专注于 Apple 生态系统

3. 功能集差异：
   • LLVM Clang：标准功能完整

   • Apple Clang：包含 Apple 特定扩展

选择建议：
• macOS 开发：通常使用 Apple Clang（Xcode 集成）

• 跨平台项目：考虑使用 LLVM Clang

• 需要最新特性：安装 LLVM Clang

• 生产环境：匹配目标平台的编译器版本

理解这些差异有助于在不同环境中做出正确的编译器选择。
## doc
apt search clang

```shell
clang/bionic-updates 1:6.0-41~exp5~ubuntu1 amd64
  C, C++ and Objective-C compiler (LLVM based)

clang-10/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  C, C++ and Objective-C compiler

clang-10-doc/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 all
  C, C++ and Objective-C compiler - Documentation

clang-10-examples/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  Clang examples

clang-3.9/bionic 1:3.9.1-19ubuntu1 amd64
  C, C++ and Objective-C compiler (LLVM based)

clang-3.9-doc/bionic 1:3.9.1-19ubuntu1 all
  C, C++ and Objective-C compiler (LLVM based) - Documentation

clang-3.9-examples/bionic 1:3.9.1-19ubuntu1 amd64
  Clang examples

clang-4.0/bionic 1:4.0.1-10 amd64
  C, C++ and Objective-C compiler

clang-4.0-doc/bionic 1:4.0.1-10 all
  C, C++ and Objective-C compiler - Documentation

clang-4.0-examples/bionic 1:4.0.1-10 amd64
  Clang examples

clang-5.0/bionic 1:5.0.1-4 amd64
  C, C++ and Objective-C compiler

clang-5.0-doc/bionic 1:5.0.1-4 all
  C, C++ and Objective-C compiler - Documentation

clang-5.0-examples/bionic 1:5.0.1-4 amd64
  Clang examples

clang-6.0/bionic 1:6.0-1ubuntu2 amd64
  C, C++ and Objective-C compiler

clang-6.0-doc/bionic 1:6.0-1ubuntu2 all
  C, C++ and Objective-C compiler - Documentation

clang-6.0-examples/bionic 1:6.0-1ubuntu2 amd64
  Clang examples

clang-7/bionic-updates 1:7-3~ubuntu0.18.04.1 amd64
  C, C++ and Objective-C compiler

clang-7-doc/bionic-updates 1:7-3~ubuntu0.18.04.1 all
  C, C++ and Objective-C compiler - Documentation

clang-7-examples/bionic-updates 1:7-3~ubuntu0.18.04.1 amd64
  Clang examples

clang-8/bionic-updates,bionic-security 1:8-3~ubuntu18.04.2 amd64
  C, C++ and Objective-C compiler

clang-8-doc/bionic-updates,bionic-security 1:8-3~ubuntu18.04.2 all
  C, C++ and Objective-C compiler - Documentation

clang-8-examples/bionic-updates,bionic-security 1:8-3~ubuntu18.04.2 amd64
  Clang examples

clang-9/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 amd64
  C, C++ and Objective-C compiler

clang-9-doc/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 all
  C, C++ and Objective-C compiler - Documentation

clang-9-examples/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 amd64
  Clang examples

clang-format/bionic-updates 1:6.0-41~exp5~ubuntu1 amd64
  Tool to format C/C++/Obj-C code

clang-format-10/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  Tool to format C/C++/Obj-C code

clang-format-3.9/bionic 1:3.9.1-19ubuntu1 amd64
  Tool to format C/C++/Obj-C code

clang-format-4.0/bionic 1:4.0.1-10 amd64
  Tool to format C/C++/Obj-C code

clang-format-5.0/bionic 1:5.0.1-4 amd64
  Tool to format C/C++/Obj-C code

clang-format-6.0/bionic 1:6.0-1ubuntu2 amd64
  Tool to format C/C++/Obj-C code

clang-format-7/bionic-updates 1:7-3~ubuntu0.18.04.1 amd64
  Tool to format C/C++/Obj-C code

clang-format-8/bionic-updates,bionic-security 1:8-3~ubuntu18.04.2 amd64
  Tool to format C/C++/Obj-C code

clang-format-9/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 amd64
  Tool to format C/C++/Obj-C code

clang-tidy/bionic-updates 1:6.0-41~exp5~ubuntu1 amd64
  clang-based C++ linter tool

clang-tidy-10/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  clang-based C++ linter tool

clang-tidy-3.9/bionic 1:3.9.1-19ubuntu1 amd64
  clang-based C++ linter tool

clang-tidy-4.0/bionic 1:4.0.1-10 amd64
  clang-based C++ linter tool

clang-tidy-5.0/bionic 1:5.0.1-4 amd64
  clang-based C++ linter tool

clang-tidy-6.0/bionic 1:6.0-1ubuntu2 amd64
  clang-based C++ linter tool

clang-tidy-7/bionic-updates 1:7-3~ubuntu0.18.04.1 amd64
  clang-based C++ linter tool

clang-tidy-8/bionic-updates,bionic-security 1:8-3~ubuntu18.04.2 amd64
  clang-based C++ linter tool

clang-tidy-9/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 amd64
  clang-based C++ linter tool

clang-tools/bionic-updates 1:6.0-41~exp5~ubuntu1 amd64
  clang-based tools

clang-tools-10/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  clang-based tools for C/C++ developments

clang-tools-4.0/bionic 1:4.0.1-10 amd64
  clang-based tools for C/C++ developments

clang-tools-5.0/bionic 1:5.0.1-4 amd64
  clang-based tools for C/C++ developments

clang-tools-6.0/bionic 1:6.0-1ubuntu2 amd64
  clang-based tools for C/C++ developments

clang-tools-7/bionic-updates 1:7-3~ubuntu0.18.04.1 amd64
  clang-based tools for C/C++ developments

clang-tools-8/bionic-updates,bionic-security 1:8-3~ubuntu18.04.2 amd64
  clang-based tools for C/C++ developments

clang-tools-9/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 amd64
  clang-based tools for C/C++ developments

clangd-10/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  Language server that provides IDE-like features to editors

clangd-9/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 amd64
  Language server that provides IDE-like features to editors

elpa-irony/bionic 1.2.0-4 all
  Emacs C/C++ minor mode powered by libclang

irony-server/bionic 1.2.0-4 amd64
  Emacs C/C++ minor mode powered by libclang (server)

libclang-10-dev/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  Clang library - Development package

libclang-3.9-dev/bionic 1:3.9.1-19ubuntu1 amd64
  clang library - Development package

libclang-4.0-dev/bionic 1:4.0.1-10 amd64
  clang library - Development package

libclang-5.0-dev/bionic 1:5.0.1-4 amd64
  clang library - Development package

libclang-6.0-dev/bionic 1:6.0-1ubuntu2 amd64
  clang library - Development package

libclang-7-dev/bionic-updates 1:7-3~ubuntu0.18.04.1 amd64
  clang library - Development package

libclang-8-dev/bionic-updates,bionic-security 1:8-3~ubuntu18.04.2 amd64
  Clang library - Development package

libclang-9-dev/bionic-updates,bionic-security 1:9-2~ubuntu18.04.2 amd64
  Clang library - Development package

libclang-common-10-dev/bionic-updates,bionic-security 1:10.0.0-4ubuntu1~18.04.2 amd64
  Clang library - Common development package

libclang-common-3.9-dev/bionic 1:3.9.1-19ubuntu1 amd64
  clang library - Common development package

libclang-common-4.0-dev/bionic 1:4.0.1-10 amd64
  clang library - Common development package

libclang-common-5.0-dev/bionic 1:5.0.1-4 amd64
  clang library - Common development package

libclang-common-6.0-dev/bionic 1:6.0-1ubuntu2 amd64
  clang library - Common development package
```

Clang daemon: Version of clion-clangd is 30, but expected version is 37

clang

clang++

```
clang -v
Apple clang version 11.0.0 (clang-1100.0.33.16)
Target: x86_64-apple-darwin19.6.0
Thread model: posix
InstalledDir: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin

clang -v
clang version 6.0.0-1ubuntu2 (tags/RELEASE_600/final)
Target: x86_64-pc-linux-gnu
Thread model: posix
InstalledDir: /usr/bin
Found candidate GCC installation: /usr/bin/../lib/gcc/x86_64-linux-gnu/7
Found candidate GCC installation: /usr/bin/../lib/gcc/x86_64-linux-gnu/7.3.0
Found candidate GCC installation: /usr/bin/../lib/gcc/x86_64-linux-gnu/8
Found candidate GCC installation: /usr/lib/gcc/x86_64-linux-gnu/7
Found candidate GCC installation: /usr/lib/gcc/x86_64-linux-gnu/7.3.0
Found candidate GCC installation: /usr/lib/gcc/x86_64-linux-gnu/8
Selected GCC installation: /usr/bin/../lib/gcc/x86_64-linux-gnu/8
Candidate multilib: .;@m64
Selected multilib: .;@m64
```

.clang-format

clang-format命令行工具，Clion支持

## 编译源码

cmake
make
zlib
python

```shell
git clone -b llvmorg-17.0.6 https://github.com/llvm/llvm-project.git
cd llvm-project
mkdir build && cd build
cmake -DLLVM_ENABLE_PROJECTS=clang -DCMAKE_BUILD_TYPE=Release -G "Unix Makefiles" ../llvm
make -j5
cd bin
ls
```

```shell
ls
FileCheck                    clang-scan-deps          llvm-diff                       llvm-min-tblgen                llvm-strings
UnicodeNameMappingGenerator  clang-tblgen             llvm-dis                        llvm-ml                        llvm-strip
amdgpu-arch                  count                    llvm-dlang-demangle-fuzzer      llvm-modextract                llvm-symbolizer
analyze-build                diagtool                 llvm-dlltool                    llvm-mt                        llvm-tapi-diff
apinotes-test                dsymutil                 llvm-dwarfdump                  llvm-nm                        llvm-tblgen
arcmt-test                   intercept-build          llvm-dwarfutil                  llvm-objcopy                   llvm-tli-checker
bugpoint                     llc                      llvm-dwp                        llvm-objdump                   llvm-undname
c-arcmt-test                 lli                      llvm-exegesis                   llvm-opt-fuzzer                llvm-windres
c-index-test                 lli-child-target         llvm-extract                    llvm-opt-report                llvm-xray
clang                        llvm-PerfectShuffle      llvm-gsymutil                   llvm-otool                     llvm-yaml-numeric-parser-fuzzer
clang++                      llvm-addr2line           llvm-ifs                        llvm-pdbutil                   llvm-yaml-parser-fuzzer
clang-17                     llvm-ar                  llvm-install-name-tool          llvm-profdata                  not
clang-ast-dump               llvm-as                  llvm-isel-fuzzer                llvm-profgen                   nvptx-arch
clang-check                  llvm-bcanalyzer          llvm-itanium-demangle-fuzzer    llvm-ranlib                    obj2yaml
clang-cl                     llvm-bitcode-strip       llvm-jitlink                    llvm-rc                        opt
clang-cpp                    llvm-c-test              llvm-jitlink-executor           llvm-readelf                   sancov
clang-diff                   llvm-cat                 llvm-lib                        llvm-readobj                   sanstats
clang-extdef-mapping         llvm-cfi-verify          llvm-libtool-darwin             llvm-reduce                    scan-build
clang-format                 llvm-config              llvm-link                       llvm-remark-size-diff          scan-build-py
clang-fuzzer-dictionary      llvm-cov                 llvm-lipo                       llvm-remarkutil                scan-view
clang-import-test            llvm-cvtres              llvm-lit                        llvm-rtdyld                    split-file
clang-linker-wrapper         llvm-cxxdump             llvm-locstats                   llvm-rust-demangle-fuzzer      verify-uselistorder
clang-offload-bundler        llvm-cxxfilt             llvm-lto                        llvm-sim                       yaml-bench
clang-offload-packager       llvm-cxxmap              llvm-lto2                       llvm-size                      yaml2obj
clang-refactor               llvm-debuginfo-analyzer  llvm-mc                         llvm-special-case-list-fuzzer
clang-rename                 llvm-debuginfod          llvm-mca                        llvm-split
clang-repl                   llvm-debuginfod-find     llvm-microsoft-demangle-fuzzer  llvm-stress
```

## 社区

https://discord.com/invite/xS7Z362

https://llvm.org/docs/GettingStarted.html#getting-the-source-code-and-building-llvm

## releases/version/版本
同 llvm.md

## 按照年份的更新历史

Clang 与 LLVM 同仓库、同半年节奏发版："Clang x.y" 与 "LLVM x.y" 版本号一一对应，由 LLVM Foundation 治理下的 GitHub llvm/llvm-project 统一托管。近年演进主线有三条：语言标准上从 C++17/C++20 推进到 C++23 与 C23，并向 C++2c（C++26）、C2y 前置探索；工具生态上 clangd/clang-format/clang-tidy 随版本快速成熟，成为 IDE 服务器主流；同时编译器架构完成 New Pass Manager 与 opaque 指针迁移。此外社区中曾有 hipSYCL（后更名为 OpenSYCL/AdaptiveCpp）等基于 Clang/LLVM 的独立 SYCL 实现，属生态项目而非 LLVM 官方子项目。

### 2020
- Clang 10（2020-03)：协程/概念等 C++20 特性继续稳定（协程 TS 自 Clang 5.0 起实现，C++20 转正后逐步对齐标准）。
- Clang 11（2020-10）：C++20 支持（constexpr、模板等一致性）持续提升；调试信息设施完善。
### 2021
- Clang 12（2021-04）：整体 C++20 一致性大幅推进；语言与 ABI 细节修复。
- Clang 13（2021-10）：C++20 模块实现继续完善；clangd/clang-tidy 等配套工具能力增强。
### 2022
- Clang 14（2022-03）：落地 C23 扩展类型 `_BitInt`；继续 C++20 收尾与 C++2b 起步。
- Clang 15（2022-09）：C2x（后为 C23）支持增强，配套 clang-tidy 检查器持续增多。
### 2023
- Clang 16（2023-03）：默认语言标准改为 C++17（gnu++17）；C++23 支持大步推进。
- Clang 17（2023-09）：诊断与 constexpr 能力增强；clangd 补充在嵌提示（inlay hints）等 LSP 能力。
### 2024
- Clang 18（2024-03）：优化管线（New Pass Manager）完善，编译速度与代码质量提升。
- Clang 19（2024-09）：更多 C++ 特性与属性支持，诊断（如 lifetimebound 相关警告系列）继续细化。
### 2025
- Clang 20（2025-03）：补齐 C23（如 N3029 改进的普通枚举、N3030 枚举增强）并开始 C2y 工作。
- Clang 21（2025-08）：支持 C++2c（C++26）与 C2y 早期特性（P2719R5 类型感知分配函数、`__builtin_structured_binding_size` 等）；Intel AVX10 移除 256 位档。

## 版本 知识点 论文

论文情况：Clang 没有一篇独立的"Clang 论文"作为正典，其架构以官方文档（Clang 的 Internal Manual、"Clang - a C language family frontend for LLVM" 页面）为准；关于 Clang 最直接可引用的文献仍是 Lattner 与 Adve 的 "LLVM: A Compilation Framework for Lifelong Program Analysis & Transformation"（CGO 2004，其中说明了前端、IR、后端三段式设计）与 Lattner 等的 MLIR 论文（CGO 2021）。检索未发现"某作者在 OOPSLA 2012 发表 Clang/LLVM 架构论文"的可信证据，故不采信；如需引 SDL/IoT 类 MLIR 应用方向，需另行核实具体论文，MLIR 原始动机是 ML/张量与异构硬件编译。

- 前端三段式架构（词法/解析/语义 -> AST -> 降级为 IR）-> Clang 以库形态提供 parser、Sema、CodeGen，便于嵌入 IDE 与静态分析 -> Lattner & Adve，CGO 2004（含前端思想的系统性描述）。
- AST 与诊断 -> 精确 SourceLocation + 细粒度 AST 节点支撑高质量报错与重构工具（clang-tidy/clangd）-> 无单一经典论文，以 Clang Internal Manual 架构文档为准（如实在写，不虚构引文）。
- libclang 与工具化 -> 将编译器封装为 C API/工具库，驱动代码补全、重构与静态分析 -> 参考文献仍循 CGO 2004 主张的"重用编译器基础设施"理念。
- Sema/template 实例化 -> 两阶段查找与依赖表达式延迟实例化支撑 C++20/23/26 兼容层 -> 可引用 C++ 标准演进文档（WG21 提案如 P2719R5）而非论文。
- 与 MLIR 的衔接 -> ClangCodegen/异构前端可经降级进入 MLIR dialect（flang/加速器生态的路径）-> Lattner 等，"MLIR: Scaling Compiler Infrastructure for Domain Specific Computation"，CGO 2021。

总结：Clang 的可靠技术脉络来自官方架构文档加 CGO 2004/CGO 2021 两篇基础设施论文，语言演进则以各版本 Release Notes 与 WG21 提案为准。
