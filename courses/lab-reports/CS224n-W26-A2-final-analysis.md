# CS224n W26 A2：最终提交验收记录

最终提交 `f44b5d2db30150facb2991d66e379d1acc8c74b0`，[run45625608582](https://github.com/edidada/cs224n-w26/actions/runs/45625608582) completed/success。[完整推导和实现报告](https://github.com/edidada/cs224n-w26/blob/f44b5d2db30150facb2991d66e379d1acc8c74b0/reports/a2-dependency-parser.md)中的首轮训练表明确对应实现提交59f7b9f；最终复验与它分开记录。

| 证据 | 实现run45505478640 | 最终HEAD run45625608582 |
| --- | --- | --- |
| 十轮完整训练 | 是 | 是 |
| 末轮loss | 0.0665227133 | 0.0665968107 |
| 最佳dev UAS | 88.58090086% | 88.52855398% |
| test UAS | 88.90692259% | 88.53468351% |
| 独立正确head/总token | 50396/56684 | 50185/56684 |

两次都达到手册的训练loss<0.08、dev UAS>87%目标。相同seed未带来跨runner逐位一致结果，不能把两个run的最佳数值混合成一次成绩。本轮没有对差异原因作未经验证的归因，也没有根据test分数改参数；最终以明确SHA对应的右列为准。Git差异核查确认两个提交间a2源码无变更。

最终工件完整下载并读取；metrics、dependencies和model.weights三项实际SHA与runner记录一致。从原始test.conll独立整数核分，2416句、56684个token均纳入，50185个head正确。逐句验证单父、无自环及无环结构；没有在本地运行或加载模型。原始证据见[final-head目录](CS224n-W26-A2-evidence/final-head-45625608582/)。

最终模型另存到[固定release](https://github.com/edidada/cs224n-w26/releases/tag/a2-trained-f44b5d2)，避免只依赖Actions工件保留期。权重SHA256 `ce21ccae2de79b67e4ac4519604de33cb5653d13dd3ab9117ff0e70ef93ed453`；GitHub release API的资产digest再次匹配，原始回执在release-audit.json。Release同时包含metrics、依存输出和源数据哈希清单；复现时保留源提交、依赖版本和PYTHONHASHSEED=0，不把固定seed视作跨环境逐位确定性保证。

验收范围是公开自学实现、完整提供数据训练、原始测试、补充检查、书面推导及独立核分；不含私有grader、Gradescope提交或课堂独立作者身份认证。整门课程与长任务仍未完成。
