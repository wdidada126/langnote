# CS571 S26 HW2 Badger Book 公开功能验收

最终提交 `c9358c556cd674964d35055aaa69184a7d4f25b1`，独立分支 `edidada/cs571-hw2`。[Actions 47853854548](https://github.com/edidada/cs571-s26-hw2/actions/runs/47853854548) completed-success。原 starter `0ba449979dae22f242e890450e1dd02d9ace8439`；课程代码只修改 `badger-book/app.js`，index.html、CSS、README、LICENSE 和截图保持原 Git blob。

## 对应原要求

1. fetch 指定学生端点、发送 CS571.getBadgerId() 返回值作为 X-CS571-ID，记录响应数组。
2. 首次加载全部学生，更新 num-results。
3. 使用 createElement/appendChild 创建姓名、专业、学分、WI 状态及 ul 兴趣；文本用 innerText，清空用 replaceChildren，没有通过 innerHTML 插入学生数据。
4. 使用 col-12/col-md-6/col-lg-4/col-xl-3，实现 xs/sm 单列、md 两列、lg 三列、xl 四列。
5. 三个查询条件均 trim、忽略大小写、子串匹配并按 AND 组合；姓名拼接空格，任一兴趣匹配即可。空兴趣查询不排除空兴趣学生；重复查询始终使用保留的完整数据集。
6. 点击兴趣按钮清空姓名和专业、设置兴趣并重新搜索，按钮可键盘访问。

额外处理非成功 HTTP 响应：显示明确错误并将结果数量置零，不把失败伪装成成功列表。

## 远程浏览器证据

使用 Playwright CLI 与 Chromium，44 个断言通过：全部字段、五种视口 400/640/800/1024/1280 对应 1/1/2/3/4 列、大小写/空白/姓名跨边界子串、三个条件 AND、连续搜索恢复全集、空兴趣、点击兴趣以及 503 错误。fixture 的 HTML 样式文本保持字面显示，没有生成元素或运行脚本。页面无未捕获异常；故意 503 请求与对应应用错误日志不计为未捕获异常。

已查看 400 和 1280 两张原始截图，确认单列/四列、全部字段、兴趣列表和长文本正常显示；其余三张也由 DOM 几何断言验证。测试不修改课程 index.html；Bootstrap 5.3.6 响应使用同版本 npm CSS，原 SRI 生效。原课程没有公开自动测试，因此这些是独立要求核对，不是原 grader 分数。

## 工件和边界

证据目录 `CS571-hw2-evidence/47853854548/` 保存浏览器日志、五张截图、run.json、raw.log、完整性及 SHA256 audit，另附 `hw2-public-code.zip`，所有代码在 hw2/ 前缀下。未取得 Badger ID，未创建伪造 .badgerid；该 ZIP 是公开代码包，尚不满足需要真实 ID 的正式提交要求。

所有浏览器执行都在 GitHub Actions；本地只做静态/Git/工件审计与截图检查。API 请求明确拦截为独立 fixture，未读取真实同学资料，也未宣称真实身份/API/Gradescope 已验收。全部 HW0–HW11 的课程目标仍在继续。
