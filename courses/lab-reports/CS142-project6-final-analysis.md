# CS142 Project6 最终验收（必做范围）

官方来源为 Spring2023 React 版，现有仓库是官方 ZIP 镜像，非官方 fork。分支 `edidada/project6`，提交 `ad2bb1c1ea961ed36226e507b6233043241524da`。

[最终 Actions](https://github.com/edidada/cs142-s23-starters/actions/runs/45822618621) 已核对 completed/success，headSha 与最终提交一致。独立工作流 `.github/workflows/project6.yml`。

实现 MongoDB 用户列表/详情/照片查询与严格字段投影，批量查评论作者，前端改用 Axios；保留 Project5 照片浏览及 stepper。官方 schema、loader 和 Mocha 测试保持原样。

远端隔离 MongoDB6.0 实际装载数据，原 Mocha 11/11 通过。补充检查覆盖6用户、12照片、13评论、严格投影、非法/不存在ID返回400、临时新增用户后API即时可读及有效用户零照片返回空数组。临时用户按自身ID清理。Chromium 遍历用户、解码图片、核对评论、刷新与stepper，390px无横溢，pageErrors为空。

桌面及手机两张最终截图已下载实际查看：版本1.0、用户列表、单照片首尾禁用与评论显示正常，手机布局自然换行。完整日志、checks.json、PNG、运行API及SHA256保存在 [永久证据目录](CS142-project6-evidence/run-45822618621/)。

边界：可选评论数量气泡/评论视图尚未实现；不代表私有评分或生产验收。CI 的直接严格 ESLint 范围为前端 lib/JSX，未覆盖 webServer.js 与 loadDatabase.js；不能据此声称后端 lint 已验收。本地仅检查源码与下载工件，未运行课程构建、数据库或浏览器。

跨机恢复：克隆 `edidada/cs142-s23-starters` 后检出 `edidada/project6`；`gh run download 45822618621 -R edidada/cs142-s23-starters -n cs142-project6-browser-results -D <新目录>`。继续可选功能或Project7；不要重复完成的必做实现。
