# OpenIndiana

> OpenSolaris 的社区延续发行版（Hipster），滚动更新，桌面/服务器通用，基于 illumos。

## 它是什么

- 官网：https://www.openindiana.org ；文档：https://docs.openindiana.org
- 核心源码仓库（多个拼装出一个发行版）：
  - `OpenIndiana/oi-userland`（统一的用户态构建系统，默认分支 `oi/hipster`，约 287 MB，tag 如 `oi-20261030`）
  - `openindiana/illumos-gate`（内核 fork）、`openindiana/pkg`（IPS）、`openindiana/slim_source`（安装器/Distribution Constructor，旧称 Caiman）
  - 另有 nwam-manager、time-slider、openindiana-welcome、背景/主题等桌面组件仓库。
- 发布节奏：每年 4 月/10 月出 snapshot（如 2026.04、2025.10），rolling release。

## 为什么托管 CI 编不了

官方文档 https://docs.openindiana.org/dev/building-openindiana 与 "Building with oi-userland" 说明：

- oi-userland 是 OpenIndiana 的主构建框架，**绑定 illumos 生态、无法跨平台**（依赖 IPS 包管理、ZFS、illumos 的 zone 环境）。
- 强烈建议在专门的 **build zone**（illumos 非全局区）里构建；需要 `pkg` publisher 指向 hipster repo、本地 IPS repository、RBAC profile。
- 构建内核的 illumos-gate 部分同样要求 illumos 宿主（见 illumos.md 的自举约束）。
- 上游用 Jenkins 做持续构建：PR 合入 oi-userland 触发增量 build，illumos-gate 每日单独重建，成功则发布到 `/hipster` 包仓库，每半年用 Distribution Constructor 做 ISO。

托管 runner 无 illumos 宿主/zone/IPS/ZFS，也无 self-hosted runner，因此本仓库没有为它建编译分支。

## 官方构建流程（在 OpenIndiana/illumos 宿主上）

```bash
# 环境：建议在专用 build zone；把 publisher 指向 hipster 并更新系统
sudo /usr/bin/pkg set-publisher -p http://pkg.openindiana.org/hipster
sudo /usr/bin/pkg install -v package/pkg
sudo /usr/bin/pkg update -v

# 取源码
git clone https://github.com/OpenIndiana/oi-userland.git && cd oi-userland

# 每个 component 是一个软件包目录，make TARGET 驱动：
gmake prep       # 下载源码、打补丁
gmake build      # 配置并编译
gmake install    # 装到 build/prototype/$(MACH)
gmake publish    # 发布到本地 IPS 仓库
gmake REQUIRED_PACKAGES / env-check / env-prep   # 依赖检查与安装

# 内核部分另用 illumos-gate，按 illumos.md 的流程（illumos.sh + make -C usr/src）
```

组件目录里通常有 `Makefile`（构建配方）、`patches/`、`files/`、`*.p5m`（IPS manifest）、license 文件。

## oi-userland 的看点与踩坑

- 它是 Oracle userland-gate 的 fork，用统一的 Makefile 目标管理上千个软件包，适合研究"发行版级软件如何被系统性打包"。
- `PKGVERS_BRANCH` 必须高于当前系统 build number，否则本地编的包不会被优先选用（与 OmniOS 类似的自举版本约束）。
- ccache 集成是实验性、默认关闭。
- 社区规模小，问题响应较慢；构建环境必须与目标版本一致，配方容易过时。

## 参考

- https://docs.openindiana.org/dev/building-openindiana （源码仓库清单与构建流程）
- https://docs.openindiana.org/dev/userland/ （Building with oi-userland）
- https://github.com/OpenIndiana/oi-userland
