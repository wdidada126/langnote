# illumos

> 开源的 System V / Solaris 血统 Unix 系统；OpenIndiana、OmniOS 都建立在它之上。

## 它是什么

- 官网：https://illumos.org ；核心源码 illumos-gate 的 GitHub 只读镜像：https://github.com/illumos/illumos-gate （默认分支 `master`，1900+ star，CDDL 许可）
- 官方仓库在 `code.illumos.org` 的 gitiles；GitHub 只是镜像，**不是提交/PR 的地方**。
- 主要用 C 写成，源码树核心是 `usr/src/`（内核 `uts/`、libc、ZFS、SMF、NSS 等），体量约 584 MB（GitHub 仓库统计）。
- 技术看点：ZFS、DTrace、Crossbow 网络栈、SMF 服务管理、zones 容器、Comstar iSCSI、bhyve（部分下游）——这些特性是 Solaris 开源遗产的核心。

## 为什么托管 CI 编不了（关键结论）

上游 README 一句话定死：

> The illumos build must be run on an illumos-based operating system.

官方构建文档（https://illumos.org/docs/developers/build/）进一步明确：

- **不支持交叉编译**（"Cross-compilation is not supported"）——不能在 Ubuntu/macOS/Windows 上编出 illumos。
- 主编译器是打过补丁的 **GCC 10**，另需 **GCC 14** 作 shadow compiler。
- 需要 "closed binaries"（如 `on-closed-bins.i386.tar.bz2`）才能完整构建，从 `download.smartos.org` 取。
- 源码 + 产物约需 **6 GB** 磁盘空间。
- 用 `usr/src/tools/env/illumos.sh` 环境文件配置 `CODEMGR_WS`、`PKGVERS_BRANCH`、Perl/Python 版本、编译器路径等，再 `make -C usr/src` 构建。

也就是说：**必须先有一个 illumos 系统才能编译 illumos**（自举约束）。GitHub-hosted runner 只有 Ubuntu/Windows/macOS，本机也没有 self-hosted illumos runner，所以本仓库没有为它建编译分支——这不是"装依赖能解决"的问题，是宿主 OS 不兼容。

## 官方构建流程（在有 illumos 宿主时）

```bash
# 1. 装工具：OpenIndiana 用 build-essential；OmniOS 用 pkg:/developer/illumos-tools
sudo pkg install build-essential          # OpenIndiana
sudo pkg install pkg:/developer/illumos-tools  # OmniOS (r151028+)

# 2. 取源码（约 6GB 空间）
cd /code && git clone https://github.com/illumos/illumos-gate.git

# 3. 取 closed binaries（部分发行版工具包自带则可跳过）
cd /code/illumos-gate
wget -c https://download.smartos.org/pub/build/illumos/on-closed-bins.i386.tar.bz2 \
         https://download.smartos.org/pub/build/illumos/on-closed-bins-nd.i386.tar.bz2
tar xjvpf on-closed-bins.i386.tar.bz2 && tar xjvpf on-closed-bins-nd.i386.tar.bz2

# 4. 配置环境并构建
cp usr/src/tools/env/illumos.sh .
vi illumos.sh            # 按发行版填 PKGVERS_BRANCH / PERL_* / 编译器路径
. ./illumos.sh
make -C usr/src
```

发行版差异：OpenIndiana 需在 `illumos.sh` 追加 `PKGVERS_BRANCH` 与一组 `PERL_*` 变量（且 `PKGVERS_BRANCH` 必须高于当前 OI 的 build number，本地包才会被优先）；OmniOS 有现成环境文件 `/opt/onbld/env/omnios-*`，或按 r151028 的 Perl 5.28 / gcc-10 / gcc-14 手工配置。

## 唯一的 Linux 侧构建路径（非官方移植）

- `n-hys/illumos-gate`：把 illumos 移植到 Linux 上用 GNU make + GCC 构建的 fork（分支 `osport/v2021.07` 等），面向 aarch64 / riscv64。
- `n-hys/illumos-build`：配套 Docker 镜像 `ghcr.io/n-hys/illumos-build:main`，把交叉工具链封在容器里：

```bash
git clone -b osport/v2021.07 --recursive https://github.com/n-hys/illumos-gate.git
mkdir data
docker run -it --rm -u $(id -u):$(id -g) \
  -v "$PWD/illumos-gate:$HOME/illumos-gate" -v "$PWD/data:/data" \
  ghcr.io/n-hys/illumos-build:main bash
# 容器内：
make -C "$HOME"/illumos-gate/usr/src tools
make -C "$HOME"/illumos-gate/usr/src -j MACH=aarch64
```

作者称在 Threadripper 1950X 上约 13 分钟。注意这是**社区移植分支（2022 年最后更新），不是官方 illumos 主线**，编出的是 aarch64/riscv64 目标；且依赖 Docker 挂载宿主目录，与官方自举流程是两回事。

## 参考

- https://illumos.org/docs/developers/build/ （官方构建文档）
- https://github.com/illumos/illumos-gate （源码镜像、README）
- https://github.com/n-hys/illumos-build 、https://github.com/n-hys/illumos-gate （Linux Docker 移植）
