# CS571 S26 HW3 React Badger Mart 公开功能验收

最终提交 `05d26fb66c7091db8b8c9b5ac9868688fce07c16`，独立分支 `edidada/cs571-hw3`。[Actions 47934476983](https://github.com/edidada/cs571-s26-hw3/actions/runs/47934476983) completed-success。starter `b3c64dd65b1272b27398004f01e9dcaa64ee15fc`。只修改两个课程组件；原 package-lock、README、入口与配置、图片均不变。

## 原要求对应实现

BadgerMart 在初次 useEffect 中请求指定 featured-item 端点、发送 CS571 ID 请求头，console.log 原响应体并保存 feature state；卸载取消请求，失败显示明确提示。FeaturedItem 通过 props 展示 img、alt、name、两位小数 price 和 description。

用本地 state 反复切换 Show/Hide Nutrition Facts；只在显示时渲染营养表，表头固定为 Calories、Fat、Carbohydrates、Protein，表体一行。缺失宏量营养素使用空值合并显示 0g，零热量保留 0。使用 React-Bootstrap Card、Button、Table，应用最大宽度、留白、图片 contain、标题和表格样式，并带 aria-expanded/aria-controls。

## 远程证据

执行原 npm ci 与 npm run build，修改的两个组件通过 ESLint；未宣称整个 starter lint 均通过。生产 dist 在远程静态服务上用 Chromium 验证。79 项独立断言覆盖 Tuna/Thyme/Bagel 三种 fixture、图片 source/alt、价格/描述、响应体日志、四次完整显示/隐藏循环、所有表头、缺失营养值/零值、Bootstrap 类、503 提示和无未捕获异常。

原 README 的 step1 截图提供 API 的 img、name、price、description、nutrition 字段示例，按该契约实现。React-Bootstrap Table 组件用法已查官方文档：https://react-bootstrap.github.io/docs/components/table/ 。

已查看零热量 Thyme 截图，确认卡片、图片、价格、按钮与 0/0g 营养表布局；其余两张截图和浏览器/构建日志一并归档。fixture 图片明确写有 Fixture，不是实际商品照片。

## 边界

`CS571-hw3-evidence/47934476983/` 保存完整日志、三张截图、原文件完整性与 SHA256。`hw3-public-code.zip` 使用 hw3/ 前缀包含原公开文件与修改组件，缺少真实 .badgerid，不能当正式提交包。

全部构建与浏览器运行在 GitHub Actions，本机只做 Git/工件审计与图片查看。API 被明确拦截为 fixture，没有取得真实 Badger ID、真实当日 API 或 Gradescope 分数。初次加载和错误反馈已验证，不以 fixture 成功冒充真实服务验收。
