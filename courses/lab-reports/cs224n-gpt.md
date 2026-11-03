# cs224n_gpt 既有实现与训练边界

2026-11-02通过gh实时确认以下完成成功的Actions仍对应远端分支HEAD；属于之前已存在的实现，本轮未将其重新计作完成课程。

| 分支 | 提交 | 完整CI |
| --- | --- | --- |
| part-1 | `bcf31386dc37` | [成功](https://github.com/edidada/cs224n_gpt/actions/runs/41317823207) |
| part-2 | `625aa2261b5f` | [成功](https://github.com/edidada/cs224n_gpt/actions/runs/41317818289) |

[实验报告](https://github.com/edidada/cs224n_gpt/blob/edidada/part-2/docs/labs.md)记录GPT-2、AdamW、分类与生成实现，以及数值/梯度和真实模型小样本链路验证。以上不能代替SST/CFIMDB/Quora全量训练、dev指标、消融和诗歌质量人工评估。

[此前资源测速](https://github.com/edidada/cs224n_gpt/blob/edidada/part-2/docs/training-capacity.md)为2026-11-01的CPU估算，不是训练成绩。当前尚未接入可用GPU runner，未启动付费算力。已保留full_training/runner_labels/accelerator的Actions入口；等待用户提供既有GPU资源时继续其他实验。
