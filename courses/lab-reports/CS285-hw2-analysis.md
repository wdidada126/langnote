# CS285 Spring 2026 HW2：策略梯度（18组训练已完成，交付整理中）

独立分支 `edidada/hw2`，源码 `40bc56a093462d913a5b356d0975e7c361e189e8`；远端分支SHA一致。Actions [48948623395](https://github.com/edidada/cs285-spring2026/actions/runs/48948623395) 的10项新增独立检查通过且完整日志无traceback；18个真实实验均已完成，五项奖励及步数检查通过；完整报告和提交包仍待交付。

已实现离散Categorical与连续独立Gaussian策略、策略梯度更新、价值网络训练、完整轨迹/相对时间reward-to-go、状态基线、按轨迹终止掩码处理GAE、优势归一化、环境采样及训练循环。保留原Gym环境与题设版本，连续动作按联合log probability计算，离散动作用整数索引。训练由uv在Actions执行，本地仅JSON/AST及源码编辑。

独立检查覆盖精确回报、GAE在lambda=0/.5/1的值及跨轨迹边界、常量优势归一化、策略更新方向、连续联合概率/梯度、critic拟合及单样本形状、baseline步数、rollout停止条件与最新观察值、真实CartPole集成及真实离线日志启动；这些不是课程原grader。

按[官方HW2 PDF](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw2.pdf)启动8组CartPole、3组HalfCheetah（含降低baseline更新次数的对照）、5组LunarLander lambda扫描，以及InvertedPendulum默认/调参两组。共18组完整实验，脚本记录精确命令、原CSV/PKL/参数与模型；汇总按环境步数作图，并检查各环境奖励与步数要求。实际奖励与六张完整曲线已归档，完整书面报告和提交包尚待完成，正式Gradescope未提交。

原pyproject.toml、uv.lock及pytorch_util.py与starter `59e40fc035374fd9b29195a4c3bef02690b515b5`字节相同。Gym的MuJoCo 2.2.0发布元数据404，原lock中的cp310 Linux wheel仍返回200；CI以原URL及原SHA256直接引用，未升级环境。CPU torch与其他依赖联合解析，实际环境不冒充原lock冻结环境。

启动修复：e7177fb / 48947899742依赖解析失败；e8c08fa / 48948064205独立数值检查成功但实际日志初始化失败，移除新版W&B不支持的start_method。5d4ab97 / 48948362280虽显示10测试通过，退出时仍有W&B清理traceback，未作为最终接受证据；改为整数退出码并增加无traceback门槛，旧run因源码修正被取消。最新40bc56a的10测试完整日志正常。

证据 `CS285-hw2-evidence/48948623395/` 包括终态run、18组原CSV/配置及汇总曲线；run-in-progress为历史快照，audit按Git blob字节计算。安全及TS/JS Lab继续跳过，全目标保持进行中。

## 已完成的 InvertedPendulum 实验

同一最终源码的 pendulum job 已成功完成，两组各100次迭代。原CSV显示：默认配置首次平均评估回报1000在400045训练步，最终507445步回报38.653847；调参配置首次1000在44946训练步，满足10万步内至少一次达到1000的门槛，最终110826步回报159。两组后期均回落，不能解释为持续稳定解决任务。原CSV、参数、精确命令及静态汇总归档在阶段证据的 `pendulum/`；其余三组及整体验收仍待完成。

## 已完成的 CartPole 与 HalfCheetah 实验

同一最终源码的cartpole/cheetah jobs均completed-success。8组CartPole各100次迭代，全部最终平均评估200；小batch的rtg、na以及大batch的rtg、na、rtg+na在最后10次评估均保持200，基础小batch最后10次均值162.52，说明不同配置的稳定性有差异。HalfCheetah各100次迭代：无baseline最终-342.92142；baseline每轮5步最终482.47656（超过300），最后10次均值498.90；降低为1步最终276.30994，最后10次均值187.04。本次单训练种子对照显示价值基线改善回报、较少baseline更新效果较差，不推断跨种子统计显著性。已归档11组原CSV、参数和精确命令；LunarLander、完整曲线及最终报告仍待完成。

## 全18组训练终态更新

40bc56a / 48948623395整体现已completed-success，包括四个训练组与最终actual-results。汇总核对18组完整迭代、真实环境步数、有限奖励及原模型/日志存在，五项奖励/步数条件均通过。原summary和六张曲线已归档，Lunar、Cheetah及小batch CartPole曲线已目视核对；Lunar回报明显波动，不宣称持续稳定解决任务。完整Lunar原始目录已下载并归档CSV、配置、精确命令；其余三图目视核对、完整书面报告/PDF和提交ZIP尚待完成，正式提交未做。

## LunarLander 原始结果核验

五组均完成200次迭代。以下数值来自原CSV；单种子结果用于比较，不推断跨种子显著性。

| lambda | 最佳评估回报 | 最终评估回报 | 最后10次均值 |
|---|---:|---:|---:|
| 0.95 | 181.266 | -54.323 | -28.275 |
| 0.98 | 179.445 | 114.825 | 49.308 |
| 0.99 | 167.783 | -9.421 | -21.581 |
| 0 | 121.374 | -88.535 | -57.144 |
| 1 | 182.373 | 53.978 | 5.441 |

接近1的lambda保留较长时间跨度的优势估计；本次lambda=0表现较差，较高lambda仍存在明显波动。最佳回报门槛通过不等于所有配置稳定收敛。

已生成并逐页目视核对四页报告 [CS285-hw2-report.pdf](CS285-hw2-evidence/48948623395/CS285-hw2-report.pdf)，覆盖六张完整曲线及四环境比较；所有图已核对。完整源码/实验ZIP仍待打包，正式提交未做。

## 当前最终交付

六页 [PDF](CS285-hw2-evidence/48948623395/CS285-hw2-report.pdf) 已补齐18组精确命令、lambda端点解释和Pendulum组合调参局限，并核对变更页。完整 [ZIP](CS285-hw2-evidence/48948623395/CS285-hw2-submit.zip) 为2,131,822字节，含18组原始完整实验目录及最终源码，89文件逐字节比对通过，SHA256 `71f0131cc96336220a6ebf03180cf5235932d015a6d269c6a3eaa456d3eb9069`。源码/远程分支/成功run均匹配40bc56a。此前“待报告/打包”为历史进度，现已完成公开自学交付；正式Gradescope未提交。
