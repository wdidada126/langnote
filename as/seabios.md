# seabios

https://github.com/coreboot/seabios

# SeaBIOS 支持哪些平台？

SeaBIOS 是一个开源的 x86 BIOS 固件实现，主要支持 x86（IA-32）架构的虚拟机和部分真实硬件。

它不是通用的 BIOS 框架，不能直接运行在 ARM、RISC-V 等非 x86 架构上。

## 一、SeaBIOS 支持的平台

| 平台 | 是否支持 | 说明 |
|---|---|---|
| QEMU | ✅ 支持 | 最常见的运行环境 |
| KVM + QEMU | ✅ 支持 | Linux 硬件虚拟化 |
| Bochs | ✅ 支持 | x86 CPU 模拟器 |
| Xen HVM | ✅ 支持 | Xen 全虚拟化虚拟机 |
| coreboot | ✅ 支持 | 作为 Payload，在真实硬件上提供传统 BIOS 服务 |
| VirtualBox | ⚠️ 非标准集成 | VirtualBox 有自己的 BIOS 实现，并非默认使用 SeaBIOS |
| VMware | ❌ 不直接支持 | VMware 使用自己的虚拟固件 |
| Hyper-V | ❌ 不直接支持 | Hyper-V 使用微软自己的虚拟固件 |
| ARM / ARM64 | ❌ 不支持 | SeaBIOS 面向 x86 |
| RISC-V | ❌ 不支持 | 不支持 RISC-V 指令集 |

这里需要区分两种情况：

- 直接运行 SeaBIOS：例如 QEMU、Bochs、Xen HVM。
- 通过 coreboot 运行 SeaBIOS：coreboot 负责初始化真实硬件，SeaBIOS 负责提供传统 BIOS 服务和启动操作系统。

SeaBIOS 主要提供传统 BIOS（Legacy BIOS）接口，而不是 UEFI 接口。

SeaBIOS 源码中明确提供三种构建目标：

1. `QEMU`：适用于 QEMU、KVM、Xen、Bochs。
2. `COREBOOT`：作为 coreboot 的 Payload。
3. `CSM`：作为 UEFI 固件的兼容支持模块，提供传统 BIOS 服务。

此外，x86 版本的 U-Boot 也有加载 SeaBIOS 的支持。[GitHub](https://github.com/qemu/seabios/blob/master/src/Kconfig?utm_source=chatgpt.com)

## 二、SeaBIOS 能在 Windows、Linux、macOS 上使用吗？

可以，但要区分宿主操作系统与固件运行的 CPU 架构。

| 宿主操作系统 | 使用方式 |
|---|---|
| Windows 10/11 | 通过 QEMU 模拟 x86 机器 |
| Linux | QEMU、KVM，或在支持的真实硬件上配合 coreboot |
| macOS Intel | 通过 QEMU 模拟 x86 机器 |
| macOS Apple Silicon | 通过 QEMU 软件模拟 x86，不能原生执行 SeaBIOS |

例如，在 Linux 上运行：

```bash
git clone https://github.com/coreboot/seabios.git
cd seabios

make

qemu-system-i386 -bios out/bios.bin
```

编译生成的 `out/bios.bin` 可以通过 QEMU 的 `-bios` 参数加载。[GitHub](https://github.com/coreboot/seabios/blob/master/docs/Build_overview.md?utm_source=chatgpt.com)

## 三、SeaBIOS 和 CPU 的关系

结合你最近学习的王爽《汇编语言》，SeaBIOS 是非常适合研究 x86 CPU 启动、实模式、BIOS 中断的开源项目。

其基本执行过程是：

```text
x86 CPU 上电
    │
    ▼
CPU 从复位入口开始执行
    │
    ▼
进入 BIOS 固件代码
    │
    ▼
SeaBIOS 初始化运行环境和设备
    │
    ▼
提供 BIOS 中断服务
    │
    ├── INT 10h  显示服务
    ├── INT 13h  磁盘服务
    ├── INT 15h  系统服务
    └── INT 16h  键盘服务
    │
    ▼
加载引导扇区
    │
    ▼
执行 Bootloader
    │
    ▼
启动操作系统
```

SeaBIOS 主要使用 C 语言和 x86 汇编语言开发。

值得注意的是，SeaBIOS 不能单独替代真实主板上的完整固件，因为它不负责早期芯片组初始化。真实硬件通常需要 coreboot 配合。[Debian Packages](https://packages.debian.org/trixie/all/seabios?utm_source=chatgpt.com)

## 四、源码与官方文档

- [SeaBIOS 官方网站](https://seabios.org/SeaBIOS?utm_source=chatgpt.com)
- [SeaBIOS GitHub 源码](https://github.com/coreboot/seabios?utm_source=chatgpt.com)
- [SeaBIOS 编译文档](https://github.com/coreboot/seabios/blob/master/docs/Build_overview.md?utm_source=chatgpt.com)
- [coreboot 官方文档](https://doc.coreboot.org/?utm_source=chatgpt.com)

建议： 如果你的目的是学习 BIOS 开发，可以选择 Windows 11 + QEMU + SeaBIOS + GDB，不需要刷写真实主板 BIOS，就能研究 x86 实模式、BIOS 中断和操作系统启动过程。
