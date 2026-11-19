# Clion


## CLion Nova

## CLion 2024.2
	cmake.exe 3.29
Clion可以无缝继承wsl	

https://www.jetbrains.com/help/clion/2024.2/clion-quick-start-guide.html

### Clion win配置 rsync

choco安装cwrsync_6.2.0_x64_free.zip

D:\dev_tools\cwrsync_6.2.0_x64_free\bin\rsync.exe

-zar

D:\dev_tools\cwrsync_6.2.0_x64_free\bin\ssh.exe

### 插件

2021版本支持make
https://blog.csdn.net/qiuyeyijian/article/details/109267543

Windows 只支持Makefile，makefile

https://www.jetbrains.com/help/clion/makefiles-support.html
选中makefile
gnumakefile
右键

clean一下

cmake

[CLion开发编译调试Makefile项目](https://blog.csdn.net/lylwo317/article/details/86673912)

Clion支持makefile，meson

ThoughtWorks
如何评价TAPIR分布式事务协议

论文地址：[http://syslab.cs.washington.edu/papers/tapir-tr14.pdf](http://syslab.cs.washington.edu/papers/tapir-tr14.pdf)
通过区分 inconsistent 和 consensus 两种操作来放宽对事务中操作顺序的要求，另外通过一个 sync 过程来同步各副本间的记录。似乎有很多的限制条件，有很多 corner case 需要考虑。

有没有哪个已知生产系统使用了这个协议？

https://www.youtube.com/watch?v=yE3eMxYJDiE

我个人是这么理解的, 没 leader 的强一致复制协议(如经典 Paxos)是不保证多少次 RTT 才能达成一致的, 好巧, 分布式事务也是不保证的. 那么无穷大 + 无穷大还是等于无穷大.

那么就干脆别搞强一致了, client 直接广播请求到那个 shard 下所有 replicas, 让分布式事务层辛苦点可能要多重试几次. 确定性的收益是最优情况下, RTT 从 2 降低到了 1, 最差情况反正是无穷大, 不差再多几个 RTT.

没想得很明白的是 abort 要怎么做, 总感觉哪里有问题. 求教

https://www.zhihu.com/question/56763641/answer/1016947765

ThoughtWorks

### 快捷键
双击两次shift

搜索queue

https://gitee.com/edidada/clh-queue


https://icode.best/i/42074744400777

1. 最常用的技巧：全局搜索。
按住shift 二次即可。同时，也可以使用正则表达式

## vcpkg
https://www.jetbrains.com/help/clion/2023.1/package-management.html
Select View | Tool Windows | Vcpkg from the main menu to open the Vcpkg tool window.
标准模式切换到清单模式，生成vcpkg.json

https://www.jetbrains.com/help/clion/2023.1/package-management.html#install-packages

https://www.jetbrains.com/clion/whatsnew/#scope-2023-2-vcpkg

使用vcpkg，自动创建vcpkg.json文件

clion_vcpkg.png

对标vs

---

## 2026-11-18 · WSL 下 Debug 报「不支持的执行环境」

> 项目：`cpp-houjie-study`（侯捷 C++ 学习仓库，纯标准 C++17）。
> 现象：CLion 运行配置 `01_complex`，CMake profile `Debug-WSL`（构建目录 `cmake-build-debug-wsl/`），
> 点 Debug 报 `Unsupported execution environment`；构建本身是成功的。

### 含义

`cmake-build-debug-wsl/src/01_complex` 是 WSL(Ubuntu) 用 `/usr/bin/g++` 编出来的
**Linux ELF**（`file` 确认：`ELF 64-bit ... for GNU/Linux`，不是 `.exe`），只能在 WSL 里跑。

但报错不在编译，而在**启动调试**这一步。CLion 2026.2 日志堆栈：

```
Error running '01_complex': Unsupported execution environment
com.intellij.execution.ExecutionException: Unsupported execution environment
  at CLionLldbDebugProfileType.createDriverConfiguration(...:87)
  at CLionLauncher.getDebuggerDriverConfiguration(...:268)
  at CLionLauncher.createDebugProcess(...:129)
```

CLion 这次要用 **LLDB** 驱动，而 CLion 的 LLDB 后端**不支持 WSL 作为执行环境**
（JetBrains 已知限制）。所以：

- **只有 Debug 会炸**，直接 Run 一般没事；
- 与代码无关；WSL 里 `cmake / ninja / g++ / gdb` 全都装着（`/usr/bin/gdb` 存在），不是缺 gdb；
- `.idea/workspace.xml:31` 的 `Debug-WSL` / `TOOLCHAIN_NAME="WSL"` 和 `:51` 的
  `SELECTED_TARGET="CMakeBuildProfile:Debug-WSL"` 是一致的，运行配置没写错，卡的是调试器选择。

一句话：**二进制是 Linux 的，CLion 挑的 LLDB 调试器只能在 Windows 本地干活，两边不匹配。**

### 修（二选一）

**A. 继续用 WSL —— 把调试器从 LLDB 换成 GDB**

- `Settings → Build, Execution, Deployment → Toolchains → WSL`：Debugger 选 `/usr/bin/gdb`
- `Settings → ... → Debugger`：C/C++ 调试器从 LLDB 改成 **GDB**（别留 Auto，Auto 会挑 LLDB）
- 重新 Debug

**B. 最省事（推荐）—— 切回 Windows 本地 toolchain**

- 该仓库纯标准 C++17、无 Linux 依赖；本地 MSVC 已验证 `ctest` 5/5 通过，MinGW g++ 也在
- `Settings → Build, Execution, Deployment → CMake`：把 `Debug-WSL` 的 Toolchain 改成
  `MinGW` 或 `Visual Studio`（或新建本地 Debug profile 并选中）
- `Tools → CMake → Reset Cache and Reload`，构建目录变成 `cmake-build-debug`，再 Debug，断点即可命中
- `cmake-build-debug-wsl/` 留着不影响，不用删

### 排查命令备忘

```bash
file cmake-build-debug-wsl/src/01_complex          # 确认是不是 ELF
wsl -e bash -lc 'command -v gdb cmake g++ ninja'   # 用 PowerShell 调用，避免 Git Bash 下 UTF-16 输出乱码
grep -n -i "Unsupported execution environment" "$LOCALAPPDATA/JetBrains/CLion2026.2/log/idea.log"
```



