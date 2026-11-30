# CMU 11-785 Fall2026：作业starter发放复核

2026-11-05读取当期官网，2026-11-06再次读取，未取得可匿名下载的完整starter。最新期次已确认Fall2026；原CSDIY引用的Spring2026保留为历史入口，不作为当期替代。该课程仍在20门独立公开starter待确认项中，不增加实验完成数。

## 实际页面及下载证据

[官网首页](https://deeplearning.cs.cmu.edu/F26/index.html)通过jQuery动态加载[general_logistics](https://deeplearning.cs.cmu.edu/F26/pages/general_logistics.html)和[syllabus](https://deeplearning.cs.cmu.edu/F26/pages/syllabus.html)。只抓取首页会遗漏作业发放链接；本次读取实际片段而非仅靠搜索摘要。

- HW3P2 PyTorch Starter Notebook：Canvas课程53621、文件14983536；匿名请求最终跳转login.cmu.edu的SAML入口，返回登录/过期请求HTML，没有notebook内容。
- HW3P2 JAX Starter Handout：同课程文件14994614；匿名请求同样跳转CMU SSO，没有取得源码。
- Hohum Materials：返回Hohum课程网页而非starter文件。syllabus列明Canvas和Hohum发放、课程邀请等渠道；本次没有登录、申请账号或绕过身份限制。

11月6日复查general_logistics仍37994字节，SHA256 `0f864024e076e11822883b717286d136e28325945e5e5528d5fea235ffd938df`；syllabus仍20782字节，SHA256 `f687218a94d08ca19bfad18e854b1ae68ee55db29d1ae717f93c25cee3186dd0`。两页与前次完全一致，没有新增公开starter链接。只说明本次可见页面状态，不据日期推断学校是否已在登录系统发布HW4。

## 仓库查找范围及限制

公开GitHub仓库搜索11785 F26、11785 starter和CMU deep learning course website均未返回候选；有限搜索不构成“课程没有公开仓库”的证明。搜索摘要中可见旧期notebook和handout，未替换当前版本，也未fork学生解答。

## 台账修正

将旧的“待核实最新期次”和空verified_at修正为已核实Fall2026/2026-11-06，并补当期首页和实际动态作业页面。source_resolution继续为已确认需课程身份的发放渠道，不错误标成公开starter已克隆或实验已完成。

页面大小/完整哈希、原始链接、匿名请求结果及两次读取记录见[机器证据](CMU11785-F26-source-audit.json)。本轮仅来源读取与静态检查，没有模型训练、编译或实验运行。

## 官方 GitHub 组织近期更新复核

已检查 CMU-IDeeL 的公开仓库元数据、提交和完整目录树。HWP2-Submission-Backend-Student-New 是提交 ZIP 打包后端；HW2P2-Student-Utils 只有指标及提交辅助源码，不能视为完整模型实验模板。网站 F26 的 homework/HW 命名路径仅发现两份 Bootcamp 幻灯片，未发现正式作业 starter 笔记本。未替代先前 Canvas 身份入口，不减少待确认课程数。精确提交、UTC 请求时间及路径见 [GitHub 复核证据](CMU11785-F26-github-audit.json)。未运行代码或向课程平台提交。

## 2026-11-23 实际HTTP复核

网页工具读取错误后，使用不经代理的匿名GET成功取得F26动态作业片段：37994字节，SHA256 0f864024e076e11822883b717286d136e28325945e5e5528d5fea235ffd938df，与11月11日完整哈希一致。实际链接仍包含Canvas课程53621及此前四个文件入口，未新增独立GitHub/ZIP/notebook直链。机器证据CMU11785-20261123-source-audit.json记录UTC读取时间、状态、哈希及全部链接。页面不变不能证明登录平台未更新，也不改变当期完整starter仍未取得的状态。
