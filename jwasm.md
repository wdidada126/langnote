# jwasm（JWasm）

## 是什么

- MASM 语法兼容的汇编器，源自 Open Watcom 的 `WASM`，按 Sybase Open Watcom Public License 开源，上游仓库 `Baron-von-Riedesel/JWasm`。
- 单个控制台可执行文件、无运行时依赖，DOS / Windows / Linux / macOS / FreeBSD 都能跑。
- 支持 16 / 32 / 64 位 x86，输出格式齐全：OMF（默认）、COFF、win64 COFF、ELF、ELF64、PE、plain bin、DOS MZ。
- 定位是"能替代 MASM 的免费汇编器"：教材、老项目里 `mov ax, data` 那一套 MASM 写法可直接用，不需要 MASM + LINK 两步。

## 为什么这个仓库用它

王爽《汇编语言》的源码是 16 位 MASM 小模式程序，JWasm 的 `-mz` 一步直接产出 DOS 的 MZ `.EXE`，**不需要链接器**，所以在 Linux / macOS / Windows 的 CI 上都能跑通：

```
jwasm -mz -Zm -Fo build/bin/ch5/compare.exe 源代码/ch5/compare.asm
```

- `-mz`：输出 DOS MZ 可执行格式（隐式完成链接）。
- `-Zm`：Masm v5.1 兼容模式。教材里有把 MASM 5.x 保留字当标识符用的老写法，配合源码中的 `option nokeyword:<...>` 一起用最保险。

## 常用命令行（v2.20 的 `-h` 实测）

| 选项 | 作用 |
| --- | --- |
| `-mz` / `-bin` / `-omf` / `-coff` / `-elf` / `-elf64` / `-win64` / `-pe` | 选择输出格式，`-omf` 为默认 |
| `-Fo<file>` | 指定输出文件名 |
| `-Fl[=file]` | 生成列表文件（`.LST`） |
| `-I<dir>` | 追加 include 搜索路径 |
| `-D<name>[=text]` | 定义宏 |
| `-W<0-4>`、`-WX`、`-w` | 警告级别（默认 2，最高 4）、警告即错误、静默 |
| `-e<number>` | 错误上限（默认 50） |
| `-Zs` | 只做语法检查，不产出文件（CI 快速校验用） |
| `-EP` | 只输出预处理结果到 stdout |
| `-q` / `-nologo` | 不打印版本 banner（注意：`-q` 后就没有版本行可抓了） |
| `-Zi` / `-Zd` | 调试符号 / 行号信息（OMF、COFF） |
| `-Zg` | 生成与 MASM 完全一致的代码 |
| `-Zne` | 关闭 MASM 不支持的语法扩展 |
| `-C{p\|u\|x}` | OPTION CASEMAP：NONE / ALL / NOTPUBLIC（默认） |
| `-m{t\|s\|c\|m\|l\|h\|f}` | 内存模型：Tiny/Small/Compact/Medium/Large/Huge/Flat |
| `-{0..10}` | CPU 级别，0=8086（默认），10=x86-64；带 `p` 允许特权指令 |

## 版本与获取

- 最新发布为 v2.21，本仓库统一用 v2.20（CI 与本地对齐）。
- Release 页只提供两个 zip：`JWasm_v220_win32.zip`（Win32 exe）和 `JWasm_v220_dos.zip`（DOS 版）。**没有 Linux / macOS 预编译包**，这两个平台要自己编。
- 直链：
  - win32: `https://github.com/Baron-von-Riedesel/JWasm/releases/download/v2.20/JWasm_v220_win32.zip`
  - dos:   `https://github.com/Baron-von-Riedesel/JWasm/releases/download/v2.20/JWasm_v220_dos.zip`

## 本机安装

| 位置 | 内容 / 做法 |
| --- | --- |
| Windows | `D:\develops\tools\jwasm\v2.20\jwasm.exe`（MSVC64 编译，附 `jwasm.lib`、`jwasm.map`）。复现方式：`vcvars64.bat` 后 `nmake -f Msvc64.mak`，产物在 `build\MSVC64R\` |
| WSL / Linux | 源码 `~/tools/JWasm`，`make -f GccUnix.mak -j$(nproc)` 后 `install -m755 build/GccUnixR/jwasm ~/.local/bin/jwasm`（`sudo make install` 需要密码时才用；`~/.local/bin` 本来就在 PATH 里）。本机实际安装位：`/home/wdidada/.local/bin/jwasm` |
| macOS | 同上，但要先补 `<malloc.h>` 的 shim（`stdlib.h` + `alloca.h`），并去掉 `-Wl,-Map,<file>`——Apple 的 ld 不认这个参数 |

CMake 侧通过 `find_program(JWASM_EXECUTABLE NAMES jwasm jwasm.exe)` 查找，也可以用 `-DJWASM_EXECUTABLE=...` 显式指定。

## 踩过的坑

- **中文路径**：jwasm.exe 是 ANSI 程序，英文 locale 下打不开 `源代码/` 这种目录，需先把源码复制到纯 ASCII 路径再汇编（CMake 里已对 Windows 自动做暂存）。
- **`Msvc.mak` vs `Msvc64.mak`**：前者调用 `Hostx86\x86\cl.exe`，只装 x64 工具链的机器直接报 `The system cannot find the path specified`。
- **返回码**：汇编出错返回非 0，可直接用于 CI 判定；`-Zs` 只查语法更快。
- **WSL 网络**：`git clone` 可能报 `GnuTLS recv error (-110)` 或 `Failed to connect to github.com port 443`，而 `curl` 正常；改用源码包直连即可：
  `curl -L -o jwasm.tar.gz https://codeload.github.com/Baron-von-Riedesel/JWasm/tar.gz/refs/tags/v2.20`
- **版本号**：没有 `-v`，版本只在每次运行的 banner 第一行（本次为 `JWasm v2.20, Dec 13 2026`）。

## 同类工具对比

| 工具 | 语法 | 输出格式 | 备注 |
| --- | --- | --- | --- |
| JWasm | MASM 兼容 | OMF/COFF/ELF/MZ/bin/PE | 免费、跨平台，本仓库首选 |
| MASM 6.11 / 6.14 | MASM 原版 | OMF | 仅 DOS/Windows，而且汇编后还要 `LINK` |
| UASM | MASM 兼容 | 在 JWasm 基础上增加 Mach-O 等 | JWasm 的活跃分支，命令行基本兼容 |
| NASM / YASM / FASM | Intel / NASM 风格 | bin/ELF/COFF/MZ | 语法不同，MASM 源码不能直接喂进去 |

## 与本仓库流水线的关系

- `CMakeLists.txt`：遍历 `源代码/**/*.asm`，逐个 `jwasm -mz -Zm` 汇编到 `build/bin/`，每个源文件对应一个 `asm_<路径>` 目标。
- `cmake/RunDosboxSmoke.cmake`：CTest 用 DOSBox 运行 `_ci/ci_smoke.exe`，校验它写出 `CI_OK.TXT`，证明"能汇编 + 能运行"。
- `.github/workflows/cmake.yml`：ubuntu-24.04 上现编 JWasm v2.20 → `cmake --build` → `ctest`，产物打包为 `dos-exes`。
