# UMich EECS498 深度视觉课：源码入口复核

核查日期：2026-11-04。保持原条目的 Justin Johnson Winter2022 Deep Learning for Computer Vision 课程归属，不替换成使用相同 EECS498 编号的其他专题。

## 官方组织的完整文件树

通过 GitHub API 列出 deepvision-class 组织仓库，目前只有以下两项；递归树响应均未截断。详细文件列表见[机器审计](EECS498-source-audit.json)。

| 仓库 | 固定提交 | 内容和限制 |
| --- | --- | --- |
| [starter-code](https://github.com/deepvision-class/starter-code/tree/e8d9fe711870a39796a2f8ad95538e57942d756f) | `e8d9fe711870a39796a2f8ad95538e57942d756f` | 8 个文件：gitignore、setup.py、6 个 coutils Python 文件；没有作业 notebook 或待填写的 A1～A6 框架。 |
| [tools](https://github.com/deepvision-class/tools/tree/45987dd25441cca8dcb3ffef80714d5c907d1373) | `45987dd25441cca8dcb3ffef80714d5c907d1373` | 3 个文件：gitignore、README、validate_submission.py；提交包结构检查不等于算法正确性评分。 |

组织和仓库确实存在，不能因此推断完整实验已下载。

## 缓存页面与实时下载的区别

搜索结果仍保存[官方 WI2022 Assignment1](https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/assignment1.html)的历史介绍：作业涉及 PyTorch、kNN，并说明下载 starter ZIP。然而实时访问该 HTTPS 地址、对应 HTTP 地址、未带学期的 assignment1.html 和 FA2020/assignment1.html，四项均收到 HTTP 404。机器审计保存逐项 URL 与错误。

搜索缓存可证明历史上有编程作业与下载入口，但没有给出本次可以取得的 ZIP 内容和哈希；不能将缓存命中改写成“框架已取得”。本次未取得原始 starter，也未用学生完成代码补位；未 fork、clone 或运行本课实验。

## 后续缺项

仍需从原课程官方公开材料或可核对的历史快照恢复真实 starter 下载链接，实际下载并检查未完成标记、版本与文件完整性；确认后才能建立明确版本的自学仓库、逐作业分支、独立 Actions 和实验报告。当前仍记为未确认独立公开框架，不新增实验完成记录。
