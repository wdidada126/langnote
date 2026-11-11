# Project 3 阈值与运行时间分析

最终提交 2e72920bba3fe37f714f87eb876a1f80377d085d，Actions 43029557173，两构建7/7通过。

固定StdRandom种子6132026运行官方Stats.main：N=50、T=100，均值0.59、标准差0.03、95%区间[0.585,0.596]。这是有限网格均值的采样区间，不是无限网格临界值的严格区间或数学证明。

运行时间为三轮中位数（秒）：

|构建|算法|N|T=30|T=60|翻倍T比例|
|---|---|---:|---:|---:|---:|
|proj3-maven|weighted|20|0.001|0.001|1.00|
|proj3-maven|weighted|40|0.002|0.004|2.00|
|proj3-maven|weighted|80|0.007|0.013|1.86|
|proj3-maven|quick-find|20|0.004|0.005|1.25|
|proj3-maven|quick-find|40|0.021|0.042|2.00|
|proj3-maven|quick-find|80|0.275|0.551|2.00|
|proj3-gradle|weighted|20|0.001|0.001|1.00|
|proj3-gradle|weighted|40|0.002|0.004|2.00|
|proj3-gradle|weighted|80|0.006|0.012|2.00|
|proj3-gradle|quick-find|20|0.004|0.007|1.75|
|proj3-gradle|quick-find|40|0.028|0.046|1.64|
|proj3-gradle|quick-find|80|0.284|0.610|2.15|

N=40/80时翻倍T大致翻倍，符合每轮独立试验成本线性累计。T=30、N从40翻倍80时，加权版约3–3.5倍，QuickFind约10–13倍；但规模少、JIT/共享runner/毫秒级Stopwatch会影响比例，不拟合渐近指数。
理论上每轮O(N²)规模的开格/邻接操作中，加权UF每调用O(log N)，QuickFind union最坏扫描O(N²)，给出粗上界分别O(T N² log N)与O(T N⁴)，构造O(N²)。随机重复抽样使尝试次数并非严格等于独特开格数。
预热后交错算法顺序，同种子同开格序列，验证均值一致；原始CSV包含36行/构建，种子与环境写入结果JSON。计时是观测，不证明复杂度。生产实现仍使用官方WeightedQuickUnionUF，对照使用官方QuickFindUF。
GUI/私有grader/style评分仍未完成；本地无实验执行。
