# CSAPP 实验验收记录

源码为官方 CSAPP 3e student handouts，原始 URL 和归档 SHA256 随代码 SOURCE.json 保存。仓库是官方归档导入，不能称为 GitHub fork。

## Data Lab

分支 edidada/datalab，提交 e09a0de，[运行成功](https://github.com/edidada/csapp-student-handouts/actions/runs/41442593839)。O0/O2 两种构建均由原 dlc、btest、driver.pl 验证，62/62：正确性36/36、操作数26/26，共126 operators。没有调用课程提交服务器。

现代 x86-64 runner 使用 32 位 SSE2 浮点指令，避免原参考函数在 x87 下处理 denormal 的极慢路径；原测试超时和断言不变。实现、兼容措施与边界详见 [报告](https://github.com/edidada/csapp-student-handouts/blob/edidada/datalab/reports/datalab.md)。其余实验分别验收，不能由 Data Lab 成绩推定完成。

## Cache Lab

分支 edidada/cachelab，提交 d673fa5，[原评分器运行成功](https://github.com/edidada/csapp-student-handouts/actions/runs/41450654812)，53/53。缓存模拟器 27/27；32×32 转置 288 miss，64×64 为1228，61×67 为1993，分别获得8/8、8/8、10/10。原阈值为300/1300/2000。保留原二进制参考模拟器、官方 traces 与 Valgrind 转置测试。

详见 [实现报告](https://github.com/edidada/csapp-student-handouts/blob/edidada/cachelab/reports/cachelab.md)。只有旧 Python 2 driver 的输出语法、文本管道和 map 列表改为 Python 3，评分公式未改。首次兼容迁移漏掉多行 print 的括号已修正，最终成功运行已覆盖。
