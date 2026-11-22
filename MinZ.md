# MinZ

> 想猎奇极小目标后端，看 MinZ。

## 它是什么

- 上游：https://github.com/oisee/minz （默认分支 `main`，MIT，**纯 Go 1.24**，笔记对应 tag v0.25.4）
- 面向 Z80/eZ80 等复古硬件的现代语言工具链：主语言 Nanz，另有 Frill(F#)、C89、Pascal、PL/M、ABAP 等前端，共用 HIR → MIR2 管线。
- 特性：lambda、自修改代码（SMC）、可证最优寄存器分配、每函数 ABI、编译期执行（CTIE）、UFCS 式 OOP、内联汇编；目标覆盖 CP/M、ZX Spectrum、Agon、ZX Next 等。
- 自包含：编译器 + 汇编器 + 模拟器 + 远程运行器都在仓库内，**无外部依赖**。

## 工具链

`minzc/` 下的 Go 命令：`mz`（编译器）、`mza`（汇编器）、`mze`（CP/M 模拟器）、`mzv`（MIR2 VM）、`mzr`（REPL）、`mzrun`、`mztap`、`mzd`（反汇编）、`mzx`（demos 启动器）等。`make -C minzc all` 全编，`all-but` 跳过较重的 mzv/mzx。

## 本地上手

```bash
git clone https://github.com/oisee/minz.git && cd minz
make -C minzc mz mza mze
mkdir -p build
minzc/mz   examples/nanz/hello_cpm.nanz --target cpm -o build/hello.a80
minzc/mza  build/hello.a80 -o build/hello.com
minzc/mze  build/hello.com -t cpm       # 模拟器输出 Hello!
```

## 本仓库的编译接入（实测）

- 分支：`go/minz_v/linux/latest`
- workflow：`.github/workflows/go_minz_v_linux_latest.yml`；脚本：`go/minz_v/linux/latest/get_minz.sh`
- 矩阵 **6 腿全平台**（纯 Go，ubuntu 22/24/26 + ubuntu-24.04-arm + windows-latest + macos-latest）。
- 最终 run `44870697167`：**6/6 success**，6 个 artifact（21–29 MB）：mz/mza（Linux 另含 mze）+ Nanz 编译出的 Z80 汇编与 CP/M `hello.com`。
- **mze 只在 Linux 编+跑**，其余腿验证到 `.com` 产物（约 47 字节）为止。

## 踩坑

1. **Go 缺失**：runner（尤其 macOS）不保证预装 Go，脚本里 `go version` 直接 `command not found`。workflow 加 `actions/setup-go@v5` 固定 `1.24.3`（go.mod 要求 go 1.24 / toolchain go1.24.3）。
2. **mze 的平台限制**：`cmd/mze/cpm_tick_input.go` 用 `syscall.Select` + `FdSet`，且 `cpm_select_*` 只有 `darwin` 和 `linux` 两个实现：
   - Windows：`syscall.FdSet`/`Select` 未定义、`SetNonblock` 参数类型不匹配 → 编不过；
   - macOS：`syscall.Select` 只返回 1 个值，而代码按 2 个值接收 → 编不过。
   所以非 Linux 腿跳过 mze。上游自己在 Windows 出 demos 时走的是 `cmd/mzx`（带 `mzx_headless` tag 的 demo 启动器），不是 mze。

## 参考

- 仓库 README（Quick Start / Nanz 语言书 / 编译器架构与 MIR2 指南）、`minzc/Makefile`、`.github/workflows/demo-platforms.yml`
