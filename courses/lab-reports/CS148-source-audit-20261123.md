# CS148 Fall2026 官方工程入口复核

[当前作业页](https://web.stanford.edu/class/cs148/assignments.html)仍发布HW1–HW8及项目；本次读取[HW3手册](https://web.stanford.edu/class/cs148/hws/hw3/cs148-hw3.pdf)并提取PDF链接注释，找到以下官方匿名公开工程：

| 对应Blender版本 | 官方工程 | 完整下载字节 |
|---|---|---:|
| 4.3及以下 | [HW3工程](https://web.stanford.edu/class/cs148/hws/hw3/cs148-hw3-blender4_3.blend) | 2186884 |
| 4.4及以上 | [HW3工程](https://web.stanford.edu/class/cs148/hws/hw3/cs148-hw3-blender4_4.blend) | 2187031 |

两文件匿名完整GET均200，文件头BLENDER，已下载至D:/develops/git/github/py/cs148-fa26-assets/hw3。手册描述Python代码嵌入工程供补全。URL、字节数及SHA256见[机器清单](CS148-source-audit-20261123.json)，跨机可按同一直链重新下载再核验。没有新增独立Python源文件，也未启动Blender或执行实验。

此前HW1登录工程和现场演示边界保留，但不能据此断言HW3工程也必须登录。此发现是官方公开下载资源，尚未确认独立公开GitHub starter，因此未伪造fork记录、未登记实验完成。HW8已列在当前作业页，具体附件仍待继续审计。

## 全部当期手册索引与下载限制

已沿官方作业页逐个解析 HW1–HW8 和 Final Project 的真实 PDF 地址，见[手册索引](CS148-handout-index-20261123.json)。HW1、HW5、HW8 可通过网页工具读取；HW5 首页明确提供 Blender 4.4 前后两份场景/代码工程，需继续提取附件并完整下载核验。HW8 的建模与纹理部分沿用自己在 HW7 创建的对象，不能把讲义截图当独立 starter。

HW2/HW4/HW6/HW7/FinalProject 的网页读取受工具文件大小限制；工具报告的大小分别为 25,675,887 / 50,524,495 / 11,002,742 / 11,444,511 / 61,089,003 字节。这不是404或身份验证失败。此前批量读取40MiB上限不足以容纳HW4和最终项目，后续下载器需流式读取并单项记录失败，不能因某份大文件而丢失整批清单。

该索引补充来源和下一步操作，不表示新增GitHub仓库、不表示实验已完成。

## HW5完整手册与两份官方工程直链

分段下载均核对Content-Range后拼接，完整手册4,104,978字节，SHA256 `0cd5978812b012c429d026424a0bd34e0ed437f1c185674df971802d639baea6`，pypdf成功读取11页及链接注释。原始注释URL清单见[HW5手册记录](CS148-hw5-handout-20261123.json)。

- [Blender 4.4以前工程](https://web.stanford.edu/class/cs148/hws/hw5/cs148-hw5-before4_4.blend)：匿名HEAD 200，Content-Length 1,314,748。
- [Blender 4.4及以上工程](https://web.stanford.edu/class/cs148/hws/hw5/cs148-hw5-4_4.blend)：匿名HEAD 200，Content-Length 1,354,341。

此时HEAD和手册注释已核实，工程完整下载/BLENDER头/哈希仍须单独核对；没有启动Blender或执行实验。完整PDF已放在D:/develops/git/github/py/cs148-fa26-assets/handouts/hw5.pdf，旧.partial仅为下载恢复残留，不代表最新手册状态。

## HW5工程完整下载结果

Blender 4.4+版本已完整分段下载并校验Content-Range，总计1,354,341字节，BLENDER头有效，SHA256 `0540023e22bc01ed98be39e005ba86b837225bd14762077be8f970f5f9da9995`。本地路径D:/develops/git/github/py/cs148-fa26-assets/hw5/cs148-hw5-4_4.blend。完整元数据见[HW5工程清单](CS148-hw5-assets-20261123.json)。这替代上节对该版本“待完整核验”的历史描述。

4.4以前版本仅后两段完整，前两段仍待恢复；未把部分下载记录为成功。需要继续补齐的字节范围是0–328686，以及513071–657373（第二段已有328687–513070）；已下载片段在同目录的`.range-*`文件，不应从头覆盖已验证片段。没有启动Blender、补全内嵌Python、运行或验收实验；独立公开GitHub starter仍未确认。

## 两版本工程已补齐，内嵌源码已静态核对（最新）

旧版现已完整取得1,314,748字节，SHA256 `aabc37ccbe21ae54ba44d07da0dbabaa2181c5b7d8a10a9a601b9385f774e820`，各分段范围/总长度/BLENDER头均通过。因此上文“尚缺段”是历史状态。

新增只读工具[inspect_blender_texts.py](https://github.com/edidada/ai_agent_scripts/blob/f5e329fb099d5793d3ac9d380b5968c67b845f79/py/inspect_blender_texts.py)，按用户要求仅保存在集中脚本库py目录，README索引已更新；没有执行内嵌代码。现代版插件260行、旧版259行；UI均232行且源哈希相同。插件差别为版本标识与RenderEngine构造函数，两个版本都保留面积光源填空、固定单样本等未实现内容。

源码/行号/函数/哈希及静态语法结果见两份embedded-source JSON；工具尚未通过远端Blender Text.as_string交叉验证，不把自有解析器当课程验收。下一步按[HW5范围审计](CS148-HW5-scope-audit.md)在独立分支/workflow实现四项要求并生成真实规定尺寸图像；未执行实验、未登记完成，仍未确认官方GitHub starter。
