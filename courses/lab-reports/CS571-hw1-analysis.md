# CS571 S26 HW1 Badger Mart 公开功能验收

最终提交 `a4fa344a91477475b98223f80137688171b6a32f`，独立分支 `edidada/cs571-hw1`。[Actions 47933778242](https://github.com/edidada/cs571-s26-hw1/actions/runs/47933778242) completed-success，远端 HEAD 待同步核对记录；starter `8579be1a3e194c24c9b316fffdf621f77caecea7`。

## 逐项实现

- About Us：两个标题等级、strong/em 语义、原 bagel 图片及 alt，lorem ipsum 来源在 HTML 注释中注明。
- 两种按钮样式具有不同背景、边框、padding 等属性；Apply 使用 primary-button。
- 五个页面导航均按 Home / About Us / Order / Jobs / Contact 排列。
- 税率由原 SALES_TAX 表查询；subtotal 用 ITEMS 循环读取 DOM 数量和价格，不硬编码产品名称。
- 税额用原 roundMoney 取整至分，checkout 组合 subtotal 和 tax 并显示两位小数。
- 申请职位从 name=job 的 radio 实际 value 读取，未选择时提示 Please select a job!，不硬编码职位名称。

## 远程 Chromium 核对

25 项独立断言覆盖全部导航、完整特色商品 fixture 显示、页面语义与图片、按钮三项不同样式、原示例 subtotal 5.50、AL 税额 0.22/总额 5.72、FL 税额 0.33/总额 5.83、AK 零税率、税率提示、无选择及三种职位申请。测试动态加入商品和修改职位 value，确认实现依赖 ITEMS/DOM 而非硬编码原名称。

测试通过 CLI 在浏览器中捕获 alert 文本，课程代码仍使用真实 alert。首轮的 CLI 原生对话框处理会中断 run-code，已经修复为测试专用捕获。当前最终工作流要求明确的 Result 标记且拒绝 Error 标记，失败不能误绿。

截图保存 About Us、Order、Jobs；已视觉查看前两张，确认原页面布局、文字、图片与按钮样式。Order 截图底部小输入框是独立动态商品测试插入的 fixture，不在课程源码中。

## 完整性、运行和边界

原 README、LICENSE、API index.js 与全部图片保持 starter Git blob，未添加或改写原测试（原仓库无公开测试）。源码通过新增的独立 validation 和 workflow 验证，本地没有运行课程。

原 README 不建议使用 Live Server；因 CLI 禁止 file: URL，自动化验收使用远程 runner 的 Python 静态 HTTP 服务，仅作为浏览器访问适配；实际课程源码仍可直接打开 HTML，未引入服务端依赖或 Live Server 插件。

API 路由明确拦截为 fixture，验证 X-CS571-ID 请求头及响应显示；真实 Badger ID、真实当日 API、.badgerid、Gradescope 未验收。`hw1-public-code.zip` 是 hw1/ 前缀下的公开代码工件，缺真实 .badgerid，不能当正式可提交包。证据目录保存日志、截图、run.json、源码完整性和 SHA256 audit。
