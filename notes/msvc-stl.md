# MSVC 标准库（Microsoft C++ Standard Library / MSVC STL）

> 本文只讲"库"这一侧：它由什么组成、怎么分层、和 libstdc++/libc++ 差在哪、哪些坑会真的打中人。
> 编译器如何调用它（clang-cl / clang）见同目录 [clang-with-msvc-stl.md](clang-with-msvc-stl.md)。
>
> 文中标注"本机实测"的数据来自 `VS 18 Enterprise` + 工具集 `14.51.36231`（`_MSC_VER=1951`，`_MSVC_STL_VERSION=145`，`_MSVC_STL_UPDATE=202604`）。

## 1. 定位：它是"一个实现"，不是"编译器的一部分"

MSVC STL 是微软对 ISO C++ 标准库的实现，随 Visual Studio 分发，源码在 GitHub 上公开（`microsoft/STL`，Apache-2.0 + LLVM 例外条款）。它包含：

- 容器与迭代器：`vector / deque / list / map / set / unordered_* / flat_map(C++23) / span / mdspan`
- 算法与 ranges：`<algorithm>`、`<ranges>`、`<numeric>`、`<bit>`
- 字符串与格式化：`std::string`、`string_view`、`format`、`print`（可用性以 `__cpp_lib_print` 等特性宏为准）
- 流与本地化：`iostream`、`fstream`、`sstream`、`locale`、`codecvt`
- 并发：`thread`、`mutex`、`condition_variable`、`atomic`、`future`、`stop_token`、`latch/barrier/semaphore`
- 系统接口：`filesystem`、`chrono`（含 C++20 日历/时区）、`random`、`regex`、`memory`（含 pmr）
- 契约与诊断：`stdexcept`、`system_error`、`stacktrace`（C++23）

关键认知：**标准库和编译器前端是解耦的**。任何能生成 MSVC ABI 代码的前端都可以用它——`cl`、`clang-cl`、`clang --target=x86_64-pc-windows-msvc`、Intel oneAPI 的 `icx-cl` 都是这么干的。微软官方文档对此的表述是"Microsoft C++ 标准库要求 Clang 至少 8.0"。

血统上它早期源自 Dinkumware 的实现，之后被微软整体重写，如今与 libstdc++、libc++ 是三套完全独立的代码，除了标准文本之外没有共享。

## 2. 三层结构：UCRT / VCRuntime / STL

这是理解 Windows 上所有链接、分发、崩溃问题的地基。三层各管一段，互相依赖：

| 层 | 谁提供 | 主要文件 | 职责 |
| --- | --- | --- | --- |
| C 运行库（UCRT） | Windows SDK，Win10 起是操作系统组件 | `ucrtbase.dll`、一堆 `api-ms-win-crt-*.dll` | `malloc/free`、`printf`、文件与目录、`locale`、时间、`qsort` |
| VC 运行库（VCRuntime） | VC++ Redistributable | `vcruntime140.dll`、`vcruntime140_1.dll`（x64 异常处理）、`vcruntime140_threads.dll` | 编译器支持例程：栈展开、RTTI、`__std_*` 内部函数、stack probe、`/GS` 安全 cookie、线程局部存储 |
| C++ 标准库（STL） | VC++ Redistributable | `msvcp140.dll`、`msvcp140_1.dll`、`msvcp140_2.dll`、`msvcp140_atomic_wait.dll`、`msvcp140_codecvt_ids.dll` | 非模板实现：iostream 缓冲区、locale、filesystem、random 分布、异常类、`std::string` 的对外函数 |

对应的导入库（`lib\x64\` 下）：

- 动态链接（`/MD`、`/MDd`）：`msvcprt.lib`（C++）、`vcruntime.lib`、`ucrt.lib`
- 静态链接（`/MT`、`/MTd`）：`libcpmt.lib`（C++）、`libvcruntime.lib`、`libucrt.lib`
- `msvcrt.lib` 是 UCRT 之前时代的遗留库，现代工具集里 `/MD` 的默认库列表并不包含它；看到它出现在依赖里，通常是老项目手工加的

一个常被忽略的事实：**模板容器和算法几乎全在头文件里**。`std::vector` 的代码是在你的 TU 里实例化出来的，DLL 里只有少数非模板函数。这带来两个后果：

1. 换 STL 头文件就会改变生成代码（包括对象布局），所以"只升级头不升级 DLL"是危险的组合。
2. 跨模块传 STL 对象时，布局和 CRT 分配器必须一致，否则就是堆穿越。

## 3. 头文件布局与内部宏

安装目录 `%VCToolsInstallDir%\include\`：

- 公共头没有扩展名：`vector`、`string`、`iostream`、`yvals_core.h`
- 实现细节用下划线前缀：`_Vector_val`、`_String_val`、`_STD_BEGIN`、`_STD`
- 内部组件放进 `__msvc_*.hpp`（如 `__msvc_iter_core.hpp`），这是"公共头只做 facade"的现代分层
- `yvals_core.h` 是配置总闸：所有 `_HAS_CXXxx`、`_HAS_EXCEPTIONS`、`_MSVC_STL_VERSION` 都从这里的 `_MSVC_LANG` 推导
- C++20 模块文件单独放在 `%VCToolsInstallDir%\modules\std.ixx` 与 `std.compat.ixx`（本机存在，已确认）

写代码时会碰到的宏，分三类：

**版本识别**

```cpp
_MSC_VER              // 编译器版本，14.51 -> 1951
_MSVC_LANG            // MSVC 认为的语言标准，最可靠的标准判断方式
__cplusplus           // 默认不可信，除非加 /Zc:__cplusplus
_MSVC_STL_VERSION     // 标准库版本，本机 145
_MSVC_STL_UPDATE      // 标准库更新号，年月格式，本机 202604
```

**特性开关（由 `/std:` 自动推导，也可手动覆盖，覆盖有风险）**

```cpp
_HAS_CXX17 / _HAS_CXX20 / _HAS_CXX23
_HAS_EXCEPTIONS                  // 置 0 表示不用异常，标准库行为不保证
```

**检查强度**

```cpp
_ITERATOR_DEBUG_LEVEL            // 0 = 关闭；2 = 全量迭代器/容器调试（Debug 默认）
_MSVC_STL_HARDENING              // 标准化硬化检查（P3471R4），默认 0
```

本机实测的对照表（同一份源码，只改开关）：

| 配置 | `_MSVC_LANG` | `__cplusplus` | `_ITERATOR_DEBUG_LEVEL` | `sizeof(std::string)` |
| --- | --- | --- | --- | --- |
| `/std:c++20 /MD /O2` | 202002 | 199711 | 0 | 32 |
| `/std:c++20 /MDd /Od` | 202002 | 199711 | 2 | 40 |
| `/std:c++latest /MD /Zc:__cplusplus` | 202400 | 202400 | 0 | 32 |

三点结论：`__cplusplus` 不加 `/Zc:__cplusplus` 永远是 199711L；Debug 下 `_ITERATOR_DEBUG_LEVEL=2` 让 `std::string` 多出 8 字节（容器代理），这就是 Debug/Release 静态库混链必然崩的物理原因；判断语言标准请用 `_MSVC_LANG`。

## 4. 和 libstdc++ / libc++ 的关键差异

| 维度 | MSVC STL | libstdc++ | libc++ |
| --- | --- | --- | --- |
| ABI | MSVC ABI（`?name@@YAXXZ` 修饰、SEH 异常模型） | Itanium C++ ABI | Itanium C++ ABI |
| `sizeof(std::string)` | 32（Debug 40） | 32（`_GLIBCXX_USE_CXX11_ABI=1`） | 24 |
| 调试检查 | `_ITERATOR_DEBUG_LEVEL`、容器代理、`_CrtDbgReport` 断言 | `-D_GLIBCXX_DEBUG` / `_GLIBCXX_ASSERTIONS` | `_LIBCPP_HARDENING_MODE` / `_LIBCPP_ASSERT` |
| 硬化检查 | `_MSVC_STL_HARDENING`（默认关，失败走 `__fastfail`） | `_GLIBCXX_ASSERTIONS` | hardening mode |
| 私有扩展 | `_STD`、`stdext::`、`#pragma comment(lib)` | `__gnu_cxx`、pb_ds、`__gnu_parallel` | `std::__1::`、`__libcpp_*` |
| 版本宏 | `_MSVC_STL_VERSION` | `__GLIBCXX__` | `_LIBCPP_VERSION` |
| 跨版本兼容 | VS2015 起 14.x 系列二进制兼容 | 受 `GLIBCXX_3.4.x` 符号版本约束 | ABI 随版本演进，无强承诺 |

几个容易踩的认知偏差：

- **没有 `_GLIBCXX_USE_CXX11_ABI` 这种双 ABI 开关**。MSVC 的 ABI 分裂点不是 string 的 COW，而是 `_ITERATOR_DEBUG_LEVEL` 和 CRT 类型（`/MD` vs `/MT`）。
- **没有 `__gnu_cxx`**。依赖 `__gnu_cxx::__pool_alloc`、`rope`、`hash_map` 的代码不能直接移植；`stdext::hash_map` 早已废弃，用 `unordered_map`。
- **Debug 才有检查**。Release 下迭代器越界、容器空引用全是未定义行为，靠 `_MSVC_STL_HARDENING=1` 补。思路与 libstdc++ 的 `_GLIBCXX_ASSERTIONS`、libc++ 的 hardening 一致，机制不同。
- **异常是必需的**。`_HAS_EXCEPTIONS=0` 能编过一部分场景，但标准库不保证，`std::vector::at`、`std::stoi`、`std::filesystem` 的错误路径会变成 abort 或行为异常。

### 4.1 一个已被移除的老开关

`_CONTAINER_DEBUG_LEVEL` 在 14.51 里已经删掉了，头文件里直接报错：

```
STL1006: _CONTAINER_DEBUG_LEVEL has been removed. It was superseded by _MSVC_STL_HARDENING.
```

老文章里"定义 `_CONTAINER_DEBUG_LEVEL=1` 打开容器检查"的说法，在新工具集上会直接编译失败。现在应该用 `_MSVC_STL_HARDENING`，而且它支持按组件细分：

`_MSVC_STL_HARDENING=1` 作为底座，单独把某个组件置 0，就能做到"默认硬化，热点组件放行"。本机 14.51 头文件里可用的细粒度开关：

```text
_MSVC_STL_HARDENING_ARRAY              _MSVC_STL_HARDENING_OPTIONAL
_MSVC_STL_HARDENING_BASIC_STACKTRACE   _MSVC_STL_HARDENING_RANGES_VIEW_INTERFACE
_MSVC_STL_HARDENING_BASIC_STRING       _MSVC_STL_HARDENING_SHARED_PTR_ARRAY
_MSVC_STL_HARDENING_BASIC_STRING_VIEW  _MSVC_STL_HARDENING_SPAN
_MSVC_STL_HARDENING_BITSET             _MSVC_STL_HARDENING_VALARRAY
_MSVC_STL_HARDENING_COMMON_ITERATOR    _MSVC_STL_HARDENING_VECTOR
_MSVC_STL_HARDENING_COUNTED_ITERATOR   _MSVC_STL_HARDENING_FORWARD_LIST
_MSVC_STL_HARDENING_DEQUE              _MSVC_STL_HARDENING_LIST
_MSVC_STL_HARDENING_EXPECTED           _MSVC_STL_HARDENING_MDSPAN
```

## 5. 四种 CRT 组合与链接一致性

`/MD /MDd /MT /MTd` 决定链接哪套运行库：

| 开关 | 预定义宏 | 链接 | 分发 |
| --- | --- | --- | --- |
| `/MD` | `_MT` + `_DLL` | `msvcprt.lib` → `msvcp140.dll` | 需要 VC++ Redist |
| `/MDd` | `_MT` + `_DLL` + `_DEBUG` | `msvcprtd.lib` → `msvcp140d.dll` | **不可分发** |
| `/MT` | `_MT` | `libcpmt.lib`（静态） | 无需 Redist，体积大 |
| `/MTd` | `_MT` + `_DEBUG` | `libcpmtd.lib` | **不可分发** |

本机实测的一个细节：`_MT` 在 `/MD` 下**同样有定义**，它表示"多线程"，不代表静态 CRT。判断是不是动态 CRT 要看 `_DLL`。很多"用 `#ifdef _MT` 判断静态链接"的老代码就是这样错的。

整个工程（含所有第三方静态库）必须满足三条一致：

1. 同一套 CRT 类型（全 `/MD` 或全 `/MT`）
2. 同一个 `_ITERATOR_DEBUG_LEVEL`
3. 同一个 `_HAS_ITERATOR_DEBUGGING`（跟随 IDL）

违反第 1、3 条会在链接期看到 `LNK2038: mismatch detected for 'RuntimeLibrary'` / `'_Iterator_debug_level'`，或者在运行期随机崩在堆上。

跨 DLL 边界传 STL 对象还有第 4 条：**不要在 A 模块分配、B 模块释放**。不同 CRT 实例有各自的堆；即使同为 `/MD`，DLL 卸载顺序、静态 CRT 与动态 CRT 混用时也会炸。稳妥做法是 C 风格接口、或 `std::unique_ptr<T, Deleter>` 带上分配侧的自定义删除器。

## 6. 常见坑清单

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| `LNK2038: mismatch detected for '_ITERATOR_DEBUG_LEVEL'` | Debug 库配 Release 主程序 | 统一配置；或给第三方库显式 `/D_ITERATOR_DEBUG_LEVEL=0` 重编 |
| `LNK2038: mismatch detected for 'RuntimeLibrary'` | `/MD` 与 `/MT` 混链 | 统一 `CMAKE_MSVC_RUNTIME_LIBRARY` |
| `LNK2005: 已经在 msvcprt.lib 中定义` | 同时链了 `msvcprt.lib` 和 `libcpmt.lib` | 清理第三方库自带的默认库指令（`#pragma comment(lib,...)`） |
| `LNK2019: 无法解析的外部符号 __imp_?` | 缺 `vcruntime.lib` / 缺 Redist | 检查 `AdditionalDependencies`、目标机 Redist |
| 程序在客户机启动即 0xc000007b / 找不到 `msvcp140.dll` | 缺 VC++ Redist | 装对应 x64/x86 Redist，或改静态 `/MT` |
| 中文注释/字符串乱码、`C4819` | 源文件 UTF-8 无 BOM 被按 GBK 解析 | `/utf-8`（等价 `/source-charset:utf-8 /execution-charset:utf-8`） |
| `std::min` / `std::max` 编译报错 | `windows.h` 的 `min/max` 宏 | 先 `#define NOMINMAX` 再包含 `windows.h` |
| Debug 版在别人机器上跑不起来 | `msvcp140d.dll` 不可分发 | 出 Release；Debug CRT 只在本机调试用 |
| 升级 VS 后行为变了 | 头文件与 DLL 版本错配、或默认标准变了 | 固定 `PlatformToolset`，显式写 `/std:` |

编译期排错的两个常用手段：

```bat
cl /Bv                          :: 列出实际使用的工具集与版本
cl /showIncludes /c a.cpp        :: 看真实 include 链，验证命中的是哪个 STL
```

## 7. 硬化检查的代价与收益

`_MSVC_STL_HARDENING=1` 把标准库里"未定义行为"的部分变成 `__fastfail`（进程立即终止，不展开栈），覆盖 `vector::operator[]`、`span::subspan`、`string_view` 等越界访问。默认关闭，需要项目级打开：

```bat
cl /std:c++20 /O2 /MD /D_MSVC_STL_HARDENING=1 app.cpp
```

它替代了原来 Debug 才生效的一部分检查，所以**可以在 Release 打开**，代价是若干分支与二进制体积。实测层面的参照：17.14 上这些检查能被优化器消掉（边界已知时），而部分后续版本存在"未能消除"的回归报告，性能敏感路径建议自己压一遍基准再决定是否全量开启。

另一半相关的新开关是"析构墓碑"：

```cpp
_MSVC_STL_DESTRUCTOR_TOMBSTONES=1   // 析构后把 vptr 置为跳转即崩的桩，捕获 use-after-free
```

同样默认关闭，Debug 或压测配置里打开收益最大。

## 8. 版本识别与升级路径

```bat
:: 查安装了哪些 VS 实例
"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property installationVersion
```

```cpp
// 程序里打点，便于线上定位"用户装的是哪版运行库"
printf("%d %ld %d %ld\n", _MSC_VER, (long)_MSVC_LANG, _MSVC_STL_VERSION, (long)_MSVC_STL_UPDATE);
```

升级时的三条经验：

1. **14.x 家族内二进制兼容**：微软承诺 v140（VS2015）及之后的工具集可互相链接，14.4x / 14.5x 同属这一家族；前提仍是第 5 节那四条一致。
2. **跨大版本不兼容**：v120（VS2013）及更早的工具集产物不能与 14.x 混链。
3. **优先升级"整体"而不是"头文件"**：`%VCToolsInstallDir%` 是一个整体，只替换 `include\` 会造成头与 DLL 的协议不一致。

## 9. 该读源码的地方

- 公共头：`%VCToolsInstallDir%\include\`（`yvals_core.h` 最值得读，全部配置逻辑在这）
- 仓库结构：`stl/inc`（公共头与内部 `__msvc_*.hpp`）、`stl/src`（DLL 侧非模板实现：iostream、locale、filesystem、随机数）、`stl/msbuild`（打包）
- 模块：`%VCToolsInstallDir%\modules\std.ixx`
- 特性完成度以标准库自带的 `__cpp_lib_*` 宏为准，比查博客可靠
