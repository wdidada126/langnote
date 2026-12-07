# CS571 S26 HW4 React Badger Book 公开功能验收

最终实现 `feb17b4c5dee5bd2bd3be5e4e997d9d8787f8ddf`，分支 `edidada/cs571-hw4`。原 starter `bba8c9f62f2ae2278a2776aa27812908751af1f7`。

已实现原九项要求：useEffect 初次加载及响应数组日志、结果总数、按 ID key 的 Student 组件、Bootstrap 1/2/3/4 列、所有字段/兴趣数量与 ul、实时三条件 AND 搜索、Reset Search、每页 24 个及动态编号、始终保留并按边界禁用的 Previous/Next。搜索及重置都回第一页，无结果时两方向禁用；接口失败显示明确提示。

课程文件只改 Classroom.jsx 与 Student.jsx，保留原姓名 h2。原入口、index.html、锁文件、README 等未修改，静态 Git blob 已核对。本地未执行课程或构建。

[Actions 47936049218](https://github.com/edidada/cs571-s26-hw4/actions/runs/47936049218) 在最终 HEAD completed-success，远端分支 HEAD 已核对一致。原 npm ci/生产 build、修改的两个组件 lint、36 项 Chromium 断言通过。测试使用 53 条 fixture 验证 24/24/5 三页、编号/方向按钮、五种视口、实时 AND 过滤、总数与动态分页、无结果禁用、重置、单次获取、兴趣数量与列表和 React key/未捕获异常。

初次测试因 Bootstrap 分页附带辅助文字导致精确定位超时，已修正独立测试定位器，课程分页逻辑没有降低要求。最终日志、400/1280 视口截图、run.json、原文件完整性与 SHA256 已保存在 `CS571-hw4-evidence/47936049218/`；已查看 1280 图确认四列、完整字段、24 条当前页及三页导航。Bootstrap CSS 使用与原 CDN/SRI 相同的 5.3.5 npm 文件。

API 为明确 fixture，真实 Badger ID/API、.badgerid、Gradescope 未验收；完整证据和 hw4/ 前缀公开代码 ZIP 已归档，缺真实 .badgerid 不能当正式提交包。全部 HW0–11 总目标仍未完成。
