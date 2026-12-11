# Data100 Fall2026 HW01 实现与待验收项

来源 DS-100/fa26-student，starter 492dcad6956b05a2b75fe15a217963d0f6237a3d，独立分支 edidada/data100-hw01，44398ba 已推送；尚无终态远程运行证据，不计完成。

已实现 Q1a/1b、Q2a/2b/2ci/2cii/2e/2f、Q3a/3b/可选3c、Q4a/4b 编程答案：唯一性计算、按ZIP/地址计数、缺失编码推导、有效五位ZIP、ID提取、日期解析和北/东排序前三家。原有数据、原代码保护单元、Otter metadata、原测试与手动题占位未改。参考[Polars分组文档](https://docs.pola.rs/api/python/stable/reference/dataframe/api/polars.DataFrame.group_by.html)和[日期解析文档](https://docs.pola.rs/api/python/stable/reference/expressions/api/polars.Expr.str.to_datetime.html)。

hw01.yml 在远程安装依赖、记录pip freeze、执行原notebook（只排除提交导出单元），并在runner副本末尾附加严格执行原嵌入doctest的检查，避免Otter仅显示失败却让CI误绿。输出执行后notebook、日志和依赖清单；没有修改原测试，未在本地运行课程，只做JSON/Python AST静态检查。

未完成：Q2d需要结合缺失ZIP商户实际结果书写；Q5要求60–90秒本人声音与本人撰写讲稿，原cell84明确禁止LLM生成所说文字，当前保留未完成，不生成假录音或公开链接；Q6需要实际LLM分析及课堂对照材料，尚未完成；Gradescope/PDF/正式提交均未验收。不得把编程测试通过声称为整份HW完成。
