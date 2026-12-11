# CS571 S26 HW10 BadgerChatGPT 实现与待验收项

原始提交 `e150dff648337f4a72313b5b23b929e915890f55`；分支 `edidada/cs571-hw10`；当前 `c10dbc1` 已推送。原 README 四项功能已完成源码实现，已完成最终HEAD远程浏览器公开功能验收，真实API和Gradescope仍未验收。

TextApp 使用原 API_DOCUMENTATION 的消息数组和 JSON/CS571 ID 请求头发送 POST completions，完整历史前插选定 persona 的 developer prompt，界面仅显示 user/assistant。选定 persona 的 initialMessage 作为欢迎消息；保留 Bucky/Pirate Pete 并增加 Garden Guide。New Chat 与 persona 切换均重置消息并卸载旧对话，AbortController 取消旧请求，避免旧回复污染新会话。空输入不请求，进行中阻止重复发送，异常显示可见错误。

localStorage 同时保存 personaName 和消息数组，初始化验证角色/内容/已知 persona，损坏数据回到默认会话；存储失败提示用户。切换同一 persona 也开启新会话。原依赖/锁文件不变，没有伪造 .badgerid。

独立 hw10.yml 仅进行远程 npm ci/lint/production build，不等价于交互功能验收。后续需要远程浏览器明确 mock 验证真实请求 payload、隐藏 developer、完整上下文、三 personas、切换/新建/重载持久化、空输入/重复提交、失败与取消旧请求，以及窄屏布局。不得对真实 AI API 产生测试流量；真实 BadgerID/API/Gradescope 未验收。仅运行本地 git diff 静态检查，未本地编译或运行。

c10dbc1 / 48701524201 的远程 lint/生产构建已 completed-success，仅证明构建检查。最新 e08d07a26195c9e9fafb63bb0880b4a8f7c54a84 已推送 Playwright CLI 独立 fixture 验证，Actions [48701709768](https://github.com/edidada/cs571-s26-hw10/actions/runs/48701709768) 正在运行；覆盖完整上下文、developer隐藏、三persona、切换清理、重载/新建持久化、错误恢复、取消旧回复和375px窄屏，尚未计验收成功。

后续验证记录：e08d07a / 48701709768构建/lint通过，浏览器脚本已有garden.png但CLI在后续场景返回Session closed，未验收。e2a8478将模拟慢请求的裸setTimeout改为Playwright等待，并捕获模拟路由异常，避免未处理异常丢失诊断；具体原因仍需新远程日志验证，不声称已经修复成功。

最终验收：e2a847864edbb89902ed7108f4bdf789996c30bc / [48702168480](https://github.com/edidada/cs571-s26-hw10/actions/runs/48702168480) completed-success；原生产构建/lint及61项浏览器断言通过，7次明确模拟请求，无真实AI流量。覆盖全部四项要求、完整上下文/隐藏developer/取消旧请求/失败恢复/损坏存储/375px无横向溢出。已检查Garden Guide和窄屏截图；三图、完整日志、结果、代码ZIP、原文件完整性和SHA256归档于CS571-hw10-evidence/48702168480。此前失败和待验收文字为历史记录，本段为最终公开功能状态。
