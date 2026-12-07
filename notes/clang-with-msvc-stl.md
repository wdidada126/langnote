# 用 Clang 调用 MSVC 标准库

> 前半部分是"库"本身，见同目录 [msvc-stl.md](msvc-stl.md)。本文只讲编译器这一侧：怎么让 clang 编出依赖 MSVC STL 的程序、开关怎么对、和 `cl` 的产物能不能混链。
>
> 本机环境（实测）：`VS 18 Enterprise` + 工具集 `14.51.36231`（`_MSC_VER=1951`）、Windows SDK `10.0.22621` / `10.0.26100`、CMake `3.30.8`。
> 注意：本机 `%VCINSTALLDIR%\Tools\Llvm\x64\bin` 下只有 `clang-format.exe` 和 `clang-tidy.exe`，**Clang 编译器本体没装**（缺"适用于 Windows 的 C++ Clang 编译器"组件）。下面的命令要装好组件或独立 LLVM 才能跑。

## 0. 结论先行

Windows 上 clang 的**默认**标准库就是 MSVC STL，不需要任何额外配置：

- `clang-cl` 默认以 MSVC 兼容模式工作，头文件取 `%VCToolsInstallDir%\include`，链接 `msvcp140` 导入库，官方文档的说法是"它（默认）与 Microsoft 的标准库实现链接"。
- `clang`（GNU 风格驱动）在 `--target=x86_64-pc-windows-msvc` 下同样用 MSVC STL。
- 微软官方文档明确写了"Microsoft C++ 标准库要求 Clang 至少 8.0"，这是一个长期维护的受支持组合，不是野路子。

换句话说：**编译器前端（clang）和标准库（MSVC STL）本来就是解耦的两件事**，clang 在 Windows 上不是"配 MSVC 库很别扭"，而是"默认就配 MSVC 库"。

## 1. 两种驱动方式

| | `clang-cl` | `clang` |
| --- | --- | --- |
| 命令行风格 | MSVC 风格（`/std:c++20`、`/EHsc`、`/MD`） | GNU 风格（`-std=c++20`、`-O2`、`-fuse-ld=lld`） |
| 目标三元组 | 默认 `x86_64-pc-windows-msvc` | 需显式 `--target=x86_64-pc-windows-msvc`（原生 Windows 版 clang 默认即是） |
| 默认链接器 | `link.exe`（可用 `-fuse-ld=lld` 换 `lld-link`） | 同左 |
| 默认标准库 | MSVC STL | MSVC STL |
| 适合场景 | 移植现有 VS 工程、CMake `-T ClangCL`、MSBuild 平台工具集 | 自建构建脚本、跨平台工程、想用 clang 特有开关 |

`clang-cl` 同时接受两种语法：MSVC 开关照写，clang 自己的开关也能加（`-fcolor-diagnostics`、`-W...`），冲突时用 `-Xclang` 透传。日常对接 VS 工程，用 `clang-cl` 阻力最小。

## 2. 环境准备

三条路，选一条：

**路线 A：VS 安装器组件（与 VS 同版本，最省心）**

安装 Visual Studio 时勾选"使用 C++ 的桌面开发"→ 单个组件里加"适用于 Windows 的 C++ Clang 编译器"和"适用于 Windows 的 C++ Clang tools for LLVM"。安装后二进制在：

```text
%VCINSTALLDIR%\Tools\Llvm\x64\bin\clang-cl.exe
%VCINSTALLDIR%\Tools\Llvm\bin\clang-cl.exe        :: 32 位宿主
```

**路线 B：独立 LLVM 发行包**

装到 `C:\Program Files\LLVM`，把 `bin` 加进 `PATH`。它与 MSVC 头文件是通过 VS 注册信息 / `INCLUDE` 环境变量对接的，所以仍然需要装 MSVC 工具集和 Windows SDK。

**路线 C：包管理器**（`winget install LLVM.LLVM`、`choco install llvm`），本质与 B 相同。

无论哪条路，**必须**同时具备：MSVC 工具集（提供 STL 头与 `msvcp*.lib`）+ Windows SDK（提供 UCRT 头与 `ucrt*.lib`）。clang 只提供前端和 `lld-link`。

环境初始化（推荐，明确且可复现）：

```bat
call "C:\Program Files\Microsoft Visual Studio\18\Enterprise\VC\Auxiliary\Build\vcvars64.bat"
```

跑完 `INCLUDE` / `LIB` / `PATH` 都齐了。clang 驱动本身也会去探测已安装的 VS（`clang-cl -v` 能看到搜索路径），但 CI 上不要依赖这种隐式探测，显式 `vcvars` 更稳。

自检三连：

```bat
clang-cl --version
clang-cl -v /E /TP NUL            :: 打印 include 搜索路径（NUL 当空源文件）
clang-cl -### /c hello.cpp        :: 打印它内部真正执行的 cc1 命令
```

## 3. 最小可编译示例

```cpp
// hello.cpp
#include <cstddef>
#include <cstdio>
#include <filesystem>
#include <iostream>
#include <string>
#include <vector>

int main() {
    std::vector<std::string> v{"a", "b", "c"};
    for (const auto& s : v) std::cout << s << '\n';

    std::printf("_MSC_VER=%d _MSVC_LANG=%ld __cplusplus=%ld\n",
                _MSC_VER, (long)_MSVC_LANG, (long)__cplusplus);
    std::printf("_MSVC_STL_VERSION=%d _ITERATOR_DEBUG_LEVEL=%d\n",
                _MSVC_STL_VERSION, _ITERATOR_DEBUG_LEVEL);

    std::error_code ec;
    std::size_t n = 0;
    for (const auto& entry : std::filesystem::directory_iterator(".", ec)) {
        (void)entry;
        ++n;
    }
    std::printf("entries=%zu\n", n);
}
```

三种编法，产物等价（都是 MSVC ABI + MSVC STL）：

```bat
:: 1) MSVC 原生
cl /nologo /std:c++20 /EHsc /MD /O2 /utf-8 hello.cpp /Fe:hello_cl.exe

:: 2) clang-cl（推荐，与 VS 工程同构）
clang-cl /nologo /std:c++20 /EHsc /MD /O2 /utf-8 hello.cpp /Fe:hello_clangcl.exe

:: 3) clang GNU 驱动 + lld-link
clang --target=x86_64-pc-windows-msvc -std=c++20 -O2 -fms-runtime-lib=dll -fuse-ld=lld hello.cpp -o hello_clang.exe
```

注意 `clang` 这侧**不要写 `-MD`**：在 GNU 驱动里 `-MD` 是"生成依赖文件"，与 MSVC 的运行库开关同名不同义。对应关系是 `-fms-runtime-lib=dll|dll_dbg|static|static_dbg`。

验证链接到的运行库：

```bat
dumpbin /dependents hello_clangcl.exe
:: 实测 /MD 版本输出：MSVCP140.dll、VCRUNTIME140.dll、VCRUNTIME140_1.dll
:: UCRT 不直接出现，走 api-ms-win-crt-* 的 api-set 转发
```

## 4. 开关对照表

| 语义 | MSVC (`cl`) | `clang-cl` | `clang` |
| --- | --- | --- | --- |
| 语言标准 | `/std:c++17` `/std:c++20` `/std:c++latest` | 同左 | `-std=c++17` `-std=c++20` `-std=c++2c` |
| 异常 | `/EHsc` | 同左 | `-fexceptions`（MSVC 目标默认开启） |
| 运行库 | `/MD` `/MDd` `/MT` `/MTd` | 同左 | `-fms-runtime-lib=dll` / `dll_dbg` / `static` / `static_dbg` |
| 优化 | `/O2` `/Ox` | 同左 | `-O2` |
| 调试信息 | `/Zi`（写 PDB） `/Z7`（写进 obj） | 同左 | `-g` / `-gcodeview` |
| `__cplusplus` 取值 | `/Zc:__cplusplus` 才变真实值 | 默认即真实值，用探针确认 | 默认即真实值 |
| 源码编码 | `/utf-8` | 同左 | `-finput-charset=UTF-8 -fexec-charset=UTF-8` |
| 预处理到文件 | `/P` | 同左 | `-E` |
| 显示 include | `/showIncludes` | 同左 | `-H` |
| 链接器 | `link.exe`（`/link` 传参） | `link.exe`，`-fuse-ld=lld` 换 `lld-link` | `-fuse-ld=lld` |
| 关掉标准库默认链接 | `/NODEFAULTLIB` | 同左 | `-nostdlib++`（不自动链接 C++ 标准库） |

`__cplusplus` 在 cl 上默认是 199711L（本机实测：`/std:c++20` 时为 199711，加 `/Zc:__cplusplus` 才变 202002；`/std:c++latest` 加 `/Zc` 后为 202400）。clang 系默认报告真实值，但会受 `-fms-compatibility-version` 等兼容开关影响。**别猜，跑探针**：

```cpp
// probe.cpp
#include <cstdio>
int main() {
    std::printf("_MSC_VER=%d _MSVC_LANG=%ld __cplusplus=%ld\n",
                _MSC_VER, (long)_MSVC_LANG, (long)__cplusplus);
}
```

```bat
clang-cl /std:c++20 probe.cpp && probe.exe
clang  --target=x86_64-pc-windows-msvc -std=c++20 probe.cpp -o probe.exe && probe.exe
:: 只想看宏，不想编译：GNU 驱动最方便
clang --target=x86_64-pc-windows-msvc -std=c++20 -dM -E -x c++ NUL | findstr /C:"__cplusplus" /C:"_MSC_VER"
```

判断语言标准时，跨编译器最稳的写法是 `_MSVC_LANG`（MSVC 系）与 `__cplusplus` 取大：

```cpp
#if defined(_MSVC_LANG) && _MSVC_LANG > __cplusplus
#  define MY_CXX_STD _MSVC_LANG
#else
#  define MY_CXX_STD __cplusplus
#endif
```

## 5. CMake 与 MSBuild 集成

**CMake + Ninja（最可控）**

```bat
:: 先按第 2 节跑过 vcvars64.bat（Ninja 生成器不会替你设 INCLUDE/LIB）
cmake -S . -B build -G Ninja ^
      -DCMAKE_C_COMPILER=clang-cl ^
      -DCMAKE_CXX_COMPILER=clang-cl ^
      -DCMAKE_BUILD_TYPE=Release ^
      -DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreadedDLL
cmake --build build
```

`CMAKE_MSVC_RUNTIME_LIBRARY` 只有四个合法值：`MultiThreadedDLL` / `MultiThreadedDebugDLL` / `MultiThreaded` / `MultiThreadedDebug`，对应 `/MD /MDd /MT /MTd`。它依赖 CMake 3.15+ 与 `CMP0091` 取 `NEW`，老工程若沿用了 `CMAKE_CXX_FLAGS` 里的 `/MD`，要先清掉，否则两处打架。

**CMake + Visual Studio 生成器（`-T ClangCL`）**

```bat
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -T ClangCL
cmake --build build --config Release
```

`-T ClangCL` 让 VS 生成器把平台工具集设成 "LLVM (clang-cl)"，底层仍然用 MSBuild。

本机实测一个坑：CMake `3.30.8` 的生成器列表里最高只到 `Visual Studio 17 2022`，**不认识 VS 18 的生成器**。所以在 VS 18 机器上要么升级 CMake，要么直接用 Ninja 生成器——这也正好绕开 MSBuild 的版本耦合。

**MSBuild / .vcxproj 直接改**

```xml
<PlatformToolset>ClangCL</PlatformToolset>
```

或者在 IDE 里 项目属性 → 常规 → 平台工具集 → 选 "LLVM (clang-cl)"；用自定义 LLVM 位置时设 `LLVMInstallDir` 属性。

## 6. ABI 与混链：什么能混，什么不能

clang-cl 生成的是 **MSVC ABI** 的目标文件：相同的名字修饰、相同的 vtable 布局、相同的异常表格式、相同的结构体传参约定。所以：

**可以混链**，只要同时满足：

1. 同一个 CRT 类型（全 `/MD` 或全 `/MT`）
2. 同一个 `_ITERATOR_DEBUG_LEVEL`（Debug 2、Release 0，不要单独覆盖）
3. 同一工具集族（14.x 之间微软承诺二进制兼容）
4. 不跨模块边界 new/delete 同一个对象（堆归属问题与编译器无关，但混链时最容易暴露）

**不能混链**：

- clang 用 libc++ 编的 obj 与 cl 编的 obj（`std::string`、`std::vector` 布局完全不同）
- 不同 `-fms-compatibility-version` 导致 `_MSC_VER` 不同、头文件走不同分支的情况；应统一显式指定
- 一边 `/MD` 一边 `/MT`，或一边 IDL=2 一边 IDL=0（链接期就报 `LNK2038`）

**灰区**：同一程序里部分 TU 开 `_MSVC_STL_HARDENING`、部分不开。对象布局不变，链接能通过，但同一个 inline 函数在两侧实例化出不同代码，属于 ODR 层面的不一致。建议全工程统一，至少按模块边界对齐。

## 7. `-stdlib` 的真相

Windows 上 clang 只有两个选项：

| 写法 | 结果 |
| --- | --- |
| 不写（默认） | MSVC STL，头文件来自 MSVC 工具集，链接 `msvcp140` |
| `-stdlib=libc++` | LLVM 自己的 libc++，需自行构建 libc++/libc++abi 并安装，官方 Windows 发行包不保证附带 |
| `-stdlib=libstdc++` | 不存在。GNU 标准库绑定 glibc 与 Itanium ABI，Windows 上没有可用组合 |

含义很直接：

- **clang 不需要"配 glibc"**。glibc 是 Linux 的 C 库；在 Windows 上对应的角色由 UCRT（`ucrtbase.dll`）+ VCRuntime 承担，clang 会自动对接。
- **标准库是可选的**。想用 libc++ 是支持的，但要自己把 libc++、libc++abi 编出来，且整个程序（含第三方库）必须统一到 libc++，否则就是两个 `std::string` 在同一进程里打架。
- **跨平台的代价在标准库这一层收敛**。同一份 C++ 代码在 Linux 走 libstdc++、在 macOS 走 libc++、在 Windows 走 MSVC STL，编译器可以都是 clang——这正是"前端与标准库解耦"的实际价值。

## 8. 已知限制与坑

| 项目 | 现状 | 替代方案 |
| --- | --- | --- |
| `/GL`、`/LTCG` | clang-cl 不支持 | `-flto` + `lld-link`（LLVM 自己的 LTO） |
| `/ZI`（编辑并继续） | 不支持 | `/Zi` 或 `/Z7` |
| `/analyze`（静态分析） | 不实现 | `clang-tidy`、`clang --analyze` |
| `/openmp:llvm` | 语义不完全一致 | `-fopenmp` + `libomp`，别指望逐位一致 |
| `import std;` | MSVC 侧预生成的 IFC 是 MSVC 私有格式，clang 读不了；要用就得用 clang 自己预编译 `std.ixx` 出 BMI | 现阶段直接用 `#include`，模块化收益不值得这个风险 |
| UBSan | Windows 上支持很有限 | ASan + `_MSVC_STL_HARDENING=1` |
| ASan | `/fsanitize=address` 可用；运行库要与 ASan runtime 匹配（DLL 场景用 `/MD`），与 `/RTC` 互斥 | 单独配置、独立构建目录 |
| `/RTC1` 运行期检查 | 不支持 | `_MSVC_STL_HARDENING=1` + Debug 的 IDL=2 |
| 数值结果 | 优化器与 `/fp:` 语义都和 `cl` 不同 | 位精确敏感的模块保留 `cl`，或固定 `-ffp-contract=off` 并做回归 |

另外两个高频现象：

- **`#ifdef _MSC_VER` 分支会走进 MSVC 路径**。clang-cl 会定义 `_MSC_VER`（模拟值由 `-fms-compatibility-version` 决定，可理解为"假装自己是某个版本的 MSVC"），所以条件编译"看起来"是 MSVC；但微软的一些私有实现细节（部分 `__declspec` 变体、`#pragma` 语义、`/Zc:` 开关的具体效果）clang 只是部分覆盖，必须实际编译验证，不能靠宏判断"我们也支持"。
- **模板名字查找更严格**。`cl` 在无 `/permissive-` 时对两阶段查找放水，clang 按标准执行，常见报错是依赖名缺 `typename` / `template`。临时兼容：

```bat
clang-cl /std:c++17 /fdelayed-template-parsing ...
```

这只应作为迁移过渡，不要长期开。

## 9. 排查清单

```bat
:: 1) 用的是什么版本、什么目标
clang-cl --version
clang-cl -v -E -x c++ NUL

:: 2) 它到底执行了什么，include 路径来自哪
clang-cl -### -c hello.cpp

:: 3) 真实的宏值（-dM 才输出 #define 列表，/E 只出预处理源）
clang --target=x86_64-pc-windows-msvc -std=c++20 -dM -E -x c++ NUL | findstr /C:"_MSC_VER" /C:"__cplusplus" /C:"_MSVC_STL_VERSION"

:: 4) 链接了什么 DLL
dumpbin /dependents hello.exe

:: 5) LNK2038 / LNK2005 出现时，先查这两个
::    _ITERATOR_DEBUG_LEVEL 是否一致（Debug 库 vs Release 主程序）
::    RuntimeLibrary 是否一致（/MD vs /MT）

:: 6) 找不到头文件（crtdefs.h / stddef.h / iostream）
::    99% 是没跑 vcvars，或没装 Windows SDK
echo %INCLUDE%
echo %LIB%
```

## 10. 参考

- Microsoft Learn：Visual Studio 项目中的 Clang/LLVM 支持（`PlatformToolset=ClangCL`、`LLVMInstallDir`、"Microsoft C++ 标准库要求 Clang 至少 8.0"）
- Microsoft Learn：C++ 符合性改进（`_MSVC_STL_HARDENING`、P3471R4、`_MSVC_STL_DESTRUCTOR_TOMBSTONES`）
- GitHub `microsoft/STL`：`stl/inc`、`stl/src`、`modules/std.ixx`
- LLVM 文档：`clang-cl` 命令行参考、`lld-link`
