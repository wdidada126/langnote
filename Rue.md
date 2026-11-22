# Rue

> 想跟编译器设计思想，看 Rue。

## 它是什么

- 上游：https://github.com/rue-language/rue （默认分支 `trunk`，Rust 实现，2026-11 时 1.2k star）
- 实验性系统语言，定位"比 Rust 高层、比 Go 低层"；完整原生编译流水线：lexer → parser → 语义分析 → HIR → IR → x86-64/aarch64 → ELF/Mach-O，**不依赖 LLVM**，自己写链接输出。
- 目标平台：`x86-64-linux`、`aarch64-linux`、`aarch64-macos`。

## 设计看点

- **增量编译**走 Salsa；**IDE-first**：用具体语法树（CST）保留全部源码细节，再配 LSP + VS Code 扩展。
- 构建系统用 **Buck2 而非 Cargo**。仓库根的 `buck2` 只是 wrapper，真正的 `buck2-bin` 是一个 **DotSlash manifest**（shebang `#!/usr/bin/env dotslash`），所以先要有 `dotslash`，它会按 manifest 下载固定版本的 buck2 与 Rust 工具链（hermetic）。
- 仓库自带 spec / UI / CLI / differential-oracle / fuzz / sanitizer / stress 多套测试；`docs/architecture.md` 和 `docs/designs/` 是架构与设计决策的权威出处。

## 本地上手

```bash
git clone https://github.com/rue-language/rue.git && cd rue
# 装 dotslash（静态二进制，从 facebook/dotslash releases 取对应平台资产）后：
scripts/rue build                       # 编编译器，打印路径
RUE="$(scripts/rue-bin)"
"$RUE" examples/welcome.rue -o welcome
./welcome                               # 输出 1 2 3 42，退出码 0
scripts/rue test
```

`examples/welcome.rue` 是官方的健康检查样例：输出可识别且退出 0，不会被 `set -e` 误判为失败。

## 本仓库的编译接入（实测）

- 分支：`rust/rue_v/linux/latest`
- workflow：`.github/workflows/rust_rue_v_linux_latest.yml`；脚本：`rust/rue_v/linux/latest/get_rue.sh`
- 矩阵 **5 腿**：ubuntu-22.04 / 24.04 / 26.04 / ubuntu-24.04-arm / macos-latest。**没有 Windows 腿**——生成目标不支持 Windows，上游 CI 的 native leg 也只有 linux-arm64 与 macos-arm64。
- 最终 run `44870050552`：**5/5 success**，5 个 artifact（21–23 MB）：Rue 编译器本体 + 用它编译出的 `welcome` 原生可执行。日志证据：`PASS: 编译器就位 ...`、`welcome 输出: 1 2 3 42`。

## 踩坑

- 没装 dotslash 时 `./buck2` 直接失败；按 `uname -s`/`-m` 选 release 资产（linux-musl.x86_64 / linux-musl.aarch64 / macos-arm64）。
- 设 `RUE_NO_REMOTE_CACHE=1` 关掉 BuildBuddy 远程缓存，否则没有私有 key 时可能卡在 cache 配置。
- macOS 自带 Bash 3.2，仓库里有专门检查脚本防止 Bash 4 语法（如 `mapfile`）被当作通过。

## 参考

- 仓库 README、`docs/architecture.md`、`docs/designs/`、`.github/workflows/ci.yml`
