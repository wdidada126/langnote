# OmniOS

> 由 OmniOS Community Edition 维护的 illumos 发行版，主打服务器/存储场景（ZFS、KVM、IPS）。

## 它是什么

- 官网：https://omnios.org ；核心仓库：
  - `omniosorg/illumos-omnios`（illumos-gate 的 OmniOS 下游 fork，OS/Net 核心，约 679 MB）
  - `omniosorg/omnios-build`（用户态软件包构建系统，约 70 MB，tag 如 `r151026c`）
  - 配套还有 `pkg5`（IPS 包管理）、`kayak`（安装器）、`g11n`（国际化组件）。
- 版本分支：稳定版按 `r1510xx`（如 r151026/r151028），另滚动的 `bloody` 版。

## 为什么托管 CI 编不了

官方文档 https://omnios.org/dev/build_instructions.html 写明：

- **每个 OmniOS 版本只能在同版本的 OmniOS 上构建**（"Each version of OmniOS can only be built on the same version"）——要编 bloody 就得先装 bloody，要编 r151022 就得先跑 r151022。KVM 虚拟机可以，但要用 virtio 磁盘。
- 构建依赖 `omni` 工具（来自 `extra.omnios` IPS publisher）、ZFS 文件系统（`/build` 常单独建 dataset）、IPS 本地 repository，以及 illumos 宿主（内核自举约束同 illumos.md）。
- 整套流程是 `omni setup` → `omni update_illumos` / `update_omnios` → `omni build_illumos` / `build_omnios`。

托管 runner 既没有 illumos 宿主，也没有对应版本的 OmniOS + ZFS + IPS 环境，更没有 self-hosted runner，因此本仓库没有为它建编译分支。这是宿主 OS 和工作版本的硬绑定，不是装依赖能绕过的。

## 官方构建流程（在 OmniOS 宿主上）

```bash
# 1. 加 publisher 并装 omni 工具
pfexec pkg set-publisher -g https://pkg.omnios.org/bloody/extra extra.omnios
pfexec pkg install developer/omni

# 2. 准备构建区（ZFS dataset）
pfexec zfs create -o mountpoint=/build rpool/build

# 3. fork 五个核心仓库后 setup（需 GitHub 用户名）
/opt/ooce/bin/omni setup /build <github-username>

# 4. 更新并构建（先内核后用户态，或 update_world / build_world 一次全做）
/opt/ooce/bin/omni update_illumos
/opt/ooce/bin/omni update_omnios
/opt/ooce/bin/omni build_illumos
/opt/ooce/bin/omni build_omnios
```

也可在非全局 zone 里构建（omni README 有 build-zone 配置示例）。编译 illumos 内核部分时，OmniOS 提供现成环境文件 `/opt/onbld/env/omnios-*`，内含 gcc-10 主编译、gcc-14 shadow 编译等配置。

## 与 illumos / OpenIndiana 的关系

三者是"内核 → 发行版"的关系：

```
illumos-gate（内核 + 核心用户态，官方主线）
   ├── illumos-omnios  ──> OmniOS（omnios-build + pkg5 + kayak + g11n）
   └── openindiana/illumos-gate ──> OpenIndiana（oi-userland + pkg5 + slim_source ...）
```

OmniOS 比 OpenIndiana 更精简、偏服务器/存储；两者都遵循"同版本宿主编同版本"的自举约束。

## 参考

- https://omnios.org/dev/build_instructions.html （官方构建说明）
- https://github.com/omniosorg/omnios-build 、https://github.com/omniosorg/illumos-omnios
- https://github.com/omniosorg/omni （omni 构建工具）
