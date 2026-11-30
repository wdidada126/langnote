# CS224n GPT-2：历史全量Sonnet训练证据复核

2026-11-25复查`edidada/cs224n_gpt`：确为`stanfordnlp/cs224n_gpt`的fork，上游main仍为`306e163a0430dcc26697debebeefedffdd016bc7`。本地和远端Part2为`625aa2261b5f364d25c1dd7afc84c0f9d136cfed`，[该HEAD验证run41317818289](https://github.com/edidada/cs224n_gpt/actions/runs/41317818289) success，但不能由此推导全量下游任务都完成。

## 新取回的实际训练结果

[run41317341050](https://github.com/edidada/cs224n_gpt/actions/runs/41317341050)整体为cancelled，原因是paraphrase子任务取消；`full-training (sonnet)`子任务124880074935实际success。训练源提交为`7c7bf62bd95fe15247e8ac7b3149e47ec6076f90`，与上述新HEAD不同。Git差异核查发现两者之间只改工作流、容量测量脚本和文档，所检查的sonnet/model/modules/optimizer/dataset/tokenizer源文件无变化；仍严格保留训练结果的实际SHA，不冒称新HEAD重新执行过全量训练。

原工件`full-sonnet` id13089064933为13,785,981,795字节。使用集中脚本`ai_agent_scripts/py/fetch_zip_artifact.py`按ZIP Range只提取`training.log`与`generated_sonnets.txt`，CRC及文件SHA核验通过。未下载其余大型检查点，未验证所有检查点可恢复。

| Epoch（从0计数） | 实际训练loss |
| --- | --- |
| 0 | 4.705 |
| 1 | 4.374 |
| 2 | 4.198 |
| 3 | 4.061 |
| 4 | 3.952 |
| 5 | 3.861 |
| 6 | 3.761 |
| 7 | 3.684 |
| 8 | 3.600 |
| 9 | 3.519 |

原始日志的十条epoch记录连续完整；命令为10epochs、batch1、lr1e-5、temperature0.8、top_p0.9、top_k20。生成文件包含编号0–11共12条续写，已查看开头两条：提示词保留，续写可见，但存在重复表达和韵律问题。没有进行完整人工评分、验证集困惑度或采样消融，因此不能把训练loss下降等同诗歌质量提升。

原始日志、生成文本和逐项哈希存于[证据目录](CS224n-GPT2-sonnet-evidence/run-41317341050/)。这证明历史Sonnet子任务实际完成十轮训练及生成，不证明整门课程完成。

## 尚未完成

- Quora全量训练与评估；历史job为cancelled，不能用smoke或Sonnet结果替代。
- SST/CFIMDB两种训练模式的完整预测/指标复核，以及全部下游扩展的消融与质量评价。
- Winter2026独立a1–a4的实现；官方ZIP导入不等于实现。
- GPU可用性：首次查询因gh活动账号是wdidada126而返回403；后续使用命令内临时edidada凭据重新查询，API成功返回total_count=0、runners=[]，当前仓库没有注册self-hosted runner。不能把首次403解释成edidada无权限。未开通付费GPU；容量文档的CPU耗时仍仅为估算。

本轮未启动训练、未修改实验源码、未在本地运行课程实验。
