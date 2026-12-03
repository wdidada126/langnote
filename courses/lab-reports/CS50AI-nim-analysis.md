# CS50AI Nim 公开自学验证

最终291e2628517e339e2e2180b29a81056d25804e62，独立分支edidada/nim，[run46988721759](https://github.com/edidada/cs50ai-projects/actions/runs/46988721759) completed/success。源码D:/develops/git/github/py/cs50ai-nim；本地未执行课程游戏或训练。

[官方任务](https://cs50.harvard.edu/ai/projects/4/nim/)所链2023/x发行ZIP完整SHA256 a4a1c1d0ba41b4abdec163819f940b39db1ad918e0810ab94de3f5ce65cfdc23。仅填四个Q-learning方法，排除这四方法后AST与发行源一致；Nim游戏、train/play函数和play.py保持原样。原check50检查器未改。

Q表以(tuple(state),action)索引，未知值0；更新old+alpha*(reward+future-old)。未来奖励取全部合法动作最大值，全部负值时不错误截到0，只有无动作才返回0。贪心从合法动作选最大Q，epsilon模式按给定概率均匀探索；终局无动作返回None。

最终原check50 14项全部passed；1000组随机alpha/旧值/奖励/未来值与加权均值式逐一比较。epsilon=.2在三动作且唯一最优时，10000次抽样非贪心比例.1309，符合.2×2/3预期；纯贪心及全负未来奖励/终局另核。

原train(10000)完整自对弈，training.log恰10000个训练行，Q表2556项且均有限。固定seed评估对随机对手先手100/100、后手100/100；独立精确misère Nim动态规划在初始各堆上界[1,3,5,7]内335个可胜状态中，贪心333个选对，仍2个不最优。因此随机对局全胜不能表述为全局最优、任意对手必胜或策略已完美。

原play.py在真实PTY另做完整10000局训练，然后通过真实输入走6个人类回合至GAME OVER/Winner is AI，退出0且无Invalid move；终端玩家按首个非空堆取1，是固定弱策略，不代表真人高手。此模型是独立重新训练，不冒称与保存Q表相同。完整日志、Q表、计数和原检查JSON归档final-46988721759并保留SHA256；首实现run46988534206工件另存。

未submit50或取得课程评分，其他项目及整体目标继续。全部运行在Actions，本地只源码/AST/工件读取。