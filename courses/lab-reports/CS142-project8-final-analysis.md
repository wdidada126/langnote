# CS142 Project8：14点所选故事与讲解视频交付

官方Spring2023来源及ZIP模板见CS142-project8-source-20261126.json；官方模板ZIP SHA256为5b21cf03adcb7248c1e37ba567934170a46dbccc0470d08925f35dc39a034aab，仓库SOURCE.json记录来源。模板示例编号/活动条数过时，按正文采用#1资料摘要3点、#4活动流4点、#6点赞4点、#8侧栏自动活动3点，共14点。未选故事不宣称完成。

功能基线5acc519a1a81f7c569b87eacf2d0ce556bc6d372，独立edidada/project8/project8.yml。运行 https://github.com/edidada/cs142-s23-starters/actions/runs/45838035409 completed/success/headSha一致，36项原Mocha不改并通过，前后端严格原lint/webpack及必做浏览器回归成功。非私有评分。

专项检查：8用户最新/最多评论摘要对照照片API，缩略图到正确stepper；20次并发相同用户点赞保持1赞，两用户隔离和Like/Unlike刷新持久化；另一个会话上传后侧栏无需导航自动显示缩略图；前五活动倒序及连续六条评论后刷新显示五条，数据库检查五类活动均存在；390px无横溢，零pageerror。活动与业务写入没有多文档事务，错误一致性未作为生产验收。

下载97728退出0。功能工件 [functional-45838035409](CS142-project8-evidence/functional-45838035409/) 保存日志/JSON/PNG/API/hash。桌面与手机活动截图已实际查看：五条评论事件及缩略图正确，侧栏有各用户活动，手机布局无横溢；截图时侧栏尚可显示轮询间隔内前一事件，更新周期2秒。

初始1b35426 lint失败；48efa87/3760e1e原36项通过但UserList崩溃。原因聚合$$ROOT被生成代码的JS字符串替换解释成$ROOT，导致空activity；5acc519保留正确变量并增加最新记录结构断言，不放宽原测试。

2026-11-29继续视频交付：97afc4078dd39bfc219ab464275f044420f41ce3已推送，新增Actions真实浏览器录制+明确标注的espeak合成英文讲解，四故事分段、ffmpeg MP4、ffprobe音视频及168秒上限检查。最终运行46269032621仍待完成/工件核验；视频URL及submission.txt尚PENDING，不能将14点功能验收等同完整Project8交付。没有本地课程运行。

## 2026-11-29 最终交付（覆盖上方视频待办状态）

最终提交 `7b781a44eaaf59923c672fb603b446bb583b2070`，分支 `edidada/project8`；[Actions 46269490199](https://github.com/edidada/cs142-s23-starters/actions/runs/46269490199) 已完成成功，headSha吻合。原Mocha36及全部专项检查再次通过。

[公开讲解视频](https://github.com/edidada/cs142-s23-starters/releases/download/project8-tour-20261129/project8-tour.mp4) 已发布，HTTP HEAD 200。Release标签指向最终源码，MP4 SHA256 `97dc8daf3d5a66b5bf8443b47598a7680dceb7c205810d658432dd9ee61980dd` 与GitHub资产digest一致。时长92.510023秒，上限168秒，有视频/音频流；真实浏览器录屏，英文讲解明确为合成语音。

五张分段帧已实际查看：摘要/缩略图、Like与Unlike状态、另一会话上传后的Ripley侧栏缩略图、前五活动列表均可见。音频流与讲解文本已核验，没有宣称完整人工听音。正式课程私有评分、其余未选故事和生产级一致性不在本次验收范围；不授权课堂讨论区转载。

完整日志、JSON、9张截图/视频帧、run/release API及video-audit见 [final-46269490199](CS142-project8-evidence/final-46269490199/)。MP4保存在公开Release避免台账存二进制视频。最终工件下载已结束；旧watch因网络挂住后仅停止本地监视进程，CI成功依据为独立API而非watch退出码。没有本地课程运行。