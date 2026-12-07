# 汇编产物的目标格式：ELF64 / PE-COFF / Mach-O

一句话：`nasm -f <format>` 里的 `<format>` 决定了目标文件的**容器格式**，容器决定了段名、符号修饰、重定位类型；而**寄存器约定（ABI）**是另一层，跟容器绑定但不写在段名里。三个平台上"能汇编"和"能链接"是两件事，能链接和"语义正确"又是两件事。

本文以 `fastmem`（纯 NASM 写的 x86-64 内存/字符串库）为样本，所有例子都是仓库里的真实代码。

---

## 1. 现状：这个仓库只产出 ELF64

| 判据 | 事实 |
|---|---|
| 汇编器参数 | `Makefile`：`NFLAGS = -f elf64` |
| CMake | `set(CMAKE_ASM_NASM_OBJECT_FORMAT elf64)`，且只在 `if(UNIX AND NOT APPLE)` 分支里设 |
| 段声明 | 101 个源文件全部只有 `section .text` + `section .note.GNU-stack`，没有 `.data` / `.rodata` |
| 寄存器约定 | SysV AMD64：`rdi / rsi / rdx` 传参，`rax` 返回 |
| CI | 三条 workflow 的矩阵全是 `ubuntu-22.04 / ubuntu-24.04 / ubuntu-latest` |
| 链接 | 测试与 bench 用 `-no-pie`，CMake 里 `POSITION_INDEPENDENT_CODE OFF` |

所以答案是 **ELF64（Linux x86-64，ET_REL 目标文件 → `.a` 静态库 → 非 PIE 可执行文件）**。Windows 和 macOS 现在一条都跑不通，不是"没验证"，是代码里写死了。

---

## 2. 段名：容器不同，同名段写法不同

| 用途 | ELF64 | PE/COFF | Mach-O |
|---|---|---|---|
| 代码 | `section .text` | `section .text` | `section __TEXT,__text` |
| 已初始化数据 | `section .data` | `section .data` | `section __DATA,__data` |
| 只读常量 | `section .rodata` | `section .rdata` | `section __TEXT,__const` |
| 未初始化 | `section .bss` | `section .bss` | `section __DATA,__bss` |

三个坑：

1. **Mach-O 必须写"段,节"两段式**，NASM 不会把 `.text` 自动映射到 `__TEXT,__text`。只写 `.text` 会得到一个段名为空的野段，链接器直接报错。
2. **`.note.GNU-stack` 是 ELF 专有的**：告诉链接器"这目标文件不要求可执行栈"，缺了它 `ld` 会警告 "missing .note.GNU-stack section implies executable stack"。PE 靠 `/NXCOMPAT` 和 `.drectve` 段实现同样的事，Mach-O 靠链接器 flag，都不认这个段名。
3. 本仓库 101 个文件都在文件末尾写死这一行，想跨格式必须先包起来：

```nasm
; 通用写法：把格式差异收在文件头尾两个 %if 里
%ifidn __OUTPUT_FORMAT__, macho64
  section __TEXT,__text
%else
  section .text
%endif

; ... 函数体 ...

%ifidn __OUTPUT_FORMAT__, elf64
  section .note.GNU-stack noalloc noexec nowrite progbits
%endif
```

`__OUTPUT_FORMAT__` 是 NASM 内置宏（取值 `elf64` / `win64` / `macho64`），配合 `%ifidn` 做字符串比较，不用额外 `-D`。

---

## 3. 符号修饰：x64 上只有 Mach-O 会改名字

| 格式 | `global foo` 产出的符号 | 说明 |
|---|---|---|
| ELF64 | `foo` | 不加前缀；C 侧 x86-64 也不加，正好对上 |
| PE/COFF x64 | `foo` | 不加前缀（32 位 `win32` 才加 `_`，这是容易记反的一点） |
| Mach-O x64 | `_foo` | NASM 自动补一个下划线，因为 dyld 的 C 符号约定带 `_` |

对本仓库的直接后果：

- 搬到 **Windows 符号零改动**，`_fm_strlen_avx2` 还是 `_fm_strlen_avx2`（下划线是我们自己起的内部前缀，与格式无关）。
- 搬到 **macOS 会变成 `__fm_strlen_avx2`**——我们内部符号本来就带前导下划线，NASM 再补一个，双下划线。C 侧的 `extern` 声明不用改（C 编译器会自己加），但反汇编、`nm` 排查、`dlsym` 这类按名字找符号的操作会全部错位。

---

## 4. 重定位：这个仓库几乎是"零重定位"的

三种格式的重定位类型对照：

| 场景 | ELF64 | PE/COFF | Mach-O |
|---|---|---|---|
| `call` 外部函数 | `R_X86_64_PLT32` | `IMAGE_REL_AMD64_REL32`（跨 DLL 走 `__imp_` IAT） | `X86_64_RELOC_BRANCH` |
| RIP 相对取地址 | `R_X86_64_PC32` | `IMAGE_REL_AMD64_REL32` | `X86_64_RELOC_SIGNED` |
| 绝对地址 | `R_X86_64_64 / 32S` | `IMAGE_REL_AMD64_ADDR64 / ADDR32` | `X86_64_RELOC_UNSIGNED` |

而 `fastmem` 的实际情况是：

- **0 处 `call`**：101 个函数全是叶子函数，互相不调用；
- **0 处数据引用**：没有 `.data` / `.rodata`，没有 `[rax + 常量表]` 这种 PC 相对取址；
- 全部寻址都是寄存器相对（`[rdi]`、`[rax+32]`），本身就和位置无关。

结论：这些 `.o` 里基本没有重定位项，链接期的重定位只出现在 C 侧（`dispatch.c` 里通过函数指针调用 `_fm_*_avx2`，ELF 下是 `PLT32`，非 PIE 时直接解析）。

顺带解释 `-no-pie` / `POSITION_INDEPENDENT_CODE OFF`：既然汇编侧没有 PC 相对的数据引用，打开 PIC 只会让 C 侧多走 GOT，测出来的数据不再代表"裸汇编的速度"，所以这里刻意关掉。库本身仍能被 PIE 可执行文件链接，因为寄存器相对寻址天然位置无关。

> 也就是说：**格式差异在这个仓库里被削弱到"段名 + 符号名"两件事**，与一般"汇编必须自己管重定位"的印象不同。这是纯计算型库的红利，不是通用规律。

---

## 5. ABI：真正的移植成本在这里

| 项 | SysV（ELF64 / Mach-O） | Win64（PE/COFF） |
|---|---|---|
| 整型/指针参数 | `rdi, rsi, rdx, rcx, r8, r9` | `rcx, rdx, r8, r9` |
| 返回值 | `rax`（128 位结果用 `rdx:rax`） | `rax` |
| 调用者保存 | `rax rcx rdx rsi rdi r8-r11` | `rax rcx rdx r8-r11` |
| 被调用者保存 | `rbx rbp r12-r15` | `rbx rbp rdi rsi r12-r15` |
| 影子空间 | 无 | 调用方在返回地址之上预留 **32 字节** |
| 红区 | 有，128 字节 | **无** |
| 栈对齐 | `call` 后 `rsp % 16 == 8` | 同 |

两条最容易踩的：

1. **`rdi` / `rsi` 在 Win64 是被调用者保存的**。本仓库 `memcmp.asm`（14 处）、`strcmp.asm`（12 处）、`memcpy.asm`（10 处）都在循环里 `add rdi, 32` 推进指针——在 SysV 下随便改，在 Win64 下必须先 `push rdi / push rsi` 再恢复，否则调用者的数据被悄悄改掉。这类文件在 `src/` 里有 80 多个。
2. **影子空间对叶子函数免疫**。32 字节 shadow space 只有"我要调用别人"时才需要预留；`fastmem` 全是叶子函数，所以这一项成本为零——这点比想象中省事。

---

## 6. 同一份 `strlen` 的三平台骨架

```nasm
%ifidn __OUTPUT_FORMAT__, macho64
  default rel                       ; Mach-O 必须 PIC，标签寻址默认走 RIP 相对
  section __TEXT,__text
%else
  section .text
%endif

global _fm_strlen_avx2

%ifidn __OUTPUT_FORMAT__, win64
_fm_strlen_avx2:
    ; x64 COFF 不加下划线，符号名与 ELF 一致；
    ; 参数仍在 rcx 而不是 rdi，需要先搬家
    mov     rax, rcx
    jmp     .common
%else
_fm_strlen_avx2:
    mov     rax, rdi
.common:
%endif
    ; ... 主循环与 ELF 版完全一致 ...
```

关键点：**算法主体一行不用改**，需要改的只有三处——文件头的段声明、入口处的参数寄存器、以及被调用者保存寄存器的进出栈。

---

## 7. 怎么确认手上的产物到底是哪种

| 平台 | 命令 | 看什么 |
|---|---|---|
| Linux | `file foo.o` | `ELF 64-bit LSB relocatable, x86-64` |
| Linux | `readelf -h foo.o` | `Type: REL`、`Machine: Advanced Micro Devices X86-64` |
| Linux | `readelf -r foo.o` | 重定位表（本仓库应为空或只有极少数） |
| Linux | `objdump -f build/libfastmem.a` | 批量看归档里每个成员 |
| Windows | `dumpbin /headers foo.obj` | `machine (x64)`、`SECTION HEADER .text` |
| macOS | `otool -hv foo.o` | `MH_MAGIC_64`、`filetype OBJECT` |
| 通用 | `nm -g foo.o`（Linux）/ `dumpbin /symbols`（Win）/ `nm -gU`（macOS） | 符号是否被加了 `_` |

---

## 8. 要让 fastmem 支持 Windows / macOS，改动清单

1. **构建**：`Makefile` 的 `NFLAGS` 按 `uname` 分支 `-f elf64 / -f win64 / -f macho64`；`CMakeLists.txt` 去掉 `if(UNIX AND NOT APPLE)` 的硬编码，改成按 `WIN32` / `APPLE` 三选一（`CMAKE_ASM_NASM_OBJECT_FORMAT` 必须在 `enable_language(ASM_NASM)` 之前设置，这点仓库注释里已经踩过一次）。
2. **段声明**：101 个文件加 `%ifidn` 头尾（第 2 节）。
3. **ABI 适配**：`memcmp / strcmp / memcpy / memset / memchr` 等改 `rdi`/`rsi` 的函数，在 `win64` 下改成 `r8`/`r9` 或加 `push/pop`。这是工作量最大的一块。
4. **测试**：`examples/simd/test_simd.c` 用 `mmap` + `mprotect(PROT_NONE)` 做页边界测试，Windows 要换 `VirtualAlloc` + `PAGE_NOACCESS`，或者用 `%ifdef` 隔离掉。
5. **CI**：矩阵加 `windows-latest`、`macos-latest`；符号校验那一步的 `nm … | grep '^fm_'` 在 macOS 上会因为下划线前缀全部失配，需要按平台改过滤条件。

---

## 9. 结论

- 这个仓库的产物是 **ELF64**，没有第二选项；Windows/macOS 不是"没测"，是构建参数和 ABI 都写死了。
- 段名和符号修饰的差异是**机械的**，一个 `%ifidn` 就够；真正的成本在 ABI——`rdi/rsi` 在 Win64 上要保存，这是 80 多个文件级别的改动。
- 纯计算型、无数据段、无内部调用的库，**重定位几乎为零**，这是它比一般汇编项目好移植的原因；如果哪天加了常量表或函数间调用，"零重定位"这个前提就消失了。
- 如果只是想让代码"理论上能跨平台"，做到第 2 节（段名隔离）就够了；要真的跑通 Windows，得连 ABI 和 POSIX 测试一起改，收益远小于把 Linux 侧的 SIMD 继续追平 glibc。
