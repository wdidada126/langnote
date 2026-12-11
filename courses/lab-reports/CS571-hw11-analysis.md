# CS571 S26 HW11 Bucky 工具调用实现与待验收项

starter `b4f8587cb3c23738aea91c70ecbb76155d06116a`，分支 `edidada/cs571-hw11`，源码 c8a2616 已推送；尚未运行交互验收，不计完成。

已补齐 login/register/logout 界面引导工具、whoami、动态聊天房间枚举、get_messages 可选房间和1–10条数量（超十截断），create_post 必填房间/标题/正文。认证工具不收集凭证；API消息读取不含旧page参数，未提供删除工具。发帖先检查登录，向已有ConfirmModal传入精确提案；只有确认才POST，取消不写入。

agent循环每轮向原AI wrapper发送历史和工具定义，保留function_call与对应call_id的字符串function_call_output，串行处理多个工具并继续请求最终自然语言回复；工具错误作为结果反馈，上限五轮，空输入及重复发送被阻止。原UI组件和模态框复用，未修改依赖及锁文件。

独立 hw11.yml 远程运行依赖安装、任务源码lint及生产构建；本地仅git diff检查。后续须明确模拟AI/Chat API的浏览器覆盖全部十五个演示场景，核对动态enum、无凭证聊天、跨轮协议、1/3/5/10条及超限、可选房间编码、错误/未知工具/循环上限、确认与取消写入边界，以及实际UI登录注册退出。需要演示视频及Kaltura/Canvas正式提交，当前均未完成；禁止测试写入共享真实论坛或调用真实AI付费流量。

c8a26168cfe5e9b1fcd9bd5b5b78723da7d8ae71 / 48702544738 已远程 completed-success，仅证明任务源码lint与生产构建；没有浏览器工具调用或确认弹窗验收证据。

f2f1c38 / 48703069588 completed-success，原生产构建/任务源码lint及342项浏览器断言通过。已核对SHA与远端相同，下载产物D:/Temp/hw11-final-48703069588。明确AI/Chat模拟，包含全部十五个演示场景及取消/访客/超限/非法房间/未知工具/多工具/五轮上限；模拟发帖两次，无真实论坛写入。确认截图仍处Modal动画过渡，自动录屏1280x800/7.32秒偏快，故暂不将这批视觉证据作为最终演示验收。后续提交增加每轮展示等待和Modal动画等待，需核对最终HEAD新结果。真实API、模型自然语言质量、Kaltura/Canvas未验收。

最终公开功能验收：bc1dc3cc52d8ebfb4ff978509f98d091635a0d27 / [48703354469](https://github.com/edidada/cs571-s26-hw11/actions/runs/48703354469) completed-success；任务源码lint、生产构建、342项浏览器断言通过。已核对最终SHA/远端一致，实际检查两张截图、确认弹窗完整、28秒1280x800自动录屏元数据及10秒抽帧。证据/公开代码ZIP/原文件完整性/SHA256归档CS571-hw11-evidence/48703354469。覆盖原十五项演示及额外错误/取消/上限边界；两次POST仅为独立fixture。真实模型自然语言质量、真实论坛API、Kaltura/Canvas未验收，本录屏为自动化回归证据。前文待验收/失败文字为历史，本段为最终公开功能状态。
