# CS50AI Minesweeper：逻辑验证及GUI恢复点

> 当前状态（2026-12-03）：最终c1b71c5/run46987274830已完整success，原25项、小棋盘、128正常对局及原GUI交互均已验证，详见文末。下文待运行措辞为历史恢复点。

独立分支edidada/minesweeper，工作树D:/develops/git/github/py/cs50ai-minesweeper。[官方项目](https://cs50.harvard.edu/ai/projects/1/minesweeper/)发行ZIP完整SHA256 e4390d57c7db9fe97ca74393819a91ecae5c2ee2ef701e2088091c7161b9a3dc；导入原starter/runner/font/图像/requirements。AST核原Minesweeper游戏类未改，GUI和依赖文件字节与官方包一致；原check50检查器未改。

实现Sentence的全部已知地雷/安全格提取和单格标记；标记仅在格仍在句子内时减计数，重复标记幂等。AI将已观测格记录为走过/安全，邻域裁剪到棋盘边界，扣除已知雷及移除已知安全格；对知识反复传播、去空句/重复句、做严格子集差分，直到知识/安全/雷集合固定。安全走法不修改知识，随机走法在未走且非已知雷格中等概率选择。

实现163e69b9fd5e1c66ea13688e0ce687c47adfe021的[run46986774027](https://github.com/edidada/cs50ai-projects/actions/runs/46986774027) completed/success。原检查25项全部passed；独立穷举3×3的0/1/2雷共46布局，333次真实计数观察后核每个推断句/已知安全/已知雷与真值一致，检查移动函数不变性、边界和子集推理连锁。测试按预设安全观测序列喂信息，是推理可靠性验证，不是实际随机游戏46场全胜。

两份原工件及SHA256归档logic-46986774027。完整8×8对局统计和GUI仍待验，不把小图可靠性推广为所有随机局可解。43290c9增加远端原GUI：固定seed0、真实鼠标开始/玩家揭格/AI安全落子/重置，截图唯一命名和精确已揭格数检查；run46986951281实时in_progress，尚待终态与实际核图。没有本地游戏执行、未课程提交，其他项目及整体目标继续。
## GUI公开交互成功及正常对局复验

43290c9f2602b176ec74299ff3c4113d99eee99f的[run46986951281](https://github.com/edidada/cs50ai-projects/actions/runs/46986951281) completed/success，原25项及小棋盘检查在此HEAD重跑通过。固定seed0真实鼠标开始、揭左上格、点击AI Move、Reset，gui.json明确0→1→2→0已揭格数；004-ai.png与005-reset.png已实际打开，确认两个0及重置空棋盘。gui.log同时记录AI making safe move，未改runner或给AI隐藏雷信息。工件及原字节SHA归档gui-46986951281。

GUI范围只覆盖上述交互，不代表全部随机布局可解，也未独立检查右键旗标/获胜提示。c1b71c5新增128个固定seed正常8×8/8雷对局：每步AI只接收观察数，真值仅供独立验证，检查全部声称安全格无雷；随机踩雷如实记为random-mine，不将其误判推理错误或宣称全胜。新run46987274830仍在运行（已到GUI依赖阶段），尚未读取最终统计；不填未经读取的胜率。
## 最终HEAD完整复验

最终c1b71c5aac11ab690f579800a2ee641cce9a2658，[run46987274830](https://github.com/edidada/cs50ai-projects/actions/runs/46987274830) completed/success。原25项、46小布局333观察及GUI阶段在此HEAD全部重跑。最终004-ai.png/005-reset.png已实际查看，玩家与AI两个0及重置空棋盘正确；原runner未修改。

完整128个8×8/8雷固定seed对局，89局揭完56个安全格，39局随机踩雷。共4906次推断安全落子、306次随机落子调用；逐步断言已知雷/安全格/知识句与独立真值一致，安全落子无误踩雷。代理只收到已揭格邻雷数，真值只用于验证，不用于替代理选步。89/128仅描述本组固定seed的游戏表现，不是任意布局保证，也不称全部获胜。

最终原工件、128条逐局记录和SHA256归档final-46987274830/，已核唯一seed数量和聚合计数。公开代码与上述GUI交互范围已有完整证据；右键旗标/终局显示未单独自动核验，私有课程评分未执行，全课程目标继续。本地仅来源/AST/工件/核图，无游戏运行。