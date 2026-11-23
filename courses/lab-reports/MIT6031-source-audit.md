# MIT 软件构造及 NJU 编译课程来源复核

核实时间：2026-11-04。本次仅取得来源证据和下载包，未运行或完成实验；课程完成记录仍为57条，未确认当期starter的课程仍为20门。

## MIT 6.031 / 6.102

官方 [6.031 Spring2022 PS0](https://web.mit.edu/6.031/www/sp22/psets/ps0/) 已使用 TypeScript，实验在 github.mit.edu/6031-sp22 发放；旁听者只读克隆说明不等于允许匿名下载。当前后继课6.102 Spring2026的身份要求仍按已有核查保留。

原CSDIY条目也明确列出6.005 Spring2016 OCW。此次从该官方站每份题目页找到并实际下载以下五个源码ZIP，检查ZIP结构、Java源文件及待实现标记；未使用社区完成答案。它们属于前身课程历史材料，不能替代当前6.031/6.102源码，也不能说明已经取得最新框架。

| 作业 | 官方说明 | 官方源码 |
| --- | --- | --- |
| PS0 Turtle Graphics | [题目](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps0/) | [ps0.zip](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps0/ps0.zip) |
| PS1 Tweet Tweet | [题目](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps1/) | [ps1.zip](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps1/ps1.zip) |
| PS2 Poetic Walks | [题目](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps2/) | [ps2.zip](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps2/ps2.zip) |
| PS3 Expressivo | [题目](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps3/) | [ps3.zip](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps3/ps3.zip) |
| PS4 Multiplayer Minesweeper | [题目](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps4/) | [ps4.zip](https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps4/ps4.zip) |

完整SHA-256、字节数、Java文件数量、题目页包含下载链接的校验见[机器下载审计](MIT6005-S16-download-audit.json)。原始包缓存在langnote的 `.git/csdiy-cache/mit6005-s16/`。未解包成实验工程、未创建fork、未编译或运行；后续如开展历史自学，需另建明确命名的6.005仓库、JDK17 Maven/Gradle及每PS独立工作流，不能把历史材料悄悄替换成2026课程。

## NJU 编译原理

通过教师组织API逐项检查 [compilers-labs-antlr](https://github.com/courses-at-nju-by-hfwei/compilers-labs-antlr)，固定提交 `5803ae4574406343fb659dfd020b7cd9797871fb`（2022-01-08）。该仓库只有Markdown、GitBook图片、LICENSE等；lab1～lab4的README仅标题，真正内容为补充指导文档。Lab1明确说明目标语言为C--，需要另读Project_1.pdf，指导中嵌入Main.java片段与TODO，而不是完整框架源文件。

因此不能仅凭lab目录名把它登记为独立starter，也不能把此C--/ANTLR材料与同组织2022秋SysY的 [compiler-tutorial](https://github.com/courses-at-nju-by-hfwei/compiler-tutorial) 混用。2024-compilers-coding仍是课堂示例；没有证据可将它们称作2026完整实验框架。本次保留来源未确认状态，并补充确切排除理由。

## 2026-11-23 最新期次入口复查

匿名直连GET确认官方https://web.mit.edu/6.102/www/仍跳转sp26/（HTTP200、23532字节），页面链接仍指向6102-sp26组织、sp26的PS0–PS4和项目入口。fa26/及fa26/psets/ps0/实际HTTP404，网页工具读取失败已由真实状态码补证。不能把这些404说成课程永远没有秋季开课，也不能据旧历史ZIP声称取得当期starter。机器证据MIT6102-20261123-term-audit.json保存时间、完整页面哈希与链接；本轮不改变身份受限发放渠道或完成数。
