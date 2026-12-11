# CS571 S26 HW9 BadgerChat 实现与待验收项

原始提交 `308b2e8dbc222293faaab4152ca9e23bcc06f6d8`，实现分支 `edidada/cs571-hw9`，当前提交 `a81fc31` 已推送。仅完成源码实现与 git diff --check；尚无 Android 运行证据，不计公开功能验收完成。

已按原 README 六项要求实现：受控登录/注册及 PIN 缺失、重复不匹配、七位数字验证；输入禁止自动大写、数字键盘、长度七位及遮罩；真实接口认证与错误 Alert；expo-secure-store 保存 JWT、恢复时 whoami 验证；动态 API 聊天室抽屉与 FlatList 下拉刷新；Modal 创建帖子及缺失字段禁用；仅自己帖子显示删除按钮，写操作使用 SecureStore JWT 的 Bearer 请求，成功 Alert 并刷新；退出删除 JWT；访客可浏览不可写，Signup 抽屉进入转换页后转注册。

独立 api helper 注入原 CS571 ID，按需设置 JSON 和 Authorization，不使用 cookie、分页或不存在的 logout endpoint。原依赖/锁文件不变。请求序号避免旧消息覆盖新刷新结果，离开聊天室时废弃旧结果。

后续必须在远程 GitHub Actions 对原入口生产 Android export，并在 Android/Expo Go 上验证全部六项功能及十三项录屏场景。将使用独立明确 API fixture，禁止测试写入与 HW6 共享的真实论坛；不得将 fixture 结果声称为真实 API 或 Canvas/Kaltura 提交。还需核对 SecureStore 写入/恢复/退出删除、错误分支、所有权、两聊天室、实际下拉手势、模态框取消/禁用及访客转注册。当前没有执行本地构建或应用运行。

24e5366bf4053ca42ee185be8d28686681a46253 已推送独立 workflow 和 validation，远程 [48701065383](https://github.com/edidada/cs571-s26-hw9/actions/runs/48701065383) 正在执行。原入口先进行依赖安装及生产 Android export；临时模拟入口保留生产组件，对 API 使用独立状态。原生 UI 脚本覆盖注册三类PIN错误及已占用账号、成功注册、重启恢复原生SecureStore JWT、退出重启无会话、错误/正确登录、两聊天室、所有权按钮、实际下拉手势、Modal禁用和取消、授权发帖删帖、访客无写入口及转注册。事件日志检查 Bearer、SecureStore恢复与刷新次数。当前仅Python AST与git diff静态检查通过，尚未终态原生验收。

后续验证记录：24e5366 / 48701065383失败位置为强制重启后的欢迎页检查；注册成功与chatrooms请求已发生。logcat显示脚本按要求force-stop旧进程，随后冷LauncherActivity退出且没有whoami请求。e9f5821加入冷启动等待、am start -W与再次发送深链接，仍要求原生SecureStore恢复并通过whoami断言；等待新远程结果。

e9f5821 / 48702177536 已验证注册和重启恢复SecureStore JWT，Metro明确whoami Bearer及HW9_RESTORED_TOKEN。后续drawer从x=0边缘滑动触发Android系统返回，失败截图及XML为启动器，Logout找不到；7f43699改为点击Open navigation menu并选择可点击抽屉项，保留退出/重启等完整断言。新HEAD复验中，未计完成。

7f43699 / 48703209435停在正常Landing页；实际failure.xml显示唯一导航按钮content-desc为Show navigation menu。2245689按真实原生可访问性标签修正测试定位，生产源码不变，等待完整新HEAD验证。

2245689 / 48704097421首次启动未开始打包，failure为启动器，日志仅LauncherActivity深链接。141dffc在首次启动加入am start -W、三秒等待和再次发深链接，与已证明可恢复JWT的重启流程一致，业务代码不变，新HEAD复验中。
