# Cowgol

> 想猎奇极小目标后端，看 Cowgol。

## 它是什么

- 上游：https://github.com/davidgiven/cowgol （默认分支 `master`，BSD-2-Clause；笔记对应 tag 0.6.1）
- 自举语言：**编译器本身用 Cowgol 写成并完全自举**；目标是一堆极小/复古机器：8080、Z80、6502、68000、80386、ARM Thumb2、PowerPC、PDP-11……
- 看点是体量：80386 Linux 编译器二进制约 70 KB，8080 CP/M 编译器 58 KB；自编只要几十到几百毫秒。
- 工具链是 cowfe（前端）→ cowbe（后端）→ cowlink → cowwrap，另有 cowasm、cowdis 等。

## 自举链

`bootstrap`（随仓库发布的 C 版编译器）→ `ncgen`（C 后端）→ `nncgen`（用当前编译器自举出的 C 后端）→ 各种交叉目标（lx386 / cpm / cpmz / bbct …）。

`config.py` 用 `enable_if("命令名")` 探测本机有哪些交叉汇编器/qemu，缺哪个后端就自动裁掉哪个——这套"按工具可用性裁剪"的设计让同一份 make 能在工具不齐的机器上继续跑。

## 本地上手（Linux）

依赖较多：`moreutils`(chronic) `lua5.1` `python3` `ninja-build` `flex` `bison` `libbsd-dev` `libreadline-dev` `libz80ex-dev` `gpp` `nasm` `64tass` `qemu-user` 及各架构 `binutils-*`；Atari/Amiga 目标还需 PPA `vriviere/ppa` 的 `binutils-m68k-atari-mint`。要求 GNU Make 4.x。

```bash
git clone https://github.com/davidgiven/cowgol.git && cd cowgol
make -j$(nproc)
# 自举出的 nncgen 工具链编出的 helloworld（纯 C 后端，无需交叉工具）：
bin/examples/helloworld-for-nncgen     # 输出 Hello, world!
```

## 本仓库的编译接入（实测）

- 分支：`c/cowgol_v/linux/latest`
- workflow：`.github/workflows/c_cowgol_v_linux_latest.yml`；脚本：`c/cowgol_v/linux/latest/get_cowgol.sh`
- 矩阵 **4 腿 Ubuntu 系**（22.04 / 24.04 / 26.04 / 24.04-arm）。上游明确 Unixish/Linux-only，Windows/macOS 不硬凑。
- 最终 run `44872259067`：**4/4 success**，4 个 artifact（约 28 MB，打包 `bin/` 全套交叉编译器）；每腿运行 `helloworld-for-nncgen` 输出 `Hello, world!`。

## 踩坑：GCC 15 / C23（26.04 腿）

`third_party/zmac` 是 1980 年代 K&R 风格代码，`void bookmark();` 这类空参数列表在 C23 下被当成"无参"，报 `too many arguments to function 'bookmark'; expected 0, have 1`。

- 回退 **gnu89** 不行：`rt/cgen/cowgol.h` 用了 C99 的 `for (int i=...)` 声明。
- 正解是显式固定 **gnu17**（正好是 GCC 11/13 的默认标准，既兼容 zmac 的 K&R 又支持 C99 for 声明）。
- 还有一层：zmac 是 host 工具，用的是 `$(HOSTCFLAGS)` 而不是 `$(CFLAGS)`，且 ninja 命令来自生成的 `.obj/build.ninja`。所以必须走 make 命令行变量：

```bash
make -j$(nproc) CFLAGS="-std=gnu17 -g -Og" HOSTCFLAGS="-std=gnu17 -g -Og"
```

单纯 `export CFLAGS=...` 不会传进实际编译命令（第一版修复因此无效）。

## 参考

- 仓库 `doc/building.md`、`doc/toolchain.md`、`doc/language.md`
