# CS285 Spring 2026 HW3：DQN 与 SAC（远程验收中）

独立分支 `edidada/hw3`，源码 `7409bb58d558e5b4556b01a971ecd25ac3214038`，远端SHA一致；[Actions 48950441394](https://github.com/edidada/cs285-spring2026/actions/runs/48950441394) 的9项新增独立检查已成功，下载完整日志含Ran 9 tests / OK且无traceback；12组完整实验运行/排队，实际奖励尚未验收。

已实现epsilon-greedy DQN、终止掩码Bellman目标、Double-DQN在线选动作/目标网络估值、梯度裁剪和周期同步；SAC实现目标critic、连续重参数动作梯度、同一样本熵项、自动温度双对偶更新、多个critic更新、clipped-min备份与Polyak/硬同步。采样循环对TimeLimit截断保留bootstrap，环境/动作空间及numpy/torch均设种子。新版W&B移除不支持的start_method，允许离线模式；未执行本地课程代码。

9项新增独立检查验证DQN精确目标/终止/Double-Q、随机贪心、目标周期；SAC精确目标/终止、clipped-min/Polyak、重参数梯度、温度方向/梯度隔离、多次更新，以及真实小步环境训练与离线日志启动。这些不是官方grader，短集成运行不代表完整奖励验收。

按[官方HW3要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw3.pdf)配置12组完整步数实验：CartPole；LunarLander默认及target周期250/500/2000对照；MsPacman；InvertedPendulum固定/自动温度；HalfCheetah固定/自动温度；Hopper单Q/clipped双Q。保留原官方YAML总步数与网络，仅对照组明确改变一个target周期。每组记录精确参数、解析YAML、实际依赖、原CSV/PKL/模型、离线W&B及自绘回报曲线。门槛、完整曲线比较、PDF和小于100MB交付包均待实际训练核对，正式提交未做。CPU长实验可能耗时很长，不能用小步测试替代。

原pyproject/uv.lock、replay buffer、策略分布与网络文件均与starter59e40fc字节一致。原MuJoCo2.2.0 wheel按lock的URL/SHA256引用；实际CPU依赖联合解析，非原lock冻结环境。阶段快照仅记录源码及运行状态，后续须匹配最终分支SHA和终态日志；安全及TS/JS继续跳过，全课程目标继续。

## CartPole完整训练

同一7409bb5的cartpole job成功，按原配置完成100000训练步，每2500步评估。最佳与末次平均评估均500，首次达到500在40000步；曲线已目视核对，中期有明显回落，末段再次达到500，不能称全程稳定。原CSV、参数、命令、依赖、summary与曲线已归档；其余11组仍运行/排队，全HW3未验收。

## 新增实际训练证据

LunarLander target周期250对照完成50万步，最佳平均评估266.4836、最终247.36324；固定温度InvertedPendulum完成5万步，最佳与最终平均评估均1000，曲线从约3万步起保持该水平至最后一次评估。两图已目视核对，原CSV、配置、精确命令、依赖与summary已归档。训练回合曲线与均值评估采样频率不同，不混作同一统计量。其余任务继续观察原run，整份HW3未验收。

## Lunar默认与自动温度Pendulum核验

默认Lunar完成50万步，最佳264.40662达到200门槛，但末次194.2147低于200；不能将峰值通过写成最终稳定解决。自动温度Pendulum完成5万步，最佳和末次1000，3万步首次达到1000，随后回落至约715，最后恢复；相对固定温度曲线更波动，本次单种子不支持自动温度总是更好。两图已核对，原CSV/参数/命令/依赖/summary归档。温度端点与首次1000步数见 `pendulum-auto/temperature-summary.json`；完整温度曲线及其余对照待统一报告。

固定/自动温度的联合回报与温度曲线已从原CSV生成并目视核对：两者均在30000步首次评估1000；自动温度从0.1先下降至约0.06，随后波动回升，最后记录0.101137，固定值始终0.1。自动调节改变探索压力，但本次同种子结果没有更早达到1000，且中后期回报更波动；不能据此推广到其他任务。曲线见 `CS285-hw3-evidence/48950441394/pendulum-temperature-comparison.png`。


Lunar target周期2000对照完成50万步，最佳243.40068、最终68.30974，末段有明显崩落；原始CSV/配置/命令/依赖及目视核对曲线已归档。相对周期250的最终247.36324，此次较慢同步的后期表现较差；尚缺周期500工件统一核对，不能据单种子断言一般最优周期。HW5首轮run48954437862的两个SAC+BC任务已进入实际训练步骤，其他四组排队，尚无完成/奖励验收。
