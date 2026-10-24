# csdiy 公开 Lab 源码与下载索引

整理日期：2026-10-24。覆盖本地课程目录；依据 [csdiy](https://csdiy.wiki/) 的[公开源文档](https://github.com/PKUFlyingPig/cs-self-learning/tree/master/docs)，并补充部分课程官方实验仓库。每门课附 csdiy 来源，便于核对期次。

## 怎么下载并开始做实验

- 优先下载“实验起点”中的框架或官方 handout。部分课程只提供 ZIP / tar.gz，并没有统一 Git 仓库。
- “参考实现”来自 csdiy 收录的社区仓库，可能含完整答案、笔记或资料，不保证是空白框架。可对照参考。
- 官网、讲义、框架、测试必须匹配同一学期；本地 projects/ 中的自编练习与官方 Lab 是两套内容。
- 已检查“实验起点”列出的 27 个 GitHub 仓库页面：26 个返回 HTTP 200，CS144/minnow 返回 404，已单独标注；courseworks 组织入口也返回 200。可访问不代表已验证模板完整性或编译通过；其余社区仓库未逐一检查。没有明确仓库时保留课程入口。
- Windows 下，xv6、CSAPP、网络及分布式课程通常适合在 WSL2 / Linux 中操作；其他课程按其官方环境要求准备。

```powershell
# 在你准备存放实验代码的位置执行，示例：
git clone https://github.com/cmu-db/bustub.git cmu-bustub
git clone https://github.com/cs144/imp.git cs144-imp
# 记录起始版本，便于与课程说明匹配
git -C cmu-bustub rev-parse HEAD
```

```bash
# MIT 官方文档中的 Git 地址，在 WSL / Linux 中执行
git clone git://g.csail.mit.edu/xv6-labs-2021
cd xv6-labs-2021
git switch util
# 分布式实验另开目录执行
# git clone git://g.csail.mit.edu/6.5840-golabs-2026 6.5840
```

GitHub 仓库也可通过 Code → Download ZIP 下载；需要 Git 分支的实验优先 clone。此文档只整理下载地址，没有批量下载实验仓库。

## Web开发

### CS142

[本地课程说明](Web%E5%BC%80%E5%8F%91/CS142/README.md) · [csdiy 来源](https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/CS142/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://web.stanford.edu/class/cs142/index.html) · [入口 2](https://web.stanford.edu/class/cs142/projects.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS571

[本地课程说明](Web%E5%BC%80%E5%8F%91/CS571/README.md) · [csdiy 来源](https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/CS571/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://cs571.org)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### fullstackopen

[本地课程说明](Web%E5%BC%80%E5%8F%91/fullstackopen/README.md) · [csdiy 来源](https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/fullstackopen/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://fullstackopen.com/zh/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### mitweb

[本地课程说明](Web%E5%BC%80%E5%8F%91/mitweb/README.md) · [csdiy 来源](https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/mitweb/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://weblab.mit.edu/schedule/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 人工智能

### CS188

[本地课程说明](%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/CS188/README.md) · [csdiy 来源](https://csdiy.wiki/%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/CS188/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://inst.eecs.berkeley.edu/~cs188/sp24/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS50AI

[本地课程说明](%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/CS50AI/README.md) · [csdiy 来源](https://csdiy.wiki/%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/CS50/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://cs50.harvard.edu/ai/2024/) · [入口 2](https://cs50.harvard.edu/ai/2020/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/cs50_ai](https://github.com/PKUFlyingPig/cs50_ai)。

### NeuralNets-ZeroToHero

[本地课程说明](%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/NeuralNets-ZeroToHero/README.md) · [csdiy 来源](https://csdiy.wiki/%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/Neural%20Networks%EF%BC%9AZero%20to%20Hero/)

- 实验起点：[作者课程代码；含完整演示实现](https://github.com/karpathy/nn-zero-to-hero)。

## 体系结构

### CA

[本地课程说明](%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/CA/README.md) · [csdiy 来源](https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/CA/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://safari.ethz.ch/architecture/fall2022/doku.php?id=start) · [入口 2](https://safari.ethz.ch/architecture/fall2022/doku.php?id=labs)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS61C

[本地课程说明](%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/CS61C/README.md) · [csdiy 来源](https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/CS61C/)

- 实验起点：[非官方 Fall 2020 作业备份](https://github.com/InsideEmpire/CS61C-Assignment)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://cs61c.org/) · [入口 2](https://www.learncs.site/docs/curriculum-resource/cs61c/syllabus)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS61C-summer20](https://github.com/PKUFlyingPig/CS61C-summer20) · [InsideEmpire/CS61C-PathwayToSuccess](https://github.com/InsideEmpire/CS61C-PathwayToSuccess) · [RisingUppercut/CS61C_2024_Fall](https://github.com/RisingUppercut/CS61C_2024_Fall)。

### DDCA

[本地课程说明](%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/DDCA/README.md) · [csdiy 来源](https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/DDCA/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://safari.ethz.ch/digitaltechnik/spring2020/) · [入口 2](https://safari.ethz.ch/digitaltechnik/spring2023/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### N2T

[本地课程说明](%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/N2T/README.md) · [csdiy 来源](https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/N2T/)

- 实验起点：[官方软件与项目模板下载](https://www.nand2tetris.org/software)；用官方工具包中的 projects 目录开始实验。
- 课程 / 作业入口（含历史备份）：[入口 1](https://www.coursera.org/learn/build-a-computer/home/week/1) · [入口 2](https://www.coursera.org/learn/nand2tetris2/home/welcome)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/NandToTetris](https://github.com/PKUFlyingPig/NandToTetris)。

## 并行与分布式系统

### CS149

[本地课程说明](%E5%B9%B6%E8%A1%8C%E4%B8%8E%E5%88%86%E5%B8%83%E5%BC%8F%E7%B3%BB%E7%BB%9F/CS149/README.md) · [csdiy 来源](https://csdiy.wiki/%E5%B9%B6%E8%A1%8C%E4%B8%8E%E5%88%86%E5%B8%83%E5%BC%8F%E7%B3%BB%E7%BB%9F/CS149/)

- 实验起点：[官方 Assignment 1；其余作业从同年度课程页进入](https://github.com/stanford-cs149/asst1)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/index.html) · [入口 2](https://gfxcourses.stanford.edu/cs149/fall21)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS149-parallel-computing](https://github.com/PKUFlyingPig/CS149-parallel-computing)。

### MIT6.824

[本地课程说明](%E5%B9%B6%E8%A1%8C%E4%B8%8E%E5%88%86%E5%B8%83%E5%BC%8F%E7%B3%BB%E7%BB%9F/MIT6.824/README.md) · [csdiy 来源](https://csdiy.wiki/%E5%B9%B6%E8%A1%8C%E4%B8%8E%E5%88%86%E5%B8%83%E5%BC%8F%E7%B3%BB%E7%BB%9F/MIT6.824/)

- 实验起点：2026 实验框架：`git://g.csail.mit.edu/6.5840-golabs-2026`；[官方 MapReduce 实验说明](https://pdos.csail.mit.edu/6.5840/labs/lab-mr.html)。使用旧年讲义时应下载该年仓库。
- 课程 / 作业入口（含历史备份）：[入口 1](https://pdos.csail.mit.edu/6.5840/schedule.html)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/MIT6.824](https://github.com/PKUFlyingPig/MIT6.824)。

## 操作系统

### CS162

[本地课程说明](%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/CS162/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/CS162/)

- 实验起点：本次未确认独立公开的 Lab 框架仓库；请从 csdiy 来源页核对作业与代码入口。
- 参考实现 / 社区资料（可能含答案）：[RisingUppercut/UCB_CS162_2025Fall](https://github.com/RisingUppercut/UCB_CS162_2025Fall)。

### HITOS

[本地课程说明](%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/HITOS/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/HITOS/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.icourse163.org/course/HIT-1002531008) · [入口 2](https://www.lanqiao.cn/courses/115)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[NaChen95/Linux0.11](https://github.com/NaChen95/Linux0.11)。

### MIT6.S081

[本地课程说明](%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/MIT6.S081/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/MIT6.S081/)

- 实验起点：2021 实验框架：`git://g.csail.mit.edu/xv6-labs-2021`；[官方 util 实验说明](https://pdos.csail.mit.edu/6.828/2021/labs/util.html)。这是 Lab 专用仓库，按实验切换 `util` 等分支。
- 课程 / 作业入口（含历史备份）：[入口 1](https://pdos.csail.mit.edu/6.828/2021/schedule.html) · [入口 2](https://pdos.csail.mit.edu/6.1810/)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/MIT6.S081-2020fall](https://github.com/PKUFlyingPig/MIT6.S081-2020fall)。

### NJUOS

[本地课程说明](%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/NJUOS/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/NJUOS/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://jyywiki.cn/OS/2022/index.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 数学基础

### information

[本地课程说明](%E6%95%B0%E5%AD%A6%E5%9F%BA%E7%A1%80/information/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E5%9F%BA%E7%A1%80/information/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/electrical-engineering-and-computer-science/6-050j-information-and-entropy-spring-2008/index.htm)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### MITLA

[本地课程说明](%E6%95%B0%E5%AD%A6%E5%9F%BA%E7%A1%80/MITLA/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E5%9F%BA%E7%A1%80/MITLA/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/mathematics/18-06sc-linear-algebra-fall-2011/syllabus/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### MITmaths

[本地课程说明](%E6%95%B0%E5%AD%A6%E5%9F%BA%E7%A1%80/MITmaths/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E5%9F%BA%E7%A1%80/MITmaths/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/18-01sc-single-variable-calculus-fall-2010/) · [入口 2](https://ocw.mit.edu/courses/18-02sc-multivariable-calculus-fall-2010/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 数学进阶

### 6.042J

[本地课程说明](%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/6.042J/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/6.042J/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/) · [入口 2](https://ocw.mit.edu/courses/electrical-engineering-and-computer-science/6-042j-mathematics-for-computer-science-fall-2010/) · [入口 3](https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-fall-2005/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### convex

[本地课程说明](%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/convex/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/convex/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://web.stanford.edu/~boyd) · [入口 2](http://stanford.edu/class/ee364a/index.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/Standford_CVX101](https://github.com/PKUFlyingPig/Standford_CVX101)。

### CS126

[本地课程说明](%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/CS126/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/CS126/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://inst.eecs.berkeley.edu/~ee126/fa20/content.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/EECS126](https://github.com/PKUFlyingPig/EECS126)。

### CS70

[本地课程说明](%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/CS70/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/CS70/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://www.eecs70.org/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/UCB-CS70](https://github.com/PKUFlyingPig/UCB-CS70)。

### numerical

[本地课程说明](%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/numerical/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/numerical/)

- 实验起点：[MIT 18.330 课程代码与作业](https://github.com/mitmath/18330)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/MIT18.330](https://github.com/PKUFlyingPig/MIT18.330)。

### The_Information_Theory_Pattern_Recognition_and_Neural_Networks

[本地课程说明](%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/The_Information_Theory_Pattern_Recognition_and_Neural_Networks/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E5%AD%A6%E8%BF%9B%E9%98%B6/The_Information_Theory_Pattern_Recognition_and_Neural_Networks/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://www.inference.org.uk/mackay/itila/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 数据库系统

### 15445

[本地课程说明](%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/15445/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/15445/)

- 实验起点：[BusTub 教学数据库框架](https://github.com/cmu-db/bustub)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://15445.courses.cs.cmu.edu/fall2019/schedule.html) · [入口 2](https://15445.courses.cs.cmu.edu/fall2020/schedule.html) · [入口 3](https://15445.courses.cs.cmu.edu/fall2021/schedule.html)。
- 参考实现 / 社区资料（可能含答案）：[ysj1173886760/Learning](https://github.com/ysj1173886760/Learning)。
- 版本提示：BusTub 不同年份的接口、测试与项目顺序会变化；按本地 Fall 2023 笔记学习时，先在该学期官网确认起始版本。

### 15799

[本地课程说明](%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/15799/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/15799/)

- 实验起点：[课程项目使用的 NoisePage Pilot](https://github.com/cmu-db/noisepage-pilot)。

### CS122

[本地课程说明](%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS122/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS122/)

- 实验起点：csdiy 提供的是 [Caltech 2019 NanoDB 代码组入口](https://gitlab.caltech.edu/cs122-19wi)，不是可直接 clone 的仓库 URL；打开后选择对应 starter 项目，若不可访问则回课程页查下载。
- 课程 / 作业入口（含历史备份）：[入口 1](http://courses.cms.caltech.edu/cs122/) · [入口 2](https://gitlab.caltech.edu/cs122-19wi)。

### CS186

[本地课程说明](%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS186/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS186/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://cs186berkeley.net/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS186](https://github.com/PKUFlyingPig/CS186)。

### CS346

[本地课程说明](%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS346/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS346/)

- 实验起点：[csdiy 指定 RedBase 课程代码](https://github.com/junkumar/redbase)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://web.stanford.edu/class/cs346/2015/)。

## 数据科学

### Data100

[本地课程说明](%E6%95%B0%E6%8D%AE%E7%A7%91%E5%AD%A6/Data100/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%A7%91%E5%AD%A6/Data100/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ds100.org/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 数据结构与算法

### 6.006

[本地课程说明](%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/6.006/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/6.006/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/) · [入口 2](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/pages/assignments/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### 6.046

[本地课程说明](%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/6.046/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/6.046/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/) · [入口 2](https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### Algo

[本地课程说明](%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/Algo/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/Algo/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.coursera.org/learn/algorithms-part1) · [入口 2](https://www.coursera.org/learn/algorithms-part2)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/Princeton-Algorithm](https://github.com/PKUFlyingPig/Princeton-Algorithm)。

### CS170

[本地课程说明](%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/CS170/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/CS170/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://cs170.org/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/UCB-CS170](https://github.com/PKUFlyingPig/UCB-CS170)。

### CS61B

[本地课程说明](%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/CS61B/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/CS61B/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://sp24.datastructur.es/) · [入口 2](https://fa23.datastructur.es/) · [入口 3](https://sp23.datastructur.es/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS61B](https://github.com/PKUFlyingPig/CS61B) · [InsideEmpire/CS61B-PathwayToSuccess](https://github.com/InsideEmpire/CS61B-PathwayToSuccess)。

## 机器学习

### CS189

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/CS189/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/CS189/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.eecs189.org/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS229

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/CS229/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/CS229/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://cs229.stanford.edu)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS229](https://github.com/PKUFlyingPig/CS229)。

### ML

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/ML/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/ML/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.coursera.org/specializations/machine-learning-introduction)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 机器学习系统

### AICS

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/AICS/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/AICS/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://novel.ict.ac.cn/aics/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[ysj1173886760/Learning](https://github.com/ysj1173886760/Learning)。

### CMU10-414

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CMU10-414/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CMU10-414/)

- 实验起点：[官方 HW0；其他作业从课程页按期次获取](https://github.com/dlsyscourse/hw0)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://dlsyscourse.org) · [入口 2](https://dlsyscourse.org/assignments/)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CMU10-714](https://github.com/PKUFlyingPig/CMU10-714) · [Crazy-Ryan/CMU-10-714](https://github.com/Crazy-Ryan/CMU-10-714)。

### CMU15-442

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CMU15-442/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CMU15-442/)

- 实验起点：[官方 Assignment 1](https://github.com/mlsyscourse/assignment1)。
- 实验起点：[官方分布式训练作业](https://github.com/mlsyscourse/assignment-distributed-training)。
- 实验起点：[官方 GEMM 作业](https://github.com/mlsyscourse/assignment-tirx-gemm)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://mlsyscourse.org/)。
- 参考实现 / 社区资料（可能含答案）：[RisingUppercut/CMU_15442_2026Spring](https://github.com/RisingUppercut/CMU_15442_2026Spring)。

### CSE234

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CSE234/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CSE234/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://hao-ai-lab.github.io/cse234-w25/) · [入口 2](https://hao-ai-lab.github.io/cse234-w25/assignments/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### EML

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/EML/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/EML/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://hanlab.mit.edu/courses/2024-fall-65940) · [入口 2](https://hanlab.mit.edu/courses/2023-fall-65940)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/MIT6.5940_TinyML](https://github.com/PKUFlyingPig/MIT6.5940_TinyML)。

### MLC

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/MLC/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/MLC/)

- 实验起点：[官方 notebooks；assignment 子目录](https://github.com/mlc-ai/notebooks)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://mlc.ai/summer22-zh/)。

## 机器学习进阶

### CMU10-708

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/CMU10-708/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/CMU10-708/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://sailinglab.github.io/pgm-spring-2019/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS229M

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/CS229M/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/CS229M/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://web.stanford.edu/class/stats214/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### STA4273

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/STA4273/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/STA4273/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### STAT8201

[本地课程说明](%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/STAT8201/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/STAT8201/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://stat.columbia.edu/~cunningham/teaching/GR8201/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 深度学习

### CMU11-785

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CMU11-785/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CMU11-785/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://deeplearning.cs.cmu.edu/S26/index.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS224n

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS224n/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS224n/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://web.stanford.edu/class/cs224n/index.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS224n](https://github.com/PKUFlyingPig/CS224n)。

### CS224w

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS224w/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS224w/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://web.stanford.edu/class/cs224w/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS230

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS230/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS230/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.coursera.org/specializations/deep-learning)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS231

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS231/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS231/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://cs231n.stanford.edu/) · [入口 2](http://cs231n.stanford.edu/schedule.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS285

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS285/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS285/)

- 实验起点：[官方历史作业仓库；注意学期目录](https://github.com/berkeleydeeprlcourse/homework)。
- 课程 / 作业入口（含历史备份）：[入口 1](http://rail.eecs.berkeley.edu/deeprlcourse/)。

### EECS498-007

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/EECS498-007/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/EECS498-007/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[Michael-Jetson/ML_DL_CV_with_pytorch](https://github.com/Michael-Jetson/ML_DL_CV_with_pytorch)。

### LHY

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/LHY/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/LHY/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://speech.ee.ntu.edu.tw/~hylee/ml/2023-spring.php) · [入口 2](https://speech.ee.ntu.edu.tw/~hylee/ml/2025-spring.php)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### MIT6-7960

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/MIT6-7960/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/MIT6-7960/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/6-7960-deep-learning-fall-2024/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### NYU-DLSP21

[本地课程说明](%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/NYU-DLSP21/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/NYU-DLSP21/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://atcold.github.io/NYU-DLSP21/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 深度生成模型

### MIT6.S184

[本地课程说明](%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/MIT6.S184/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/MIT6.S184/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://diffusion.csail.mit.edu/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CMU11-667

[本地课程说明](%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU11-667/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU11-667/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://cmu-llms.org/) · [入口 2](https://cmu-llms.org/assignments/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CMU11-711

[本地课程说明](%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU11-711/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU11-711/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.phontron.com/class/anlp-fall2024/) · [入口 2](https://www.phontron.com/class/anlp-fall2024/assignments/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CMU11-868

[本地课程说明](%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU11-868/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU11-868/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://llmsystem.github.io/llmsystem2025spring/) · [入口 2](https://llmsystem.github.io/llmsystem2025springhw/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CMU15-779

[本地课程说明](%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU15-779/README.md) · [csdiy 来源](https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/%E5%A4%A7%E8%AF%AD%E8%A8%80%E6%A8%A1%E5%9E%8B/CMU15-779/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://www.cs.cmu.edu/~zhihaoj2/15-779/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 电子基础

### EE16

[本地课程说明](%E7%94%B5%E5%AD%90%E5%9F%BA%E7%A1%80/EE16/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%94%B5%E5%AD%90%E5%9F%BA%E7%A1%80/EE16/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://inst.eecs.berkeley.edu/~ee16a/su20/) · [入口 2](https://eecs16b.org/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/EE16A](https://github.com/PKUFlyingPig/EE16A)。

### signal

[本地课程说明](%E7%94%B5%E5%AD%90%E5%9F%BA%E7%A1%80/signal/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%94%B5%E5%AD%90%E5%9F%BA%E7%A1%80/signal/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://inst.eecs.berkeley.edu/~ee120/fa19/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/UCB-EE120](https://github.com/PKUFlyingPig/UCB-EE120)。

### Signals_and_Systems_AVO

[本地课程说明](%E7%94%B5%E5%AD%90%E5%9F%BA%E7%A1%80/Signals_and_Systems_AVO/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%94%B5%E5%AD%90%E5%9F%BA%E7%A1%80/Signals_and_Systems_AVO/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/resources/res-6-007-signals-and-systems-spring-2011/index.htm) · [入口 2](https://ocw.mit.edu/resources/res-6-007-signals-and-systems-spring-2011/assignments)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 系统安全

### CS161

[本地课程说明](%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CS161/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CS161/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://su20.cs161.org/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/UCB-CS161](https://github.com/PKUFlyingPig/UCB-CS161)。

### CSE365

[本地课程说明](%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CSE365/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CSE365/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://pwn.college/cse365-s2025/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CSE466

[本地课程说明](%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CSE466/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CSE466/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://dojo.pwn.college/cse466/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### MIT6.1600

[本地课程说明](%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/MIT6.1600/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/MIT6.1600/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://61600.csail.mit.edu/2023/) · [入口 2](https://61600.csail.mit.edu/2022/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/MIT6.1600](https://github.com/PKUFlyingPig/MIT6.1600)。

### MIT6.858

[本地课程说明](%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/MIT6.858/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/MIT6.858/)

- 实验起点：[官方 secfs 实验框架](https://github.com/mit-pdos/secfs-skeleton)。
- 课程 / 作业入口（含历史备份）：[入口 1](http://css.csail.mit.edu/6.858/2022/)。

### SEEDLabs

[本地课程说明](%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/SEEDLabs/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/SEEDLabs/)

- 实验起点：[官方实验材料；Labsetup 提供环境与代码](https://github.com/seed-labs/seed-labs)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://seedsecuritylabs.org/index.html) · [入口 2](https://seedsecuritylabs.org/labsetup.html) · [入口 3](https://seedsecuritylabs.org/Labs_20.04/Software/Buffer_Overflow_Setuid/)。
- 参考实现 / 社区资料（可能含答案）：[LaPhilosophie/seedlab](https://github.com/LaPhilosophie/seedlab)。

## 编程入门

### AUT1400

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/AUT1400/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/cpp/AUT1400/)

- 实验起点：[courseworks 组织入口](https://github.com/courseworks) 不是单个仓库；需选择 AP1400 对应年份的 homework，不能直接 clone 组织 URL。

### CS106B_CS106X

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/CS106B_CS106X/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/cpp/CS106B_CS106X/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://web.stanford.edu/class/cs106b/) · [入口 2](https://web.stanford.edu/class/archive/cs/cs106b/cs106b.1224/) · [入口 3](https://web.stanford.edu/class/cs106x/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[akun0311/CS106B-X-CS106L-](https://github.com/akun0311/CS106B-X-CS106L-) · [Andy-xiaokang/CS106B](https://github.com/Andy-xiaokang/CS106B)。

### CS106L

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/CS106L/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/cpp/CS106L/)

- 实验起点：[csdiy 指定 Assignment 1 下载仓库](https://github.com/snme/cs106L-assignment1)。
- 实验起点：[csdiy 指定 Assignment 2 下载仓库](https://github.com/snme/cs106L-assignment2)。
- 课程 / 作业入口（含历史备份）：[入口 1](http://web.stanford.edu/class/cs106l/)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS106L](https://github.com/PKUFlyingPig/CS106L)。

### CS110L

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/CS110L/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Rust/CS110L/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://reberhardt.com/cs110l/spring-2020/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS110L](https://github.com/PKUFlyingPig/CS110L) · [fung-hwang/CS110L-2020spr](https://github.com/fung-hwang/CS110L-2020spr)。

### cs220

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/cs220/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Rust/cs220/)

- 实验起点：[官方课程与 assignments](https://github.com/kaist-cp/cs220)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://doc.rust-lang.org/book/) · [入口 2](https://docs.google.com/presentation/d/17G3SwkE_tq0H3lTt9N0ysIbHhqDZBfHkoWD5LwwAKSo/edit#slide=id.p) · [入口 3](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Rust/CS110L/)。

### CS3110

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/CS3110/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Functional/CS3110/)

- 实验起点：本次未确认独立公开的 Lab 框架仓库；请从 csdiy 来源页核对作业与代码入口。
- 参考实现 / 社区资料（可能含答案）：[featherwit001/CS3110_OCaml_Programming](https://github.com/featherwit001/CS3110_OCaml_Programming)。

### cs431

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/cs431/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Rust/cs431/)

- 实验起点：[官方课程与 homework](https://github.com/kaist-cp/cs431)。

### CS50

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/CS50/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/C/CS50/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://cs50.harvard.edu/x/2025/) · [入口 2](https://cs50.harvard.edu/x/2024/) · [入口 3](https://cs50.harvard.edu/x/2023/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[mancuoj/CS50x](https://github.com/mancuoj/CS50x)。

### CS50P

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/CS50P/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Python/CS50P/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://cs50.harvard.edu/python/2022/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[mancuoj/CS50P](https://github.com/mancuoj/CS50P)。

### CS61A

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/CS61A/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Python/CS61A/)

- 实验起点：[非官方 Fall 2024 作业备份；先看 README 确认模板内容](https://github.com/InsideEmpire/CS61A-Assignments)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://cs61a.org) · [入口 2](https://lr2933.github.io/cs61a-spring-2026/) · [入口 3](https://insideempire.github.io/CS61A-Website-Archive/)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS61A](https://github.com/PKUFlyingPig/CS61A) · [InsideEmpire/CS61A-PathwayToSuccess](https://github.com/InsideEmpire/CS61A-PathwayToSuccess)。

### DeCal

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/DeCal/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/DeCal/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://decal.ocf.berkeley.edu/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### Haskell-MOOC

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Haskell-MOOC/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Functional/Haskell-MOOC/)

- 实验起点：[官方课程、练习与测试](https://github.com/moocfi/haskell-mooc)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://haskell.mooc.fi/)。
- 参考实现 / 社区资料（可能含答案）：[showthesunli/haskell-mooc](https://github.com/showthesunli/haskell-mooc)。

### MIT-Missing-Semester

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/MIT-Missing-Semester/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/MIT-Missing-Semester/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://missing.csail.mit.edu/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### MIT6.092

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/MIT6.092/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Java/MIT%206.092/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/6-092-introduction-to-programming-in-java-january-iap-2010/pages/syllabus/) · [入口 2](https://ocw.mit.edu/courses/6-092-introduction-to-programming-in-java-january-iap-2010/pages/assignments/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[SinanTang/MIT6092-Introduction-to-Programming-in-Java_problem-sets](https://github.com/SinanTang/MIT6092-Introduction-to-Programming-in-Java_problem-sets) · [sirrice/6092](https://github.com/sirrice/6092) · [Harbour-z/Course_learning](https://github.com/Harbour-z/Course_learning)。

### MIT6.100L

[本地课程说明](%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/MIT6.100L/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E5%85%A5%E9%97%A8/Python/MIT6.100L/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ocw.mit.edu/courses/6-100l-introduction-to-cs-and-programming-using-python-fall-2022/pages/material-by-lecture/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[Alidme/MIT6.100L](https://github.com/Alidme/MIT6.100L)。

## 编程语言设计与分析

### Cambridge-Semantics

[本地课程说明](%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/Cambridge-Semantics/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/Cambridge-Semantics/)

- 实验起点：csdiy 说明 supervision 作业及答案不公开；可从课程页面获取公开历年试题。
- 课程 / 作业入口（含历史备份）：[入口 1](https://www.cl.cam.ac.uk/teaching/2324/Semantics/) · [入口 2](https://www.cl.cam.ac.uk/teaching/exams/pastpapers/t-SemanticsofProgrammingLanguages.html)。

### CS242

[本地课程说明](%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/CS242/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/CS242/)

- 实验起点：[官方 2019 秋作业框架](https://github.com/stanford-cs242/f19-assignments)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://web.stanford.edu/class/cs242/) · [入口 2](https://stanford-cs242.github.io/f19/) · [入口 3](https://stanford-cs242.github.io/f19/assignments/)。

### NJU-SoftwareAnalysis

[本地课程说明](%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/NJU-SoftwareAnalysis/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/NJU-SoftwareAnalysis/)

- 实验起点：[官方 Tai-e 框架；实验分支按教学文档选择](https://github.com/pascal-lab/Tai-e)。
- 课程 / 作业入口（含历史备份）：[入口 1](https://tai-e.pascal-lab.net/lectures.html) · [入口 2](https://tai-e.pascal-lab.net/intro/overview.html)。

### PKU-SoftwareAnalysis

[本地课程说明](%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/PKU-SoftwareAnalysis/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/PKU-SoftwareAnalysis/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://xiongyingfei.github.io/SA/2020/main.htm) · [入口 2](https://xiongyingfei.github.io/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 编译原理

### CS143

[本地课程说明](%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/CS143/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/CS143/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://web.stanford.edu/class/cs143/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[skyzluo/CS143-Compilers-Stanford](https://github.com/skyzluo/CS143-Compilers-Stanford)。

### CS420

[本地课程说明](%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/CS420/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/CS420/)

- 实验起点：[官方课程与 homework](https://github.com/kaist-cp/cs420)。

### NJU-Compilers

[本地课程说明](%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/NJU-Compilers/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/NJU-Compilers/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/) · [入口 2](http://docs.compilers.cpl.icu/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### PKU-Compilers

[本地课程说明](%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/PKU-Compilers/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/PKU-Compilers/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://blog.maxxsoft.net/index.php/archives/145/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### SJTU-Compilers

[本地课程说明](%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/SJTU-Compilers/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/SJTU-Compilers/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ipads.se.sjtu.edu.cn/courses/compilers)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### USTC-Compilers

[本地课程说明](%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/USTC-Compilers/README.md) · [csdiy 来源](https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/USTC-Compilers/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://ustc-compiler-principles.github.io/2023) · [入口 2](https://ustc-compiler-principles.github.io/textbook)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 计算机图形学

### 15462

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/15462/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/15462/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://15462.courses.cs.cmu.edu/fall2022/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### CS148

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/CS148/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/CS148/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://web.stanford.edu/class/cs148/index.html) · [入口 2](https://web.stanford.edu/class/cs148/assignments.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### GAMES101

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES101/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES101/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://games-cn.org/intro-graphics/) · [入口 2](https://sites.cs.ucsb.edu/~lingqi/teaching/games101.html) · [入口 3](http://games-cn.org/forums/topic/allhw/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[ysj1173886760/Learning](https://github.com/ysj1173886760/Learning)。

### GAMES103

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES103/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES103/)

- 实验起点：[非官方作业材料汇总](https://github.com/indevn/GAMES103)。
- 课程 / 作业入口（含历史备份）：[入口 1](http://games-cn.org/games103/)。

### GAMES202

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES202/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES202/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://sites.cs.ucsb.edu/~lingqi/teaching/games202.html) · [入口 2](http://games-cn.org/forums/topic/games202zuoyehuizong/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

### USTC-CG

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/USTC-CG/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/USTC%20ComputerGraphics/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://staff.ustc.edu.cn/~lgliu/Courses/ComputerGraphics_2020_spring-summer/default.htm)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 计算机系统基础

### CS110

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E5%9F%BA%E7%A1%80/CS110/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E5%9F%BA%E7%A1%80/CS110/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[xuzheng465/Stanford_CS110](https://github.com/xuzheng465/Stanford_CS110)。

### CSAPP

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E5%9F%BA%E7%A1%80/CSAPP/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E5%9F%BA%E7%A1%80/CSAPP/)

- 实验起点：[官方 Lab 下载页](http://csapp.cs.cmu.edu/3e/labs.html)：下载各项 Self-Study Handout（压缩包），无需 Git 仓库。Bomb / Attack 的自学包以页面实际提供内容为准。
- 课程 / 作业入口（含历史备份）：[入口 1](http://csapp.cs.cmu.edu/) · [入口 2](http://csapp.cs.cmu.edu/3e/labs.html)。

## 计算机网络

### CS144

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/CS144/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/CS144/)

- 实验起点：[2026 秋季官方 Imp 框架](https://github.com/cs144/imp)，本次检查 HTTP 200；地址来自 [Checkpoint 0 官方文档第 5.1 节](https://cs144.github.io/assignments/check0.pdf)。当期要求 C++23，与本地 2024 / C++17 笔记的框架、测试及工具链不同。
- 历史地址：[csdiy 收录的官方 minnow 框架](https://github.com/CS144/minnow) 在本次检查中返回 HTTP 404（旧 sponge 地址也返回 404），暂不能直接下载；当期请使用上述 Imp 仓库。下方社区仓库仅作历史资料 / 实现参考。
- 课程 / 作业入口（含历史备份）：[入口 1](https://cs144.github.io/)。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS144-Computer-Network](https://github.com/PKUFlyingPig/CS144-Computer-Network)。
- 版本提示：csdiy 提醒官方仓库曾按学年重置；下载后保留本地副本及 commit SHA，并按对应 checkpoint 文档操作。

### CS168

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/CS168/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/CS168/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://sp25.cs168.io/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/UCB-CS168](https://github.com/PKUFlyingPig/UCB-CS168)。

### topdown

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/topdown/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/topdown/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://gaia.cs.umass.edu/kurose_ross/index.php) · [入口 2](https://gaia.cs.umass.edu/kurose_ross/wireshark.php)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/Computer-Network-A-Top-Down-Approach](https://github.com/PKUFlyingPig/Computer-Network-A-Top-Down-Approach)。

### topdown_ustc

[本地课程说明](%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/topdown_ustc/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/topdown_ustc/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://staff.ustc.edu.cn/~qzheng/teaching.html)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。

## 软件工程

### 17803

[本地课程说明](%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/17803/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/17803/)

- 实验起点：csdiy 明确标注作业未公开；不把课程讲义仓库当作 Lab 模板。
- 课程 / 作业入口（含历史备份）：[入口 1](https://bvasiles.github.io/empirical-methods/) · [入口 2](https://bvasiles.github.io/empirical-methods/fall-2022/) · [入口 3](https://bvasiles.github.io/empirical-methods/spring-2021/)。

### 6031

[本地课程说明](%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/6031/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/6031/)

- 课程 / 作业入口（含历史备份）：[入口 1](https://web.mit.edu/6.031/) · [入口 2](https://web.mit.edu/6.031/www/sp22/) · [入口 3](https://web.mit.edu/6.031/www/sp21/)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/MIT6.031-software-construction](https://github.com/PKUFlyingPig/MIT6.031-software-construction)。

### CS169

[本地课程说明](%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/CS169/README.md) · [csdiy 来源](https://csdiy.wiki/%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/CS169/)

- 课程 / 作业入口（含历史备份）：[入口 1](http://www.saasbook.info/courses)。
- 实验起点：本次未确认独立公开的 Lab 框架仓库；从上述作业入口获取当期代码或下载包。
- 参考实现 / 社区资料（可能含答案）：[PKUFlyingPig/CS169-Software-Engineering](https://github.com/PKUFlyingPig/CS169-Software-Engineering)。
