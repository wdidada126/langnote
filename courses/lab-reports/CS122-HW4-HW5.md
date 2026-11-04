# CS122 HW4、HW5 最终验收

核实日期：2026-11-04。沿用 Winter2019 官方 GitLab NanoDB 基线，不称为2026课程。所有编译、测试与完整数据执行均在 GitHub Actions，本地只审查源码和下载的 JSON/XML 证据。

| 实验 | 最终提交 | 最终 CI | Maven / Gradle |
| --- | --- | --- | --- |
| HW4 连接优化 | `b73cbcab5629a32ce4d8440d53893db6b779a9d1` | [41852238619](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41852238619) | 各221项，零失败/跳过 |
| HW5 高级子查询 | `dee0dded076e50b5f1177c818fbbbdaa9f6fea2d` | [41852720119](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41852720119) | 各244项，零失败/跳过 |

两个最终 CI 均为 completed/success，headSha 与发布分支一致。包括中文报告的最终提交已重新执行完整流程，未仅引用较早代码基线。结构化证据：[HW4](CS122-HW4-CI.json)、[HW5](CS122-HW5-CI.json)。

HW4 完成共享规划器、左深DP、谓词下推、外连接边界和公共列序恢复；增加四表24顺序独立成本枚举、空输入与恒真/恒假边界等测试。HW5 完成 SELECT/WHERE/HAVING 递归规划、相关与祖父环境、NULL三值IN、资源清理和表达式CPU/I/O累计；实测修复浅克隆污染AST及SQL异常cause包装。GROUP BY、ORDER BY和JOIN ON子查询明确拒绝；标量零行保留原框架报错约定，不宣称完整SQL标准兼容。

两者均执行完整 stores-28K：states/cities/stores/employees 为51/254/2000/24932行，13查询保留全部结果哈希检查。Oregon实际7行，join两种写法74行，范围变体179行。HW5费用单位已增加表达式节点，不把跨版本CPU数字当加速比，使用同模型规划器比较。完整实现、实际EXPLAIN和数据见 [HW4报告](https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw4/reports/hw4.md)、[HW5报告](https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw5/reports/hw5.md)。

CLI OAuth发布新workflow曾被拒；GitHub插件恢复后成功发布，公开NanoDB仓库可正常运行Actions。langnote账户计费限制不能推断NanoDB也无法运行。

本次新增2条公开自学验收记录，课程总表从57增至59条结果；83门课程、63条来源记录、20门待确认独立当期公开starter的来源统计不变。CS122仍有HW6、HW7和两个挑战未完成，学校私有评分未执行，整体课程遍历与实现目标仍未完成。
