# CS285 Spring 2026 HW1：Push-T 模仿学习（训练进行中）

源码分支 `edidada/hw1`，提交 `09f29181d43bc58bf93a36d62a86731717969d40`；远端分支SHA已核对一致。Actions [48926679487](https://github.com/edidada/cs285-spring2026/actions/runs/48926679487) 的独立检查job成功，两个真实训练job仍在运行，不能报告HW1验收完成。

官方要求来自[Spring 2026 HW1 PDF](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw1.pdf)。两种策略需训练、周期性调用原evaluate_policy并保留日志/视频；MSE奖励至少0.5、flow至少0.7，另需自行生成曲线和简短比较报告。正式Gradescope提交未完成。

已实现MSE前馈MLP、flow matching条件速度网络和Euler采样，以及共享Adam训练循环。默认网络为三层256隐藏单元、ReLU、动作块长8；flow输入含状态、插值动作与时间。loss按动作块平方范数求和再按batch均值，与题目表达一致。训练每100步记录loss、每10000步调用原100回合评估，末尾补充最终评估，最后调用原dump_for_grading。首条CSV记录预留eval列，避免原Logger固定表头后丢失奖励列；未修改原Logger。

7项新增独立unittest已在远程通过，覆盖输出形状/参数梯度、精确MSE归约、flow插值及目标、Euler常速度解与时间网格、小批次过拟合、episode边界与归一化、训练循环控制流。控制流测试使用合成数据和mock评估/日志，只证明调用次序，不能作为真实Push-T训练奖励。没有声称这些是课程原grader。

实际训练矩阵分别运行MSE和flow，沿用400 epochs、原数据下载、原环境和100回合评估；离线W&B保存本地日志、视频与检查点，不使用账户密钥。结果汇总脚本将生成实际曲线和summary，并在实际奖励未达门槛时使job失败。当前曲线、实际奖励、视频行为比较和最终交付包均待真实训练完成后核对。

原data.py、evaluation.py、pyproject.toml、uv.lock均与starter `59e40fc035374fd9b29195a4c3bef02690b515b5`逐字节相同。远程以uv运行，固定CPU torch 2.9.1+cpu并从CPU索引/PyPI联合解析，避免CUDA依赖；实际环境依赖将随训练工件记录，未冒充原uv.lock冻结环境。首轮024ec6b / 48926599608在依赖解析失败，测试未执行；修正后以本报告最终SHA为准。

阶段证据 `CS285-hw1-evidence/48926679487/` 仅包含独立检查日志、in-progress运行快照及源码完整性记录，audit按Git blob字节计算，不是训练通过证明。后续继续观察同一run及job：flow 150478902427、mse 150478902586；不因观察超时重新启动训练。

安全及TS/JS Lab继续跳过，全课程目标仍在推进。


## 真实训练结果更新

同一最终源码09f2918 / 48926679487现已completed-success。两种策略各完成400 epochs、75,600步和8次原版100回合评估。MSE最佳0.6636244672939489（70,000步，门槛0.5），最终0.6484843985034066；flow最佳/最终0.8776520739388001（75,600步，门槛0.7）。实际summary已从完整Actions日志独立提取并保存，原run/远端分支SHA一致。这里使用课程固定评估种子，不宣称独立留出测试。

实际曲线、W&B视频和检查点工件共约12.9MB；常规gh下载以unexpected EOF终止，现使用带Range续传与服务端摘要校验的下载会话23734（flow）/58850（mse）。视觉核对、视频行为比较、完整报告和最佳实验交付包尚未完成，因此仅确认训练奖励达标，未宣称整份HW1完成。先前in-progress快照是历史阶段，以此更新为当前状态。
