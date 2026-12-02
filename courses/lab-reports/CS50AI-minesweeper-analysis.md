# CS50AI Minesweeper：逻辑验证及GUI恢复点

独立分支edidada/minesweeper，工作树D:/develops/git/github/py/cs50ai-minesweeper。[官方项目](https://cs50.harvard.edu/ai/projects/1/minesweeper/)发行ZIP完整SHA256 e4390d57c7db9fe97ca74393819a91ecae5c2ee2ef701e2088091c7161b9a3dc；导入原starter/runner/font/图像/requirements。AST核原Minesweeper游戏类未改，GUI和依赖文件字节与官方包一致；原check50检查器未改。

实现Sentence的全部已知地雷/安全格提取和单格标记；标记仅在格仍在句子内时减计数，重复标记幂等。AI将已观测格记录为走过/安全，邻域裁剪到棋盘边界，扣除已知雷及移除已知安全格；对知识反复传播、去空句/重复句、做严格子集差分，直到知识/安全/雷集合固定。安全走法不修改知识，随机走法在未走且非已知雷格中等概率选择。

实现163e69b9fd5e1c66ea13688e0ce687c47adfe021的[run46986774027](https://github.com/edidada/cs50ai-projects/actions/runs/46986774027) completed/success。原检查25项全部passed；独立穷举3×3的0/1/2雷共46布局，333次真实计数观察后核每个推断句/已知安全/已知雷与真值一致，检查移动函数不变性、边界和子集推理连锁。测试按预设安全观测序列喂信息，是推理可靠性验证，不是实际随机游戏46场全胜。

两份原工件及SHA256归档logic-46986774027。完整8×8对局统计和GUI仍待验，不把小图可靠性推广为所有随机局可解。43290c9增加远端原GUI：固定seed0、真实鼠标开始/玩家揭格/AI安全落子/重置，截图唯一命名和精确已揭格数检查；run46986951281实时in_progress，尚待终态与实际核图。没有本地游戏执行、未课程提交，其他项目及整体目标继续。