# Data100 HW03：NYT 文本分析（进行中）

- 课程起点：DS-100/fa26-student，492dcad6956b05a2b75fe15a217963d0f6237a3d。
- 独立分支：edidada/data100-hw03，初版784f647e1e941b186fdc3cfe4db75a5d0d95dfa3。
- Actions 48922542675 已 completed-success；尚未归档最终交付证据，不代表整份HW03完成。
- 已实现Q1文件读取/JSON加载、Q2日期regex与主题计数、季度聚合绘图、Q3情感排序及低置信度候选句。原notebook元数据和104个cell数量保留；只在远程runner副本插入逐题严格原doctest。
- 使用真实DistilBERT模型执行原示例，文章情感采用课程提供的原nyt_sentiments.csv。依赖、执行notebook、四张图和模型诊断由Actions上传；本地只做JSON/AST与工件检查。
- 当前runner覆盖Q1–Q3，明确不执行尚未实现的Q4，不计为全部编程题通过。Q3a需要从实际模型输出确认confidence<0.8；Q2eiii/Q3b/Q3cii/Q3d书面待实际输出核对，Q4单一可视化与4–10句分析待完成。
- 已在collaborators注明AI辅助自学，书面未人工评分、PDF/Pensive正式提交未完成。安全和TS/JS相关Lab继续跳过；处理JSON数据不属于JS实现的Lab。


## 2026-12-12 最终公开验证

最终分支提交 `875f043511dfb18038d779b7085074783dfc3831`，Actions `48923386413` completed-success，远端分支SHA相同。10个原检查共36项严格原doctest通过；Q4原检查仅检验commented_out，不能代替人工评分。独立检查确认真实DistilBERT对“The movie was bad but interesting.”的置信度为0.6452467441558838，小于0.8。

已补齐Q2eiii/Q3b/Q3cii/Q3d书面及Q4单一可视化与8句分析，注明AI辅助。Q4对2023–2024相同八个季度比较三主题的负面标签比例；以URL去重、保留跨主题文章的重复归属，讨论小样本、模型无中性类别、真实负面事件与不公平框架无法区分等限制，不把模型极性当作编辑偏见的证明。PNG已存入源码 `hw/hw03/final_viz.png`；scratch cells按题意全部注释，runner在临时副本重新生成图再执行原Image显示单元。

目视核对季度主题图、修正直方图、季度均值图和Q4图。首次runner使用Agg后未关闭figure导致直方图叠上前图，已通过验证副本中的保存后close修正，未改课程提供的绘图单元。原104个cells、全部metadata和非source字段保留，22个答案/协作者单元变化。

当前公开源码和执行验证通过；书面未人工评分，PDF/Pensive正式提交未完成。初版未完成条目为历史过程，以上述最终状态为准。最终工件已归档至 `Data100-hw03-evidence/48923386413/`，包含11份被审计工件，哈希以提交中的Git blob字节为准。
