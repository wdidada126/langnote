# CS61B Project 4A 远程验收报告（2026-11-11）

已实现 TimeSeries、NGramMap、文本和图表处理器及真实服务接线。实现说明见[实验报告](https://github.com/edidada/cs61b-fa26/blob/f6a8d31c629018ca91e0f8195047b872efa0a21e/reports/proj4a.md)。

最终提交 `f6a8d31c629018ca91e0f8195047b872efa0a21e`，分支 `edidada/proj4a`，[Actions 43032435525](https://github.com/edidada/cs61b-fa26/actions/runs/43032435525) 两条构建均 success，已核对远端分支HEAD。

| 验证 | Maven | Gradle |
|---|---|---|
| 未改原始测试 | TimeSeries 2、NGramMap 3 通过 | 同左 |
| 补充测试 | 4/4 通过 | 4/4 通过 |
| 加载14377词官方文件 | 3.855秒 | 2.202秒 |
| 原Javalin服务真实HTTP文本/PNG | 通过 | 通过 |
| 原HTML按钮、文本精确值/显隐、图表解码、缺失词 | Chromium 141通过 | 未重复运行浏览器 |

补充测试包含100轮稀疏算术/复制、随机稀疏CSV独立矩阵oracle、原注释文本示例、真实数据图像检查。原HistoryTextHandlerTest全注释，未计入原执行测试。HTTP期望直接从原始CSV计算，不调用被测NGramMap。没有跳过、失败或错误用例。

首次run43031902080误将3词小文件期望用于14377词文件，HTTP失败；修正探针后run43032154259通过，再补原前端验收得到最终run。未改原始5项测试来消除失败。

官方[数据说明](https://fa26.datastructur.es/proj4/proj4-data/)的Fall26链接目前实际名为sp26；两构建下载档案SHA256相同：`6a387e1288de83a9c1a80f416f6a604fe093308e8cd08d8206041af84c438f58`。数据未提交Git，38个官方jar按固定Git blob校验。官方最近proj4a更新96c0c628的21个文件与本次starter逐blob一致。

图表及文本截图均已查看：

![原HTML图表按钮](CS61B-proj4a-browser-chart.png)

![原HTML文本按钮](CS61B-proj4a-browser-text.png)

[逐测试用例、数据哈希和浏览器证据](CS61B-proj4a-results.json)。报告只证明公开自学实现、远程单机测试和Chromium所覆盖流程。私有Gradescope与官方style checker未运行，不声称官方评分、完整CS61B或全部浏览器兼容。本地没有编译运行实验；Ruby仓库继续排除。
