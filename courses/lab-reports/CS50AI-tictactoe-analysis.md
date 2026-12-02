# CS50AI Tic Tac Toe：逻辑验证与GUI恢复点

源码分支edidada/tictactoe，工作树D:/develops/git/github/py/cs50ai-tictactoe。[官方任务](https://cs50.harvard.edu/ai/projects/0/tictactoe/)当前仍指2023/x/tictactoe.zip，完整发行包SHA256 70b42d7a0ccc0ee49c43abdac72289d02c70f08eec5b46de245e7867501a2512；原runner、font、requirements随包导入，原check50检查器未改。不是2026新版源码。

实现七函数：按棋子计数交替玩家、空位集合、复制棋盘后落子/非法动作抛异常、八条胜利线、终局/收益，以及缓存minimax。缓存键为不可变棋盘；X取最大、O取最小，终局返回None。没有第三方博弈库。

实现9c37984f013b361e5565fa8231f73edfa27cb915的[run46688125011](https://github.com/edidada/cs50ai-projects/actions/runs/46688125011)已success。原check50 JSON共31项全部passed；独立平面字符串状态与八胜利线oracle穷举5478合法可达棋局，逐一核终局/收益、回合、合法动作、minimax最优后继、输入不变与结果棋盘不共享外层。初始最优收益0。原工件归档logic-46688125011并记录SHA256；这证明逻辑范围，不证明GUI。

GUI在独立后续workflow以Xvfb/openbox真实运行原runner并通过鼠标选择X/O、落子，要求可见菜单及棋子、保存截图。808b3fc/run46688313609截图全黑；f807e3d/run46901908963按PID定位窗口失败；468e431/run46903055543诊断命令缺xwininfo失败，均不计GUI成功。0a077d1现补x11-utils，等待同范围CI，不能用失败截图冒充验收。原runner保持；没有本地游戏执行或课程提交。其他CS50AI项目及全目标尚未完成。

GUI run46903532689虽然CI success，但人工看图确认只画到Computer thinking，计数器把边框算成九个棋子，故拒绝该次GUI验收。原工件保留gui-46903532689/，audit明确REJECTED，gui.json中的passed不作为结论。4d894d6改用xwininfo绝对client坐标、内缩棋子区域及精确2/3棋子数量，run46904197776正在验证，尚未通过。


后续GUI诊断纠正：46904197776/46904856827/46905552462失败时，scrot为同名截图自动添加_000等后缀，检查器却反复读取最早图片。已实际打开gui-X-moves_010.png，AI的O和玩家中心X均存在，标题已恢复Play as X；因此之前根据旧截图及采样栈推断display.flip阻塞不成立。aa48a4c修正为每帧唯一文件名并记录最终截图，run46906375175实时in_progress；仍需最终双方角色核图，不用旧误判绿灯替代。

## 2026-12-03 最终公开代码与GUI验证

最终aa48a4c3cc328d56bb1e9099cb0d6c60e6872b6f的[run46906375175](https://github.com/edidada/cs50ai-projects/actions/runs/46906375175) completed/success，原31项/独立5478棋局在此HEAD重跑通过。gui.json明确两角色与最终截图路径；两张已实际打开：004-gui-X-moves.png显示中心X、左上AI O及Play as X；008-gui-O-moves.png显示玩家中心O、AI两个X及Play as O。检测严格核2/3个棋子，读取每次唯一新截图，不再重复读取旧图或计入边框。

原runner/font不改；远程Xvfb/openbox及真实鼠标选择X/O、落子和AI响应均成功。GUI只独立观察上述开局回合，没有把它说成完整棋局/终局重开自动化验收；全部可达状态最优性由独立逻辑穷举证明。最终工件与原字节SHA256归档final-46906375175。错误诊断与拒绝验收历史保留；未取得课程私有评分，本地未运行游戏。