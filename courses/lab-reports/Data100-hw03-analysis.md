# Data100 HW03：NYT 文本分析（进行中）

- 课程起点：DS-100/fa26-student，492dcad6956b05a2b75fe15a217963d0f6237a3d。
- 独立分支：edidada/data100-hw03，初版784f647e1e941b186fdc3cfe4db75a5d0d95dfa3。
- Actions 48922542675 已 completed-success；尚未归档最终交付证据，不代表整份HW03完成。
- 已实现Q1文件读取/JSON加载、Q2日期regex与主题计数、季度聚合绘图、Q3情感排序及低置信度候选句。原notebook元数据和104个cell数量保留；只在远程runner副本插入逐题严格原doctest。
- 使用真实DistilBERT模型执行原示例，文章情感采用课程提供的原nyt_sentiments.csv。依赖、执行notebook、四张图和模型诊断由Actions上传；本地只做JSON/AST与工件检查。
- 当前runner覆盖Q1–Q3，明确不执行尚未实现的Q4，不计为全部编程题通过。Q3a需要从实际模型输出确认confidence<0.8；Q2eiii/Q3b/Q3cii/Q3d书面待实际输出核对，Q4单一可视化与4–10句分析待完成。
- 已在collaborators注明AI辅助自学，书面未人工评分、PDF/Pensive正式提交未完成。安全和TS/JS相关Lab继续跳过；处理JSON数据不属于JS实现的Lab。
