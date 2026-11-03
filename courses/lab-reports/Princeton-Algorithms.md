# Princeton Algorithms I/II

从官方滚动规格页逐个确认hello/percolation/queues/collinear/8puzzle/kdtree/wordnet/seam/baseball/boggle/burrows共11个作业ZIP，归档SHA256与URL见镜像SOURCE.json。未找到明确年度期次，不标为2026新作业。Java目录princeton-algorithms-starters为发行包镜像，非上游GitHub fork。

Percolation：`6fada68`，[Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41642716535)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/percolation/reports/percolation.md)。JDK17同时Maven多模块与Gradle验证，使用原starter bundled algs4.jar。4组JUnit含200随机小网格每步独立BFS检查所有站点、backwash、重复open、1x1、非法输入、统计区间，再运行Monte Carlo入口。不声称Coursera私有评分和GUI交互验收；其他作业未完成，本地未编译。

Queues：`b1b495f`，[Actions成功](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41643696898)，[报告](https://github.com/edidada/princeton-algorithms-starters/blob/edidada/queues/reports/queues.md)。Deque、RandomizedQueue、Permutation全部实现，JDK17 Maven/Gradle均通过，25000次JDK双端队列oracle、扩缩容、随机独立快照和实际CLI输入输出检查通过。其余9个作业未完成。
