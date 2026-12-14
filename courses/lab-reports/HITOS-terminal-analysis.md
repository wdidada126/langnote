# HITOS Linux 0.11 终端设备控制

国家智慧教育平台公开大纲将终端设备控制列为 HIT 操作系统实验项目 5。历史 Linux 0.11 实验指导概述也列出终端显示控制，蓝桥目录条目为 574。具体 F12 场景参考公开的历史实验说明及课程笔记，当前课程评分正文未取得，以下按历史 Bochs 客体行为验收。[课程大纲](https://chinaooc.com.cn/course/62354d7c9906eace0490c32c) · [历史指导](https://deathking.github.io/hit-oslab/chap1.html) · [历史场景](https://www.cnblogs.com/mirage-mc/p/13035029.html)

## 实现

从已远程验收的共享内存分支 `371d44b` 建立 `edidada/hitos-terminal`。键盘中断按扫描码 `0x58` 和 `0xd8` 识别 F12 按下和释放。按下只切换一次，按住期间忽略重复 make，释放后允许下一次切换。F12 的扫描码在中断处理阶段消费，不向终端读队列写入字符序列。

显示控制台完成转义序列解析后，在普通可打印字符写入 VGA 之前把 ASCII 字母替换成 `*`。因此键入的原字符仍能从终端输入读取，屏幕回显按显示状态呈现。数字、标点与终端控制序列按原路径处理。普通 Minix 文件写入和串口使用各自的设备路径，保留原字符。[源码分支](https://github.com/edidada/hit-oslab-starter/tree/edidada/hitos-terminal)

## 远程验证记录

- `47b2003` / `49221655003` 的内核编译通过，QEMU 启动后的串口未出现首阶段标记，超时失败。该轮未取得键盘或 VGA 验收证据。[原运行](https://github.com/edidada/hit-oslab-starter/actions/runs/49221655003) · [工件核验](HITOS-terminal-evidence/49221655003/download-verification.json)
- `47b2003` 在原 Bochs 回归 `49222009164` 通过共享内存及前置实验。该运行使用的是首轮源码，范围为原回归。[原回归](https://github.com/edidada/hit-oslab-starter/actions/runs/49222009164)
- `e6d55d1` / `49222183135` 换回原 Bochs 镜像和几何参数。原系统调用 C 与 shell 样例通过，客体通过首阶段普通文件验证并到达 VGA 断点。校验脚本在暂停时读取串口，UART 尚未输完该阶段的确认行，本轮失败。后续改为在各阶段继续运行后核对完整串口，保留原键盘字节与屏幕检查。[原运行](https://github.com/edidada/hit-oslab-starter/actions/runs/49222183135) · [串口](HITOS-terminal-evidence/49222183135/serial.log) · [工件核验](HITOS-terminal-evidence/49222183135/download-verification.json)
- `c250b8d` / `49222422245` 的第 0 屏通过，测试程序在 F12 发出前已写完第 1 屏，因而第 1 屏断言失败。最终客体先发出等待标记并阻塞读入，驱动程序再发 F12 和回车，然后才生成下一屏。[原运行](https://github.com/edidada/hit-oslab-starter/actions/runs/49222422245) · [工件核验](HITOS-terminal-evidence/49222422245/download-verification.json)

## 最终验收

远端 `edidada/hitos-terminal` 的 `8c7954d069a18a2e6282023884214b1928178a5f` 与终态成功的 `49223011904` 一致。Bochs 客体经三次 F12 显示 `Ab-Zx!135`、`**-**!135`、`Ab-Zx!135`、`**-**!135`，其中第一次按住 850 ms。四屏的反色属性均为 `0x70`，输入 `x` 的回显依次为 `x`、`*`、`x`、`*`，客体每次都读回原 `x` 与换行。四阶段的普通文件读回和串口文本都保留原字母。已核对四份原 VGA 内存、对应截图和串口标记。测试覆盖长按后的单次切换，未单独记录 emulated typematic 的扫描码数量。[最终 Actions](https://github.com/edidada/hit-oslab-starter/actions/runs/49223011904) · [四阶段记录](HITOS-terminal-evidence/49223011904/terminal-result.json) · [遮罩截图](HITOS-terminal-evidence/49223011904/terminal-screen-1.png) · [完整串口](HITOS-terminal-evidence/49223011904/serial.log)

最终工件 `16721921779` 为 85257 字节，SHA256 `d7b1ef4554ad0719450aefafe0a8d965e47f23631da240762e8423494c9c8c7f` 匹配 API，全部 ZIP 条目 CRC 通过。原 Bochs 系统调用 C 八用例、shell 三用例及边界回归通过。同一 SHA 的 `49223197619` 也完成进程轨迹、信号量和共享内存回归。当前 MOOC 正式评分和提交仍待课程平台验收。[完整工件核验](HITOS-terminal-evidence/49223011904/download-verification.json) · [同 SHA 回归](https://github.com/edidada/hit-oslab-starter/actions/runs/49223197619)
