# CS50AI PageRank 公开自学验证

最终cd043455eb2f8e6c2f9c08049d68103f4b4d5e0d，独立分支edidada/pagerank，[run46905866079](https://github.com/edidada/cs50ai-projects/actions/runs/46905866079)已completed/success，原始工件下载读取。源码D:/develops/git/github/py/cs50ai-pagerank。

[官方项目](https://cs50.harvard.edu/ai/projects/2/pagerank/)所链2023/x发行ZIP完整SHA256 32ad071e368860b580db772606b38af402295630d2cd6b0269b069b1864077e8；导入三个原corpus和pagerank.py，原检查器未改。AST排除三个必做函数后与发行原文件完全相同；没有把检查器库当作已含待补全源码，也不虚称2026新版starter。

transition_model以阻尼概率跟随出链，剩余均匀跳转；无出链页视为连接全部页面。sample_pagerank首样本均匀随机，计入n次，随后按转移分布抽样；所有页面保留键，n=1也归一化。iterate_pagerank从均匀分布同步更新，显式分摊悬空质量，采用1e-10变化阈值并最终归一化，满足规定0.001精度。

固定check50 3.5.1/lib50 3.2.3原11项全部passed，三个官方corpus以原CLI真实执行。独立参考直接构建Markov矩阵并解平稳线性方程，对1至8节点共96图、阻尼0/.5/.85/.95逐一核转移分布及迭代结果，最大误差5.2811921502637915e-11；8组固定seed十万样本校验与参考概率差<.02，另核n=1。随机抽样统计验证不是任意seed误差的保证。

五份原工件及SHA256见CS50AI-pagerank-evidence/run-46905866079。仅Actions执行课程/数值校验，本地只有AST/来源/工件处理。未submit50或取得课程评分，其他CS50AI项目及总目标未完成。