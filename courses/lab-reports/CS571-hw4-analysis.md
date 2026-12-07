# CS571 S26 HW4 React Badger Book 进行中

当前实现 `69a50144fcdec8cde6c04f63e5e7c93cf469e671`，分支 `edidada/cs571-hw4`。原 starter `bba8c9f62f2ae2278a2776aa27812908751af1f7`。

已实现原九项要求：useEffect 初次加载及响应数组日志、结果总数、按 ID key 的 Student 组件、Bootstrap 1/2/3/4 列、所有字段/兴趣数量与 ul、实时三条件 AND 搜索、Reset Search、每页 24 个及动态编号、始终保留并按边界禁用的 Previous/Next。搜索及重置都回第一页，无结果时两方向禁用；接口失败显示明确提示。

课程文件只改 Classroom.jsx 与 Student.jsx，保留原姓名 h2。原入口、index.html、锁文件、README 等未修改，静态 Git blob 已核对。本地未执行课程或构建。

[Actions 47934802138](https://github.com/edidada/cs571-s26-hw4/actions/runs/47934802138) 正在运行，尚未验收。计划的浏览器检查包括 53 条 fixture 的三页跳转、24/24/5 边界、五种视口、实时过滤、总数/动态分页、空结果、重置、单次获取与 React key/未捕获异常。未把待执行断言计作通过。

API 为明确 fixture，真实 Badger ID/API、.badgerid、Gradescope 未验收；完整证据和公开代码 ZIP 待最终 HEAD 通过后归档。全部 HW0–11 总目标仍未完成。
