# x86 引导与内核：fork → GitHub Actions「编译 + 运行」实测（2026-11-08）

本轮对象是两个 x86 自制操作系统入门仓库：

- `Scha77en/SC_Kernel` → fork 为 [`edidada/SC_Kernel`](https://github.com/edidada/SC_Kernel)，分支 [`edidada/main`](https://github.com/edidada/SC_Kernel/tree/edidada/main)
- `vineetp6/bootloader` → fork 为 [`edidada/bootloader`](https://github.com/edidada/bootloader)，分支 [`edidada/main`](https://github.com/edidada/bootloader/tree/edidada/main)

目标与 8051 那一轮完全一致：编译要真的过，运行要**在 CI 里被证明**——不是"QEMU 窗口开起来了"，而是"模拟器屏幕/寄存器上的证据符合预期"。本文所有数字都来自当场跑过的命令，原文输出存在本会话目录（文末「复现与证据文件」给了路径与命令）。

目录

1. [结论速览](#1-结论速览)
2. [与 8051 那一轮的对照](#2-与-8051-那一轮的对照)
3. [要"证明运行成功"必须先回答的三个问题](#3-要证明运行成功必须先回答的三个问题)
4. [SC_Kernel 实测](#4-sc_kernel-实测)
5. [vineetp6/bootloader 实测：四个缺陷](#5-vineetp6bootloader-实测四个缺陷)
6. [CI 自己咬人的两个坑](#6-ci-自己咬人的两个坑)
7. [复现与证据文件](#7-复现与证据文件)
8. [尚未验证 / 仅为推断](#8-尚未验证--仅为推断)

---

## 1. 结论速览

| 仓库 | 分支 | run | head_sha | 状态 | 说明 |
|---|---|---|---|---|---|
| SC_Kernel | edidada/main | 42496174704 | b1e2951c07 | completed/success | 最终绿 |
| SC_Kernel | edidada/main | 42495932101 | 92625fceb5 | completed/success | 第一次就绿（但构建步有个掩盖失败的洞，见 §6.2） |
| bootloader | edidada/main | 42496168924 | d3d32cf370 | completed/success | 最终绿 |
| bootloader | edidada/main | 42495954286 | b7561449df | completed/**failure** | 上游把 `.bin` 提交进仓库 → 修复被陈旧产物遮蔽，见 §6.1 |

生成方式（可当场复跑）：

```bash
gh run list --repo edidada/SC_Kernel --limit 10 --json databaseId,headSha,conclusion,status,event,workflowName,createdAt
```

两条 CI 腿各自"运行成功"的证据，是从模拟机器里读出来的原文（不是我们自己的断言）：

```
# SC_Kernel，run 42496174704，步骤「Boot in QEMU and verify the screen」
guest status : {"status": "running", "singlestep": false, "running": true}
vga source   : pmemsave (4000 bytes, pmemsave_error=False, file=4000, text=4000, agree=True)
screen (0 non-blank cells):
EIP          : 00001005  (00001005 -> 00001005; advancing=False)
registers    : CPU#0 EAX=00000020 ... EIP=00001005 EFL=00000202 CPL=0 II=0 A20=1 HLT=0 ES =0010 ...
all expectations met (screen lines=0, attr cells=2000, eip=00001005)

# bootloader，run 42496168924，同一步骤
vga source   : pmemsave (4000 bytes, pmemsave_error=False, file=4000, text=4000, agree=True)
screen (125 non-blank cells):
   | Hello from C bootloader!debian-1.16.3-2)
   | iPXE (https://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+01F8B050+01ECB050 CA00
   | Booting from Floppy...
EIP          : 00008029  (00008029 -> 00008029; advancing=False)
registers    : CPU#0 EAX=000b8030 EBX=00008000 ECX=00008044 ... ESP=00007c00 EIP=00008029 CPL=0 HLT=1 ES =0010 ...
all expectations met (screen lines=3, attr cells=-, eip=00008029)
```

一句话读法：SC_Kernel 的 C 内核跑到了 `main()` 返回并把整屏属性刷成 `0x0F`；bootloader 的第二级 C 代码把字符串逐字节写进了 `0xB8000`，然后停在它自己的 `hlt` 循环里。

---

## 2. 与 8051 那一轮的对照

| 维度 | 8051 轮 | 本轮（x86） |
|---|---|---|
| 汇编器 | as31 2.3.1（ dialect 由 shim 翻译） | nasm 2.16.01（`-f bin` / `-f elf` 两种输出形态） |
| C 编译 | 无 | gcc 13.3.0 `-m32 -ffreestanding`（需要 `gcc-multilib`） |
| 链接 | 无（as31 直接出 .hex） | GNU ld 2.42，`-Ttext 0x1000 --oformat binary` 或 `-T linker.ld` |
| 运行 | uCsim `s51` 批处理，跑 N 条指令看 PC/寄存器 | `qemu-system-i386 8.2.2` headless + QMP 查询 |
| 屏幕 | LED/端口的 `dump sfr 0x80 0xb0` | VGA 文本缓冲 `0xB8000`（80×25，字符+属性两字节一对） |
| "跑成功"的判据 | PC 是否前进、SFR 是否变化 | 帧缓冲内容/属性 + EIP 是否落在内核链接地址 + 两次采样是否静止 |
| 产物形态陷阱 | as31 失败仍写垃圾 `.hex`（rc=255 但文件在） | 上游把编译产物 `.bin/.o` 提交进 git，`make` 直接跳过构建 |

工具链版本在 runner 与本地 WSL 上完全一致，这也是"本地预演可信"的前提：

```
$ nasm -v; gcc --version|head -1; ld --version|head -1; qemu-system-i386 --version|head -1; make --version|head -1
NASM version 2.16.01
gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0
GNU ld (GNU Binutils for Ubuntu) 2.42
QEMU emulator version 8.2.2 (Debian 1:8.2.2+ds-0ubuntu1.18)
GNU Make 4.3
```

CI 日志里 `NASM version 2.16.01 / GNU ld 2.42 / QEMU 8.2.2 / -m32 ok` 逐字相同（ubuntu-24.04 runner）。

---

## 3. 要"证明运行成功"必须先回答的三个问题

### 3.1 产物到底要塞进什么几何的介质

两个仓库都不是"一个 ELF 就能跑"的东西，它们的第二级代码是靠 **BIOS INT 0x13 按 CHS 读扇区**搬进内存的：

- `SC_Kernel/boot/boot_sector.asm` + `boot/disk_load.asm`：读柱面 0 / 磁头 0 / 扇区 2 起共 15 个扇区到 `0x1000`；`bochsrc` 写得很明白 —— `floppya: 1_44=os-image` `boot: a`，即 `os-image`（8192 B）只是 1.44 MiB 软盘的**开头**。
- `vineetp6/boot.asm`：读 1 个扇区（`al=1`，扇区 2）到 `ES:BX`。

所以 CI 侧必须把它 `dd` 补成整张软盘再用 `-drive if=floppy,format=raw`，否则 QEMU 不认这个介质，CHS 读直接失败：

```bash
dd if=/dev/zero of=/tmp/sc-kernel.floppy bs=1024 count=1440 status=none
dd if=os-image  of=/tmp/sc-kernel.floppy conv=notrunc bs=512 status=none
```

`format=raw` 不是洁癖：不加时 QEMU 探测后打印 `WARNING: Image format was not specified ... write operations on block 0 will be restricted`，早期这行噪声淹没了日志里真正要看的东西。

### 3.2 实模式 → 保护模式：段基址与链接地址必须对上

`[org 0x7C00]` 的 16 位引导代码执行 `gcc -m32` 产出的第二级，中间必须有一次真实的模式切换，且**三处地址必须一致**：

1. `INT 0x13` 写入的物理线性地址 = `ES*16 + BX`；
2. 之后远跳转真正落到的线性地址 = `CS*16 + IP`（实模式）或 `GDT 段基址 + EIP`（保护模式）；
3. `linker.ld` 给第二级定的 `. = 0x8000`（代码里对 `.rodata` 的绝对引用就是按这个假设生成的，实测 `mov $0x802c,%ecx`）。

vineetp6 的版本三条全不对，§5 逐条给数字。

顺带两个只在真机上才会踩到的细节：切保护模式前要开 A20（`port 0x92` bit1），否则 `>1MiB` 的地址回卷；切换后 **不能再开中断**，因为 BIOS 的 IDT 项是 16 位 call gate，保护模式下第一个 IRQ0 tick 就是 #GP → 三重故障。

### 3.3 怎么在没有显示器的机器上"看见屏幕"

`make run` 这类目标在本轮两个 Makefile 里分别是 `kvm -drive format=raw,file=os-image` 和根本没有 run 目标。CI 上没有 `/dev/kvm` 保证、没有 X、没有键盘，而且**超时也算"看起来跑了"**。所以运行腿改问模拟器本体（`edidada-ci/qemu_boot_check.py`）：

```python
cmd = [qemu-system-i386, -machine pc, -m 32,
       -display none, -serial stdio, -parallel none,
       -monitor none, -boot order=a, -no-reboot,
       -drive if=floppy,format=raw,file=<floppy>,
       -qmp unix:qmp.sock,server,nowait]
```

再用 `human-monitor-command` 依次取：

| HMP 命令 | 取到什么 | 实测坑 |
|---|---|---|
| `pmemsave 0xb8000 0xfa0 "vga.bin"` | 帧缓冲落盘 | 数字必须带 `0x`，路径必须加引号，否则报 `invalid char 'b'/'t' in expression` |
| `x/4000xb 0xb8000` | 同样 4000 字节的文本形式 | 只有冒号**后面**的 token 是数据，直接正则会把地址 `0x000b8000` 的数字吃掉 |
| `info registers`（间隔 0.6s 取两次） | EIP/段描述符/`HLT`/`A20` | `query-status` 的 `running` 对"停在 `jmp $`"和"崩溃循环"都给 true，只有 EIP delta 能分开 |
| `x/2i $eip` | 当前指令反汇编 | **i386 上不可用**：原文 `Asm output not supported on this arch`；改用宿主机 `objdump -D -b binary -m i386 --adjust-vma=...` |

两条取屏路径互为校验，判定要求 `agree=True`（4000 字节逐字节相同）才认屏幕上的内容。这一步不是形式主义：§6.2 里 `pmemsave` 曾经一直静默失败，全靠文本路径把它兜住了。

---

## 4. SC_Kernel 实测

### 4.1 构建腿：`bool` 让内核根本没链起来

上游 Makefile 的编译规则在 gcc 13 上直接报错（当场复现，`_osdev_upstream_fails.txt`）：

```
make rc=2
kernel/idt.c:10:8: error: unknown type name ‘bool’
kernel/idt.c:49:35: error: ‘true’ undeclared (first use in this function)
make: *** [Makefile:49: kernel/idt.o] Error 1
os-image present? ls: cannot access 'os-image': No such file or directory
```

`drivers/keyboard.c:11` 同样中招。树里没有任何头文件定义 `bool` 或 `#include <stdbool.h>`，而 `-ffreestanding` 下这本来就不许依赖标准库头 —— 也就是说这份代码只能在"某发行版的头文件恰好间接塞进 stdbool"的老环境里编过。

修法取**不改任何 `.c/.h`** 的那条：在通用编译规则里注入 `-include stdbool.h`。

```make
%.o : %.c ${HEADERS}
	#gcc -m32 -fno-pic -fno-pie -ffreestanding -c $< -o $@
	gcc -m32 -fno-pic -fno-pie -ffreestanding -include stdbool.h -c $< -o $@
```

（先试过 `-std=gnu23`，当场被拒：`gcc: error: unrecognized command-line option '-std=gnu23'; did you mean '-std=gnu2x'?` —— GCC 13 不认 `gnu23`，这条路对 13 无效，14 才有效，所以没采用。）

修改后：`make rc=0`，`os-image` 8192 B，日志里 6 条编译行都带上了 `-include stdbool.h`。剩下的唯一诊断是 `ld: warning: cannot find entry symbol _start; defaulting to 00001000` —— 这条是**符合预期的噪声**：链接是 `-Ttext 0x1000 --oformat binary`，扁平二进制根本没有 ELF 入口字段，入口就是 0x1000 上的第一条指令。按"非阻塞告警不当错误追查"的规矩，把它写进注释而不是去 `-w` 压掉。

### 4.2 运行腿：屏幕空白才是正确结果，属性字节才是证据

最初我给运行腿定的判据是这个：

```
--expect "16 - bit Real Mode" "32 - bit Protected Mode" "Loading kernel"
→ MISSING : 16 - bit Real Mode, 32 - bit Protected Mode, Loading kernel   （判为失败）
```

这个判据是**我写错了**，不是仓库跑坏了：`boot/boot_sector.asm:58-60` 确实定义了这三条消息并在实模式/保护模式各打印一次，`kernel.c` 里的 `print_string` 又**全部被注释掉**（`:66` `:72`），而 `drivers/screen.c` 的 `clear_screen()` 在 `main()` 第一件事就把 2000 个格子覆盖成 `u16 blank = 0x0F20` —— 引导扇区打过的字被内核亲手擦掉了。所以"结束时屏幕上有字"这个假设两头都不成立。

换成两条能落地的判据：

1. **属性签名**：整屏属性字节等于 `0x0F` 的格子数 ≥1900（实测 2000/2000，直方图原文 `[['0f', 2000]]`）。BIOS 自己留下的属性是 `0x07`，只有 C 代码执行过 `clear_screen()` 才会变成 `0x0F`。空白屏 + `0x0F` = "内核跑了并擦屏"；空白屏 + `0x07` = "什么都没发生"。
2. **EIP 落点**：`0x1000–0x7000` 且两次采样不动。宿主机反汇编给出这条地址的含义：

```
$ objdump -D -b binary -m i386 --adjust-vma=0x1000 --stop-address=0x1010 kernel.bin
00001000 <.data>:
    1000:	e8 7a 04 00 00       	call   0x147f     ; kernel_entry -> main
    1005:	eb fe                	jmp    0x1005     ; jmp $
```

实测 `EIP=00001005`、`advancing=False` —— 也就是说 `main()` **返回过**，CPU 正停在它后面的死循环里。配合 `ES =0010 / 段基址 0 / CPL=0 / A20=1`，能确认已经进了保护模式并在平坦段里执行。

`--eip-range` 而不是钉死 `0x1005`，是因为 `call` 指令长度一旦因源码改动而变化，钉死的值就成了脆判据；`0x1000–0x7000` 只要求"内核镜像被加载并且停在里面"。`--expect-eip` 仍然保留在脚本里，本地取证时用。

---

## 5. vineetp6/bootloader 实测：四个缺陷

这个仓库的"编译"确实能过（`make rc=0`），但产物天生跑不起来。下面每条都是**先测出现象，再改，再测**，原文数字在 `_osdev_upstream_fails.txt` 与 `_probe_run2.sh` 输出里。

### 5.1 loader.bin 其实是 ELF

```
$ file loader.bin
loader.bin: ELF 32-bit LSB executable, Intel 80386, versi...
$ od -An -tx1 -N8 loader.bin
 7f 45 4c 46 01 01 01 00            # "\x7fELF"
```

Makefile 里那行注释写着 "link into flat binary at 0x8000"，命令却只有 `-m elf_i386 -T linker.ld`。第 1 级跳过去的正是 ELF 头这 8 个字节。修法是补上 `--oformat binary`（外加 `-N` 与 `-e kmain`），并把原来那行留在注释里：

```make
# ld                       -m elf_i386 -T linker.ld loader.o -o loader.bin   # link into flat binary at 0x8000
$(LD) $(LDFLAGS) -N --oformat binary -e kmain loader.o -o loader.bin   # really flat now
```

只加 `--oformat binary` 还链不动，Ubuntu 默认 PIE 会先撞出来：

```
ld: loader_pie.o: in function `kmain':
loader.c:(.text+0x6): undefined reference to `_GLOBAL_OFFSET_TABLE_'
```

原因看得见了 —— PIC 代码里的 `call` 是 `e8 fc ff ff ff` 这种重定位占位（pc-thunk），扁平二进制没有重定位段可填。于是 `CFLAGS` 加 `-fno-pic -no-pie`。修完：`loader.bin = 112 bytes, data`，`grep -a -c 'Hello from C bootloader' loader.bin` = 1。

### 5.2 boot.asm.bin 是 513 字节

`boot.asm` 在 `dw 0xAA55` **之后**还写了 `boot_drive: db 0`：

```
boot.asm.bin = 513 bytes        # 510 pad + 2 sig + 1
boot.bin     = 5481 bytes       # = 513 + ELF，扇区 2 整体右移 1 字节
```

`cat boot.asm.bin loader.bin` 把第 2 级从偏移 513 开始摆，于是软盘扇区 2 的第一字节是那多出来的 1 字节尾巴，第 2 级第一条指令永远错位。修法：把 `boot_drive: db 0` 移到 pad 之前（原位置留注释说明），修完 `stat -c%s boot.asm.bin` = 512，`boot.bin` = 512 + 112 = 624。

顺手把上游注释里承诺却从没做的事补上：`mov [boot_drive], dl`（原来 `boot_drive` 永远是 0，只是恰好等于软盘号才没暴雷）。

### 5.3 INT 0x13 的落点与跳转落点差 8 倍

```
mov bx, 0x8000
mov es, bx        # ES = 0x8000
xor bx, bx        # BX = 0     → 线性地址 = 0x8000*16 + 0 = 0x80000
...
jmp 0x0000:0x8000            → 线性地址 = 0x8000
```

QEMU 的寄存器转储直接把这一点写脸上：`ES =8000 00080000 0000fff...`，而字符串按链接地址在 `0x802c`。修法：`start:` 处已把 ES 清 0，所以只留 `mov bx, 0x8000`，两条原句注释保留。

### 5.4 用实模式去执行 32 位代码

这是最深的一条。只改上面三条之后我做了两个镜像变体，逐个数了 EIP（`_probe_run2.sh`）：

| 变体 | 镜像 | 实测现象 | 结论 |
|---|---|---|---|
| A | 上游原样（ELF + 513B） | `EIP 0x0000b501 -> 0x0000f961; advancing=True`，屏幕仍是 SeaBIOS 三行 | CPU 在 0x8000 起的一堆 0x00 字节里乱走 |
| B | flat 112B + 512B + 只把远跳重编为 `jmp 0x8000:0`（`ea 00 00 80 00`） | `EIP 0x0000ff53` 停住，屏幕仍无字符串 | 落点对上了，但 CS.D=0，32 位编码被当 16 位解码 |

真正修好需要一次正常的模式切换（A20 + GDT + `CR0.PE` + 走 0x08 平坦代码段），并且**切换后保持 `cli`**：中途若 `sti`，第一个 IRQ0 撞上 BIOS 的 16 位 IDT gate 就三重故障，`-no-reboot` 直接把机器断电，表现是"QEMU 退了、QMP 连不上、寄存器全空"：

```
guest status :                      ← 空
vga source   : pmemsave (0 bytes ...
MISSING      : Hello from C bootloader, EIP ? outside 0x8000-0x8fff
```

加了保护模式之后（现在的分支状态）：

```
screen (125 non-blank cells):
   | Hello from C bootloader!debian-1.16.3-2)
EIP          : 00008029  (00008029 -> 00008029; advancing=False)
registers    : CPU#0 EAX=000b8030 EBX=00008000 ECX=00008044 ... EIP=00008029 ... HLT=1 ES =0010 ...
```

`0x8029` 正是扁平 loader 里 `hlt` 之后那条 `jmp` 的地址，`EAX=000b8030` 是字符循环写完后的 VGA 游标（`0xB8000 + 24*2`，正好写完 24 个字符），`HLT=1` 说明停在 `kmain` 的 `while(1) hlt`。三个独立字段互相对上，才敢说"第二级 C 代码执行过"。

> 屏幕第 0 行的字符串后面还挂着 `debian-1.16.3-2)`，那是 SeaBIOS 自己那行被覆盖的前 24 个字符 —— loader 只擦掉了行首，这是"直接写显存、不清屏"的正常后果，不是解析错误。

---

## 6. CI 自己咬人的两个坑

### 6.1 上游把编译产物提交进 git，遮蔽了全部修复（第一次红）

```
boot sector   : 513 bytes (must be 512)
loader.bin    : 4964 bytes flat binary -- ELF 32-bit LSB executable, Intel 80386,
boot.bin      : 5477 bytes = 512 + 4964
##[error]boot sector is 513 bytes, not 512
```

这两个数字（513 / ELF）明明是我在 `a4ae69b` 里删掉的东西。构建步原文只有一行：

```
cat boot.asm.bin loader.bin > boot.bin               # concatenate both binaries into one file
```

`nasm`/`gcc`/`ld` 一次都没跑。原因：`git ls-files '*.bin' '*.o'` 显示仓库里跟踪着 `boot.asm.bin  boot.bin  loader.bin  loader.o` —— 上游把产物提交了。checkout 后源码与产物时间戳相同，`make` 认为目标"已是最新"，于是把**陈旧的 ELF 和 513 字节扇区**直接 `cat` 给了 QEMU。四个修复被完全遮蔽，而且编译器一句错误都没有。

处理（commit `d3d32cf`）：

```yaml
set -o pipefail
echo '--- artefacts that are tracked in git (they must not decide the build):'
git ls-files '*.bin' '*.o' | sed 's/^/  /'
make clean
make all 2>&1 | tee build.log
```

`make clean` 只删 runner 上的副本，仓库里那几个文件仍在（不擅自动别人的提交内容）。同时保留 `run_in_qemu.sh` 里三条硬断言 —— 扇区恰好 512、`boot.bin` 恰好 `512 + loader.bin`、`loader.bin` 不得是 ELF —— 这次的事故正是它们把红变成了**有意义的红**，否则就会是"绿但跑的是上游老镜像"。

顺带说明：同一份源码本地测出的 loader.bin 是 4968 B、runner 上是 4964 B（PIE 默认值/二进制大小差异），两条都写作"ELF"，结论不受影响。

### 6.2 检查器自身的两个假绿

| 现象 | 根因 | 修法 |
|---|---|---|
| `make all` 的输出用管道交给 `tee build.log` 时，make 失败而步骤仍绿 | 流水线的退出码来自最后一个命令（`tee`），不是 `make` | 步内 `set -o pipefail`；SC_Kernel 也一并加上（它第一次是绿的，但这个洞一样在） |
| `pmemsave_error=False` 但 `vga_file_bytes=0`，屏幕全靠文本兜底 | `human-monitor-command` 把 HMP 错误放在 QMP 的 **`return` 文本**里返回，不是 `error` 对象；`bool(r.get("error"))` 恒 False | 改为对返回文本嗅探 `invalid`/`error`，并且要求 `pmemsave` 与 `x/4000xb` 两条路径逐字节相同（`agree=True`）才认。修好后日志原文：`vga source : pmemsave (4000 bytes, pmemsave_error=False, file=4000, text=4000, agree=True)` |

第二条值得单独记一句：**双路径交叉校验不是为了好看，是因为单路径确实在静默失败**。

---

## 7. 复现与证据文件

仓库侧（`edidada/main` 分支上）：

- `.github/workflows/osdev-boot.yml` —— 两仓库各一份，注释里写清了判据的来由
- `edidada-ci/qemu_boot_check.py` —— QMP 取屏 + 寄存器 + 判据（两份完全相同）
- `edidada-ci/run_in_qemu.sh` —— 打包软盘、硬断言、调用上面的脚本

本地预演（Ubuntu 24.04 WSL，版本与 runner 一致）：

```bash
# 只改产物不改源码的那一轮：gcc/ld 两个 PATH shim
wsl.exe -e bash /mnt/c/Users/wdidada/Documents/Qoder/2026-09-24/d33d401c/_probe_run2.sh
# 修复进仓库之后：直接构建 + 启动两个判据
wsl.exe -e bash /mnt/c/Users/wdidada/Documents/Qoder/2026-09-24/d33d401c/_probe_run3.sh
# 按 workflow 的步骤顺序干跑整条 CI（除 apt）
wsl.exe -e bash /mnt/c/Users/wdidada/Documents/Qoder/2026-09-24/d33d401c/_probe_ci.sh
# 逐条重取"上游为什么会失败"的原文
wsl.exe -e bash /mnt/c/Users/wdidada/Documents/Qoder/2026-09-24/d33d401c/_probe_upstream_fails.sh
# §8 的两条：内存档位扫一遍 + 问清本机到底用的哪个 accelerator
wsl.exe -e bash /mnt/c/Users/wdidada/Documents/Qoder/2026-09-24/d33d401c/_probe_mem.sh
wsl.exe -e bash /mnt/c/Users/wdidada/Documents/Qoder/2026-09-24/d33d401c/_probe_accel.sh
```

CI 侧：

```bash
gh run list --repo edidada/SC_Kernel --limit 5
gh run view 42496174704 --repo edidada/SC_Kernel --log \
  | awk -F'\t' '$2=="Boot in QEMU and verify the screen"{print substr($3,30)}'
gh run view 42496168924 --repo edidada/bootloader --log \
  | awk -F'\t' '$2=="Summarise what was measured"{print substr($3,30)}'
```

本会话目录里留下的证据（`C:/Users/wdidada/Documents/Qoder/2026-09-24/d33d401c/`）：

| 文件 | 内容 |
|---|---|
| `_osdev_runs_matrix.txt` | 4 次运行的 run/sha/status/workflow 对照表 |
| `_osdev_ci_evidence.txt` | 两条绿运行的「Boot in QEMU」+「Summarise」步骤原文 |
| `_osdev_upstream_fails.txt` | §5 四条缺陷与 §4.1 `bool` 错误的当场复现输出 |
| `_osdev_tool_versions.txt`、`_osdev_local_versions.txt` | runner 与本地 WSL 的工具链版本 |
| `_osdev_mem_probe.txt` | §8 两条的原文：`-m 32/16/8/4` 四档判据对照 + `/dev/kvm` 存在但 `accel=kvm` 被拒、`accel=tcg` 跑到 timeout |
| `_probe_mem.sh`、`_probe_accel.sh` | 生成上面那份文件的两个脚本（前者逐档调 `-m`，后者只问 accelerator 与退出码） |
| `_ci_dry2.log`、`_ci_dry3.log` | 本地干跑整条 CI 的完整日志（第 3 份是 `agree=True` 之后的） |
| `qemu_run.py` | 与会进仓库的 `edidada-ci/qemu_boot_check.py` 逐字节相同（`cmp` 验证） |

---

## 8. 尚未验证 / 仅为推断

| 说法 | 状态 | 怎么证伪 |
|---|---|---|
| runner 上 QEMU 用的是 TCG 还是 KVM | **推断**（但已不关键）：本地预演全部走 TCG —— `ls -l /dev/kvm` 存在（`crw-rw---- root kvm`），可 `-machine pc,accel=kvm` 当场拒绝：`Could not access KVM kernel module: Permission denied`（当前用户不在 kvm 组），而 `accel=tcg` 跑到 timeout 被杀（exit=124，说明 guest 一直活着）。既然同版本 QEMU 在 TCG 上能过，runner 上有没有 KVM 就不影响结论 | workflow 里加一行 `ls -l /dev/kvm` 与 `grep -c -e vmx -e svm /proc/cpuinfo`，或在运行步显式 `-accel tcg` 固定 accelerator |
| `-m 32` 是不是必需 | **已测：不是。** `-m 32 / 16 / 8 / 4` 四档跑同一张 `sc.floppy`，判据全同（`attr cells=2000`、`EIP=00001005`、`agree=True`、rc=0），原文见 `_osdev_mem_probe.txt`。没做到的一步：`qom-get /machine memory-size` 返回 None（属性名不对），所以"QEMU 最终真给了多少内存"没有读回来 —— 不排除它按机器最小值向上取整 | 换成正确的对象路径（`qom-list /machine` 找 memory backend）读回大小，再看 `-m 1` 是否被拒 |
| SC_Kernel 的 GRUB/Multiboot 腿（`make grub` → `myos.iso`） | **未测**：本轮只做 `make all` 的软盘腿，`grub-mkrescue` + `xorriso` + `grub-pc-bin` 未安装 | 在 workflow 里加一个 `make grub` 步骤并 try/catch，单列一行结果，别混进现有判据 |
| SC_Kernel 的中断路径（`PIC_remap`/`idt_init` 是否真的可用） | **未验证**：证据只到 `main()` 返回处停在 `jmp $`；`info pic` 在这个 build 只打印 IOAPIC，看不到 8259 的 vector base，`info interrupts` 不存在 | 用 QMP `sendkey` 注入一个 scancode，看 `drivers/keyboard.c` 是否改变帧缓冲（现在没有可见输出，需要先恢复 `kernel.c` 里被注释的 print） |
| ~~`-m 32` 是不是必需~~ | ~~**推断**：内核栈在 `0x90000` 附近（`EBP=00090000` 实测在转），需要 >1 MiB~~ → **这条推断被上面的实测否证了**：`-m 16/8/4` 三档同样 park 在 `0x1005`、`attr cells=2000`，`EBP=00090000` 只是 1 MiB 边界以下的常规栈位，并不构成下限。保留原文而不删除，是为了记下"我一开始把它当必需项"这个判断错在哪。 | ~~改成 `-m 16` 跑一次~~ 已做，见上面一行与 `_osdev_mem_probe.txt` |
| "属性 0x0F 一定来自 `clear_screen()`" | 强证据但非唯一解释：任何写 `0x0F` 属性的代码都算 | 反证办法：把 `clear_screen()` 用 `#if 0` 变惰性（不删）后重跑，`attr_cells` 应落到 0 |

> 本文只描述本轮实测到的内容。8051 那一轮的教程不在桌面上了（我按 `8051汇编系统性学习教程与CI实测-2026-11-08.md` 在 `~/Desktop`、`~/Documents` 找了一遍，`find` 无命中），所以没有向它追加，改成本文件独立成篇；如果那份文档你移去了别处，告诉我路径，我把 §7 的表格并过去。
