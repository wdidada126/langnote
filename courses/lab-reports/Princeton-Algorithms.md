# Princeton Algorithms I/II

11个公开作业均已实现并通过各自独立工作流，含官方可选Hello。已逐个实时核对远程分支HEAD与成功CI的提交一致，[完整核对快照](Princeton-Algorithms-CI.json)。这证明下述公开实现/自建验收范围，不表示Coursera私有评分、全部可选GUI、百万点基准和额外挑战均完成。

从官方滚动规格页逐个确认hello/percolation/queues/collinear/8puzzle/kdtree/wordnet/seam/baseball/boggle/burrows共11个作业ZIP，归档SHA256与URL见镜像SOURCE.json。未找到明确年度期次，不标为2026新作业。Java目录princeton-algorithms-starters为发行包镜像，非上游GitHub fork。

Percolation：`6fada68`，[Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41642716535)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/percolation/reports/percolation.md)。JDK17同时Maven多模块与Gradle验证，使用原starter bundled algs4.jar。4组JUnit含200随机小网格每步独立BFS检查所有站点、backwash、重复open、1x1、非法输入、统计区间，再运行Monte Carlo入口。不声称Coursera私有评分和GUI交互验收；本地未编译。

Queues：`b1b495f`，[Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41643696898)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/queues/reports/queues.md)。Deque、RandomizedQueue、Permutation全部实现，JDK17 Maven/Gradle均通过，25000次JDK双端队列oracle、扩缩容、随机独立快照和实际CLI输入输出检查通过。


Collinear：`dc2c3ee`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41645301963)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/collinear/reports/collinear.md)。独立 collinear.yml；Point、BruteCollinearPoints、FastCollinearPoints 已实现，JDK17 Maven/Gradle 各5组测试通过。300组随机集合与独立整数叉积 oracle 对照，原始 input8、正零与无穷斜率、非法输入、防御复制及七点共线最大性通过。官方 Brute 明确不测试五点以上共线，额外四元组检查不扩张官方验收范围；未运行 Coursera 私有评分。


8 Puzzle：`af60bba`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41645832775)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/8puzzle/reports/8puzzle.md)。独立 8puzzle.yml；不可变 Board 和基于官方 MinPQ 的初始/twin 双路 A*，缓存 Manhattan 和状态最小代价。JDK17 Maven/Gradle各5组测试：全部24种2×2排列、100个独立 BFS 对照、官方3×3最优0～31步样例、无解、广义棋盘和合法路径检查；原始 PuzzleChecker 与 Solver CLI 通过。本地未编译，不声称私有评分。


Kd-Trees：`60be106`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41646577605)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/kdtree/reports/kdtree.md)。独立 kdtree.yml；PointSET 使用 TreeSet，KdTree 交替划分并做矩形剪枝、近侧优先最近邻。Maven/Gradle各5组测试通过：1800次随机独立几何对照、边界/同坐标/零面积矩形、8000点退化树、官方十万点数据。Xvfb真实调用 draw，PNG 已下载目视确认红竖线、蓝横线和黑色点；无需本地编译。未运行私有评分，可选百万点性能基准未做。


WordNet：`c993401`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41647395338)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/wordnet/reports/wordnet.md)。独立 wordnet.yml；SAP 多源 BFS、WordNet 多义词索引/唯一根 DAG 校验、Outcast 成对距离累加已实现。JDK17 Maven/Gradle各6组测试，100张随机一般有向图与独立 Floyd–Warshall 对照，空集合/非法参数/输入图防御复制，多义词和20000节点深链检查通过；完整官方词典 Outcast 与 CLI 输出 table/bed/potato。未运行 Coursera 私有评分，本地未编译。


Baseball：`abb0a00`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41648098764)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/baseball/reports/baseball.md)。独立 baseball.yml；官方 FlowNetwork/FordFulkerson 最大流建模，最小割返回只读淘汰证明。JDK17 Maven/Gradle各5组测试通过：250个随机小联赛穷举胜负结果，与最大流判断对照并逐个检查证明不等式；边界含并列第一、赛区外比赛、单队与int溢出。原始 teams4/5/12 CLI通过。本地未编译，未运行私有评分。

可选分析题 teams12 的远程输出：Japan 的证明集合为 Poland/Russia/Brazil/Iran。已有胜场 6+5+5+5=21，集合内尚有4场必然产生胜场，总计至少25；Japan最多2+4=6胜，而25>4×6=24，所以该集合至少一队取得7胜，Japan已淘汰。此结论使用原始数据和远程实际最小割输出。


Boggle：`0869320`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41648812211)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/boggle/reports/boggle.md)。独立 boggle.yml；26路Trie剪枝、八邻接且不可重复格、Q→QU、结果去重和全部计分档位已实现。Maven/Gradle各5组测试，100张2×3棋盘完整枚举独立oracle，原始示例33/84分及YAWL压力棋盘0～4540分通过。官方字典真实查询五轮吞吐量为18274.8/18306.2/17709.9/17605.1/17478.1棋盘每秒，中位17709.9，超过2000门槛；预生成2000张随机Hasbro棋盘并预热，计时不含字典构建和棋盘生成。该成绩只对应本次Actions runner，不声称私有评分或跨硬件保证；可选交互游戏未运行。本地未编译。


Seam Carving：`c7ae242`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41655969344)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/seam/reports/seam.md)。独立 seam.yml；RGB 双梯度能量、水平/垂直接缝动态规划和合法接缝删除均实现，满足 energy O(1)、其余方法 O(WH) 上界。Maven/Gradle各5组测试：120张随机小图独立颜色能量与所有接缝穷举、30图交替删除至1×1、非法参数与防御复制。原始 PrintEnergy 通过，HJocean 从768×432删除100列30行至668×402并导出PNG，已下载目视查看。本地未编译，不声称私有评分；可选GUI展示未执行。


Burrows–Wheeler：`8942033`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656769353)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/burrows/reports/burrows.md)。独立 burrows.yml；循环前缀倍增排序、BWT/逆变换、流式MTF编解码。Maven/Gradle各3组CSA测试，1000随机串完整旋转oracle、30万字符周期串；真实二进制CLI检查空输入、全256字节、1MB随机输入，三个原始BWT/MTF参考文件逐字节一致。英文、JPEG、随机二进制与官方Huffman完整往返一致。耗时含每个方向三个JVM启动成本，不是纯算法吞吐量。

| 原始文件 | 原始字节 | 压缩字节 | 压缩后/原始 | 压缩秒 | 展开秒 |
| --- | ---: | ---: | ---: | ---: | ---: |
| aesop.txt | 191943 | 66026 | 34.40% | 0.2283 | 0.1752 |
| CS_bricks.jpg | 24567 | 24736 | 100.69% | 0.1764 | 0.1523 |
| rand10K.bin | 10000 | 10327 | 103.27% | 0.1562 | 0.1542 |

已有压缩格式和随机输入出现膨胀，未把“可往返”写成“所有文件都变小”。原始测量JSON保存在CI产物compression.json。

Hello：`e3afe86`，[最终HEAD Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656932921)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/hello/reports/hello.md)。官方可选入门作业，独立 hello.yml；HelloWorld、HelloGoodbye、RandomWord全部实现，按要求用StdIn/StdOut/StdRandom作流式蓄水池抽样，不储存全部单词。Maven/Gradle构建及127次真实CLI检查通过，含20000词流、重复词、空输入和120次随机抽样。均匀性由1/k×后续不替换概率乘积=1/n证明，抽样频数只作观察。本地未编译或执行任何实验。
