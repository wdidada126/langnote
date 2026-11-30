# 最新：Project7 盐化密码及完整回归

最终提交fde475583466dbfb9219f91a63d8f504a3fd879f，运行 https://github.com/edidada/cs142-s23-starters/actions/runs/45834196929 completed/success/headSha与远端一致。独立分支/工作流不变。原始三个Mocha文件未改，npm test加入官方passwordApiTest，共36/36通过。

按官方Extra Credit #1实现cs142password的makePasswordEntry/doesPasswordMatch，8字节随机salt的16位hex字符串、SHA1(salt+password)40位hex摘要，恒定时间比较。schema删除password，改password_digest/salt；loader和注册统一生成，登录验证摘要。刷新会话可选项保留。

新增远端真实数据库审计：全部用户无password字段，每个salt独立，摘要/盐格式正确；新注册用户由独立crypto重新计算摘要一致，公开用户列表严格仅姓名和ID。完整登录失败/正确登录/刷新/深链/评论/上传/注销/注册/390px回归通过，零pageerror。桌面上传与手机新用户两张最终截图均已下载实际查看，页面功能正常。无本地课程运行。

永久证据 [final-salted-45834196929](CS142-project7-evidence/final-salted-45834196929/) 含JSON/日志/PNG/API/hash。watch32741及下载11189退出0。首轮cc3f643/run45834028811仅因冗余use strict被原lint拒绝，修复后通过，未放宽规则。

本节覆盖下方旧“盐化密码未实现/明文存储”状态。SHA1是本实验规定算法，不扩展为生产安全验收；原有静态文件服务器、内存session、旧依赖与基础表单样式边界保留。私有评分及其他课程未完成。

---

# CS142 Project7：会话与输入验收

官方来源：https://web.stanford.edu/class/cs142/project7-react.html （Spring2023）；ZIP镜像非官方fork。独立分支 `edidada/project7`，最终提交 `ce5b5f74755e9489b9aaa9329d265df0f14f3f7f`，远端HEAD一致。独立工作流 `.github/workflows/project7.yml`。

最终运行 https://github.com/edidada/cs142-s23-starters/actions/runs/45833127275 已查API completed/success/headSha一致，watch退出0。隔离MongoDB6.0、Node22，原ESLint严格覆盖前后端、webpack构建、原始Mocha与真实Chromium全栈通过。

实现四项必做：登录/注销与API会话授权；评论写入当前用户ID与服务端时间并刷新显示；上传随机唯一文件名并写入本人照片；注册字段校验/重复用户名/密码确认/表单清空与新账号登录。工具栏Hi用户名、Logout、Add Photo，未登录深链重定向且侧栏为空。附加/session接口支持刷新后服务端恢复身份。

原Project7 loader及全部原始测试保持不变。会话登录regenerate、注销destroy，公开用户响应不含password；唯一用户名索引避免并发重复注册。匿名注册为需求例外，其余数据API与图片需登录；公共页面及JS/CSS保持可读。上传最大10MiB、随机前缀与文件名清理、落库失败清理本次文件。

浏览器覆盖错误密码重试、正确登录、刷新保持登录、深链保护、评论即时显示、真实JPEG上传解码、注销后session401/重复注销400、确认密码不一致、成功注册清空、新账号登录与390px无横溢。无本地课程运行，只做源码/语法/依赖锁文件生成。

边界：盐化密码额外项未实现，按必做保存明文密码；不要用真实密码。内存session、课程静态文件服务器及旧依赖保留，非生产部署。私有评分未执行，继承Project6可选统计不是本轮全部增强功能的完整回归。最终工件与截图核验状态见下方后续记录。

最终工件核验：原始Mocha31/31通过；checks.json全部布尔检查通过、pageErrors为空。上传页截图实际显示原照片、原/新增评论及两张测试JPEG（原Mocha上传与浏览器上传），新注册用户手机截图显示Hi Browser、空详情与用户列表，390px布局无横溢，工具栏较高、原生表单样式较基础。两图已实际查看。永久证据目录CS142-project7-evidence/run-45833127275包含JSON/日志/PNG/API/SHA256。下载82032、watch34683均退出0，依赖锁文件生成96872退出0，无残留待观察进程。
