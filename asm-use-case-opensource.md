# asm-use-case-opensource

## . 启动引导（Bootloader）

作用：机器上电后最先执行，初始化基础硬件、加载内核。C 此时还没有运行环境，必须依赖汇编搭建栈、切换模式。

- GRUB2：x86 平台引导代码有大量汇编，实模式部分 `boot.S`，负责识别磁盘、切换到保护模式，再加载 C 写的主体。
- Linux 内核 boot 目录：`arch/x86/boot`，纯汇编完成实模式初始化、收集内存信息、进入保护 / 长模式。
- Limine：现代开源 Bootloader，启动阶段同样依靠汇编做早期环境初始化。

## 2. 系统底层 & 内核关键路径

作用：处理硬件异常、上下文切换、特权级切换、系统调用入口，这些操作直接和 CPU 特权寄存器、段、页表打交道，C 无法直接表达。

- Linux kernel arch/x86
  - `entry.S`：中断、异常、系统调用入口；
  - 进程上下文切换 `switch_to`；
  - 页表切换、TLB 刷新、特权级返回等。
- FreeBSD / OpenBSD：体系结构目录下同样有大量汇编用于 trap、syscall、上下文切换。
- RISC-V 版 Linux：对应 `arch/riscv` 下汇编处理异常与启动。

## 3. 高性能热点

作用：对延迟、吞吐量极致要求的计算路径，避开编译器保守的寄存器分配与指令调度，手写调度流水线。

- glibc：memcpy、memset、strlen 等内存 / 字符串函数，x86 平台提供手写汇编版本，针对不同 CPU 系列调优。
- musl libc：部分架构下的内存基础函数也有汇编实现。
- Redis：早期部分版本、配套底层库中少量汇编加速；更多见于独立高性能基础库。
- BoringSSL / OpenSSL：除加密外，基础内存、校验热点也会用汇编。

## 4. 加密

作用：利用 CPU 专用加密指令（AES-NI、PCLMUL、SHA 扩展），实现常数时间、防侧信道的密码实现。

- OpenSSL：大量 x86-64 汇编，AES、SHA、ChaCha20、Poly1305，区分 AES-NI 硬件加速路径与软件回退。
- BoringSSL（Google）：继承并持续维护加密汇编实现，用于 Chrome、Android。
- libsodium：加密原语（X25519、ChaCha20-Poly1305）提供汇编优化版本。
- WolfSSL：嵌入式 TLS 库，多平台汇编加速密码算法。

## 5. 向量 SIMD 加速

作用：AVX2、AVX-512、SSE、NEON 批量并行计算，编译器自动向量化不一定达到最优，手写控制寄存器与向量指令。

- FFTW：快速傅里叶变换，针对各代 x86 SIMD 手写汇编内核。
- x264 / x265：视频编码，SSE、AVX 汇编做运动估计、像素滤波。
- libvpx（VP9）：视频编解码 SIMD 汇编。
- Blis / OpenBLAS：矩阵乘法 GEMM 核心，大量手写 SIMD 汇编，是科学计算性能关键。
- SIMD 基础库：simdjson：JSON 解析用 AVX2 加速，包含手写汇编或内联汇编。

## 6. 固件

作用：嵌入式、主板、MCU、SOC 上电初始化，设置时钟、GPIO、DDR，在没有 C 运行时的环境运行。

- Coreboot：开源主板固件，早期阶段汇编，之后切换到 C；替代部分 BIOS 功能。
- U-Boot：嵌入式标准 Bootloader，SoC 上电初始化（DDR、时钟）用汇编，后续再跑 C。
- Zephyr RTOS：架构启动、异常向量表、底层复位入口是汇编。
- FreeRTOS 架构移植层：PendSV 上下文切换、SVC 调用入口一般用汇编。

## 补充区分要点

- 不是整个项目是汇编，而是一小段关键路径汇编 + 主体高级语言；
- 现在趋势：优先使用 C 内联汇编、 intrinsics 内置函数，只有 intrinsics 表达不了或者性能差距明显时，才单独写 `.S` 汇编文件；
- 可移植维护压力大，所以开源项目通常会给不同 CPU 版本写不同汇编，在构建时根据目标 CPU 选择。