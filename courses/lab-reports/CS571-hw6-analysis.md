# CS571 S26 HW6 BadgerChat 公开功能验收

最终实现 `e36c91658afa000bb2a3ead720ba1e93afea6728`，分支 `edidada/cs571-hw6`；starter `93e95fe5ba36c5a01e0402e4ffb62254b6f027d4`。

已实现原十项功能：聊天房间导航、公开消息与响应式网格、四页 Bootstrap Pagination、受控注册表单、非受控登录表单、登录状态 context/sessionStorage、退出、发帖、仅自己帖子的红色删除按钮、表单标签与输入 id 关联。PIN 均为密码字段，校验顺序和 alert 文案遵守原 README；成功注册/登录使用 useNavigate 回首页。sessionStorage 只保存返回的用户信息，不保存 PIN 或读取 HttpOnly cookie；所有受保护写请求使用 credentials: include。

消息使用 API 的 id 作 key；切换房间卸载旧组件、清空草稿并从第一页加载。分页获取使用 AbortController 清理旧请求；创建或删除成功后回第一页重新获取消息，不依赖用户刷新。用户名称按 API 的大小写不敏感约定比较，仅自己帖子显示 Delete。

[Actions 47939593826](https://github.com/edidada/cs571-s26-hw6/actions/runs/47939593826) 在最终 HEAD completed-success，远程分支 HEAD 已核对一致。原 npm ci/生产 build、七个修改组件 lint 和 75 项 Chromium 断言通过。断言包含接口 header、PIN 字符串保留前导零、注册/登录所有指定校验与冲突/错误响应、非法输入不发请求、成功自动跳转/切换导航、刷新保留会话、退出清除会话、自己帖子与他人帖子区分、发帖/删除即时刷新、空页与含特殊字符房间切换、四种宽度 1/2/3/4 列、无横向溢出和 React key/pageerror 检查。窄屏导航使用 Bootstrap 折叠菜单；已查看最终窄屏及登录后截图。

`CS571-hw6-evidence/47939593826/` 保存构建/浏览器/完整运行日志、三张截图、run.json、原文件完整性、hw6/ 前缀公开代码 ZIP 和 SHA256 审计。26 个未涉及原文件保持 starter Git blob；未删除或重命名 starter 内容。公开代码包缺真实 .badgerid，不能当正式提交包。所有构建与运行均在 GitHub Actions，本地仅静态审计与查看截图。

测试完全截获 cs571api 域名，账户、消息和写操作均使用独立验证中的显式 fixture；没有注册真实账户，没有向共享公共论坛发帖或删除真实消息。生产组件使用原 API，未植入测试数据。真实 Badger ID/API、.badgerid、Gradescope、Canvas 均未验收。

历史失败未计通过：47937167694 浏览器会话提前关闭；47937426291 首页导航未加载，补充 fixture 错误捕获与可移植 URL 解析；47937783494 已通过聊天室断言，但注册字段检查抢在 React 路由完成前执行，增加表单等待；47938085823 功能断言执行到底，但脚本只 console.log 未 return 结果，被严格结果检查拒绝，已补回显式返回并在当前最终 HEAD 重新验证。2613ce4 / 47938432084 曾通过71项断言，截图检查发现窄屏导航被截断，最终提交加入折叠菜单及无溢出检查，重新通过后才记为最终验收。

同一最终提交的 push run 47938734178 在安装 Chromium 系统依赖（apt 字体包）阶段耗时较长，手动取消，未计浏览器通过。独立 workflow_dispatch run 47939593826 对相同 HEAD 完成全部检查；最终结论与证据采用该 completed-success run。
