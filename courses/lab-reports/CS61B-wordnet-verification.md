# CS61B WordNet 4B/4C/4D 验收记录（2026-11-11）

| 项目 | 最终分支/提交 | 远程结果与边界 |
|---|---|---|
| 4B设计 | edidada/proj4b / 6d9d507 | [归档成功](https://github.com/edidada/cs61b-fa26/actions/runs/43034017630)，artifact内容与Git一致；私有概念题和人工评阅未完成，保留pending |
| 4C k=0 | edidada/proj4c / fc71ff2 | [成功](https://github.com/edidada/cs61b-fa26/actions/runs/43035379125)，Maven/Gradle各原2+补充4项、HTTP4组、Chromium原按钮通过 |
| 4D正k及整合 | edidada/proj4d / a320443 | [成功](https://github.com/edidada/cs61b-fa26/actions/runs/43035525213)，Maven/Gradle各原2+补充7项、HTTP5组、五按钮含可选Hypohist图文通过 |

4C按synset节点多源遍历，投影成词后求交集，避免跨义错误扩张。补充Floyd-Warshall随机图对照、重边、不连续ID、深链/环、不同节点同词交集。4D先交集再按年份闭区间累计原始次数取前k，过滤零/缺失，最后字母序；含200组long矩阵独立排名oracle、EECS超int次数、真实完整food/cake案例。

4C初次Maven失败是runner apt字体依赖镜像DNS故障。最终复用runner已有系统库，仅下载固定Chromium，实际浏览器启动及交互断言通过，没有跳过浏览器验收。完整数据不进Git，38个官方jar逐Git blob固定，实际WordNet压缩包哈希和原始数据哈希保存在结果JSON。

[4B详细设计](https://github.com/edidada/cs61b-fa26/blob/6d9d507678ab8e13d349492f69ec30e1f19598a8/reports/proj4b-design.md)、[4C实验报告](https://github.com/edidada/cs61b-fa26/blob/fc71ff22c87428640fbc1d258bd547c898a06fd7/reports/proj4c.md)、[4D实验报告](https://github.com/edidada/cs61b-fa26/blob/a32044375a975ebbc2373aa149d410e1f785a3ad/reports/proj4d.md)。

[4B证据](CS61B-proj4b-design-results.json)、[4C证据](CS61B-proj4c-results.json)、[4D证据](CS61B-proj4d-results.json)。浏览器截图已检查：

![4C多词交集](CS61B-proj4c-browser.png)

![4D正k排名](CS61B-proj4d-browser-ranked-hyponyms.png)

![4D可选Hypohist](CS61B-proj4d-browser-hypohist.png)

本记录证明公开自学实现及所列远程测试，不代表私有Gradescope/style、4B概念题/人工评阅或课程全部完成。AI辅助设计/代码不作为要求独立完成的课堂提交。初始Hello占位教学步骤未单独运行。本地没有编译运行实验，Ruby继续跳过；跨机恢复和未完成列表见todo.md最新断点。
