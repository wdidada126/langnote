# csdiy

https://csdiy.wiki/%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/6031/#_1

数据结构与算法
UCB CS61B: Data Structures and Algorithms
Coursera: Algorithms I & II
MIT 6.006: Introduction to Algorithms
MIT 6.046: Design and Analysis of Algorithms
UCB CS170: Efficient Algorithms and Intractable Problems

软件工程
MIT 6.031: Software Construction
UCB CS169: software engineering
CMU 17-803: Empirical Methods

计算机系统基础
CMU 15-213: CSAPP
Stanford CS110: Principles of Computer Systems

体系结构
Coursera: Nand2Tetris
UCB CS61C: Great Ideas in Computer Architecture
ETHz: Digital Design and Computer Architecture
ETHz: Computer Architecture

操作系统
MIT 6.1810 (6.S081): Operating System Engineering
UCB CS162: Operating Systems and Systems Programming
NJU OS: Operating System Design and Implementation
HIT OS: Operating System

并行与分布式系统
CMU 15-418/Stanford CS149: Parallel Computing
MIT 6.5840 (6.824): Distributed System

计算机系统安全
UCB CS161: Computer Security
MIT 6.1600: Foundations of Computer Security
MIT 6.858: Computer System Security
ASU CSE365: Introduction to Cybersecurity
ASU CSE466: Computer Systems Security
SU SEED Labs

计算机网络
UCB CS168: Introduction to the Internet: Architecture and Protocols
Stanford CS144: Computer Network
USTC Computer Networking:A Top-Down Approach
Computer Networking: A Top-Down Approach

数据库系统
UCB CS186: Introduction to Database System
CMU 15-445: Database Systems
Caltech CS122: Database System Implementation
Stanford CS346: Database System Implementation
CMU 15-799: Special Topics in Database Systems

编译原理
PKU 编译原理实践
Stanford CS143: Compilers
NJU 编译原理
KAIST CS420: Compiler Design
USTC 编译原理与技术
SJTU 编译原理

编程语言设计与分析
Stanford CS242: Programming Languages
NJU 软件分析
PKU 软件分析
Cambridge: Semantics of Programming Languages

计算机图形学
GAMES101
GAMES202
GAMES103
Stanford CS148
CMU 15-462
USTC CG

Web开发
MIT web development course
Stanford CS142: Web Applications
University of Helsinki: Full Stack open 2022
CS571 Building UI (React & React Native)

数据科学
UCB Data100: Principles and Techniques of Data Science

人工智能
Neural Networks: Zero to Hero
Harvard CS50's Introduction to AI with Python
UCB CS188: Introduction to Artificial Intelligence

机器学习
Coursera: Machine Learning
Stanford CS229: Machine Learning
UCB CS189: Introduction to Machine Learning

机器学习系统
CMU 15-442/642: Machine Learning Systems
智能计算系统
CMU 10-414/714: Deep Learning Systems
MIT6.5940: TinyML and Efficient Deep Learning Computing
Machine Learning Compilation
UCSD CSE234: Data Systems for Machine Learning

深度学习
Coursera: Deep Learning
国立台湾大学: 李宏毅机器学习
CMU 11-785: Introduction to Deep Learning
MIT 6.7960: Deep Learning
NYU DLSP21: NYU Deep Learning Spring 2021
UMich EECS 498-007 / 598-005: Deep Learning for Computer Vision
Stanford CS231n: CNN for Visual Recognition
Stanford CS224n: Natural Language Processing
Stanford CS224w: Machine Learning with Graphs
UCB CS285: Deep Reinforcement Learning

深度生成模型
学习路线图
MIT 6.S184: Generative AI with Stochastic Differential Equations
大语言模型

机器学习进阶
学习路线图
CMU 10-708: Probabilistic Graphical Models
Columbia STAT 8201: Deep Generative Models
U Toronto STA 4273 Winter 2021: Minimizing Expectations
Stanford STATS214 / CS229M: Machine Learning Theory

<!-- csdiy-lab-catalog:start -->

## 课程 Lab 源码与实验进度（2026-11-03 更新）

本表逐门对应上面的 **83 门具体课程**，保留原清单。`学习路线图` 和 `大语言模型` 是主题入口，未擅自替换成某一门课程。

选择顺序：最新已公开的同名课程期次 → 当期官方模板 → 官方滚动仓库；GitHub 最近一次 push 不能单独证明课程期次最新。历史模板、讲义、演示实现与实验起点分别注明。没有公开 GitHub starter 的课程保留官方入口，未把社区答案冒充模板。

**状态边界：fork/clone/建立分支只代表工作区准备完成；只有实验实现、对应测试通过并有报告，才登记为已验收。当前表仍有待核实和未实现项，不能理解成全部课程已完成。**

[机器可读台账](../courses/csdiy-lab-catalog.json) · [完整旧索引及下载入口](../courses/csdiy-lab-repositories.md) · [尚缺源码逐门说明](../courses/lab-reports/remaining-sources.md)

当前有 56 门登记来源记录，另 27 门尚无独立公开 starter；已有 39 项带提交、报告和成功 Actions 的实验记录。来源记录包含注明的历史版、发行包镜像、空仓库与占位说明，不等于课程实验已完成。

| # | 课程 | 期次 / 官方入口 | 已核实 GitHub Lab 与 edidada fork | 本地目录 / 分支 | 实验与验证 |
| ---: | --- | --- | --- | --- | --- |
| 1 | UCB CS61B: Data Structures and Algorithms | Fall 2026<br>[课程入口](https://fa26.datastructur.es/) | [Berkeley-CS61B/skeleton-fa26](https://github.com/Berkeley-CS61B/skeleton-fa26) → [fork](https://github.com/edidada/cs61b-fa26)<br>基线 `b428f862f54f` | `D:\develops\git\github\java\cs61b-fa26`<br>`edidada/cs61b-labs` | 7 个 Lab 和 proj1 已验证；其余作业/项目未完成<br>[lab02](https://github.com/edidada/cs61b-fa26/blob/edidada/lab02/reports/lab02.md)：Maven/Gradle 通过 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41439135159)<br>[lab03](https://github.com/edidada/cs61b-fa26/blob/edidada/lab03/reports/lab03.md)：Maven/Gradle 通过 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41439125348)<br>[lab05](https://github.com/edidada/cs61b-fa26/blob/edidada/lab05/reports/lab05.md)：Maven/Gradle 通过 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41439624002)<br>[lab06](https://github.com/edidada/cs61b-fa26/blob/edidada/lab06/reports/lab06.md)：Maven/Gradle 通过 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41439679201)<br>[lab07](https://github.com/edidada/cs61b-fa26/blob/edidada/lab07/reports/lab07.md)：Maven/Gradle 通过 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41440024769)<br>[lab09](https://github.com/edidada/cs61b-fa26/blob/edidada/lab09/reports/lab09.md)：Maven/Gradle 通过 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41440773301)<br>[lab10](https://github.com/edidada/cs61b-fa26/blob/edidada/lab10/reports/lab10.md)：Maven/Gradle 通过；另验证 1 个原题预期失败 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41441408810)<br>[proj1](https://github.com/edidada/cs61b-fa26/blob/edidada/proj1/reports/proj1.md)：Maven/Gradle 通过 [Actions](https://github.com/edidada/cs61b-fa26/actions/runs/41443114382) |
| 2 | Coursera: Algorithms I & II | 最新公开期次待进一步核实<br>[课程入口](https://www.coursera.org/learn/algorithms-part1) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 3 | MIT 6.006: Introduction to Algorithms | Spring 2020 OCW完整公开作业；比原2011版更新，不冒充2026在读期次<br>[课程入口](https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/pages/assignments/) | [edidada/mit-6006-s20](https://github.com/edidada/mit-6006-s20) → [镜像](https://github.com/edidada/mit-6006-s20) | `D:\develops\git\github\py\mit-6006-s20`<br>`edidada/mit-6006-s20-labs` | PS0-PS7编程题已完成并通过原测试及独立oracle；PS1-PS7其他书面题和PS8未完成<br>[ps0-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps0-programming/reports/ps0-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41456806233)<br>[ps1-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps1-programming/reports/ps1-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41465901211)<br>[ps2-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps2-programming/reports/ps2-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41465980206)<br>[ps3-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps3-programming/reports/ps3-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41466073178)<br>[ps4-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps4-programming/reports/ps4-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41466196748)<br>[ps5-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps5-programming/reports/ps5-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41466289436)<br>[ps6-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps6-programming/reports/ps6-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41466387237)<br>[ps7-programming](https://github.com/edidada/mit-6006-s20/blob/edidada/ps7-programming/reports/ps7-programming.md)：仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 [Actions](https://github.com/edidada/mit-6006-s20/actions/runs/41466999557) |
| 4 | MIT 6.046: Design and Analysis of Algorithms | 最新公开期次待进一步核实<br>[课程入口](https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 5 | UCB CS170: Efficient Algorithms and Intractable Problems | Fall 2026<br>[课程入口](https://cs170.org/) | [Berkeley-CS170/cs170-fa26-coding](https://github.com/Berkeley-CS170/cs170-fa26-coding) → [fork](https://github.com/edidada/cs170-fa26-coding)<br>基线 `6e58acaee90a` | `D:\develops\git\github\py\cs170-fa26-coding`<br>`edidada/cs170-labs` | 未开始 |
| 6 | MIT 6.031: Software Construction | Spring 2026 6.102（原6.031后继）<br>[课程入口](https://web.mit.edu/6.102/www/sp26/psets/ps0/) | 官方PS0在github.mit.edu/6102-sp26发放，需要MIT权限；当前后继课使用TypeScript。原6.031 Java资料需单独标历史版本，不冒充2026。 | 未建立实验工作区 | 已确认官方渠道；受限材料尚未获取，实验未完成 |
| 7 | UCB CS169: software engineering | 当前教材官方练习；同名课程学期另核<br>[课程入口](http://www.saasbook.info/courses) | [saasbook/hw-ruby-intro](https://github.com/saasbook/hw-ruby-intro) → [fork](https://github.com/edidada/cs169-hw-ruby-intro)<br>基线 `fbccbea61a43`<br>[saasbook/hw-http-intro](https://github.com/saasbook/hw-http-intro) → [fork](https://github.com/edidada/cs169-hw-http-intro)<br>基线 `4c3dcb7c426e`<br>[saasbook/hw-sinatra-saas-wordguesser](https://github.com/saasbook/hw-sinatra-saas-wordguesser) → [fork](https://github.com/edidada/cs169-hw-sinatra-saas-wordguesser)<br>基线 `d79acdb98f30`<br>[saasbook/hw-rails-intro](https://github.com/saasbook/hw-rails-intro) → [fork](https://github.com/edidada/cs169-hw-rails-intro)<br>基线 `ea2b3917ae61`<br>[saasbook/hw-activerecord-practice](https://github.com/saasbook/hw-activerecord-practice) → [fork](https://github.com/edidada/cs169-hw-activerecord-practice)<br>基线 `d0c11bc6ff46`<br>[saasbook/hw-rspec-rails-intro](https://github.com/saasbook/hw-rspec-rails-intro) → [fork](https://github.com/edidada/cs169-hw-rspec-rails-intro)<br>基线 `b7a7e309af47`<br>[saasbook/hw-bdd-new-feature](https://github.com/saasbook/hw-bdd-new-feature) → [fork](https://github.com/edidada/cs169-hw-bdd-new-feature)<br>基线 `276700938a77`<br>[saasbook/hw-bdd-cucumber](https://github.com/saasbook/hw-bdd-cucumber) → [fork](https://github.com/edidada/cs169-hw-bdd-cucumber)<br>基线 `3ce09623d15f`<br>[saasbook/hw-agile-iterations](https://github.com/saasbook/hw-agile-iterations) → [fork](https://github.com/edidada/cs169-hw-agile-iterations)<br>基线 `d7099192cddf` | `D:\develops\git\github\ruby\cs169-hw-ruby-intro`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-http-intro`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-sinatra-saas-wordguesser`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-rails-intro`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-activerecord-practice`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-rspec-rails-intro`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-bdd-new-feature`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-bdd-cucumber`<br>`edidada/cs169-labs`<br>`D:\develops\git\github\ruby\cs169-hw-agile-iterations`<br>`edidada/cs169-labs` | 未开始 |
| 8 | CMU 17-803: Empirical Methods | 最新公开期次待进一步核实<br>[课程入口](https://bvasiles.github.io/empirical-methods/) | 当前公开仓库为课程讲义网站；CSDIY 标注作业未公开，不将讲义当作 Lab 模板 | 未建立实验工作区 | 作业未公开；未实现 |
| 9 | CMU 15-213: CSAPP | CSAPP 3e 官方公开 student handout；未冒充校内定制期次<br>[课程入口](https://csapp.cs.cmu.edu/) | [edidada/csapp-student-handouts](https://github.com/edidada/csapp-student-handouts) → [镜像](https://github.com/edidada/csapp-student-handouts) | `D:\develops\git\github\c\csapp-student-handouts`<br>`edidada/csapp-student-handouts-labs` | Data Lab、Cache Lab 已验证；其余实验未验收<br>[datalab](https://github.com/edidada/csapp-student-handouts/blob/edidada/datalab/reports/datalab.md)：O0/O2 均 62/62（正确性36/36，操作数26/26） [Actions](https://github.com/edidada/csapp-student-handouts/actions/runs/41442593839)<br>[cachelab](https://github.com/edidada/csapp-student-handouts/blob/edidada/cachelab/reports/cachelab.md)：原评分器 53/53；miss 288/1228/1993 [Actions](https://github.com/edidada/csapp-student-handouts/actions/runs/41450654812) |
| 10 | Stanford CS110: Principles of Computer Systems | 最新公开期次待进一步核实<br>[课程入口](https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 11 | Coursera: Nand2Tetris | 官方滚动 projects 1-12；以固定 SHA 为基线<br>[课程入口](https://www.coursera.org/learn/build-a-computer/home/week/1) | [nand2tetris/projects](https://github.com/nand2tetris/projects) → [fork](https://github.com/edidada/nand2tetris-projects)<br>基线 `5bd2184edfd4` | `D:\develops\git\github\verilog\nand2tetris-projects`<br>`edidada/n2t-labs` | Project01-08、10、11实现并通过记录的测试；05人工按键与11交互游戏未验收；09、12未完成<br>[project01](https://github.com/edidada/nand2tetris-projects/blob/edidada/project01/reports/project01.md)：官方模拟器15/15测试脚本通过 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41455917075)<br>[project02](https://github.com/edidada/nand2tetris-projects/blob/edidada/project02/reports/project02.md)：官方模拟器6/6测试脚本通过 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41456204908)<br>[project03](https://github.com/edidada/nand2tetris-projects/blob/edidada/project03/reports/project03.md)：官方模拟器8/8测试脚本通过 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41457825485)<br>[project04](https://github.com/edidada/nand2tetris-projects/blob/edidada/project04/reports/project04.md)：Mult与FillAutomatic原测试2/2通过 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41467128585)<br>[project05](https://github.com/edidada/nand2tetris-projects/blob/edidada/project05/reports/project05.md)：CPU与整机8项原测试+Memory无按键适配1项通过；人工K/Y未验收 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41468021193)<br>[project06](https://github.com/edidada/nand2tetris-projects/blob/edidada/project06/reports/project06.md)：6组测试通过；原Add/Max/Rect机器码逐行对比及Pong符号对照 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41468265720)<br>[project07](https://github.com/edidada/nand2tetris-projects/blob/edidada/project07/reports/project07.md)：5项原CPU测试+18组溢出边界CPU比较通过 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41470995774)<br>[project08](https://github.com/edidada/nand2tetris-projects/blob/edidada/project08/reports/project08.md)：6项原CPU测试通过；递归、嵌套帧及静态变量隔离 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41471060868)<br>[project10](https://github.com/edidada/nand2tetris-projects/blob/edidada/project10/reports/project10.md)：14份原XML对比及边界测试通过；1份旧token参考明确版本适配 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41472064887)<br>[project11](https://github.com/edidada/nand2tetris-projects/blob/edidada/project11/reports/project11.md)：原Jack示例编译；3份原VM运行测试+13项集成RAM结果通过；交互游戏仅编译 [Actions](https://github.com/edidada/nand2tetris-projects/actions/runs/41472329094) |
| 12 | UCB CS61C: Great Ideas in Computer Architecture | Fall 2026<br>[课程入口](https://cs61c.org/fa26/) | [61c-teach/fa26-lab-starter](https://github.com/61c-teach/fa26-lab-starter) → [fork](https://github.com/edidada/cs61c-fa26-labs)<br>基线 `ae05a0313aad`<br>[61c-teach/fa26-proj1-starter](https://github.com/61c-teach/fa26-proj1-starter) → [fork](https://github.com/edidada/cs61c-fa26-proj1)<br>基线 `83024ffe49b8`<br>[61c-teach/fa26-proj2-starter](https://github.com/61c-teach/fa26-proj2-starter) → [fork](https://github.com/edidada/cs61c-fa26-proj2)<br>基线 `0e085da662f7`<br>[61c-teach/fa26-proj3-starter](https://github.com/61c-teach/fa26-proj3-starter) → [fork](https://github.com/edidada/cs61c-fa26-proj3)<br>基线 `bfa1b947d201` | `D:\develops\git\github\c\cs61c-fa26-labs`<br>`edidada/cs61c-labs`<br>`D:\develops\git\github\c\cs61c-fa26-proj1`<br>`edidada/cs61c-labs`<br>`D:\develops\git\github\asm\cs61c-fa26-proj2`<br>`edidada/cs61c-labs`<br>`D:\develops\git\github\verilog\cs61c-fa26-proj3`<br>`edidada/cs61c-labs` | 未开始 |
| 13 | ETHz: Digital Design and Computer Architecture | 最新公开期次待进一步核实<br>[课程入口](https://safari.ethz.ch/digitaltechnik/spring2020/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 14 | ETHz: Computer Architecture | 最新公开期次待进一步核实<br>[课程入口](https://safari.ethz.ch/architecture/fall2022/doku.php?id=start) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 15 | MIT 6.1810 (6.S081): Operating System Engineering | Fall 2026 官方 Git 镜像，非 GitHub fork<br>[课程入口](https://pdos.csail.mit.edu/6.828/2026/) | [edidada/mit-xv6-labs-2026](https://github.com/edidada/mit-xv6-labs-2026) → [镜像](https://github.com/edidada/mit-xv6-labs-2026)<br>基线 `8138d07d8344` | `D:\develops\git\github\c\mit-xv6-labs-2026`<br>`edidada/util` | 2026 util 官方评分156/156；其余实验未实现<br>[util](https://github.com/edidada/mit-xv6-labs-2026/blob/edidada/util/reports/util.md)：2026 原版 make grade 156/156，Actions 成功 [Actions](https://github.com/edidada/mit-xv6-labs-2026/actions/runs/41451025891) |
| 16 | UCB CS162: Operating Systems and Systems Programming | 当前官方滚动模板；按当期说明选作业目录<br>当前官方 Pintos 模板<br>[课程入口](https://cs162.org/) | [Berkeley-CS162/student0](https://github.com/Berkeley-CS162/student0) → [fork](https://github.com/edidada/cs162-homework)<br>基线 `29e02c39bd3e`<br>[Berkeley-CS162/group0](https://github.com/Berkeley-CS162/group0) → [fork](https://github.com/edidada/cs162-pintos)<br>基线 `8baa8f6f9f5e` | `D:\develops\git\github\c\cs162-homework`<br>`edidada/cs162-labs`<br>`D:\develops\git\github\c\cs162-pintos`<br>`edidada/cs162-labs` | 未开始 |
| 17 | NJU OS: Operating System Design and Implementation | 2026 官方 Git 镜像，非 GitHub fork<br>[课程入口](https://jyywiki.cn/OS/2026/) | [edidada/nju-os2026](https://github.com/edidada/nju-os2026) → [镜像](https://github.com/edidada/nju-os2026)<br>基线 `debc17aaff80` | `D:\develops\git\github\c\nju-os2026`<br>`edidada/M1` | M1 公开测试22/22及500次移动核对通过；M2-M9未实现<br>[M1](https://github.com/edidada/nju-os2026/blob/edidada/M1/reports/M1.md)：22/22（TestKit argv兼容副本）及500次移动对照通过；未提交私有OJ [Actions](https://github.com/edidada/nju-os2026/actions/runs/41451570757) |
| 18 | HIT OS: Operating System | 最新公开期次待进一步核实<br>[课程入口](https://www.icourse163.org/course/HIT-1002531008) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 19 | CMU 15-418/Stanford CS149: Parallel Computing | 官方当前默认分支；滚动发布<br>官方当前公开 Trainium2 实验<br>官方当前公开 kernel 实验<br>[课程入口](https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/index.html) | [stanford-cs149/asst1](https://github.com/stanford-cs149/asst1) → [fork](https://github.com/edidada/cs149-asst1)<br>基线 `05e602d34451`<br>[stanford-cs149/asst3](https://github.com/stanford-cs149/asst3) → [fork](https://github.com/edidada/cs149-asst3)<br>基线 `43bf47221f47`<br>[stanford-cs149/asst2](https://github.com/stanford-cs149/asst2) → [fork](https://github.com/edidada/cs149-asst2)<br>基线 `e2dfbb7b8814`<br>[stanford-cs149/asst4-trainium2](https://github.com/stanford-cs149/asst4-trainium2) → [fork](https://github.com/edidada/cs149-asst4-trainium2)<br>基线 `67a1f8bf24db`<br>[stanford-cs149/asst5-kernels](https://github.com/stanford-cs149/asst5-kernels) → [fork](https://github.com/edidada/cs149-asst5-kernels)<br>基线 `4ad471ed3725` | `D:\develops\git\github\cpp\cs149-asst1`<br>`edidada/cs149-labs`<br>`D:\develops\git\github\cpp\cs149-asst3`<br>`edidada/cs149-labs`<br>`D:\develops\git\github\cpp\cs149-asst2`<br>`edidada/cs149-labs`<br>`D:\develops\git\github\py\cs149-asst4-trainium2`<br>`edidada/cs149-labs`<br>`D:\develops\git\github\py\cs149-asst5-kernels`<br>`edidada/cs149-labs` | 未开始 |
| 20 | MIT 6.5840 (6.824): Distributed System | Spring 2026 官方 Git 镜像，非 GitHub fork<br>[课程入口](https://pdos.csail.mit.edu/6.5840/) | [edidada/mit-65840-labs-2026](https://github.com/edidada/mit-65840-labs-2026) → [镜像](https://github.com/edidada/mit-65840-labs-2026)<br>基线 `513cac0aef01` | `D:\develops\git\github\go\mit-65840-labs-2026`<br>`edidada/mapreduce` | 未开始 |
| 21 | UCB CS161: Computer Security | 官方公开通用模板；2026 校内发放另核<br>[课程入口](https://fa26.cs161.org/) | [CS161-staff/project2-starter-code](https://github.com/CS161-staff/project2-starter-code) → [fork](https://github.com/edidada/cs161-project2)<br>基线 `496cb8fb5977` | `D:\develops\git\github\go\cs161-project2`<br>`edidada/cs161-labs` | 未开始 |
| 22 | MIT 6.1600: Foundations of Computer Security | 当前官方实验仓库<br>[课程入口](https://61600-labs.csail.mit.edu/) | [mit-pdos/6.1600-labs](https://github.com/mit-pdos/6.1600-labs) → [fork](https://github.com/edidada/mit-61600-labs)<br>基线 `5fb58c67d031` | `D:\develops\git\github\py\mit-61600-labs`<br>`edidada/mit6-1600-labs` | 未开始 |
| 23 | MIT 6.858: Computer System Security | 2026；6.858 后续课程，待官网逐实验对齐<br>[课程入口](https://css.csail.mit.edu/6.858/2022/) | [mit-pdos/6.566-lab-2026](https://github.com/mit-pdos/6.566-lab-2026) → [fork](https://github.com/edidada/mit-6566-lab-2026)<br>基线 `648886fdffe3` | `D:\develops\git\github\py\mit-6566-lab-2026`<br>`edidada/mit6-858-labs` | 未开始 |
| 24 | ASU CSE365: Introduction to Cybersecurity | 当前官方 dojo；平台挑战与本地源码分开验收<br>[课程入口](https://pwn.college/cse365-f2026/) | [pwncollege/intro-to-cybersecurity-dojo](https://github.com/pwncollege/intro-to-cybersecurity-dojo) → [fork](https://github.com/edidada/cse365-dojo)<br>基线 `1f642bdc572a` | `D:\develops\git\github\c\cse365-dojo`<br>`edidada/cse365-labs` | 未开始 |
| 25 | ASU CSE466: Computer Systems Security | 当前官方 dojo；平台挑战与本地源码分开验收<br>[课程入口](https://pwn.college/) | [pwncollege/system-security-dojo](https://github.com/pwncollege/system-security-dojo) → [fork](https://github.com/edidada/cse466-system-security)<br>基线 `742c00a0271c`<br>[pwncollege/program-security-dojo](https://github.com/pwncollege/program-security-dojo) → [fork](https://github.com/edidada/cse466-program-security)<br>基线 `f542d4d9df29` | `D:\develops\git\github\c\cse466-system-security`<br>`edidada/cse466-labs`<br>`D:\develops\git\github\c\cse466-program-security`<br>`edidada/cse466-labs` | 未开始 |
| 26 | SU SEED Labs | 当前官方 Labsetup 和实验手册<br>[课程入口](https://seedsecuritylabs.org/index.html) | [seed-labs/seed-labs](https://github.com/seed-labs/seed-labs) → [fork](https://github.com/edidada/seed-labs)<br>基线 `8422b931e8e6` | `D:\develops\git\github\py\seed-labs`<br>`edidada/seedlabs-labs` | 未开始 |
| 27 | UCB CS168: Introduction to the Internet: Architecture and Protocols | Fall 2026<br>2024 公开起点；2026 空仓库尚无代码<br>2024 最近可用公开起点；2026 transport 仓库为空<br>[课程入口](https://sp25.cs168.io/) | [berkeley-cs168/cs168-fa26-transport-it-your-way-student](https://github.com/berkeley-cs168/cs168-fa26-transport-it-your-way-student)<br>[berkeley-cs168/cs168-sp24-traceroute-student](https://github.com/berkeley-cs168/cs168-sp24-traceroute-student) → [fork](https://github.com/edidada/cs168-traceroute)<br>基线 `cc5b943cd468`<br>[berkeley-cs168/cs168-sp24-routing-student](https://github.com/berkeley-cs168/cs168-sp24-routing-student) → [fork](https://github.com/edidada/cs168-routing)<br>基线 `805f5ff89e34`<br>[berkeley-cs168/cs168-sp24-transport-student](https://github.com/berkeley-cs168/cs168-sp24-transport-student) → [fork](https://github.com/edidada/cs168-transport)<br>基线 `c8ee8c3c5975` | `尚未克隆`<br>`D:\develops\git\github\py\cs168-traceroute`<br>`edidada/cs168-labs`<br>`D:\develops\git\github\py\cs168-routing`<br>`edidada/cs168-labs`<br>`D:\develops\git\github\py\cs168-transport`<br>`edidada/cs168-labs` | 2026 transport 空仓库待发布；2024 公开起点已准备，未实现；部分工作区有错误，见台账 |
| 28 | Stanford CS144: Computer Network | Fall 2026<br>[课程入口](https://cs144.github.io/) | [cs144/imp](https://github.com/cs144/imp) → [fork](https://github.com/edidada/cs144-imp)<br>基线 `837d45af2ce8` | `D:\develops\git\github\cpp\cs144-imp`<br>`edidada/cs144-labs` | 未开始 |
| 29 | USTC Computer Networking:A Top-Down Approach | 最新公开期次待进一步核实<br>[课程入口](http://staff.ustc.edu.cn/~qzheng/teaching.html) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 30 | Computer Networking: A Top-Down Approach | 最新公开期次待进一步核实<br>[课程入口](https://gaia.cs.umass.edu/kurose_ross/index.php) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 31 | UCB CS186: Introduction to Database System | Fall 2026<br>[课程入口](https://cs186berkeley.net/) | [berkeley-cs186/fa26-rookiedb](https://github.com/berkeley-cs186/fa26-rookiedb) → [fork](https://github.com/edidada/cs186-fa26-rookiedb)<br>基线 `dca2c0ad022d`<br>[berkeley-cs186/fa26-proj0](https://github.com/berkeley-cs186/fa26-proj0) → [fork](https://github.com/edidada/cs186-fa26-proj0)<br>基线 `63c9c1bee338`<br>[berkeley-cs186/fa26-proj1](https://github.com/berkeley-cs186/fa26-proj1) → [fork](https://github.com/edidada/cs186-fa26-proj1)<br>基线 `4e0bd7ef475c` | `D:\develops\git\github\java\cs186-fa26-rookiedb`<br>`edidada/cs186-labs`<br>`D:\develops\git\github\java\cs186-fa26-proj0`<br>`edidada/cs186-labs`<br>`D:\develops\git\github\py\cs186-fa26-proj1`<br>`edidada/cs186-labs` | 未开始 |
| 32 | CMU 15-445: Database Systems | 当前官方默认分支；具体学期按课程 project 说明核对<br>[课程入口](https://15445.courses.cs.cmu.edu/fall2026/) | [cmu-db/bustub](https://github.com/cmu-db/bustub) → [fork](https://github.com/edidada/csdiy-bustub)<br>基线 `e42a66f17109` | `D:\develops\git\github\cpp\csdiy-bustub`<br>`edidada/15445-labs` | 未开始 |
| 33 | Caltech CS122: Database System Implementation | 最新公开期次待进一步核实<br>[课程入口](http://courses.cms.caltech.edu/cs122/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 34 | Stanford CS346: Database System Implementation | 历史 RedBase 公开课程代码备份；非 2026 新课<br>[课程入口](https://web.stanford.edu/class/cs346/2015/) | [junkumar/redbase](https://github.com/junkumar/redbase) → [fork](https://github.com/edidada/cs346-redbase)<br>基线 `2ce1649ea42f` | `D:\develops\git\github\cpp\cs346-redbase`<br>`edidada/cs346-labs` | 未开始 |
| 35 | CMU 15-799: Special Topics in Database Systems | 官方当前 Pilot 项目源码；课程期次另核<br>[课程入口](https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/15799/) | [cmu-db/noisepage-pilot](https://github.com/cmu-db/noisepage-pilot) → [fork](https://github.com/edidada/csdiy-noisepage-pilot)<br>基线 `0be6b9b52fe4` | `D:\develops\git\github\py\csdiy-noisepage-pilot`<br>`edidada/15799-labs` | 未开始 |
| 36 | PKU 编译原理实践 | 官方 Cargo 模板（2024 edition）；滚动文档核实于2026-11-02<br>[课程入口](https://blog.maxxsoft.net/index.php/archives/145/) | [pku-minic/sysy-cargo-template](https://github.com/pku-minic/sysy-cargo-template) → [fork](https://github.com/edidada/pku-sysy-rust)<br>基线 `17bb0febbbf8` | `D:\develops\git\github\rust\pku-sysy-rust`<br>`edidada/pku-compilers-labs` | Lv1 官方7/7及Rust单元/CLI通过；后续等级未实现<br>[lv1-main](https://github.com/edidada/pku-sysy-rust/blob/edidada/lv1-main/reports/lv1-main.md)：官方compiler-dev Koopa Lv1 7/7；单元及CLI通过 [Actions](https://github.com/edidada/pku-sysy-rust/actions/runs/41455541555) |
| 37 | Stanford CS143: Compilers | Spring 2026<br>[课程入口](https://web.stanford.edu/class/cs143/handouts/PA2.pdf) | 2026 PA2/PA3/PA4说明要求登录Stanford myth并运行/afs/ir/class/cs143/bin/pa_fetch。已确认官方发放路径，不将旧社区Cool答案冒充2026 starter。 | 未建立实验工作区 | 已确认官方渠道；受限材料尚未获取，实验未完成 |
| 38 | NJU 编译原理 | 最新公开期次待进一步核实<br>[课程入口](https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 39 | KAIST CS420: Compiler Design | 官方课程索引（README）；实际实验在 KECC 仓库<br>当前官方 KECC 实验框架<br>[课程入口](https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/CS420/) | [kaist-cp/cs420](https://github.com/kaist-cp/cs420) → [fork](https://github.com/edidada/kaist-cs420)<br>基线 `13bf5c78363c`<br>[kaist-cp/kecc-public](https://github.com/kaist-cp/kecc-public) → [fork](https://github.com/edidada/kaist-kecc)<br>基线 `1aa18bce300b` | `D:\develops\git\github\rust\kaist-cs420`<br>`edidada/cs420-labs`<br>`D:\develops\git\github\rust\kaist-kecc`<br>`edidada/cs420-labs` | 未开始 |
| 40 | USTC 编译原理与技术 | 2026 Lab0 Git练习占位仓库，仅warm_up.txt；不是编译实验代码<br>[课程入口](https://ustc-compiler.github.io/2026fall/) | [USTC-Compiler-2026/warm_up](https://github.com/USTC-Compiler-2026/warm_up) → [fork](https://github.com/edidada/ustc-compiler-warmup)<br>基线 `dc43033f02a3` | `D:\develops\git\github\cpp\ustc-compiler-warmup`<br>`edidada/ustc-compilers-labs` | Git预备练习占位已克隆；主体编译实验未实现 |
| 41 | SJTU 编译原理 | 2026 SE3355<br>[课程入口](https://ipads.sjtu.edu.cn/courses/compilers/labs/tutorial.html) | 官方指南要求注册课程GitLab https://ipads.sjtu.edu.cn:2025 后获取course/materials；提交仓库要求Private。已找到官方发放渠道，尚未以课程身份登录，不能公开fork未知材料。 | 未建立实验工作区 | 已确认官方渠道；受限材料尚未获取，实验未完成 |
| 42 | Stanford CS242: Programming Languages | Fall 2019 公开框架；不能标作 2026 当期模板<br>[课程入口](https://web.stanford.edu/class/cs242/) | [stanford-cs242/f19-assignments](https://github.com/stanford-cs242/f19-assignments) → [fork](https://github.com/edidada/cs242-f19-assignments)<br>基线 `97ac450ca8a1` | `D:\develops\git\github\py\cs242-f19-assignments`<br>`edidada/cs242-labs` | 未开始 |
| 43 | NJU 软件分析 | 当前官方框架；PA 分支须匹配课程手册<br>[课程入口](https://tai-e.pascal-lab.net/lectures.html) | [pascal-lab/Tai-e](https://github.com/pascal-lab/Tai-e) → [fork](https://github.com/edidada/csdiy-tai-e)<br>基线 `407994d1efae` | `D:\develops\git\github\java\csdiy-tai-e`<br>`edidada/nju-softwareanalysis-labs` | 未开始 |
| 44 | PKU 软件分析 | 官方2020历史课程project2和2019 project1；未证实有2026公开版本<br>[课程入口](https://xiongyingfei.github.io/SA/2020/main.htm) | [edidada/pku-sa-2020](https://github.com/edidada/pku-sa-2020) → [镜像](https://github.com/edidada/pku-sa-2020) | `D:\develops\git\github\java\pku-sa-2020`<br>`edidada/pku-softwareanalysis-labs` | 历史官方材料已导入；含提供的Anderson示例，未计为新实验 |
| 45 | Cambridge: Semantics of Programming Languages | 2025-26 Lent；材料页标注更新2026-02-12<br>[课程入口](https://www.cl.cam.ac.uk/teaching/2526/Semantics/materials.html) | 已确认当期课程材料；公开L1 OCaml/Java/SML与L2 SML为model implementations，不是待填空Lab模板，未计为本人实现。 | 未建立实验工作区 | 未开始 |
| 46 | GAMES101 | 2020官方发行包；HW0/1/2/4/5/6/7/8已核实下载，HW3历史Smartchair直链HTTP500<br>[课程入口](https://games-cn.org/forums/topic/allhw/) | [edidada/games101-official-starters](https://github.com/edidada/games101-official-starters) → [镜像](https://github.com/edidada/games101-official-starters) | `D:\develops\git\github\cpp\games101-official-starters`<br>`edidada/games101-official-starters-labs` | HW0已实现并通过Actions；HW1/2/4/5/6/7/8仅导入；HW3历史Smartchair直链HTTP500未导入<br>[hw0](https://github.com/edidada/games101-official-starters/blob/edidada/hw0/reports/hw0.md)：CMake Release构建，题目精确结果+1000组几何不变量，CTest通过 [Actions](https://github.com/edidada/games101-official-starters/actions/runs/41468846700) |
| 47 | GAMES202 | 2021官方HW0-HW5归档，2026-11-02复核；未确证新版<br>[课程入口](https://games-cn.org/forums/topic/games202zuoyehuizong/) | [edidada/games202-official-starters](https://github.com/edidada/games202-official-starters) → [镜像](https://github.com/edidada/games202-official-starters) | `D:\develops\git\github\js\games202-official-starters`<br>`edidada/games202-official-starters-labs` | HW0-HW5官方starter已导入，尚未实现/执行 |
| 48 | GAMES103 | 官方2021课程HW1-HW4 Unity教学发行包；未发现更新期次<br>[课程入口](https://games-cn.org/games103/) | [games-webinar/GAMES103](https://github.com/games-webinar/GAMES103) → [fork](https://github.com/edidada/games103-official)<br>基线 `a4e7e8a58656` | `D:\develops\git\github\csharp\games103-official`<br>`edidada/games103-labs` | 官方Unity发行包已fork/clone；未完成实验 |
| 49 | Stanford CS148 | 最新公开期次待进一步核实<br>[课程入口](https://web.stanford.edu/class/cs148/summer26/assignments.html) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 50 | CMU 15-462 | 当前官方 starter<br>[课程入口](http://15462.courses.cs.cmu.edu/fall2022/) | [CMU-Graphics/Scotty3D](https://github.com/CMU-Graphics/Scotty3D) → [fork](https://github.com/edidada/csdiy-scotty3d)<br>基线 `2ec857968ce4` | `D:\develops\git\github\cpp\csdiy-scotty3d`<br>`edidada/15462-labs` | 未开始 |
| 51 | USTC CG | Spring 2026<br>[课程入口](http://staff.ustc.edu.cn/~lgliu/Courses/ComputerGraphics_2020_spring-summer/default.htm) | [USTC-CG/USTC_CG_26](https://github.com/USTC-CG/USTC_CG_26) → [fork](https://github.com/edidada/ustc-cg-2026)<br>基线 `504732e0764a` | `D:\develops\git\github\cpp\ustc-cg-2026`<br>`edidada/ustc-cg-labs` | 已 fork/clone 并建立实验分支；实验待逐项验收 |
| 52 | MIT web development course | 2026 workshops 分支需逐项对应；主分支包含教学示例<br>官方 React/Express skeleton，最近发布2025；不是2026期次证明<br>[课程入口](https://weblab.mit.edu/schedule/) | [weblab-workshops/catbook-react](https://github.com/weblab-workshops/catbook-react) → [fork](https://github.com/edidada/mit-weblab-catbook)<br>基线 `2f62790ecc5f`<br>[weblab-workshops/skeleton](https://github.com/weblab-workshops/skeleton) → [fork](https://github.com/edidada/mit-weblab-skeleton)<br>基线 `89144b72ba53` | `D:\develops\git\github\js\mit-weblab-catbook`<br>`edidada/mitweb-labs`<br>`D:\develops\git\github\js\mit-weblab-skeleton`<br>`edidada/mitweb-labs` | 已 fork/clone 并建立实验分支；实验待逐项验收 |
| 53 | Stanford CS142: Web Applications | Spring2023官网公开项目starter，2026-11-02复核；不声称2026新版<br>[课程入口](https://web.stanford.edu/class/cs142/projects.html) | [edidada/cs142-s23-starters](https://github.com/edidada/cs142-s23-starters) → [镜像](https://github.com/edidada/cs142-s23-starters) | `D:\develops\git\github\js\cs142-s23-starters`<br>`edidada/cs142-s23-starters-labs` | Project2已实现并通过原npm test、原ESLint及独立补充验证；其余未实现<br>[project2](https://github.com/edidada/cs142-s23-starters/blob/edidada/project2/reports/project2.md)：原npm test三题SUCCESS，原ESLint零warning，独立补充验证通过 [Actions](https://github.com/edidada/cs142-s23-starters/actions/runs/41469550117) |
| 54 | University of Helsinki: Full Stack open 2022 | 滚动课程2026：路由练习起点；课程已取消年度版本<br>[课程入口](https://fullstackopen.com/en/part0/general_info/) | [fullstack-hy2020/routed-anecdotes](https://github.com/fullstack-hy2020/routed-anecdotes) → [fork](https://github.com/edidada/fullstack-routed-anecdotes)<br>基线 `cd4b46748ee2` | `D:\develops\git\github\js\fullstack-routed-anecdotes`<br>`edidada/fullstackopen-labs` | 已 fork/clone 并建立实验分支；实验待逐项验收 |
| 55 | CS571 Building UI (React & React Native) | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季<br>[课程入口](https://cs571.org) | [CS571-S26/hw0](https://github.com/CS571-S26/hw0) → [fork](https://github.com/edidada/cs571-s26-hw0)<br>基线 `44abc5f8f99b`<br>[CS571-S26/hw1](https://github.com/CS571-S26/hw1) → [fork](https://github.com/edidada/cs571-s26-hw1)<br>基线 `8579be1a3e19`<br>[CS571-S26/hw2](https://github.com/CS571-S26/hw2) → [fork](https://github.com/edidada/cs571-s26-hw2)<br>基线 `0ba449979dae`<br>[CS571-S26/hw3](https://github.com/CS571-S26/hw3) → [fork](https://github.com/edidada/cs571-s26-hw3)<br>基线 `b3c64dd65b12`<br>[CS571-S26/hw4](https://github.com/CS571-S26/hw4) → [fork](https://github.com/edidada/cs571-s26-hw4)<br>基线 `bba8c9f62f2a`<br>[CS571-S26/hw5](https://github.com/CS571-S26/hw5) → [fork](https://github.com/edidada/cs571-s26-hw5)<br>基线 `264f607707ee`<br>[CS571-S26/hw6](https://github.com/CS571-S26/hw6) → [fork](https://github.com/edidada/cs571-s26-hw6)<br>基线 `93e95fe5ba36`<br>[CS571-S26/hw7](https://github.com/CS571-S26/hw7) → [fork](https://github.com/edidada/cs571-s26-hw7)<br>基线 `433f8b498013`<br>[CS571-S26/hw8](https://github.com/CS571-S26/hw8) → [fork](https://github.com/edidada/cs571-s26-hw8)<br>基线 `5cd10d109745`<br>[CS571-S26/hw9](https://github.com/CS571-S26/hw9) → [fork](https://github.com/edidada/cs571-s26-hw9)<br>基线 `308b2e8dbc22`<br>[CS571-S26/hw10](https://github.com/CS571-S26/hw10) → [fork](https://github.com/edidada/cs571-s26-hw10)<br>基线 `e150dff64833`<br>[CS571-S26/hw11](https://github.com/CS571-S26/hw11) → [fork](https://github.com/edidada/cs571-s26-hw11)<br>基线 `b4f8587cb3c2` | `D:\develops\git\github\js\cs571-s26-hw0`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw1`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw2`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw3`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw4`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw5`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw6`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw7`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw8`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw9`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw10`<br>`edidada/cs571-labs`<br>`D:\develops\git\github\js\cs571-s26-hw11`<br>`edidada/cs571-labs` | Spring2026 HW0-HW11已fork/clone；未实现，外部API身份需按题核实 |
| 56 | UCB Data100: Principles and Techniques of Data Science | Fall 2026<br>[课程入口](https://ds100.org/fa26/) | [DS-100/fa26-student](https://github.com/DS-100/fa26-student) → [fork](https://github.com/edidada/data100-fa26)<br>基线 `492dcad6956b` | `D:\develops\git\github\py\data100-fa26`<br>`edidada/data100-labs` | 未开始 |
| 57 | Neural Networks: Zero to Hero | 作者当前课程代码，包含演示实现<br>[课程入口](https://csdiy.wiki/%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/Neural%20Networks%EF%BC%9AZero%20to%20Hero/) | [karpathy/nn-zero-to-hero](https://github.com/karpathy/nn-zero-to-hero) → [fork](https://github.com/edidada/nn-zero-to-hero)<br>基线 `73c3fcc741f0` | `D:\develops\git\github\py\nn-zero-to-hero`<br>`edidada/neuralnets-zerotohero-labs` | 未开始 |
| 58 | Harvard CS50's Introduction to AI with Python | 最新公开 2024/x 分发分支；非 2026 新版<br>[课程入口](https://cs50.harvard.edu/ai/projects/) | [ai50/projects](https://github.com/ai50/projects) → [fork](https://github.com/edidada/cs50ai-projects)<br>基线 `bc75a421f2e9` | `D:\develops\git\github\py\cs50ai-projects`<br>`edidada/cs50ai-labs` | 未开始 |
| 59 | UCB CS188: Introduction to Artificial Intelligence | Fall2026官方P0-P5归档；P5已核实公开并下载<br>[课程入口](https://inst.eecs.berkeley.edu/~cs188/fa26/projects/) | [edidada/cs188-fa26](https://github.com/edidada/cs188-fa26) → [镜像](https://github.com/edidada/cs188-fa26) | `D:\develops\git\github\py\cs188-fa26`<br>`edidada/cs188-fa26-labs` | 当期全部公开P0-P5实现，原评分全部达到满分，P1/P3各含1分奖励；不代表私有验收<br>[proj0](https://github.com/edidada/cs188-fa26/blob/edidada/proj0/reports/proj0.md)：原autograder 3/3 [Actions](https://github.com/edidada/cs188-fa26/actions/runs/41456537589)<br>[proj1](https://github.com/edidada/cs188-fa26/blob/edidada/proj1/reports/proj1.md)：原autograder 26/25（q7官方奖励1分） [Actions](https://github.com/edidada/cs188-fa26/actions/runs/41457099102)<br>[proj2](https://github.com/edidada/cs188-fa26/blob/edidada/proj2/reports/proj2.md)：原autograder 25/25 [Actions](https://github.com/edidada/cs188-fa26/actions/runs/41458052693)<br>[proj3](https://github.com/edidada/cs188-fa26/blob/edidada/proj3/reports/proj3.md)：原autograder 26/25（Prioritized Sweeping额外1分） [Actions](https://github.com/edidada/cs188-fa26/actions/runs/41458278669)<br>[proj4](https://github.com/edidada/cs188-fa26/blob/edidada/proj4/reports/proj4.md)：原autograder25/25 [Actions](https://github.com/edidada/cs188-fa26/actions/runs/41458830619)<br>[proj5](https://github.com/edidada/cs188-fa26/blob/edidada/proj5/reports/proj5.md)：原autograder25/25；CPU真实训练 [Actions](https://github.com/edidada/cs188-fa26/actions/runs/41465671737) |
| 60 | Coursera: Machine Learning | 最新公开期次待进一步核实<br>[课程入口](https://www.coursera.org/specializations/machine-learning-introduction) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 61 | Stanford CS229: Machine Learning | Summer 2026（官网当前显示）<br>[课程入口](https://cs229.stanford.edu/) | 官网明确全部课程材料链接要求Stanford邮箱登录，PS0在Ed发放；未把旧期公开代码冒充Summer2026。 | 未建立实验工作区 | 已确认身份访问边界；当前材料未获取，实验未完成 |
| 62 | UCB CS189: Introduction to Machine Learning | Fall 2026<br>[课程入口](https://eecs189.org/fa26/) | [BerkeleyML/fa26-student](https://github.com/BerkeleyML/fa26-student) → [fork](https://github.com/edidada/cs189-fa26)<br>基线 `235cc19447ee` | `D:\develops\git\github\py\cs189-fa26`<br>`edidada/cs189-labs` | 未开始 |
| 63 | CMU 15-442/642: Machine Learning Systems | 当前官方 Assignment 1<br>当前官方 Assignment 2<br>当前官方 GEMM 实验<br>当前官方分布式训练实验<br>[课程入口](https://mlsyscourse.org/) | [mlsyscourse/assignment1](https://github.com/mlsyscourse/assignment1) → [fork](https://github.com/edidada/mlsys-assignment1)<br>基线 `27a402e6cd62`<br>[mlsyscourse/assignment2](https://github.com/mlsyscourse/assignment2) → [fork](https://github.com/edidada/mlsys-assignment2)<br>基线 `730507edb09a`<br>[mlsyscourse/assignment-tirx-gemm](https://github.com/mlsyscourse/assignment-tirx-gemm) → [fork](https://github.com/edidada/mlsys-tirx-gemm)<br>基线 `e806610949b3`<br>[mlsyscourse/assignment-distributed-training](https://github.com/mlsyscourse/assignment-distributed-training) → [fork](https://github.com/edidada/mlsys-distributed-training)<br>基线 `d83f14785b70` | `D:\develops\git\github\py\mlsys-assignment1`<br>`edidada/cmu15-442-labs`<br>`D:\develops\git\github\py\mlsys-assignment2`<br>`edidada/cmu15-442-labs`<br>`D:\develops\git\github\py\mlsys-tirx-gemm`<br>`edidada/cmu15-442-labs`<br>`D:\develops\git\github\py\mlsys-distributed-training`<br>`edidada/cmu15-442-labs` | 未开始 |
| 64 | 智能计算系统 | 最新公开期次待进一步核实<br>[课程入口](https://novel.ict.ac.cn/aics/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 65 | CMU 10-414/714: Deep Learning Systems | 当前官方 HW0<br>当前官方 HW1<br>当前官方 HW2<br>当前官方 HW3<br>当前官方 HW4<br>[课程入口](https://dlsyscourse.org/assignments/) | [dlsyscourse/hw0](https://github.com/dlsyscourse/hw0) → [fork](https://github.com/edidada/dlsys-hw0)<br>基线 `64862053e2d8`<br>[dlsyscourse/hw1](https://github.com/dlsyscourse/hw1) → [fork](https://github.com/edidada/dlsys-hw1)<br>基线 `aef53fc0a646`<br>[dlsyscourse/hw2](https://github.com/dlsyscourse/hw2) → [fork](https://github.com/edidada/dlsys-hw2)<br>基线 `efd456b97e22`<br>[dlsyscourse/hw3](https://github.com/dlsyscourse/hw3) → [fork](https://github.com/edidada/dlsys-hw3)<br>基线 `b8e8825b983e`<br>[dlsyscourse/hw4](https://github.com/dlsyscourse/hw4) → [fork](https://github.com/edidada/dlsys-hw4)<br>基线 `f12d0b734e36` | `D:\develops\git\github\py\dlsys-hw0`<br>`edidada/cmu10-414-labs`<br>`D:\develops\git\github\py\dlsys-hw1`<br>`edidada/cmu10-414-labs`<br>`D:\develops\git\github\py\dlsys-hw2`<br>`edidada/cmu10-414-labs`<br>`D:\develops\git\github\py\dlsys-hw3`<br>`edidada/cmu10-414-labs`<br>`D:\develops\git\github\py\dlsys-hw4`<br>`edidada/cmu10-414-labs` | 未开始 |
| 66 | MIT6.5940: TinyML and Efficient Deep Learning Computing | Fall 2026 official Lab0 Lab2 Lab3 Lab4 notebook imports<br>Fall2026 Lab1 GPU Basics 官方ZIP；不是旧2023 pruning题<br>[课程入口](https://hanlab.mit.edu/courses/2026-fall-65940) | [edidada/mit-65940-f26-notebooks](https://github.com/edidada/mit-65940-f26-notebooks) → [镜像](https://github.com/edidada/mit-65940-f26-notebooks)<br>[edidada/mit-65940-f26-lab1](https://github.com/edidada/mit-65940-f26-lab1) → [镜像](https://github.com/edidada/mit-65940-f26-lab1) | `D:\develops\git\github\py\mit-65940-f26-notebooks`<br>`edidada/mit-65940-f26-notebooks-labs`<br>`D:\develops\git\github\py\mit-65940-f26-lab1`<br>`edidada/mit-65940-f26-lab1-labs` | 当期Lab0/2/3/4笔记本和Lab1 GPU Basics已导入；未实现/未执行；Lab5计划11月5日发布，当前未公开 |
| 67 | Machine Learning Compilation | 当前官方 assignment 目录<br>[课程入口](https://mlc.ai/summer22-zh/) | [mlc-ai/notebooks](https://github.com/mlc-ai/notebooks) → [fork](https://github.com/edidada/mlc-notebooks)<br>基线 `ce3d8d3aff45` | `D:\develops\git\github\py\mlc-notebooks`<br>`edidada/mlc-labs` | 未开始 |
| 68 | UCSD CSE234: Data Systems for Machine Learning | Winter 2025 官网公开框架；更新期次待核<br>[课程入口](https://hao-ai-lab.github.io/cse234-w25/) | [hao-ai-lab/cse234-w25-PA](https://github.com/hao-ai-lab/cse234-w25-PA) → [fork](https://github.com/edidada/cse234-w25-pa)<br>基线 `f2637b92c8e8` | `D:\develops\git\github\py\cse234-w25-pa`<br>`edidada/cse234-labs` | 未开始 |
| 69 | Coursera: Deep Learning | 最新公开期次待进一步核实<br>[课程入口](https://www.coursera.org/specializations/deep-learning) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 70 | 国立台湾大学: 李宏毅机器学习 | Spring 2026 official tutorial and HW1-HW10 Colab notebooks<br>[课程入口](https://speech.ee.ntu.edu.tw/~hylee/ml/2026-spring.php) | [edidada/ntu-ml-2026](https://github.com/edidada/ntu-ml-2026) → [镜像](https://github.com/edidada/ntu-ml-2026) | `D:\develops\git\github\py\ntu-ml-2026`<br>`edidada/ntu-ml-2026-labs` | 已导入2026教程及HW1-HW10官方Colab共11份；未完成训练/评测 |
| 71 | CMU 11-785: Introduction to Deep Learning | 最新公开期次待进一步核实<br>[课程入口](https://deeplearning.cs.cmu.edu/S26/index.html) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 72 | MIT 6.7960: Deep Learning | 最新公开期次待进一步核实<br>[课程入口](https://deeplearning6-7960.github.io/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 73 | NYU DLSP21: NYU Deep Learning Spring 2021 | 题名对应 Spring 2021 官方课程/演示代码<br>[课程入口](https://atcold.github.io/NYU-DLSP21/) | [Atcold/NYU-DLSP21](https://github.com/Atcold/NYU-DLSP21) → [fork](https://github.com/edidada/nyu-dlsp21)<br>基线 `814e5a5382d3` | `D:\develops\git\github\py\nyu-dlsp21`<br>`edidada/nyu-dlsp21-labs` | 未开始 |
| 74 | UMich EECS 498-007 / 598-005: Deep Learning for Computer Vision | 最新公开期次待进一步核实<br>[课程入口](https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 75 | Stanford CS231n: CNN for Visual Recognition | Spring 2026 官方作业 ZIP 导入，非 GitHub fork<br>[课程入口](https://cs231n.stanford.edu/assignments.html) | [edidada/cs231n-2026](https://github.com/edidada/cs231n-2026) → [镜像](https://github.com/edidada/cs231n-2026) | `D:\develops\git\github\py\cs231n-2026`<br>`edidada/cs231n-2026-labs` | 未开始 |
| 76 | Stanford CS224n: Natural Language Processing | 2025 GPT-2 项目；2026 a1-a4 官方 ZIP 另列，a5 地址尚未确认<br>Winter 2026 官方 a1-a4 ZIP 导入，非 GitHub fork<br>[课程入口](https://web.stanford.edu/class/cs224n/) | [stanfordnlp/cs224n_gpt](https://github.com/stanfordnlp/cs224n_gpt) → [fork](https://github.com/edidada/cs224n_gpt)<br>基线 `306e163a0430`<br>[edidada/cs224n-w26](https://github.com/edidada/cs224n-w26) → [镜像](https://github.com/edidada/cs224n-w26) | `D:\develops\git\github\py\cs224n_gpt`<br>`edidada/part-2`<br>`D:\develops\git\github\py\cs224n-w26`<br>`edidada/cs224n-w26-labs` | 未开始 |
| 77 | Stanford CS224w: Machine Learning with Graphs | Autumn 2026-27 HW1-HW3 官方 ZIP，内容待检查，非GitHub fork<br>[课程入口](https://web.stanford.edu/class/cs224w/) | [edidada/cs224w-f26-templates](https://github.com/edidada/cs224w-f26-templates) → [镜像](https://github.com/edidada/cs224w-f26-templates) | `D:\develops\git\github\py\cs224w-f26-templates`<br>`edidada/cs224w-f26-templates-labs` | 已导入HW1-HW3书面题模板；Colab编程实验另需核实，未完成 |
| 78 | UCB CS285: Deep Reinforcement Learning | Spring 2026 官方作业<br>[课程入口](https://rail.eecs.berkeley.edu/deeprlcourse/) | [berkeleydeeprlcourse/homework_spring2026](https://github.com/berkeleydeeprlcourse/homework_spring2026) → [fork](https://github.com/edidada/cs285-spring2026)<br>基线 `59e40fc03537` | `D:\develops\git\github\py\cs285-spring2026`<br>`edidada/cs285-labs` | 未开始 |
| 79 | MIT 6.S184: Generative AI with Stochastic Differential Equations | IAP 2026，官方 2026 分支<br>[课程入口](https://diffusion.csail.mit.edu/) | [eje24/iap-diffusion-labs](https://github.com/eje24/iap-diffusion-labs) → [fork](https://github.com/edidada/mit-6s184-diffusion-labs)<br>基线 `0a9f2e35fae0` | `D:\develops\git\github\py\mit-6s184-diffusion-labs`<br>`edidada/mit6-s184-labs` | 未开始 |
| 80 | CMU 10-708: Probabilistic Graphical Models | 最新公开期次待进一步核实<br>[课程入口](https://andrejristeski.github.io/10708S26/) | Spring2026官网说明作业通过Piazza发布，包含书面及Python编程部分；未确认匿名可用starter。保留论坛发放渠道，不把讲义当实验仓库。 | 未建立实验工作区 | 未开始 |
| 81 | Columbia STAT 8201: Deep Generative Models | 最新公开期次待进一步核实<br>[课程入口](http://stat.columbia.edu/~cunningham/teaching/GR8201/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 82 | U Toronto STA 4273 Winter 2021: Minimizing Expectations | 最新公开期次待进一步核实<br>[课程入口](https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |
| 83 | Stanford STATS214 / CS229M: Machine Learning Theory | 最新公开期次待进一步核实<br>[课程入口](https://web.stanford.edu/class/stats214/) | 当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认 | 未建立实验工作区 | 未开始 |

### 另行复核的既有项目

这些是此前单独指定的项目，不计入上面 83 门课程的新增实现统计。

- [edidada/rCore-Tutorial-v3](https://github.com/edidada/rCore-Tutorial-v3)：复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆；[复核报告](../courses/lab-reports/rCore-Tutorial-v3.md)。
- [edidada/cs224n_gpt](https://github.com/edidada/cs224n_gpt)：既有Part1/2实现与小样本CI成功；全量训练、消融与人工诗歌评价未完成；[复核报告](../courses/lab-reports/cs224n-gpt.md)。

### 复核与执行规则

- 源码按主要实验语言放入 `D:\develops\git\github\rust`、`py`、`java`、`cpp`、`c`、`go`、`js`、`asm`、`verilog` 等目录；多语言实验在各 Lab 报告中说明。
- 实验分支使用 `edidada/<lab>`，每个 lab 独立 GitHub Actions yml；Java 使用 JDK17，提供 Maven 与 Gradle。
- 完整基线 SHA、官方来源、fork 父仓库、本地路径、错误和未完成范围记录在机器可读台账中。
- 现有 checkout 的 origin 不匹配时不覆盖；已有工作区不自动切分支或重置。
- GPU、FPGA、Trainium、校内服务、付费平台等条件只在真实执行后登记；不将 synthetic/smoke 测试等同于完整实验。

<!-- csdiy-lab-catalog:end -->
