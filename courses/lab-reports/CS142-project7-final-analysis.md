# CS142 Project7：会话与输入验收

官方来源：https://web.stanford.edu/class/cs142/project7-react.html （Spring2023）；ZIP镜像非官方fork。独立分支 `edidada/project7`，最终提交 `ce5b5f74755e9489b9aaa9329d265df0f14f3f7f`，远端HEAD一致。独立工作流 `.github/workflows/project7.yml`。

最终运行 https://github.com/edidada/cs142-s23-starters/actions/runs/45833127275 已查API completed/success/headSha一致，watch退出0。隔离MongoDB6.0、Node22，原ESLint严格覆盖前后端、webpack构建、原始Mocha与真实Chromium全栈通过。

实现四项必做：登录/注销与API会话授权；评论写入当前用户ID与服务端时间并刷新显示；上传随机唯一文件名并写入本人照片；注册字段校验/重复用户名/密码确认/表单清空与新账号登录。工具栏Hi用户名、Logout、Add Photo，未登录深链重定向且侧栏为空。附加/session接口支持刷新后服务端恢复身份。

原Project7 loader及全部原始测试保持不变。会话登录regenerate、注销destroy，公开用户响应不含password；唯一用户名索引避免并发重复注册。匿名注册为需求例外，其余数据API与图片需登录；公共页面及JS/CSS保持可读。上传最大10MiB、随机前缀与文件名清理、落库失败清理本次文件。

浏览器覆盖错误密码重试、正确登录、刷新保持登录、深链保护、评论即时显示、真实JPEG上传解码、注销后session401/重复注销400、确认密码不一致、成功注册清空、新账号登录与390px无横溢。无本地课程运行，只做源码/语法/依赖锁文件生成。

边界：盐化密码额外项未实现，按必做保存明文密码；不要用真实密码。内存session、课程静态文件服务器及旧依赖保留，非生产部署。私有评分未执行，继承Project6可选统计不是本轮全部增强功能的完整回归。最终工件与截图核验状态见下方后续记录。

最终工件核验：原始Mocha31/31通过；checks.json全部布尔检查通过、pageErrors为空。上传页截图实际显示原照片、原/新增评论及两张测试JPEG（原Mocha上传与浏览器上传），新注册用户手机截图显示Hi Browser、空详情与用户列表，390px布局无横溢，工具栏较高、原生表单样式较基础。两图已实际查看。永久证据目录CS142-project7-evidence/run-45833127275包含JSON/日志/PNG/API/SHA256。下载82032、watch34683均退出0，依赖锁文件生成96872退出0，无残留待观察进程。
