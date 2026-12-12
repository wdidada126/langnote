# Data100 Fall2026 HW01 实现与待验收项

来源 DS-100/fa26-student，starter 492dcad6956b05a2b75fe15a217963d0f6237a3d，独立分支 edidada/data100-hw01，44398ba 已推送；尚无终态远程运行证据，不计完成。

已实现 Q1a/1b、Q2a/2b/2ci/2cii/2e/2f、Q3a/3b/可选3c、Q4a/4b 编程答案：唯一性计算、按ZIP/地址计数、缺失编码推导、有效五位ZIP、ID提取、日期解析和北/东排序前三家。原有数据、原代码保护单元、Otter metadata、原测试与手动题占位未改。参考[Polars分组文档](https://docs.pola.rs/api/python/stable/reference/dataframe/api/polars.DataFrame.group_by.html)和[日期解析文档](https://docs.pola.rs/api/python/stable/reference/expressions/api/polars.Expr.str.to_datetime.html)。

hw01.yml 在远程安装依赖、记录pip freeze、执行原notebook（只排除提交导出单元），并在runner副本末尾附加严格执行原嵌入doctest的检查，避免Otter仅显示失败却让CI误绿。输出执行后notebook、日志和依赖清单；没有修改原测试，未在本地运行课程，只做JSON/Python AST静态检查。

未完成：Q2d需要结合缺失ZIP商户实际结果书写；Q5要求60–90秒本人声音与本人撰写讲稿，原cell84明确禁止LLM生成所说文字，当前保留未完成，不生成假录音或公开链接；Q6需要实际LLM分析及课堂对照材料，尚未完成；Gradescope/PDF/正式提交均未验收。不得把编程测试通过声称为整份HW完成。

编程阶段远程结果：44398baec24d0e5c9c4086d0f2702018ecd1755b / [48703962500](https://github.com/edidada/data100-fa26/actions/runs/48703962500) completed-success，原notebook执行与50项原嵌入公开测试通过，SHA与远端一致。执行后notebook/依赖/完整日志/原测试metadata和单元完整性/SHA256归档Data100-hw01-evidence/48703962500。只修改13个答题单元，所有原tests metadata、单元顺序与数量保持。Q2d/Q5/Q6和正式提交仍未完成，不计整份HW完成。

Q2d书面补全：从48703962500执行后notebook的cell53读取原远程计算结果，缺失ZIP最频繁地址为Off The Grid(39)、Off the Grid(10)、OTG(4)、Approved Private Locations(3)、OFF THE GRID(3)。核对[Off the Grid官方餐车市集](https://offthegrid.com/events/)后，fc5edda在原cell56补写两句说明：删除缺失ZIP会系统性排除流动餐饮商户。原计算/测试不变，新HEAD远程复验待完成；Q2d为已写答题但未人工评分，Q5本人讲稿/录音、Q6课堂对照和正式提交继续未完成。旧50项绿灯仅属于44398ba，不冒充新HEAD。

最新编程复验：fc5edda25f92bed754da5f396161af4e4a7cd622 / [48704486315](https://github.com/edidada/data100-fa26/actions/runs/48704486315) completed-success，原notebook及50项原测试通过。与远端HW01分支SHA一致；原测试metadata/单元数量不变，仅14个答题单元含Q2d修改，最新证据归档Data100-hw01-evidence/48704486315。Q2d已写且未人工评分，Q5/Q6/正式提交继续未完成。


### 2026-12-12：最新远程测试证据归档

1984889d6f05646d0cb207e5b7f12096b780c0e0 / Actions 48705220576 已 completed-success，源码分支与远端 SHA 一致，原日志确认 50 项原公开断言通过。此提交显式启用 bash pipefail 并检查成功标记；证据保存在 `Data100-hw01-evidence/48705220576/`。原 notebook 元数据及测试未修改，仅14个答案 cell 与 starter 不同。Q2d未人工评分，Q5/Q6、本人录音及正式提交仍未完成。
