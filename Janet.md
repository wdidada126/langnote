# Janet

> 想动手玩自举和宏，看 Janet。

## 它是什么

- 上游：https://github.com/janet-lang/janet （默认分支 `master`，C99 实现，4.4k star；笔记对应 v1.43.0）
- Lisp 方言的动态/函数式语言，定位像 Lua 和 Guile：可嵌入、易移植，内置功能比 Lua 多、体量比 Python/Guile 小。
- 一等公民宏（`(defmacro ...)` + quasiquote `~` / unquote `,`）。

## 自举看点

- `make` 的过程就是自举：先用 **bootstrap 解释器**（`src/core/*.c` + `src/boot/*.c`，带 `-DJANET_BOOTSTRAP`）从 Janet 源码生成 amalgamation `build/c/janet.c`，再用它编出最终 `build/janet` 解释器。产物 `build/janet.h`、`build/libjanet.a` / `build/libjanet.so`。
- 上游 CI 覆盖 ubuntu / ubuntu-arm / macOS / Windows，是这套笔记里少见的全平台真编译项目。
- Windows 不走 GNU make，走 MSVC 的 `build_win.bat`（cl.exe / link.exe / lib.exe），入口在仓库根。

## 本地上手

```bash
git clone https://github.com/janet-lang/janet.git && cd janet
git checkout v1.43.0          # 官方建议用最新 tag，master 不保证稳定
make -j && make test
./build/janet -e '(defmacro twice (x) ~(do ,x ,x)) (var n 0) (twice (++ n)) (print "macro-n=" n)'
# 输出 macro-n=2 —— 宏在编译期展开成 (do (++ n) (++ n))
```

## 本仓库的编译接入（实测）

- 分支：`c/janet_v/linux/latest`
- workflow：`.github/workflows/c_janet_v_linux_latest.yml`；脚本：`c/janet_v/linux/latest/get_janet.sh`
- 矩阵 **6 腿全平台**（ubuntu 22/24/26 + ubuntu-24.04-arm + windows-latest + macos-latest）。
- 最终 run `44870693056`：**6/6 success**，6 个 artifact（2.8–3.8 MB）：janet 解释器 + libjanet + amalgamation；每腿都跑 `defmacro` 验证，输出 `macro-n=2`。
- Windows 腿额外加了 `ilammy/msvc-dev-cmd@v1` 注入 MSVC 环境。

## 踩坑（Windows 实测）

从 Git Bash 里调 `build_win.bat` 时，bat 内的 `link` 被解析成 **Git Bash /usr/bin 里的 GNU coreutils link**，而不是 MSVC 的 `link.exe`，报 `link: extra operand 'buildboot*.obj'`。

修复：调用前把 MSVC 工具链路径前置到 PATH。注意 `VCToolsInstallDir` 是 `C:\...` 形式，**不能直接拼进 bash 的 PATH**——其中的冒号会被当成分隔符拆断；要先 `cygpath -u` 转成 `/c/...` POSIX 形式再前置：

```bash
VC_TOOLS_POSIX="$(cygpath -u "${VCToolsInstallDir}bin/Hostx64/x64")"
export PATH="$VC_TOOLS_POSIX:$PATH"
```

## 参考

- 仓库 README 的 "Building" 节、`build_win.bat`、`Makefile`
