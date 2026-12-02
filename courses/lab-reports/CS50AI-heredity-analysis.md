# CS50AI Heredity 公开自学验证

最终01ef113645744f15b07c12a56118031e3064675b，独立分支edidada/heredity，[run46987739301](https://github.com/edidada/cs50ai-projects/actions/runs/46987739301) completed/success。源码D:/develops/git/github/py/cs50ai-heredity；全部运行与数值校验在Actions，本地仅AST、原数据及工件审计。

[官方项目](https://cs50.harvard.edu/ai/projects/2/heredity/)所链2023/x发行ZIP完整SHA256 1a56711f98808966ab499357b0876e279d8f804198ddd5cb7d9b13abbf114691。仅填joint_probability、update、normalize，排除三函数后AST与发行源一致，PROBS及证据枚举主程序保持原样；三个family CSV逐字节保持，原check50检查器不变。

无父母数据使用基因先验；有父母数据分别算0/1/2拷贝遗传与突变后的传递概率，合并孩子两次独立传递，再乘其性状条件概率；逐人相乘形成联合概率。update只累加相应gene/trait项，normalize分别按每人每分布总质量归一化。

原check50共16项全部passed，三个官方CSV通过原CLI完整运行，family0打印结果与手册示例一致。独立参考通过显式选择父母两条等位基因及两次翻转事件枚举孩子分布，在突变率0/.01/.2/.5/1下逐一核三人家系全部27基因×8性状×5=1080联合状态，最大绝对误差1.1102230246251565e-16；并逐项检查累加位置、总联合质量1、分布归一化及未观察父母基因边缘回到先验。独立验证范围为该三人家系与上述参数，不声称穷举任意族谱。

五份原工件和SHA256归档CS50AI-heredity-evidence/run-46987739301。未submit50或取得课程评分；其他CS50AI项目及全目标继续。