# CS142 Project5 必做与可选 stepper 最终验收

## 最新：可选功能及全部回归

最终提交现为 f33cb58d956b364abe17f953fdcac9e3e0724219，[运行45821408941](https://github.com/edidada/cs142-s23-starters/actions/runs/45821408941) API completed/success且headSha一致，watch退出0。下方ef84e54为历史必做验收，不再表示stepper未实现。最新[中文源码报告](https://github.com/edidada/cs142-s23-starters/blob/f33cb58d956b364abe17f953fdcac9e3e0724219/reports/project5.md)。

Advanced Features默认关闭，TopBar勾选才启用单照片stepper；URL携带照片ID，上一张/下一张以Link产生历史记录，第一/最后禁用对应方向。已在真实Chromium对全部6用户/12照片检查每张内容、书签href、边界按钮、前进后退、关闭恢复完整照片、再启用与刷新默认关闭；直接打开照片深链仍默认关闭，启用后恢复URL指定照片。这一行为同时保留课程的启动默认关闭和照片级可分享地址。未知照片ID错误分支已实现但本次未专门注入。

原必做6用户/12照片/13评论、并发XHR/HTTP和JSON错误、竞态、390px与pageerror全部回归通过。最新三张PNG均下载实际打开：stepper显示1/1且两端均禁用，默认照片页开关未选中，手机开关/上下文自然换行无溢出。工件及哈希/API在 `CS142-project5-evidence/final-stepper-45821408941`；下载exit0。本地没有执行课程。

![最终stepper](CS142-project5-evidence/final-stepper-45821408941/stepper.png)
![最终默认列表](CS142-project5-evidence/final-stepper-45821408941/photos.png)
![最终手机详情](CS142-project5-evidence/final-stepper-45821408941/mobile-detail.png)

## 历史：必做两题验收

依据[官方Spring2023 React作业](https://web.stanford.edu/class/cs142/project5-react.html)，在既有ZIP镜像edidada/cs142-s23-starters的独立分支edidada/project5实现。不是官方fork或2026新版。最终提交ef84e54413a5788ceb2ce77c5d988812f192130d，[独立工作流45820834678](https://github.com/edidada/cs142-s23-starters/actions/runs/45820834678) API completed/success且headSha一致，watch退出0。[源码及中文报告](https://github.com/edidada/cs142-s23-starters/blob/ef84e54413a5788ceb2ce77c5d988812f192130d/reports/project5.md)。

必做第一题：侧栏6用户导航、完整用户详情与照片链接、全部12张照片/时间和13条评论/作者链接/时间；顶部显示edidada和当前详情或照片上下文。第二题：原生XMLHttpRequest封装Promise data，独立请求支持并发；应用从原服务器HTTP接口读取模型，HTML移除模型脚本，浏览器window.cs142models为undefined；TopBar显示实际/test/info版本0。共享hook用URL与effect清理保护，避免旧用户慢响应覆盖新路由。

原package/lock/ESLint/webServer/服务端photoApp模型与5599afe基线diff为空。原lint吞异常，因此直接调用原配置ESLint --max-warnings0，再原webpack构建。首轮c4b92d8拒绝值和alt文本规则失败，修正为保留status/statusText的Error和无冗余图片文本；8aef7d8测试因模型描述尾部空格被innerText规范化失败，改textContent核对原文，未删断言。最终严格检查全通过。

真实Chromium逐用户核对模型详情/TopBar/版本、照片数及实际图片解码、所有评论正文/作者href/时间属性，并对每个照片路由刷新；真实并发3个XHR、HTTP400与错误JSON拒绝、延迟旧路由800ms后转新用户、390px无水平溢出均通过，pageerror空。网络/超时/中止分支已实现，但本次没有专门故障注入，不能扩称全故障测试。评论链接本次逐href核对，未逐一点击每条。

两张最终工件已下载并实际打开：桌面John照片完整，评论按照片分组，日期可读，示例HTML字符串以文字显示；手机Ellen详情及照片入口清楚，顶部上下文正确，无横向溢出。

![桌面照片与评论](CS142-project5-evidence/run-45820834678/photos.png)
![手机详情](CS142-project5-evidence/run-45820834678/mobile-detail.png)

JSON、server.log、PNG、API回执及SHA256在同目录。工件名cs142-project5-browser-results。本地未编译/运行课程。只验收公开必做两题；可选Advanced Features单照片stepper/照片级书签未实现，其他项目与校内私有评分不在本次验收结论内。
