# CS142 Project1 最终分析

官方Spring2023要求：https://web.stanford.edu/class/cs142/project1.html 。本项目没有下载starter，按公开说明新增于既有官方ZIP镜像仓库；非官方fork。独立分支edidada/project1，最终29b3c7d768b916370456e89e192416c3d0bc085d，独立project1.yml。

同一XHTML文档仅链接不同本地CSS实现A/B，无应用JavaScript及外部样式。A六个100×100外框、flex等间距垂直居中排列，600px最小高度防矮窗口重叠，交替色/顶边/最终黑框和双向居中文字。B前五框100×150不换行、10px间距/虚线/内边距、F固定窗口右下，悬停黄底金字及手形。尺寸按包含边框的border-box解释，原文未明确盒模型，予以公开。C使用渐变、阴影、过渡，支持减少动态效果偏好。

最终Actions https://github.com/edidada/cs142-s23-starters/actions/runs/45835717598 completed/success/headSha一致，watch44399退出0。W3C XHTML1.0 Strict DTD由Ubuntu w3c-sgml-lib提供，xmllint严格验证退出0；流水线pipefail保证验证错误不能被tee掩盖。不是声称向W3C在线服务提交过。

真实Chromium四组A窗口（1000×900、750×1200、390×660、390×500）、两组B窗口检查尺寸/间距/不重叠/固定边缘/悬停；C渐变及阴影和页面无脚本断言通过，零pageerror。过渡存在于CSS，本轮没有对动画中间帧作数值采样。

4张最终截图已下载实际查看：A竖直均匀排列和F黑框，B桌面/窄窗水平溢出但保持不换行且F仍位于390px窗口右下（符合指定行为），C深色背景/渐变圆角。永久证据 [run-45835717598](CS142-project1-evidence/run-45835717598/) 含JSON、DTD验证日志（成功无输出）、四PNG、API及SHA256；下载42251退出0。

最初测试重设同一stylesheet href后等待load事件不可靠，29b3c7d改为唯一查询参数使测试显式重载CSS。旧ff78b9c/run45835249810、8d1e609/run45835291232已因代码被替代而取消，不作为验收；原watch75340退出1代表取消，最终watch成功。没有本地课程运行或截图，不宣称私有评分/像素级参考图完全相同。

恢复：克隆edidada/cs142-s23-starters后检出edidada/project1；gh run download 45835717598 -R edidada/cs142-s23-starters -n cs142-project1-results -D <新目录>。
