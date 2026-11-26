# CS142 Project4 最终验收

来源：[官方 React 作业页](https://web.stanford.edu/class/cs142/project4-react.html)，Spring2023；不是旧Angular作业，不声称2026新版。使用已有官方ZIP镜像 edidada/cs142-s23-starters，非官方Git fork。

独立分支 edidada/project4，最终05f846e1f6103c4c92e9ac948d1cc0e0e7fe2339。[工作流45819599611](https://github.com/edidada/cs142-s23-starters/actions/runs/45819599611) completed/success，API headSha一致，watch退出0。[实现报告](https://github.com/edidada/cs142-s23-starters/blob/05f846e1f6103c4c92e9ac948d1cc0e0e7fe2339/reports/project4.md)。

五项要求逐项证据：姓名和初始motto从model读取并可受控编辑；States读取官方50州，55个子串案例逐个对照独立过滤排序结果，包含空串、混合大小写、无匹配和正则标点的字面语义；四个React应用均出现共享Header；p4双向按钮确保只显示目标组件；p5使用HashRouter/Route/Link，深链、刷新、浏览器前进后退均实际测试。390px视口无水平溢出，零pageerror。Header有原创CSS轨道字母图形、分层排版与步骤叙事，不是仅矩形纯文本。

原package、ESLint配置、states模型及webServer与导入基线5599afe的diff为空。原lint含`|| exit 0`，工作流直接调用原配置ESLint加--max-warnings 0，再执行原webpack。首次原lock缺react-hooks peer，已补4.6.2；静态对比包表：仅新增该包，无删除、无已有包版本变化，另有npm重算元数据，不伪称lock原样保留。17b40d7安装失败、6c8ac85两项JSX样式失败、9c297e5测试选择器误计output隐含status角色，均修正后以最终HEAD通过为准，没有放宽原规则。

两张最终工件PNG已下载并实际查看：桌面混合大小写aL得到Alabama/Alaska/California，排列清楚；手机Header自然换行，工具栏按钮完整，50州单列可滚动，无截断溢出。图片是实际页面，不是设计稿。

![桌面States](CS142-project4-evidence/run-45819599611/states.png)
![手机路由](CS142-project4-evidence/run-45819599611/routed-mobile.png)

同目录保存checks.json、server.log、API和文件SHA256。Actions工件名cs142-project4-browser-results。本地仅源码/锁元数据处理与工件查看，课程构建/浏览器测试均远端。公开自学功能范围验收，不代表校内私有评分，也不代表其他CS142项目完成。
