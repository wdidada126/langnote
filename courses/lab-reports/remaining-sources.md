# 尚未取得独立公开实验源码的课程

核实日期：2026-11-07。83 门具体课程中，63 门有来源记录，20 门尚无独立公开 starter。来源记录含明确注明的历史版、发行包镜像、空仓库与占位说明；不代表已取得全部当期实验，更不代表课程已完成。

“未确认”表示目前证据不足，不等于课程没有实验。受身份限制的发放渠道单独说明，不使用社区答案替代官方 starter。

| 课程 | 发放渠道 / 当前证据 |
| --- | --- |
| MIT 6.046: Design and Analysis of Algorithms | 已核实Spring2015 OCW公开版为10份书面problem set，要求算法描述/例子/正确性证明/复杂度并交PDF；唯一ZIP是LaTeX排版模板，不是编程Lab。未确证更近期公开同名代码实验，不把论文题答案或LaTeX模板当作代码starter。 [证据/待复核入口](https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/) |
| MIT 6.031: Software Construction | 官方Spring2026给出listener只读starter git@github.mit.edu:6102-sp26/ps0.git；匿名HTTPS探测要求用户名，仍未取得可匿名公开源码。实验待完成。 [证据/待复核入口](https://web.mit.edu/6.102/www/sp26/psets/ps0/) |
| CMU 17-803: Empirical Methods | Spring2026官网明确Assignments/private announcements在CMU Canvas发放，阅读材料Google Drive需CMU身份；公开GitHub为课程网站与讲义，不冒充实验starter。 [证据/待复核入口](https://bvasiles.github.io/empirical-methods/) |
| USTC Computer Networking:A Top-Down Approach | 原课程 cn.zip 已实际下载核验：7份PDF、零代码；同名社区成品和其他教师的USTC网络实验不能充作本课starter。详见 https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/USTC-topdown-source-audit.md 。仍待确认独立公开实验框架。 [证据/待复核入口](http://staff.ustc.edu.cn/~qzheng/cn.zip) |
| Stanford CS143: Compilers | 2026 PA2/PA3/PA4说明要求登录Stanford myth并运行/afs/ir/class/cs143/bin/pa_fetch。已确认官方发放路径，不将旧社区Cool答案冒充2026 starter。 [证据/待复核入口](https://web.stanford.edu/class/cs143/handouts/PA2.pdf) |
| NJU 编译原理 | 教师组织compilers-labs-antlr的2021–2022档案只有C--/ANTLR指导文档和代码片段，非2022 SysY框架；2024 coding仍是课堂示例。[本轮来源核查](https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/MIT6031-source-audit.md)，未确认新版独立starter。 [证据/待复核入口](https://github.com/courses-at-nju-by-hfwei/compiler-tutorial) |
| SJTU 编译原理 | SJTU官方GitLab仍需课程身份；原CSDIY另引的Gitee25sp已重定向ECNU26sp，现单独保留七分支历史镜像与本地工作区，补充项目Lab1–4、Lab5-1、Lab5-2及Lab6已有公开远端验证记录；范围以各实验报告为准，不代表SJTU课程完成。不同学校补充材料不替换SJTU2026 starter。 [证据/待复核入口](https://ipads.sjtu.edu.cn/courses/compilers/labs/tutorial.html) |
| Cambridge: Semantics of Programming Languages | 已确认当期课程材料；公开L1 OCaml/Java/SML与L2 SML为model implementations，不是待填空Lab模板，未计为本人实现。 [证据/待复核入口](https://www.cl.cam.ac.uk/teaching/2526/Semantics/materials.html) |
| Stanford CS148 | 已核对 Fall2026 当前课程（非旧 Summer26）：HW1～HW8 + Final Project；HW1 PDF 的示例工程 DemoStart/DemoFinished 通过要求 Stanford 邮箱登录的 Google Drive 发放，另有现场演示/问答评分。公开测试脚本不等同完整实验框架；未取得独立公开 starter。2026-11-11复核官方作业页：HW7已过11月10日计划发布日期，PDF链接可访问但文本抓取超过大小限制，附件未复核；HW8计划11月17日发布。 2026-11-23新增复核：HW3当前PDF内提供两个Stanford直链.blend（分别面向Blender≤4.3及≥4.4），匿名完整GET均200且文件头BLENDER，已下载并记录SHA256；因此“必须登录取得工程”不能概括HW3。HW8页面已列11月17日发布，本次未完成其附件审计。仍未取得独立公开GitHub starter，未fork、未执行实验。 2026-11-23继续复核：HW5完整PDF(4104978字节/11页)内两份官方.blend直链已提取，匿名HEAD均200（1314748/1354341字节），完整工程下载核对尚在进行；HW5来源见CS148-hw5-handout-20261123.json，不表示实验完成。 HW5 Blender4.4+工程现已完整下载1354341字节、Content-Range/BLENDER头/SHA256核验通过；旧版本尚缺段。清单courses/lab-reports/CS148-hw5-assets-20261123.json，未执行实验。 [证据/待复核入口](https://web.stanford.edu/class/cs148/hws/hw3/cs148-hw3.pdf) |
| Coursera: Machine Learning | Machine Learning Specialization 官方 MLS Resources 说明使用 Coursera Labs，支持在已打开的课程工作区通过 Lab Files → Download all files 导出 Files.zip，或刷新取得最新版。尚未取得当前课程工作区源码，不把社区解答仓库当空白starter。 [证据/待复核入口](https://community.deeplearning.ai/t/downloading-your-notebook-and-refreshing-your-workspace/163942) |
| Stanford CS229: Machine Learning | 2026-11-11复核官网仍显示Summer2026，材料链接要求Stanford邮箱登录，PS0在Ed发放；未取得当期独立公开starter，不用社区旧期答案替代。 [证据/待复核入口](https://cs229.stanford.edu/) |
| 智能计算系统 | 官方第2版实验经申请账号的DLP云平台及希冀评测环境发放，使用MLU370；官网说明由授课老师收集账号信息申请，尚无匿名公开starter。不把TensorFlow/PyTorch通用SDK当作课程实验。 [证据/待复核入口](https://novel.ict.ac.cn/aics/jxdy/ckjd/) |
| Coursera: Deep Learning | 本条原链接是 Deep Learning Specialization（5门Coursera课程），不与Stanford CS230独立项目框架混淆。已核对 DeepLearning.AI 官方课程页和资源FAQ：编程实验在课程平台，FAQ提供工作区notebook下载/刷新入口；尚未取得当期完整starter，不以已完成答案代替。 [证据/待复核入口](https://www.deeplearning.ai/specializations/deep-learning) |
| CMU 11-785: Introduction to Deep Learning | 2026-11-11复核F26动态general_logistics作业区；期次混用，不能把旧Autolab材料算当期starter。HW3P2 PyTorch Starter Notebook匿名请求跳转CMU登录；实验仍未实现。 [证据/待复核入口](https://deeplearning.cs.cmu.edu/F26/pages/general_logistics.html) |
| MIT 6.7960: Deep Learning | 2026-11-11官网链接公开Agentic Coding Tutorial，已fork/clone并验证原实现；它是补充教程，正式pset仍从Canvas/Gradescope发布，未取得独立公开starter。 [证据/待复核入口](https://deeplearning6-7960.github.io/) |
| UMich EECS 498-007 / 598-005: Deep Learning for Computer Vision | 官方组织仅两个仓库，已固定完整文件树：starter-code为8文件coutils辅助库，tools为3文件结构校验工具。WI2022作业介绍仍在搜索缓存，但4个实时官方A1入口均404，未取得ZIP。详见 https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/EECS498-source-audit.md 。不以缓存或社区答案充作starter。 [证据/待复核入口](https://github.com/deepvision-class/starter-code) |
| CMU 10-708: Probabilistic Graphical Models | Spring2026官网说明作业通过Piazza发布，包含书面及Python编程部分；未确认匿名可用starter。保留论坛发放渠道，不把讲义当实验仓库。 [证据/待复核入口](https://andrejristeski.github.io/10708S26/) |
| Columbia STAT 8201: Deep Generative Models | 原Cunningham GR8201课程URL当前返回404，尚未取得该Deep Generative Models版本的独立starter。GR8201为可变主题课号：其他教师2023课程包括Empirical Bayes、Nonparametric Theory，不能只按同一编号把这些不同主题替换进来。社区自学实现不冒充官方当期框架。 [证据/待复核入口](https://stat.columbia.edu/~cunningham/teaching/GR8201/) |
| U Toronto STA 4273 Winter 2021: Minimizing Expectations | Winter2021官网明确为论文报告+代码notebook、项目proposal和final report。公开Colab为示范/学生报告材料，不是固定待填空starter；不能按常规逐Lab空框架处理。尚未完成论文复现和最终项目。 [证据/待复核入口](https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/) |
| Stanford STATS214 / CS229M: Machine Learning Theory | 2026–27 Stanford 官方课程目录将 STATS214/CS229M 标为最近开课 Autumn2024。已核对任课教师 Fall2024 网站及 syllabus：4份homework占50%，研究提案项目占50%，作业/答案/讲义经Canvas发放、Gradescope收取；它是证明型理论课，尚未取得当期公开独立实验starter，不把自学数值模拟仓库冒充官方实验。 [证据/待复核入口](https://www.tselilschramm.org/mltheory/syllabus-stats214-f24.pdf) |

USTC 编译 warm_up 仅为准备说明占位；CS224w 归档为书面题 LaTeX 模板；Cambridge 语义学公开代码为示范模型实现。未把这些算作本人完成实验。完整哈希、来源、错误和执行状态见 [机器台账](../csdiy-lab-catalog.json)。
