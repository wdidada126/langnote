# CLion 在 WSL 构建目录点 Debug 报 `Unsupported execution environment`

现象：Windows 版 CLion 2026.3.1，仓库 `modern-x86-assembly-language-programming-3e` 有两个 CMake profile —— `Debug`（Ninja + MSVC + ml64，Windows 本机）和 `Debug-WSL`（Ninja + gcc + nasm，Ubuntu on WSL2）。选 `cmake-build-debug-wsl` 构建成功后，点绿色 Debug 按钮立刻弹错误：

```text
Error running 'Ch02_05':
Unsupported execution environment
```

构建是成功的（`cmake-build-debug-wsl/bin/Ch02_05` 正常生成、可执行），报错发生在启动调试器之前。

---

## 1. 根因：这个 CMake profile 绑的是 LLDB

`idea.log` 里的异常栈一眼定位：

```text
2026-12-12 22:47:26,837  INFO - #c.i.e.r.ExecutionUtil - Error running 'Ch02_05':<br>Unsupported execution environment
com.intellij.execution.ExecutionException: Unsupported execution environment
	at com.jetbrains.cidr.cpp.execution.debugger.backend.CLionLldbDebugProfileType.createDriverConfiguration(CLionLldbDebugProfileType.kt:95)
	at com.intellij.cidr.debugger.profiles.CidrDebugProfile.createDriverConfiguration(CidrDebugProfile.kt:39)
	at com.jetbrains.cidr.cpp.execution.CLionLauncher.getDebuggerDriverConfiguration(CLionLauncher.kt:242)
	at com.jetbrains.cidr.cpp.execution.CLionLauncher.createDebugProcess(CLionLauncher.kt:127)
	...
```

栈顶是 `CLionLldbDebugProfileType`，说明 CLion 正在为这次调试创建 **LLDB** 后端，而它拿到的是一个 WSL 目标。

CLion 的调试器后端分工是固定的：

| 后端 | 能调的目标 |
| --- | --- |
| LLDB（`BUNDLED_LLDB`，JetBrains 定制 fork，强于 PDB/Natvis） | 仅本机 Local 目标（MSVC / clang on Windows） |
| GDB（`BUNDLED_GDB` 或 `CUSTOM_GDB`） | Local、WSL、Docker、SSH Remote Host |

LLDB 不能跨进程边界驱动 WSL 里的目标，所以 `createDriverConfiguration` 直接抛 `Unsupported execution environment`。**这不是 gdb 没装、也不是构建或 CMake 的问题**，纯粹是"这次调试被指派给了不支持的调试器"。

---

## 2. 三条配置证据

调试器不是跟着工具链走的，而是按 `(Run Configuration, CMake Profile)` 成对记录的。三处配置对得上，问题就清楚了。

工具链配置（`%APPDATA%\JetBrains\CLion2026.3\options\windows\toolchains.xml`）本身是对的：

```xml
<toolchain name="Visual Studio" toolSetKind="MSVC" toolSetPath="C:\Program Files\Microsoft Visual Studio\2022\Enterprise" debuggerKind="BUNDLED_LLDB" />
<toolchain name="WSL" toolSetKind="WSL" toolSetPath="Ubuntu" ... debuggerKind="CUSTOM_GDB" customGDBPath="\usr\bin\gdb" />
```

可用的调试器 profile（`...\options\windows\debug-profiles.xml`）有三个：

| profile 名 | 类型 | id |
| --- | --- | --- |
| `LLDB` | lldb | `0895bb28-6511-4cc0-b9bf-1b015bde08e0` |
| `\usr\bin\gdb` | gdb（executable=`\usr\bin\gdb`） | `4f5b4119-762c-48bc-ad76-36e99c344cd4` |
| `GDB` | gdb（用工具链自带） | `b606522b-1172-4274-8ce3-99c8d6096c47` |

项目里的实际绑定（`.idea\workspace.xml` 的 `SelectedDebugProfileService`）之前是这样的：所有 `CMakeBuildProfile:Debug` 都映射到 `0895bb28`（LLDB），而 `Debug-WSL` 这个 profile 没有任何有效映射，于是回落到 LLDB。

```xml
<component name="SelectedDebugProfileService">{
"profileIdByStamp": [
  { "first": { "##RUN_CONFIGURATION##": "CMake Application.Ch04_01", "cmake": "CMakeBuildProfile:Debug" },
    "second": "0895bb28-6511-4cc0-b9bf-1b015bde08e0" },   ← LLDB
  ...
```

所以症状很反直觉：同一个 Run Configuration，切到 `Debug`（Windows/MSVC）能调，切到 `Debug-WSL` 就报 unsupported。

---

## 3. 修法

工具栏 Debug 按钮左侧（或右侧）那个调试器下拉框，点开把 `LLDB` 换成 `\usr\bin\gdb`：

```text
Debug | LLDB        →        Debug-WSL | \usr\bin\gdb
```

选完立即生效，不需要重新构建。这个选择是按构建 profile 记住的，之后每次选 `Debug-WSL` 都会自动用 gdb。

要一次性把默认值改掉，两处任选：

1. `Settings → Build, Execution, Deployment → Debugger` —— 默认调试器改为 GDB（对新建的 CMake profile 生效）。
2. `Settings → Build, Execution, Deployment → Toolchains` —— 勾选 WSL 工具链的 `Debugger` 一栏，确认指向 `/usr/bin/gdb`（`debuggerKind="CUSTOM_GDB"`）。

改完验证，`workspace.xml` 里对应条目应变成 gdb 的 id：

```xml
"first": { "##RUN_CONFIGURATION##": "CMake Application.Ch02_01", "cmake": "CMakeBuildProfile:Debug-WSL" },
"second": "4f5b4119-762c-48bc-ad76-36e99c344cd4"      ← \usr\bin\gdb
```

切对之后，`Ch02_01` 能正常停到 `Ch02_01_fasm.s:17`。

---

## 4. 同类问题的排查顺序

出现 `Unsupported execution environment` 或点 Debug 无反应时，按这个顺序查：

| 步骤 | 检查点 | 命令 / 位置 |
| --- | --- | --- |
| 1 | 报错栈顶是哪个 profile 类型 | `idea.log` 里搜 `Unsupported execution environment`，看 `CLion...DebugProfileType` 类名 |
| 2 | 当前这次调试用的是哪个调试器 | 工具栏 Debug 按钮旁的下拉文字，如 `Debug \| LLDB` |
| 3 | 该 `(Run Config, CMake Profile)` 的绑定 | `.idea\workspace.xml` → `SelectedDebugProfileService` |
| 4 | 目标工具链的调试器路径 | `options\windows\toolchains.xml` 的 `debuggerKind` / `customGDBPath` |
| 5 | WSL 里 gdb 是否真的存在 | `wsl -d Ubuntu -- which gdb && wsl -d Ubuntu -- gdb --version` |

查日志最直接的一行：

```powershell
Select-String -LiteralPath "$env:LOCALAPPDATA\JetBrains\CLion2026.3\log\idea.log" -Pattern "Unsupported execution environment" -Context 0,6
```

几个容易误判的对照：

| 现象 | 真实原因 |
| --- | --- |
| 只有某个 CMake profile 报 unsupported | 该 profile 绑到了 LLDB（本文情形） |
| 所有 profile 都报 unsupported | 工具链的 debugger 路径为空或指向不存在的文件 |
| 报 `Cannot run program "gdb"` | gdb 未安装，或 `customGDBPath` 用了 Windows 路径写 Linux 路径 |
| 卡在 "Waiting for connection" | WSL/SSH 目标没起来，或 ijent 未就绪 |
| Debug 按钮灰色不可点 | 该 profile 没有可执行 target（构建产物不存在） |

---

## 5. 一句话总结

LLDB 后端只能调本机目标，WSL 目标必须走 GDB；`Debug-WSL` 之前回落到 LLDB，换掉那个下拉框即可，与构建、gdb 版本无关。

`cmake-build-debug-wsl` 里的产物是 Linux ELF（`readelf -h` 显示 `Type: DYN`），只能由 WSL 里的 gdb 驱动；`cmake-build-debug\bin\Ch02_01.exe` 才归 LLDB。
