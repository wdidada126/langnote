# HITOS Linux 0.11 历史 BIOS 引导实验

历史指导的公开概述要求实现 `bootsect.s` 与 `setup.s`。两份历史实验记录说明了独立演示的行为，启动扇区显示启动文字并加载 SETUP，SETUP 读取 BIOS 硬件参数、写入内存并显示，随后停留在实模式。该演示使用单独的软盘镜像，Linux 0.11 完整内核实验仍使用原引导链。当前平台评分正文未取得。[历史实验指导](https://deathking.github.io/hit-oslab/chap1.html) · [历史要求](https://github.com/TonyWriting/Linux0.11#实验一-操作系统引导) · [第二份历史记录](https://www.cnblogs.com/wanghuizhao/p/16353882.html)

## 实现

启动扇区先规范化实模式段寄存器并保存 BIOS 传入的启动驱动器号。以 BIOS 磁盘服务从第 2 扇区起读取四个扇区到物理地址 `0x07e00`，失败时复位驱动器后重试，三次失败显示错误并停止。成功后用远跳转把控制权交给 SETUP。

SETUP 读取光标位置、常规内存、扩展内存和视频列数／模式。它在物理地址 `0x90000` 起按序写入四个 16 位值，用十六进制显示后停机。BIOS 先从固定装载位置进入，启动扇区再选择后续代码的装载地址。演示把两个阶段放在相邻内存中，可省去原 Linux 引导扇区为容纳后续内核而进行的自身搬移。由固件直接读取结构化引导程序的方案还能省去引导扇区自行读取 SETUP 的步骤，但需要固件提供相应接口。[实现分支](https://github.com/edidada/hit-oslab-starter/tree/edidada/hitos-boot)

## 验收方法

Actions 以 as86／ld86 汇编、链接独立镜像。Bochs 分别以 16 和 32 MiB 启动，从真实 BIOS 启动扇区执行到 SETUP。验证读取 VGA 字符区、实模式寄存器和 SETUP 参数内存，比较显示数值与 BIOS 数据，同时保存两套截图及原始内存内容。

## 最终验收

`81536a24ee2299533ba50d042ac66774c460fb50` 与远端分支和终态成功的 `49224190127` 匹配。两次均在实模式执行到 `CS=0x07e0`，参数位于物理地址 `0x90000`，光标为第 2 行第 0 列，常规内存 639 KiB，显示为 80 列、模式 3。16 和 32 MiB 两种装机配置分别读得 15360 和 31744 KiB 扩展内存，VGA 字符区的值与参数内存逐项一致，两张截图已检查。工件 `16721193859` 的 25684 字节、API SHA256 和 ZIP CRC 均核验通过。课程平台评分仍待验。[Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49224190127) · [机器结果](HITOS-boot-evidence/49224190127/boot-result.json) · [16 MiB 截图](HITOS-boot-evidence/49224190127/boot-16mb.png) · [32 MiB 截图](HITOS-boot-evidence/49224190127/boot-32mb.png) · [可启动镜像](HITOS-boot-evidence/49224190127/boot-lab.img)
