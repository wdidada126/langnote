# CSDIY 全课程 Lab 长任务：跨电脑恢复 TODO

交接时间：2026-11-08T07:59:31+08:00。任务保持 **paused**；本文件的整理不代表恢复实验执行。源码核查台账截至 2026-11-07，GitHub 仓库/最新 Actions 为本次只读快照。

## 1. 背景、授权与完成标准

最初用户要求 rCore-Tutorial / rCore-Tutorial-v3 每个 Lab 单独新增 GitHub Actions YAML、检出 edidada/ 分支、通过 gh 跟进到实验完成；随后要求 fork stanfordnlp/cs224n_gpt 到 edidada 并按同样方式完成实验。任务扩展为遍历 langnote/其他在线课程/csdiy.md 的全部明确课程，找到距离执行日最新、可证实的官方实验源码，更新原文件，fork 或忠实镜像到 edidada，按语言 clone，建立 edidada/<lab> 分支，完成实验并写中文 Markdown 报告。

Goal 原文：`44 门仍待确认独立公开实验仓库，其余实验也有待实现项`。44 是早期待确认数量；当前 83 门明确课程中 63 门有来源记录、20 门仍没有已确认的独立公开 starter。共有 107 条源码仓库记录，不能将“63 门有来源”误认为“63 门课全部完成”。主课程台账有 63 条已记录 Lab 结果；补充项目另有 rCore-v3 6 条、cs224n_gpt 2 条、ECNU Tiger 5 条，且各有范围限制。

约束：本地不编译、不运行实验程序/模拟器/训练；可进行源码阅读、JSON/AST/补丁等静态核对。构建、测试和训练在 GitHub Actions 执行。每个 Lab 独立 edidada/<lab> 分支和独立 YAML；保留原测试与原始 starter。只有实验最终提交 SHA 对应的 completed/success CI，且检查覆盖实际要求，才能验收。排队/进行中、API EOF、工件下载失败均不是实验结论。公开测试通过不等于私有 grader、硬件、全量训练或生产验收。不得用历史版、不同学校材料、社区答案冒充当期官方空白 starter。不要更改账号权限、付款或购买服务。

工作空间：`D:\develops\git\github`；按语言进入 java / py / rust / c / cpp / go 等目录。本文中的旧电脑绝对路径需按新电脑实际根目录替换。现有无关改动必须保留；只提交自己负责的文件。

## 2. 新电脑恢复：从这里开始

Git、Python 3、GitHub CLI 和能够访问 edidada 的 GitHub SSH 身份为必需。原电脑使用 SSH 推送；gh 的 OAuth 缺 workflow scope，HTTPS 推送含 workflow 的提交会被拒绝，优先继续使用 SSH，不需要额外扩大权限。凭据和 SSH 私钥不应写进此文档。

```powershell
gh auth status
ssh -T git@github.com
New-Item -ItemType Directory -Force D:\develops\git\github | Out-Null
Set-Location D:\develops\git\github
git clone git@github.com:edidada/langnote.git
Set-Location langnote
git switch master
Get-Content -Encoding UTF8 todo.md
python scripts/csdiy/validate_catalog.py
```

langnote 当前真实分支是 master，交接前 HEAD 为 `87d036a4e2d9017702b2794c33050f0fd6f50621`。旧实验文档提交 `d902d20d7b27a317110ec2c92dcd8fe62bd45eb5` 已在 master 历史中；远端旧 `edidada/csdiy-labs-2026` 分支已不存在。历史报告中该分支链接若失效，直接从 master 下相同路径读取。不要依赖旧分支名来恢复。

先阅读本文第 3、4 节和每门课的剩余状态。明确恢复后，克隆需要的仓库，fetch origin，检出对应实验分支并核对 SHA。不要在全部仓库重新执行 bootstrap/import，以免重复创建或改动工作区。

```powershell
New-Item -ItemType Directory -Force D:\develops\git\github\cpp | Out-Null
Set-Location D:\develops\git\github\cpp
git clone git@github.com:edidada/ecnu-tiger-compiler-26sp.git
Set-Location ecnu-tiger-compiler-26sp
git switch --track origin/edidada/lab5-2
git rev-parse HEAD
# 应先核对为 1e3ebb152c70c1fc8c92e664486557841c2ade6d
```

Lab5-2 未提交文件没有推送到 GitHub。本文第 11 节内嵌了完整 git 补丁，恢复时请在干净的该基线工作区中执行下面的提取，再先 check 后 apply。只恢复文件，不运行实验。

```powershell
@'
from pathlib import Path
text=Path(r"D:/develops/git/github/langnote/todo.md").read_text(encoding="utf-8")
patch=text.split("<!-- WIP_PATCH_BEGIN -->\n```diff\n",1)[1].split("```\n<!-- WIP_PATCH_END -->",1)[0]
Path("lab5-2-handoff.patch").write_bytes(patch.encode("utf-8"))
'@ | python -
git apply --check lab5-2-handoff.patch
git apply lab5-2-handoff.patch
Remove-Item -LiteralPath lab5-2-handoff.patch
git status --short
```

恢复后先修正比较器和补足检查，再提交/推送原实验分支并跟踪 CI；未验收前不要更新台账为完成。读取运行：`gh run view <run-id> --repo edidada/<repo> --json headSha,status,conclusion,url`；失败读 `gh run view <run-id> --repo edidada/<repo> --log-failed`；工件 `gh run download <run-id> --repo edidada/<repo> --dir <证据目录>`。确认远端分支 SHA 与成功 run.headSha 相等。工件会过期，所以优先保留仓库内报告和结果 JSON；必要时明确恢复后再运行对应工作流。

## 3. 当前断点：ECNU Tiger Lab5-2（尚未完成）

仓库 `edidada/ecnu-tiger-compiler-26sp`，本地 `D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab5-2`，分支 `edidada/lab5-2`。已推送基线 `1e3ebb152c70c1fc8c92e664486557841c2ade6d`；[run 42423551604](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42423551604) completed/success，官方虚拟汇编用例 20 项。但输出归一化正则过度转义，会误删普通字母，且边界/元数据/前阶段回归仍不充分，不能算最终验收。当前实际工作区 verify_lab5_2.py 没有未提交差异，比较器修正仍需要做，不能误信旧上下文称它已修正。

已推送：指令选择、FP/栈寻址、算术/比较/跳转、调用实参快照后按 ABI 移动、caller-save/return sink、帧 prologue/epilogue、独立 lab5-2.yml。历史失败 run 42381832661 为 canon.h 缺 stdexcept；run 42423426441 为 if 初始化变量与 else 内重声明，均已修正。报告 reports/lab5-2.md 仍写待 CI，应在下一次完整验收后同步。

仅本地、已内嵌补丁：CMakeLists.txt 添加前阶段两个测试 target；outout.cc 修复字符串引用/反斜杠/控制字节转义；35 条扩展用例 JSON；扩展解释器适配器；复制已验收 Lab5-1 的 IR/frame 测试与验证脚本。原实验解释器/测试/参考输出未改。

后续顺序：

1. 修复 scripts/verify_lab5_2.py 的 normalized：仅忽略真正空白 `[ \t\r\v\f]`，保留每行内容，不删字母；加入用例数量断言，不能让 0/0 成功。
2. 将 35 个扩展程序的生成汇编接入独立适配器，检查 stdout、退出状态和 ASM_RESULT；原 20 项仍使用未改官方解释器。适配器只用于扩展项，补有符号除法向零截断、字符串库/转义、任意编号虚拟寄存器和未映射内存拒绝，必须公开这些边界。
3. 增加调用/参数时序、use/def/jump 元数据测试（当前尚未编写），检查六寄存器+栈参数、cqto/idivq、FP、分支、return sink 等。
4. 在该阶段 Actions 中接入已复制的 Lab5-1 77 项回归与工件上传；本地不要运行。预计计划是 20+35+元数据检查及 77 回归，但未实现/未运行，不能声称 133 项通过。
5. 推送独立实验分支，gh 查看日志，修正直至最终 HEAD 完成；写报告与更新 catalog.additional_projects 后再开始 Lab6 寄存器分配。Lab6 目前未实现。

## 4. 已验收重点与仍待补充范围

NanoDB Challenge2：分支 edidada/challenge2，最终 f23fe69731297bdc6bf197f8ec31570301dd3573，run 42366973078 成功；Maven/Gradle 各 307 项，原参数化 TPC-H 22 查询全部匹配独立 DuckDB，SF0.01/86805 行/16 索引/严格10MiB缓存及120秒单查询限时。不是 TPC 认证、更大 SF 或私有测试验收。权威汇总 courses/lab-reports/CS122-Challenge2.md，源仓 reports/challenge2.md 可能仍保留历史待验证字样。

Tiger Lab1–4、Lab5-1 已验收；Lab5-1 最终 6f6bd440a590ccc8631c5ca51df03b15ee55408f / run 42380946883，77/77。官方 qsort 有一次越界读取，官方输出对照显式使用原提供内存策略；自建用例仍严格拒绝非法读取，另有 qsort 严格拒绝检查。它是逃逸/帧/IR 验收，不是原生后端或私有评分。该项目是 ECNU 26sp 补充，不替代 SJTU 当前受限 starter。

cs224n_gpt Part1/2 只完成代码/数值/小样本链路；全量训练、消融和人工诗歌评价尚未完成，不能说只是硬件不匹配、也不能说已完成整门课。rCore-v3 的 ch2–ch7 既有结果属于原版章节，不能混用新 rCore-Tutorial 的章节/测试编号。

langnote 已知 run 42381214212（d902d20d）失败发生在 job 启动前，账号付款/额度注解为 “The job was not started because recent account payments have failed or your spending limit needs to be increased...” 。这是该次运行的阻塞，其他公共实验仓库成功记录不能因此否定；不修改付款与权限。最新仓库级 Actions 快照见下表，其失败原因不能未经日志检查就全部归因于此。

## 5. 全部涉及且 GitHub 已存在的仓库及最新 Actions

本次逐项查询确认 109 个涉及的 edidada 仓库可访问；下列默认分支 HEAD 不等于每个实验分支 HEAD。latest Action 是仓库最近一条，可能属于别的分支；历史验收见第 7 节，不能用最新一条替代全部 Lab 结论。无运行记录不等于已完成。

| GitHub 仓库 | 类型 | 默认分支 | 默认 HEAD（快照） | 最新 Action（快照） |

| --- | --- | --- | --- | --- |

| [edidada/caltech-cs122-nanodb-base](https://github.com/edidada/caltech-cs122-nanodb-base) | 非原生 fork（镜像/导入/自有，详见来源） | master | 366f2bbf4bb7a5e8658260c54c7981ac947d907e | [42366973078](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42366973078) completed/success；edidada/challenge2；f23fe69731297bdc6bf197f8ec31570301dd3573 |

| [edidada/cs110-legacy-starters](https://github.com/edidada/cs110-legacy-starters) | 原生 fork | main | cfb8b5e6de0c64023e00e4599382c11c0339779f | 未查询到 Actions 运行 |

| [edidada/cs142-s23-starters](https://github.com/edidada/cs142-s23-starters) | 非原生 fork（镜像/导入/自有，详见来源） | main | 5599afe68cf308ac2238fcdbe06deec21f9bc7e7 | [41469550117](https://github.com/edidada/cs142-s23-starters/actions/runs/41469550117) completed/success；edidada/project2；526c9425fb7f25104950cfb974d4c6f7b07e90ea |

| [edidada/cs144-imp](https://github.com/edidada/cs144-imp) | 原生 fork | main | 837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5 | 未查询到 Actions 运行 |

| [edidada/cs149-asst1](https://github.com/edidada/cs149-asst1) | 原生 fork | master | 05e602d3445123eab76ae1d0f81c370c34441e13 | 未查询到 Actions 运行 |

| [edidada/cs149-asst2](https://github.com/edidada/cs149-asst2) | 原生 fork | master | e2dfbb7b88144fd9e09dc4fdd9e16cd3afa367cf | 未查询到 Actions 运行 |

| [edidada/cs149-asst3](https://github.com/edidada/cs149-asst3) | 原生 fork | master | 43bf47221f471ecd9e947ad26c6c658ecd2a2130 | 未查询到 Actions 运行 |

| [edidada/cs149-asst4-trainium2](https://github.com/edidada/cs149-asst4-trainium2) | 原生 fork | main | 67a1f8bf24db0f12e8b95aaf13758b512d5e4b7d | 未查询到 Actions 运行 |

| [edidada/cs149-asst5-kernels](https://github.com/edidada/cs149-asst5-kernels) | 原生 fork | main | 4ad471ed37259c2ece30633fbb1af65d9279bc1a | 未查询到 Actions 运行 |

| [edidada/cs161-project2](https://github.com/edidada/cs161-project2) | 原生 fork | main | 496cb8fb5977e1c29dd444c707115ea86c3591a2 | 未查询到 Actions 运行 |

| [edidada/cs162-homework](https://github.com/edidada/cs162-homework) | 原生 fork | main | 29e02c39bd3ee6a11db4e5c1bf57e20b2d096194 | 未查询到 Actions 运行 |

| [edidada/cs162-pintos](https://github.com/edidada/cs162-pintos) | 原生 fork | main | 8baa8f6f9f5e3071b51b28c1a81f80150128af56 | 未查询到 Actions 运行 |

| [edidada/cs168-routing](https://github.com/edidada/cs168-routing) | 原生 fork | main | 805f5ff89e349f7e87719698feb1e23860ba41c8 | 未查询到 Actions 运行 |

| [edidada/cs168-traceroute](https://github.com/edidada/cs168-traceroute) | 原生 fork | main | cc5b943cd4688063e65572a9518c873b5c03e84f | 未查询到 Actions 运行 |

| [edidada/cs168-transport](https://github.com/edidada/cs168-transport) | 原生 fork | main | c8ee8c3c5975492e8e40350c446d8d1bca01c46f | 未查询到 Actions 运行 |

| [edidada/cs169-hw-activerecord-practice](https://github.com/edidada/cs169-hw-activerecord-practice) | 原生 fork | main | d0c11bc6ff46198b5aa7727d91cea0d614dd7c92 | 未查询到 Actions 运行 |

| [edidada/cs169-hw-agile-iterations](https://github.com/edidada/cs169-hw-agile-iterations) | 原生 fork | main | d7099192cddf98b49cb3d54b76678f3c94e3a046 | 未查询到 Actions 运行 |

| [edidada/cs169-hw-bdd-cucumber](https://github.com/edidada/cs169-hw-bdd-cucumber) | 原生 fork | main | 3ce09623d15f6e034469ef6c7321c518b7615bbf | 未查询到 Actions 运行 |

| [edidada/cs169-hw-bdd-new-feature](https://github.com/edidada/cs169-hw-bdd-new-feature) | 原生 fork | main | 276700938a777c6e3f8f99c5ef5a0f148b0a9819 | 未查询到 Actions 运行 |

| [edidada/cs169-hw-http-intro](https://github.com/edidada/cs169-hw-http-intro) | 原生 fork | main | 4c3dcb7c426e7a7feec57d53562d6c31da84d59a | 未查询到 Actions 运行 |

| [edidada/cs169-hw-rails-intro](https://github.com/edidada/cs169-hw-rails-intro) | 原生 fork | main | ea2b3917ae610de5f0d92ee0601e78f1b1141646 | 未查询到 Actions 运行 |

| [edidada/cs169-hw-rspec-rails-intro](https://github.com/edidada/cs169-hw-rspec-rails-intro) | 原生 fork | main | b7a7e309af476f558a5f1e25edeaf013e02721df | 未查询到 Actions 运行 |

| [edidada/cs169-hw-ruby-intro](https://github.com/edidada/cs169-hw-ruby-intro) | 原生 fork | main | fbccbea61a4324d15f92ccf193e8ee8345ad93fa | 未查询到 Actions 运行 |

| [edidada/cs169-hw-sinatra-saas-wordguesser](https://github.com/edidada/cs169-hw-sinatra-saas-wordguesser) | 原生 fork | main | d79acdb98f30af63e2592b3f1eaa29b502853302 | 未查询到 Actions 运行 |

| [edidada/cs170-fa26-coding](https://github.com/edidada/cs170-fa26-coding) | 原生 fork | main | 6e58acaee90a6a325b8686ce5cedb35f2e6d6020 | 未查询到 Actions 运行 |

| [edidada/cs186-fa26-proj0](https://github.com/edidada/cs186-fa26-proj0) | 原生 fork | main | 63c9c1bee338f41c5f077a5a9b09bad1234cf10d | 未查询到 Actions 运行 |

| [edidada/cs186-fa26-proj1](https://github.com/edidada/cs186-fa26-proj1) | 原生 fork | main | 4e0bd7ef475cdeb58ea18ce4e623ddf88067717c | 未查询到 Actions 运行 |

| [edidada/cs186-fa26-rookiedb](https://github.com/edidada/cs186-fa26-rookiedb) | 原生 fork | main | dca2c0ad022da280118a6e58bbf3a38d28e3d18f | 未查询到 Actions 运行 |

| [edidada/cs188-fa26](https://github.com/edidada/cs188-fa26) | 非原生 fork（镜像/导入/自有，详见来源） | main | fd1318089fa62fdd8638e7524061609df12e9698 | [41465671737](https://github.com/edidada/cs188-fa26/actions/runs/41465671737) completed/success；edidada/proj5；37bae83b1c7597c4bb0397e382568263e62c2c21 |

| [edidada/cs189-fa26](https://github.com/edidada/cs189-fa26) | 原生 fork | main | 235cc19447ee876eaf0353b0c24c9ce574978d44 | 未查询到 Actions 运行 |

| [edidada/cs224n-w26](https://github.com/edidada/cs224n-w26) | 非原生 fork（镜像/导入/自有，详见来源） | main | cf16c607e71e9b7eb159773ba951737d028e37af | 未查询到 Actions 运行 |

| [edidada/cs224n_gpt](https://github.com/edidada/cs224n_gpt) | 原生 fork | main | 306e163a0430dcc26697debebeefedffdd016bc7 | [41317823207](https://github.com/edidada/cs224n_gpt/actions/runs/41317823207) completed/success；edidada/part-1；bcf31386dc37d823dc6145812de7528569f8b55c |

| [edidada/cs224w-f26-templates](https://github.com/edidada/cs224w-f26-templates) | 非原生 fork（镜像/导入/自有，详见来源） | main | 1293077cd2a36018d53d033d473ebd7654ffa08f | 未查询到 Actions 运行 |

| [edidada/cs231n-2026](https://github.com/edidada/cs231n-2026) | 非原生 fork（镜像/导入/自有，详见来源） | main | 8a8ab5b2cfcc9667495390abb110f50d20987a5d | 未查询到 Actions 运行 |

| [edidada/cs242-f19-assignments](https://github.com/edidada/cs242-f19-assignments) | 原生 fork | master | 97ac450ca8a171b25d4c47cfc54457155e287416 | 未查询到 Actions 运行 |

| [edidada/cs285-spring2026](https://github.com/edidada/cs285-spring2026) | 原生 fork | main | 59e40fc035374fd9b29195a4c3bef02690b515b5 | 未查询到 Actions 运行 |

| [edidada/cs346-redbase](https://github.com/edidada/cs346-redbase) | 原生 fork | master | 2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048 | 未查询到 Actions 运行 |

| [edidada/cs50ai-projects](https://github.com/edidada/cs50ai-projects) | 原生 fork | 2020/spring | ed1860abe631a4d47959fc408303b1b0c8d4f829 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw0](https://github.com/edidada/cs571-s26-hw0) | 原生 fork | main | 44abc5f8f99b61765c1331cf85038e7b4790a980 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw1](https://github.com/edidada/cs571-s26-hw1) | 原生 fork | main | 8579be1a3e194c24c9b316fffdf621f77caecea7 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw10](https://github.com/edidada/cs571-s26-hw10) | 原生 fork | main | e150dff648337f4a72313b5b23b929e915890f55 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw11](https://github.com/edidada/cs571-s26-hw11) | 原生 fork | main | b4f8587cb3c23738aea91c70ecbb76155d06116a | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw2](https://github.com/edidada/cs571-s26-hw2) | 原生 fork | main | 0ba449979dae22f242e890450e1dd02d9ace8439 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw3](https://github.com/edidada/cs571-s26-hw3) | 原生 fork | main | b3c64dd65b1272b27398004f01e9dcaa64ee15fc | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw4](https://github.com/edidada/cs571-s26-hw4) | 原生 fork | main | bba8c9f62f2ae2278a2776aa27812908751af1f7 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw5](https://github.com/edidada/cs571-s26-hw5) | 原生 fork | main | 264f607707ee0c23f35a62dc7619f4ad7ae4d241 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw6](https://github.com/edidada/cs571-s26-hw6) | 原生 fork | main | 93e95fe5ba36c5a01e0402e4ffb62254b6f027d4 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw7](https://github.com/edidada/cs571-s26-hw7) | 原生 fork | main | 433f8b498013c49347b74b22c9ff52af43787d0a | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw8](https://github.com/edidada/cs571-s26-hw8) | 原生 fork | main | 5cd10d1097453d3696a2016593a073885faf4250 | 未查询到 Actions 运行 |

| [edidada/cs571-s26-hw9](https://github.com/edidada/cs571-s26-hw9) | 原生 fork | main | 308b2e8dbc222293faaab4152ca9e23bcc06f6d8 | 未查询到 Actions 运行 |

| [edidada/cs61b-fa26](https://github.com/edidada/cs61b-fa26) | 原生 fork | main | b428f862f54f2a52b8aa48285a0b018e6bc21ac2 | [41443114382](https://github.com/edidada/cs61b-fa26/actions/runs/41443114382) completed/success；edidada/proj1；ee62670ca4d1fa4b6bf32e8b545ae6df0e0909f9 |

| [edidada/cs61c-fa26-labs](https://github.com/edidada/cs61c-fa26-labs) | 原生 fork | main | ae05a0313aad04ed688bb4fbd1aa7df3b8b38132 | 未查询到 Actions 运行 |

| [edidada/cs61c-fa26-proj1](https://github.com/edidada/cs61c-fa26-proj1) | 原生 fork | main | 83024ffe49b8ecf1f76ed2ec2c5db7d6fea5b88c | 未查询到 Actions 运行 |

| [edidada/cs61c-fa26-proj2](https://github.com/edidada/cs61c-fa26-proj2) | 原生 fork | main | 0e085da662f7d9296bd900749aa54e2a16723fb6 | 未查询到 Actions 运行 |

| [edidada/cs61c-fa26-proj3](https://github.com/edidada/cs61c-fa26-proj3) | 原生 fork | main | bfa1b947d2012229c93d3702d691987112730783 | 未查询到 Actions 运行 |

| [edidada/csapp-student-handouts](https://github.com/edidada/csapp-student-handouts) | 非原生 fork（镜像/导入/自有，详见来源） | main | 806b895a35bed94853a69ae290f7dd024b5d4fd3 | [41450654812](https://github.com/edidada/csapp-student-handouts/actions/runs/41450654812) completed/success；edidada/cachelab；d673fa50ad75b3b282b5326e788a526d307ef09f |

| [edidada/csdiy-bustub](https://github.com/edidada/csdiy-bustub) | 原生 fork | master | c0a5431985287e258a6f25f53d822f0d0d2e63e8 | 未查询到 Actions 运行 |

| [edidada/csdiy-noisepage-pilot](https://github.com/edidada/csdiy-noisepage-pilot) | 原生 fork | main | 0be6b9b52fe4fdddd1ff5cfd9cd13b04a37c348f | 未查询到 Actions 运行 |

| [edidada/csdiy-scotty3d](https://github.com/edidada/csdiy-scotty3d) | 原生 fork | main | 2ec857968ce43e6e0330762aa72b1e53779ed4bb | 未查询到 Actions 运行 |

| [edidada/csdiy-tai-e](https://github.com/edidada/csdiy-tai-e) | 原生 fork | master | 407994d1efae8d31d844791057bb071b43693438 | 未查询到 Actions 运行 |

| [edidada/cse234-w25-pa](https://github.com/edidada/cse234-w25-pa) | 原生 fork | main | f2637b92c8e87f2b58cdf7cff97324429c4395cd | 未查询到 Actions 运行 |

| [edidada/cse365-dojo](https://github.com/edidada/cse365-dojo) | 原生 fork | main | 1f642bdc572a7a478652aec661e5ddadb3e4f89e | 未查询到 Actions 运行 |

| [edidada/cse466-program-security](https://github.com/edidada/cse466-program-security) | 原生 fork | main | f542d4d9df29517ba9cfce7985c8109055488114 | 未查询到 Actions 运行 |

| [edidada/cse466-system-security](https://github.com/edidada/cse466-system-security) | 原生 fork | main | 742c00a0271cb9d9f8479bbce31977b6e2672baa | 未查询到 Actions 运行 |

| [edidada/data100-fa26](https://github.com/edidada/data100-fa26) | 原生 fork | main | 492dcad6956b05a2b75fe15a217963d0f6237a3d | 未查询到 Actions 运行 |

| [edidada/dlsys-hw0](https://github.com/edidada/dlsys-hw0) | 原生 fork | main | 64862053e2d82ca465307a76b25ef0bd30dd08fb | 未查询到 Actions 运行 |

| [edidada/dlsys-hw1](https://github.com/edidada/dlsys-hw1) | 原生 fork | main | aef53fc0a64652fb280a392d9194ee70d14d093a | 未查询到 Actions 运行 |

| [edidada/dlsys-hw2](https://github.com/edidada/dlsys-hw2) | 原生 fork | main | efd456b97e22fd3ce49d338bad1249a104147816 | 未查询到 Actions 运行 |

| [edidada/dlsys-hw3](https://github.com/edidada/dlsys-hw3) | 原生 fork | main | b8e8825b983e7f0ef494d978a1e272406b482b72 | 未查询到 Actions 运行 |

| [edidada/dlsys-hw4](https://github.com/edidada/dlsys-hw4) | 原生 fork | main | f12d0b734e3663c8ceb63c4ade615bfd9e9f87af | 未查询到 Actions 运行 |

| [edidada/ecnu-tiger-compiler-26sp](https://github.com/edidada/ecnu-tiger-compiler-26sp) | 非原生 fork（镜像/导入/自有，详见来源） | lab1 | 38daecedcbabd9fcde2e66d6f464bfc91aac8ec6 | [42423551604](https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42423551604) completed/success；edidada/lab5-2；1e3ebb152c70c1fc8c92e664486557841c2ade6d |

| [edidada/eth-ca-f26](https://github.com/edidada/eth-ca-f26) | 非原生 fork（镜像/导入/自有，详见来源） | main | 5d1ecc2fee2fc723fd2cda53390654cfeb6da9b8 | 未查询到 Actions 运行 |

| [edidada/eth-ddca-s26](https://github.com/edidada/eth-ddca-s26) | 非原生 fork（镜像/导入/自有，详见来源） | main | 11b93afb5cdd1a09b55f483dd739a2bda2e4a982 | [41659226653](https://github.com/edidada/eth-ddca-s26/actions/runs/41659226653) completed/success；edidada/lab7-mips；a71004ae2d5bddc56be7b8b2d85d924376c8eb55 |

| [edidada/fullstack-routed-anecdotes](https://github.com/edidada/fullstack-routed-anecdotes) | 原生 fork | main | cd4b46748ee2aff75fe7bbba6c5937be142a72e3 | 未查询到 Actions 运行 |

| [edidada/games101-official-starters](https://github.com/edidada/games101-official-starters) | 非原生 fork（镜像/导入/自有，详见来源） | main | 9d8f389aaab7217ac7cc78aec3409576b984f279 | [41468846700](https://github.com/edidada/games101-official-starters/actions/runs/41468846700) completed/success；edidada/hw0；1b49a664f9066ebc1c3db2e0673396d1af2086d8 |

| [edidada/games103-official](https://github.com/edidada/games103-official) | 原生 fork | main | a4e7e8a586568149cc75be1fc36baa8f216106ad | 未查询到 Actions 运行 |

| [edidada/games202-official-starters](https://github.com/edidada/games202-official-starters) | 非原生 fork（镜像/导入/自有，详见来源） | main | 127ee7962255bfb6108440e8ad5c48993b2e9cda | [41642263255](https://github.com/edidada/games202-official-starters/actions/runs/41642263255) completed/success；edidada/hw0；1885d5f646c84630b78c00ebb724ae8016a918e6 |

| [edidada/hit-oslab-starter](https://github.com/edidada/hit-oslab-starter) | 原生 fork | master | f604b8ee5fe416b180d37185c13498343465d55a | 未查询到 Actions 运行 |

| [edidada/kaist-cs420](https://github.com/edidada/kaist-cs420) | 原生 fork | main | 13bf5c78363c3579191fd713cbacd3d31e1671b5 | 未查询到 Actions 运行 |

| [edidada/kaist-kecc](https://github.com/edidada/kaist-kecc) | 原生 fork | main | 1aa18bce300b40a213c540988a4c4234d73244cb | 未查询到 Actions 运行 |

| [edidada/kurose-ross-official-labs](https://github.com/edidada/kurose-ross-official-labs) | 非原生 fork（镜像/导入/自有，详见来源） | main | 8ba07c6f7204e78580e307672a25c421bd73a1e3 | [41641950074](https://github.com/edidada/kurose-ross-official-labs/actions/runs/41641950074) completed/success；edidada/rdt-alternating-bit；44cca367424f8c1172e5eb568679e3df2d5e7e87 |

| [edidada/langnote](https://github.com/edidada/langnote) | 非原生 fork（镜像/导入/自有，详见来源） | master | 87d036a4e2d9017702b2794c33050f0fd6f50621 | [42390146100](https://github.com/edidada/langnote/actions/runs/42390146100) completed/failure；master；836af3f7b12dc3afbc561b050ae197d0b78d1337 |

| [edidada/mit-6006-s20](https://github.com/edidada/mit-6006-s20) | 非原生 fork（镜像/导入/自有，详见来源） | main | 57548becb46993d5d4047041b7196ce1622a3ade | [41466999557](https://github.com/edidada/mit-6006-s20/actions/runs/41466999557) completed/success；edidada/ps7-programming；32571d7e64439e66f3b1af399c5ce0701efe06ca |

| [edidada/mit-61600-labs](https://github.com/edidada/mit-61600-labs) | 原生 fork | main | 5fb58c67d0316ffdfcc2ea57b94487941f49f67a | 未查询到 Actions 运行 |

| [edidada/mit-6566-lab-2026](https://github.com/edidada/mit-6566-lab-2026) | 原生 fork | lab1 | 648886fdffe39f600af8a7d383e652d565491853 | 未查询到 Actions 运行 |

| [edidada/mit-65840-labs-2026](https://github.com/edidada/mit-65840-labs-2026) | 非原生 fork（镜像/导入/自有，详见来源） | master | 513cac0aef010750fc74688da8a395974a83cf7a | 未查询到 Actions 运行 |

| [edidada/mit-65940-f26-lab1](https://github.com/edidada/mit-65940-f26-lab1) | 非原生 fork（镜像/导入/自有，详见来源） | main | 794daf83727b48623829120bbde5b0b6e3b18918 | 未查询到 Actions 运行 |

| [edidada/mit-65940-f26-notebooks](https://github.com/edidada/mit-65940-f26-notebooks) | 非原生 fork（镜像/导入/自有，详见来源） | main | 6cc71789b982c8f21802c862df6f69936941c171 | 未查询到 Actions 运行 |

| [edidada/mit-6s184-diffusion-labs](https://github.com/edidada/mit-6s184-diffusion-labs) | 原生 fork | 2026 | 0a9f2e35fae086510d9d507f024abdcf4511ec74 | 未查询到 Actions 运行 |

| [edidada/mit-weblab-catbook](https://github.com/edidada/mit-weblab-catbook) | 原生 fork | main | 2f62790ecc5feaf97600e94338ba3807982cdbd6 | 未查询到 Actions 运行 |

| [edidada/mit-weblab-skeleton](https://github.com/edidada/mit-weblab-skeleton) | 原生 fork | main | 89144b72ba5369da1edc5677eeb74dd4d7cec448 | 未查询到 Actions 运行 |

| [edidada/mit-xv6-labs-2026](https://github.com/edidada/mit-xv6-labs-2026) | 非原生 fork（镜像/导入/自有，详见来源） | util | 8138d07d83441198b898e37d22840f5900cc0c32 | [41451025891](https://github.com/edidada/mit-xv6-labs-2026/actions/runs/41451025891) completed/success；edidada/util；2b3c62b1e516c437193af25588f78f270e7fb607 |

| [edidada/mlc-notebooks](https://github.com/edidada/mlc-notebooks) | 原生 fork | main | ce3d8d3aff45a728ea6a50d4acd38ad75fef3749 | 未查询到 Actions 运行 |

| [edidada/mlsys-assignment1](https://github.com/edidada/mlsys-assignment1) | 原生 fork | main | 27a402e6cd6218a3c5272c78f32ad97a693d2171 | 未查询到 Actions 运行 |

| [edidada/mlsys-assignment2](https://github.com/edidada/mlsys-assignment2) | 原生 fork | main | 730507edb09afe78add4d9a8c1ca10009a141478 | 未查询到 Actions 运行 |

| [edidada/mlsys-distributed-training](https://github.com/edidada/mlsys-distributed-training) | 原生 fork | main | d83f14785b70628e494526a11892f52c7b4475d8 | 未查询到 Actions 运行 |

| [edidada/mlsys-tirx-gemm](https://github.com/edidada/mlsys-tirx-gemm) | 原生 fork | main | e806610949b3efa8835704c85eaf15a8f446b14f | 未查询到 Actions 运行 |

| [edidada/nand2tetris-projects](https://github.com/edidada/nand2tetris-projects) | 原生 fork | main | 5bd2184edfd4945ff8a28eb0b237c12cdbe9e498 | [41472329094](https://github.com/edidada/nand2tetris-projects/actions/runs/41472329094) completed/success；edidada/project11；8c7bdcac1ddcb96ade280375e6f4221ace25eb3e |

| [edidada/nju-os2026](https://github.com/edidada/nju-os2026) | 非原生 fork（镜像/导入/自有，详见来源） | main | debc17aaff8046ca32f02ccc046ecabedb74cbb5 | [41451570757](https://github.com/edidada/nju-os2026/actions/runs/41451570757) completed/success；edidada/M1；426cfb2b7ff52598bbf4863f8ca38e38587e18cb |

| [edidada/nn-zero-to-hero](https://github.com/edidada/nn-zero-to-hero) | 原生 fork | master | 73c3fcc741f0ec104ca850b1fb0df90e7e8d4cde | 未查询到 Actions 运行 |

| [edidada/ntu-ml-2026](https://github.com/edidada/ntu-ml-2026) | 非原生 fork（镜像/导入/自有，详见来源） | main | 6abb6efec0e60435e3d758a8dfa5afe15f1d3ce2 | 未查询到 Actions 运行 |

| [edidada/nyu-dlsp21](https://github.com/edidada/nyu-dlsp21) | 原生 fork | master | 814e5a5382d3d414b6af02897ab7ea2a8842ccbb | 未查询到 Actions 运行 |

| [edidada/pku-sa-2020](https://github.com/edidada/pku-sa-2020) | 非原生 fork（镜像/导入/自有，详见来源） | main | 34c1b08514488eebdf8f8675939fa5a0c41ca655 | 未查询到 Actions 运行 |

| [edidada/pku-sysy-rust](https://github.com/edidada/pku-sysy-rust) | 原生 fork | master | 17bb0febbbf83f4d15b3e6466d658bde88f223c4 | [41455541555](https://github.com/edidada/pku-sysy-rust/actions/runs/41455541555) completed/success；edidada/lv1-main；d9d9d40e4d69d728ae3d28fbc8a7dd17eb750595 |

| [edidada/princeton-algorithms-starters](https://github.com/edidada/princeton-algorithms-starters) | 非原生 fork（镜像/导入/自有，详见来源） | main | 57751bef77db4c2385b466623449824d5753fb5a | [41656932921](https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656932921) completed/success；edidada/hello；e3afe8628bd0cf29c87d900900a64534b31636de |

| [edidada/rCore-Tutorial-v3](https://github.com/edidada/rCore-Tutorial-v3) | 原生 fork | main | c91bd3752b53ff48555aef4e3c7b8d5ddc8ee6e1 | [41313887528](https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41313887528) completed/success；edidada/lab；4a7db159128a526825cf4d41fabd8f74b95e53c8 |

| [edidada/seed-labs](https://github.com/edidada/seed-labs) | 原生 fork | master | 8422b931e8e6d9fa71980bdb8a9d525ed231863f | 未查询到 Actions 运行 |

| [edidada/ustc-cg-2026](https://github.com/edidada/ustc-cg-2026) | 原生 fork | main | 504732e0764aaf3445670e6e578edc61ff9f08fa | 未查询到 Actions 运行 |

| [edidada/ustc-compiler-warmup](https://github.com/edidada/ustc-compiler-warmup) | 原生 fork | master | dc43033f02a3286254efed7c5237bf2d5b0ca68c | 未查询到 Actions 运行 |



## 6. 107 条源码记录：课程、上游、版本、本地路径与工作分支

| 课程 | 来源仓库/发行入口 | 版本 | edidada 地址 | 旧电脑路径 | 初始工作分支（可能早于当前 checkout） | 来源 SHA | 来源记录内状态（以课程/结果表更新状态为准） |

| --- | --- | --- | --- | --- | --- | --- | --- |

| CS61B | Berkeley-CS61B/skeleton-fa26 | Fall 2026 | https://github.com/edidada/cs61b-fa26 | D:\develops\git\github\java\cs61b-fa26 | edidada/cs61b-labs | b428f862f54f2a52b8aa48285a0b018e6bc21ac2 | 未实现；仅建立源码工作区 |

| Algo | edidada/princeton-algorithms-starters | Princeton Algorithms I/II官方滚动作业ZIP，2026-11-03核实；无明确年度期次 | https://github.com/edidada/princeton-algorithms-starters | D:\develops\git\github\java\princeton-algorithms-starters | edidada/princeton-algorithms-starters-labs |  | 11个作业实现及CI见lab_results；本条local_commit为官方发行包导入基线 |

| 6.006 | edidada/mit-6006-s20 | Spring 2020 OCW完整公开作业；比原2011版更新，不冒充2026在读期次 | https://github.com/edidada/mit-6006-s20 | D:\develops\git\github\py\mit-6006-s20 | edidada/mit-6006-s20-labs |  | 未实现；仅导入官方 starter |

| CS170 | Berkeley-CS170/cs170-fa26-coding | Fall 2026 | https://github.com/edidada/cs170-fa26-coding | D:\develops\git\github\py\cs170-fa26-coding | edidada/cs170-labs | 6e58acaee90a6a325b8686ce5cedb35f2e6d6020 | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-ruby-intro | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-ruby-intro | D:\develops\git\github\ruby\cs169-hw-ruby-intro | edidada/cs169-labs | fbccbea61a4324d15f92ccf193e8ee8345ad93fa | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-http-intro | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-http-intro | D:\develops\git\github\ruby\cs169-hw-http-intro | edidada/cs169-labs | 4c3dcb7c426e7a7feec57d53562d6c31da84d59a | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-sinatra-saas-wordguesser | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-sinatra-saas-wordguesser | D:\develops\git\github\ruby\cs169-hw-sinatra-saas-wordguesser | edidada/cs169-labs | d79acdb98f30af63e2592b3f1eaa29b502853302 | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-rails-intro | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-rails-intro | D:\develops\git\github\ruby\cs169-hw-rails-intro | edidada/cs169-labs | ea2b3917ae610de5f0d92ee0601e78f1b1141646 | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-activerecord-practice | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-activerecord-practice | D:\develops\git\github\ruby\cs169-hw-activerecord-practice | edidada/cs169-labs | d0c11bc6ff46198b5aa7727d91cea0d614dd7c92 | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-rspec-rails-intro | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-rspec-rails-intro | D:\develops\git\github\ruby\cs169-hw-rspec-rails-intro | edidada/cs169-labs | b7a7e309af476f558a5f1e25edeaf013e02721df | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-bdd-new-feature | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-bdd-new-feature | D:\develops\git\github\ruby\cs169-hw-bdd-new-feature | edidada/cs169-labs | 276700938a777c6e3f8f99c5ef5a0f148b0a9819 | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-bdd-cucumber | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-bdd-cucumber | D:\develops\git\github\ruby\cs169-hw-bdd-cucumber | edidada/cs169-labs | 3ce09623d15f6e034469ef6c7321c518b7615bbf | 未实现；仅建立源码工作区 |

| CS169 | saasbook/hw-agile-iterations | 当前教材官方练习；同名课程学期另核 | https://github.com/edidada/cs169-hw-agile-iterations | D:\develops\git\github\ruby\cs169-hw-agile-iterations | edidada/cs169-labs | d7099192cddf98b49cb3d54b76678f3c94e3a046 | 未实现；仅建立源码工作区 |

| CSAPP | edidada/csapp-student-handouts | CSAPP 3e 官方公开 student handout；未冒充校内定制期次 | https://github.com/edidada/csapp-student-handouts | D:\develops\git\github\c\csapp-student-handouts | edidada/csapp-student-handouts-labs |  | 未实现；仅导入官方 starter |

| CS110 | xuzheng465/Stanford_CS110 | 历史CS110 Stanford框架社区镜像，README说明提取starter；assign1/2仍为空函数，不冒充2026官方发行 | https://github.com/edidada/cs110-legacy-starters | D:\develops\git\github\cpp\cs110-legacy-starters | edidada/cs110-labs | cfb8b5e6de0c64023e00e4599382c11c0339779f | 未实现；仅建立源码工作区 |

| N2T | nand2tetris/projects | 官方滚动 projects 1-12；以固定 SHA 为基线 | https://github.com/edidada/nand2tetris-projects | D:\develops\git\github\verilog\nand2tetris-projects | edidada/n2t-labs | 5bd2184edfd4945ff8a28eb0b237c12cdbe9e498 | 未实现；仅建立源码工作区 |

| CS61C | 61c-teach/fa26-lab-starter | Fall 2026 | https://github.com/edidada/cs61c-fa26-labs | D:\develops\git\github\c\cs61c-fa26-labs | edidada/cs61c-labs | ae05a0313aad04ed688bb4fbd1aa7df3b8b38132 | 未实现；仅建立源码工作区 |

| CS61C | 61c-teach/fa26-proj1-starter | Fall 2026 | https://github.com/edidada/cs61c-fa26-proj1 | D:\develops\git\github\c\cs61c-fa26-proj1 | edidada/cs61c-labs | 83024ffe49b8ecf1f76ed2ec2c5db7d6fea5b88c | 未实现；仅建立源码工作区 |

| CS61C | 61c-teach/fa26-proj2-starter | Fall 2026 | https://github.com/edidada/cs61c-fa26-proj2 | D:\develops\git\github\asm\cs61c-fa26-proj2 | edidada/cs61c-labs | 0e085da662f7d9296bd900749aa54e2a16723fb6 | 未实现；仅建立源码工作区 |

| CS61C | 61c-teach/fa26-proj3-starter | Fall 2026 | https://github.com/edidada/cs61c-fa26-proj3 | D:\develops\git\github\verilog\cs61c-fa26-proj3 | edidada/cs61c-labs | bfa1b947d2012229c93d3702d691987112730783 | 未实现；仅建立源码工作区 |

| DDCA | edidada/eth-ddca-s26 | Spring2026官方Lab6-9代码包，Lab1-5按手册自行实现，含Verilog和MIPS汇编 | https://github.com/edidada/eth-ddca-s26 | D:\develops\git\github\verilog\eth-ddca-s26 | edidada/eth-ddca-s26-labs |  | 未实现；仅导入官方 starter |

| CA | edidada/eth-ca-f26 | Fall2026官方Lab1 Memory Hierarchy与Lab2 Processing-in-Memory | https://github.com/edidada/eth-ca-f26 | D:\develops\git\github\c\eth-ca-f26 | edidada/eth-ca-f26-labs |  | 未实现；仅导入官方 starter |

| MIT6.S081 | edidada/mit-xv6-labs-2026 | Fall 2026 官方 Git 镜像，非 GitHub fork | https://github.com/edidada/mit-xv6-labs-2026 | D:\develops\git\github\c\mit-xv6-labs-2026 | edidada/util | 8138d07d83441198b898e37d22840f5900cc0c32 | 未实现；官方 Git 镜像已建立 |

| CS162 | Berkeley-CS162/student0 | 当前官方滚动模板；按当期说明选作业目录 | https://github.com/edidada/cs162-homework | D:\develops\git\github\c\cs162-homework | edidada/cs162-labs | 29e02c39bd3ee6a11db4e5c1bf57e20b2d096194 | 未实现；仅建立源码工作区 |

| CS162 | Berkeley-CS162/group0 | 当前官方 Pintos 模板 | https://github.com/edidada/cs162-pintos | D:\develops\git\github\c\cs162-pintos | edidada/cs162-labs | 8baa8f6f9f5e3071b51b28c1a81f80150128af56 | 未实现；仅建立源码工作区 |

| NJUOS | edidada/nju-os2026 | 2026 官方 Git 镜像，非 GitHub fork | https://github.com/edidada/nju-os2026 | D:\develops\git\github\c\nju-os2026 | edidada/M1 | debc17aaff8046ca32f02ccc046ecabedb74cbb5 | 未实现；官方 Git 镜像已建立 |

| HITOS | DeathKing/hit-oslab | 历史HIT Linux0.11实验起点：2014环境脚本，2018归档；非2026新版，维护者署名HIT邮箱 | https://github.com/edidada/hit-oslab-starter | D:\develops\git\github\c\hit-oslab-starter | edidada/hitos-labs | f604b8ee5fe416b180d37185c13498343465d55a | 未实现；仅建立源码工作区 |

| CS149 | stanford-cs149/asst1 | 官方当前默认分支；滚动发布 | https://github.com/edidada/cs149-asst1 | D:\develops\git\github\cpp\cs149-asst1 | edidada/cs149-labs | 05e602d3445123eab76ae1d0f81c370c34441e13 | 未实现；仅建立源码工作区 |

| CS149 | stanford-cs149/asst3 | 官方当前默认分支；滚动发布 | https://github.com/edidada/cs149-asst3 | D:\develops\git\github\cpp\cs149-asst3 | edidada/cs149-labs | 43bf47221f471ecd9e947ad26c6c658ecd2a2130 | 未实现；仅建立源码工作区 |

| CS149 | stanford-cs149/asst2 | 官方当前默认分支；滚动发布 | https://github.com/edidada/cs149-asst2 | D:\develops\git\github\cpp\cs149-asst2 | edidada/cs149-labs | e2dfbb7b88144fd9e09dc4fdd9e16cd3afa367cf | 未实现；仅建立源码工作区 |

| CS149 | stanford-cs149/asst4-trainium2 | 官方当前公开 Trainium2 实验 | https://github.com/edidada/cs149-asst4-trainium2 | D:\develops\git\github\py\cs149-asst4-trainium2 | edidada/cs149-labs | 67a1f8bf24db0f12e8b95aaf13758b512d5e4b7d | 未实现；仅建立源码工作区 |

| CS149 | stanford-cs149/asst5-kernels | 官方当前公开 kernel 实验 | https://github.com/edidada/cs149-asst5-kernels | D:\develops\git\github\py\cs149-asst5-kernels | edidada/cs149-labs | 4ad471ed37259c2ece30633fbb1af65d9279bc1a | 未实现；仅建立源码工作区 |

| MIT6.824 | edidada/mit-65840-labs-2026 | Spring 2026 官方 Git 镜像，非 GitHub fork | https://github.com/edidada/mit-65840-labs-2026 | D:\develops\git\github\go\mit-65840-labs-2026 | edidada/mapreduce | 513cac0aef010750fc74688da8a395974a83cf7a | 未实现；官方 Git 镜像已建立 |

| CS161 | CS161-staff/project2-starter-code | 官方公开通用模板；2026 校内发放另核 | https://github.com/edidada/cs161-project2 | D:\develops\git\github\go\cs161-project2 | edidada/cs161-labs | 496cb8fb5977e1c29dd444c707115ea86c3591a2 | 未实现；仅建立源码工作区 |

| MIT6.1600 | mit-pdos/6.1600-labs | 当前官方实验仓库 | https://github.com/edidada/mit-61600-labs | D:\develops\git\github\py\mit-61600-labs | edidada/mit6-1600-labs | 5fb58c67d0316ffdfcc2ea57b94487941f49f67a | 未实现；仅建立源码工作区 |

| MIT6.858 | mit-pdos/6.566-lab-2026 | 2026；6.858 后续课程，待官网逐实验对齐 | https://github.com/edidada/mit-6566-lab-2026 | D:\develops\git\github\py\mit-6566-lab-2026 | edidada/mit6-858-labs | 648886fdffe39f600af8a7d383e652d565491853 | 未实现；仅建立源码工作区 |

| CSE365 | pwncollege/intro-to-cybersecurity-dojo | 当前官方 dojo；平台挑战与本地源码分开验收 | https://github.com/edidada/cse365-dojo | D:\develops\git\github\c\cse365-dojo | edidada/cse365-labs | 1f642bdc572a7a478652aec661e5ddadb3e4f89e | 未实现；仅建立源码工作区 |

| CSE466 | pwncollege/system-security-dojo | 当前官方 dojo；平台挑战与本地源码分开验收 | https://github.com/edidada/cse466-system-security | D:\develops\git\github\c\cse466-system-security | edidada/cse466-labs | 742c00a0271cb9d9f8479bbce31977b6e2672baa | 未实现；仅建立源码工作区 |

| CSE466 | pwncollege/program-security-dojo | 当前官方 dojo；平台挑战与本地源码分开验收 | https://github.com/edidada/cse466-program-security | D:\develops\git\github\c\cse466-program-security | edidada/cse466-labs | f542d4d9df29517ba9cfce7985c8109055488114 | 未实现；仅建立源码工作区 |

| SEEDLabs | seed-labs/seed-labs | 当前官方 Labsetup 和实验手册 | https://github.com/edidada/seed-labs | D:\develops\git\github\py\seed-labs | edidada/seedlabs-labs | 8422b931e8e6d9fa71980bdb8a9d525ed231863f | 未实现；仅建立源码工作区 |

| CS168 | berkeley-cs168/cs168-fa26-transport-it-your-way-student | Fall 2026 |  |  |  |  |  |

| CS168 | berkeley-cs168/cs168-sp24-traceroute-student | 2024 公开起点；2026 空仓库尚无代码 | https://github.com/edidada/cs168-traceroute | D:\develops\git\github\py\cs168-traceroute | edidada/cs168-labs | cc5b943cd4688063e65572a9518c873b5c03e84f | 未实现；仅建立源码工作区 |

| CS168 | berkeley-cs168/cs168-sp24-routing-student | 2024 公开起点；2026 空仓库尚无代码 | https://github.com/edidada/cs168-routing | D:\develops\git\github\py\cs168-routing | edidada/cs168-labs | 805f5ff89e349f7e87719698feb1e23860ba41c8 | 未实现；仅建立源码工作区 |

| CS168 | berkeley-cs168/cs168-sp24-transport-student | 2024 最近可用公开起点；2026 transport 仓库为空 | https://github.com/edidada/cs168-transport | D:\develops\git\github\py\cs168-transport | edidada/cs168-labs | c8ee8c3c5975492e8e40350c446d8d1bca01c46f | 未实现；仅建立源码工作区 |

| CS144 | cs144/imp | Fall 2026 | https://github.com/edidada/cs144-imp | D:\develops\git\github\cpp\cs144-imp | edidada/cs144-labs | 837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5 | 未实现；仅建立源码工作区 |

| topdown | edidada/kurose-ross-official-labs | 教材9e官网指向的2022 RDT Python lab_only starter；只导入RDT，不代表全部套接字/视频实验 | https://github.com/edidada/kurose-ross-official-labs | D:\develops\git\github\py\kurose-ross-official-labs | edidada/kurose-ross-official-labs-labs |  | 未实现；仅导入官方 starter |

| CS186 | berkeley-cs186/fa26-rookiedb | Fall 2026 | https://github.com/edidada/cs186-fa26-rookiedb | D:\develops\git\github\java\cs186-fa26-rookiedb | edidada/cs186-labs | dca2c0ad022da280118a6e58bbf3a38d28e3d18f | 未实现；仅建立源码工作区 |

| CS186 | berkeley-cs186/fa26-proj0 | Fall 2026 | https://github.com/edidada/cs186-fa26-proj0 | D:\develops\git\github\java\cs186-fa26-proj0 | edidada/cs186-labs | 63c9c1bee338f41c5f077a5a9b09bad1234cf10d | 未实现；仅建立源码工作区 |

| CS186 | berkeley-cs186/fa26-proj1 | Fall 2026 | https://github.com/edidada/cs186-fa26-proj1 | D:\develops\git\github\py\cs186-fa26-proj1 | edidada/cs186-labs | 4e0bd7ef475cdeb58ea18ce4e623ddf88067717c | 未实现；仅建立源码工作区 |

| 15445 | cmu-db/bustub | 当前官方默认分支；具体学期按课程 project 说明核对 | https://github.com/edidada/csdiy-bustub | D:\develops\git\github\cpp\csdiy-bustub | edidada/15445-labs | e42a66f171093c138464b8302f5c3677a08e2ce4 | 未实现；仅建立源码工作区 |

| CS122 | edidada/caltech-cs122-nanodb-base | Winter2019官方NanoDB基线；非CS121 Winter2026，不冒充2026新版CS122 | https://github.com/edidada/caltech-cs122-nanodb-base | D:\develops\git\github\java\caltech-cs122-nanodb-base | edidada/challenge1 | 366f2bbf4bb7a5e8658260c54c7981ac947d907e | HW1-7及Challenge1 SF0.01全特性公开验收完成；Challenge1双构建各276项/官方八表86805行全内容与16索引通过，严格10MiB总池；Challenge2及更大SF未验证，非私有评分 |

| CS346 | junkumar/redbase | 历史 RedBase 公开课程代码备份；非 2026 新课 | https://github.com/edidada/cs346-redbase | D:\develops\git\github\cpp\cs346-redbase | edidada/cs346-labs | 2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048 | 未实现；仅建立源码工作区 |

| 15799 | cmu-db/noisepage-pilot | 官方当前 Pilot 项目源码；课程期次另核 | https://github.com/edidada/csdiy-noisepage-pilot | D:\develops\git\github\py\csdiy-noisepage-pilot | edidada/15799-labs | 0be6b9b52fe4fdddd1ff5cfd9cd13b04a37c348f | 未实现；仅建立源码工作区 |

| PKU-Compilers | pku-minic/sysy-cargo-template | 官方 Cargo 模板（2024 edition）；滚动文档核实于2026-11-02 | https://github.com/edidada/pku-sysy-rust | D:\develops\git\github\rust\pku-sysy-rust | edidada/pku-compilers-labs | 17bb0febbbf83f4d15b3e6466d658bde88f223c4 | 未实现；仅建立源码工作区 |

| CS420 | kaist-cp/cs420 | 官方课程索引（README）；实际实验在 KECC 仓库 | https://github.com/edidada/kaist-cs420 | D:\develops\git\github\rust\kaist-cs420 | edidada/cs420-labs | 13bf5c78363c3579191fd713cbacd3d31e1671b5 | 未实现；仅建立源码工作区 |

| CS420 | kaist-cp/kecc-public | 当前官方 KECC 实验框架 | https://github.com/edidada/kaist-kecc | D:\develops\git\github\rust\kaist-kecc | edidada/cs420-labs | 1aa18bce300b40a213c540988a4c4234d73244cb | 未实现；仅建立源码工作区 |

| USTC-Compilers | USTC-Compiler-2026/warm_up | 2026 Lab0 Git练习占位仓库，仅warm_up.txt；不是编译实验代码 | https://github.com/edidada/ustc-compiler-warmup | D:\develops\git\github\cpp\ustc-compiler-warmup | edidada/ustc-compilers-labs | dc43033f02a3286254efed7c5237bf2d5b0ca68c | 仅Git练习占位，主体starter未获得 |

| CS242 | stanford-cs242/f19-assignments | Fall 2019 公开框架；不能标作 2026 当期模板 | https://github.com/edidada/cs242-f19-assignments | D:\develops\git\github\py\cs242-f19-assignments | edidada/cs242-labs | 97ac450ca8a171b25d4c47cfc54457155e287416 | 未实现；仅建立源码工作区 |

| NJU-SoftwareAnalysis | pascal-lab/Tai-e | 当前官方框架；PA 分支须匹配课程手册 | https://github.com/edidada/csdiy-tai-e | D:\develops\git\github\java\csdiy-tai-e | edidada/nju-softwareanalysis-labs | 407994d1efae8d31d844791057bb071b43693438 | 未实现；仅建立源码工作区 |

| PKU-SoftwareAnalysis | edidada/pku-sa-2020 | 官方2020历史课程project2和2019 project1；未证实有2026公开版本 | https://github.com/edidada/pku-sa-2020 | D:\develops\git\github\java\pku-sa-2020 | edidada/pku-softwareanalysis-labs |  | 未实现；未把已提供算法算作本人实验 |

| GAMES101 | edidada/games101-official-starters | 2020官方发行包；HW0/1/2/4/5/6/7/8已核实下载，HW3历史Smartchair直链HTTP500 | https://github.com/edidada/games101-official-starters | D:\develops\git\github\cpp\games101-official-starters | edidada/games101-official-starters-labs |  | 未实现；仅导入官方 starter |

| GAMES202 | edidada/games202-official-starters | 2021官方HW0-HW5归档，2026-11-02复核；未确证新版 | https://github.com/edidada/games202-official-starters | D:\develops\git\github\js\games202-official-starters | edidada/games202-official-starters-labs |  | 未实现；仅导入官方starter |

| GAMES103 | games-webinar/GAMES103 | 官方2021课程HW1-HW4 Unity教学发行包；未发现更新期次 | https://github.com/edidada/games103-official | D:\develops\git\github\csharp\games103-official | edidada/games103-labs | a4e7e8a586568149cc75be1fc36baa8f216106ad | 未实现；仅建立源码工作区 |

| 15462 | CMU-Graphics/Scotty3D | 当前官方 starter | https://github.com/edidada/csdiy-scotty3d | D:\develops\git\github\cpp\csdiy-scotty3d | edidada/15462-labs | 2ec857968ce43e6e0330762aa72b1e53779ed4bb | 未实现；仅建立源码工作区 |

| USTC-CG | USTC-CG/USTC_CG_26 | Spring 2026 | https://github.com/edidada/ustc-cg-2026 | D:\develops\git\github\cpp\ustc-cg-2026 | edidada/ustc-cg-labs | 504732e0764aaf3445670e6e578edc61ff9f08fa | 未实现；仅建立源码工作区 |

| mitweb | weblab-workshops/catbook-react | 2026 workshops 分支需逐项对应；主分支包含教学示例 | https://github.com/edidada/mit-weblab-catbook | D:\develops\git\github\js\mit-weblab-catbook | edidada/mitweb-labs | 2f62790ecc5feaf97600e94338ba3807982cdbd6 | 未实现；仅建立源码工作区 |

| mitweb | weblab-workshops/skeleton | 官方 React/Express skeleton，最近发布2025；不是2026期次证明 | https://github.com/edidada/mit-weblab-skeleton | D:\develops\git\github\js\mit-weblab-skeleton | edidada/mitweb-labs | 89144b72ba5369da1edc5677eeb74dd4d7cec448 | 未实现；仅建立源码工作区 |

| CS142 | edidada/cs142-s23-starters | Spring2023官网公开项目starter，2026-11-02复核；不声称2026新版 | https://github.com/edidada/cs142-s23-starters | D:\develops\git\github\js\cs142-s23-starters | edidada/cs142-s23-starters-labs |  | 未实现；仅导入官方 starter |

| fullstackopen | fullstack-hy2020/routed-anecdotes | 滚动课程2026：路由练习起点；课程已取消年度版本 | https://github.com/edidada/fullstack-routed-anecdotes | D:\develops\git\github\js\fullstack-routed-anecdotes | edidada/fullstackopen-labs | cd4b46748ee2aff75fe7bbba6c5937be142a72e3 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw0 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw0 | D:\develops\git\github\js\cs571-s26-hw0 | edidada/cs571-labs | 44abc5f8f99b61765c1331cf85038e7b4790a980 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw1 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw1 | D:\develops\git\github\js\cs571-s26-hw1 | edidada/cs571-labs | 8579be1a3e194c24c9b316fffdf621f77caecea7 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw2 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw2 | D:\develops\git\github\js\cs571-s26-hw2 | edidada/cs571-labs | 0ba449979dae22f242e890450e1dd02d9ace8439 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw3 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw3 | D:\develops\git\github\js\cs571-s26-hw3 | edidada/cs571-labs | b3c64dd65b1272b27398004f01e9dcaa64ee15fc | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw4 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw4 | D:\develops\git\github\js\cs571-s26-hw4 | edidada/cs571-labs | bba8c9f62f2ae2278a2776aa27812908751af1f7 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw5 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw5 | D:\develops\git\github\js\cs571-s26-hw5 | edidada/cs571-labs | 264f607707ee0c23f35a62dc7619f4ad7ae4d241 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw6 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw6 | D:\develops\git\github\js\cs571-s26-hw6 | edidada/cs571-labs | 93e95fe5ba36c5a01e0402e4ffb62254b6f027d4 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw7 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw7 | D:\develops\git\github\js\cs571-s26-hw7 | edidada/cs571-labs | 433f8b498013c49347b74b22c9ff52af43787d0a | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw8 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw8 | D:\develops\git\github\js\cs571-s26-hw8 | edidada/cs571-labs | 5cd10d1097453d3696a2016593a073885faf4250 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw9 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw9 | D:\develops\git\github\js\cs571-s26-hw9 | edidada/cs571-labs | 308b2e8dbc222293faaab4152ca9e23bcc06f6d8 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw10 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw10 | D:\develops\git\github\js\cs571-s26-hw10 | edidada/cs571-labs | e150dff648337f4a72313b5b23b929e915890f55 | 未实现；仅建立源码工作区 |

| CS571 | CS571-S26/hw11 | Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季 | https://github.com/edidada/cs571-s26-hw11 | D:\develops\git\github\js\cs571-s26-hw11 | edidada/cs571-labs | b4f8587cb3c23738aea91c70ecbb76155d06116a | 未实现；仅建立源码工作区 |

| Data100 | DS-100/fa26-student | Fall 2026 | https://github.com/edidada/data100-fa26 | D:\develops\git\github\py\data100-fa26 | edidada/data100-labs | 492dcad6956b05a2b75fe15a217963d0f6237a3d | 未实现；仅建立源码工作区 |

| NeuralNets-ZeroToHero | karpathy/nn-zero-to-hero | 作者当前课程代码，包含演示实现 | https://github.com/edidada/nn-zero-to-hero | D:\develops\git\github\py\nn-zero-to-hero | edidada/neuralnets-zerotohero-labs | 73c3fcc741f0ec104ca850b1fb0df90e7e8d4cde | 未实现；仅建立源码工作区 |

| CS50AI | ai50/projects | 最新公开 2024/x 分发分支；非 2026 新版 | https://github.com/edidada/cs50ai-projects | D:\develops\git\github\py\cs50ai-projects | edidada/cs50ai-labs | bc75a421f2e9b13d7e6c1e63dafccea2bc0b8dd2 | 未实现；仅建立源码工作区 |

| CS188 | edidada/cs188-fa26 | Fall2026官方P0-P5归档；P5已核实公开并下载 | https://github.com/edidada/cs188-fa26 | D:\develops\git\github\py\cs188-fa26 | edidada/cs188-fa26-labs |  | 未实现；仅导入官方 starter |

| CS189 | BerkeleyML/fa26-student | Fall 2026 | https://github.com/edidada/cs189-fa26 | D:\develops\git\github\py\cs189-fa26 | edidada/cs189-labs | 235cc19447ee876eaf0353b0c24c9ce574978d44 | 未实现；仅建立源码工作区 |

| CMU15-442 | mlsyscourse/assignment1 | 当前官方 Assignment 1 | https://github.com/edidada/mlsys-assignment1 | D:\develops\git\github\py\mlsys-assignment1 | edidada/cmu15-442-labs | 27a402e6cd6218a3c5272c78f32ad97a693d2171 | 未实现；仅建立源码工作区 |

| CMU15-442 | mlsyscourse/assignment2 | 当前官方 Assignment 2 | https://github.com/edidada/mlsys-assignment2 | D:\develops\git\github\py\mlsys-assignment2 | edidada/cmu15-442-labs | 730507edb09afe78add4d9a8c1ca10009a141478 | 未实现；仅建立源码工作区 |

| CMU15-442 | mlsyscourse/assignment-tirx-gemm | 当前官方 GEMM 实验 | https://github.com/edidada/mlsys-tirx-gemm | D:\develops\git\github\py\mlsys-tirx-gemm | edidada/cmu15-442-labs | e806610949b3efa8835704c85eaf15a8f446b14f | 未实现；仅建立源码工作区 |

| CMU15-442 | mlsyscourse/assignment-distributed-training | 当前官方分布式训练实验 | https://github.com/edidada/mlsys-distributed-training | D:\develops\git\github\py\mlsys-distributed-training | edidada/cmu15-442-labs | d83f14785b70628e494526a11892f52c7b4475d8 | 未实现；仅建立源码工作区 |

| CMU10-414 | dlsyscourse/hw0 | 当前官方 HW0 | https://github.com/edidada/dlsys-hw0 | D:\develops\git\github\py\dlsys-hw0 | edidada/cmu10-414-labs | 64862053e2d82ca465307a76b25ef0bd30dd08fb | 未实现；仅建立源码工作区 |

| CMU10-414 | dlsyscourse/hw1 | 当前官方 HW1 | https://github.com/edidada/dlsys-hw1 | D:\develops\git\github\py\dlsys-hw1 | edidada/cmu10-414-labs | aef53fc0a64652fb280a392d9194ee70d14d093a | 未实现；仅建立源码工作区 |

| CMU10-414 | dlsyscourse/hw2 | 当前官方 HW2 | https://github.com/edidada/dlsys-hw2 | D:\develops\git\github\py\dlsys-hw2 | edidada/cmu10-414-labs | efd456b97e22fd3ce49d338bad1249a104147816 | 未实现；仅建立源码工作区 |

| CMU10-414 | dlsyscourse/hw3 | 当前官方 HW3 | https://github.com/edidada/dlsys-hw3 | D:\develops\git\github\py\dlsys-hw3 | edidada/cmu10-414-labs | b8e8825b983e7f0ef494d978a1e272406b482b72 | 未实现；仅建立源码工作区 |

| CMU10-414 | dlsyscourse/hw4 | 当前官方 HW4 | https://github.com/edidada/dlsys-hw4 | D:\develops\git\github\py\dlsys-hw4 | edidada/cmu10-414-labs | f12d0b734e3663c8ceb63c4ade615bfd9e9f87af | 未实现；仅建立源码工作区 |

| EML | edidada/mit-65940-f26-notebooks | Fall 2026 official Lab0 Lab2 Lab3 Lab4 notebook imports | https://github.com/edidada/mit-65940-f26-notebooks | D:\develops\git\github\py\mit-65940-f26-notebooks | edidada/mit-65940-f26-notebooks-labs |  | 未实现；仅导入官方笔记本 |

| EML | edidada/mit-65940-f26-lab1 | Fall2026 Lab1 GPU Basics 官方ZIP；不是旧2023 pruning题 | https://github.com/edidada/mit-65940-f26-lab1 | D:\develops\git\github\py\mit-65940-f26-lab1 | edidada/mit-65940-f26-lab1-labs |  | 未实现；仅导入官方 starter |

| MLC | mlc-ai/notebooks | 当前官方 assignment 目录 | https://github.com/edidada/mlc-notebooks | D:\develops\git\github\py\mlc-notebooks | edidada/mlc-labs | ce3d8d3aff45a728ea6a50d4acd38ad75fef3749 | 未实现；仅建立源码工作区 |

| CSE234 | hao-ai-lab/cse234-w25-PA | Winter 2025 官网公开框架；更新期次待核 | https://github.com/edidada/cse234-w25-pa | D:\develops\git\github\py\cse234-w25-pa | edidada/cse234-labs | f2637b92c8e87f2b58cdf7cff97324429c4395cd | 未实现；仅建立源码工作区 |

| LHY | edidada/ntu-ml-2026 | Spring 2026 official tutorial and HW1-HW10 Colab notebooks | https://github.com/edidada/ntu-ml-2026 | D:\develops\git\github\py\ntu-ml-2026 | edidada/ntu-ml-2026-labs |  | 未实现；仅导入官方笔记本 |

| NYU-DLSP21 | Atcold/NYU-DLSP21 | 题名对应 Spring 2021 官方课程/演示代码 | https://github.com/edidada/nyu-dlsp21 | D:\develops\git\github\py\nyu-dlsp21 | edidada/nyu-dlsp21-labs | 814e5a5382d3d414b6af02897ab7ea2a8842ccbb | 未实现；仅建立源码工作区 |

| CS231 | edidada/cs231n-2026 | Spring 2026 官方作业 ZIP 导入，非 GitHub fork | https://github.com/edidada/cs231n-2026 | D:\develops\git\github\py\cs231n-2026 | edidada/cs231n-2026-labs |  | 未实现；仅导入官方 starter |

| CS224n | stanfordnlp/cs224n_gpt | 2025 GPT-2 项目；2026 a1-a4 官方 ZIP 另列，a5 地址尚未确认 | https://github.com/edidada/cs224n_gpt | D:\develops\git\github\py\cs224n_gpt | edidada/part-2 | 306e163a0430dcc26697debebeefedffdd016bc7 | 已有实现；完整训练验收需逐项复核，未按初始化状态覆盖 |

| CS224n | edidada/cs224n-w26 | Winter 2026 官方 a1-a4 ZIP 导入，非 GitHub fork | https://github.com/edidada/cs224n-w26 | D:\develops\git\github\py\cs224n-w26 | edidada/cs224n-w26-labs |  | 未实现；仅导入官方 starter |

| CS224w | edidada/cs224w-f26-templates | Autumn 2026-27 HW1-HW3 官方 ZIP，内容待检查，非GitHub fork | https://github.com/edidada/cs224w-f26-templates | D:\develops\git\github\py\cs224w-f26-templates | edidada/cs224w-f26-templates-labs |  | 未实现；仅导入官方 starter |

| CS285 | berkeleydeeprlcourse/homework_spring2026 | Spring 2026 官方作业 | https://github.com/edidada/cs285-spring2026 | D:\develops\git\github\py\cs285-spring2026 | edidada/cs285-labs | 59e40fc035374fd9b29195a4c3bef02690b515b5 | 未实现；仅建立源码工作区 |

| MIT6.S184 | eje24/iap-diffusion-labs | IAP 2026，官方 2026 分支 | https://github.com/edidada/mit-6s184-diffusion-labs | D:\develops\git\github\py\mit-6s184-diffusion-labs | edidada/mit6-s184-labs | 0a9f2e35fae086510d9d507f024abdcf4511ec74 | 未实现；仅建立源码工作区 |



补充工作区：cpp/ecnu-tiger-compiler-26sp 为 Lab1 主工作区，旁边 -lab2、-lab3、-lab4、-lab5-1、-lab5-2 是同一仓库 worktree。换电脑无需复制 .git worktree 指针；重新 clone 后 git worktree add <路径> <已 fetch 的分支>。rust/rCore-Tutorial-v3 当前 edidada/lab；py/cs224n_gpt 当前 edidada/part-2。

## 7. 已记录的逐 Lab SHA、CI 与报告（历史验收快照）

| 课程/项目 | Lab | 分支 | 验收 SHA | 范围/结果 | Actions | 报告 |

| --- | --- | --- | --- | --- | --- | --- |

| CS61B | lab02 | 见报告 URL 中 edidada/ 分支 | 957e6e4e90c81b42f1ce5561e4fbe7cfe73549c3 | Maven/Gradle 通过 | https://github.com/edidada/cs61b-fa26/actions/runs/41439135159 | https://github.com/edidada/cs61b-fa26/blob/edidada/lab02/reports/lab02.md |

| CS61B | lab03 | 见报告 URL 中 edidada/ 分支 | 1895466a4302f36a4c9708d20bfc20e9bfaf30ef | Maven/Gradle 通过 | https://github.com/edidada/cs61b-fa26/actions/runs/41439125348 | https://github.com/edidada/cs61b-fa26/blob/edidada/lab03/reports/lab03.md |

| CS61B | lab05 | 见报告 URL 中 edidada/ 分支 | ed0b04207f834a9fc1775b1242ae5cb285d8df13 | Maven/Gradle 通过 | https://github.com/edidada/cs61b-fa26/actions/runs/41439624002 | https://github.com/edidada/cs61b-fa26/blob/edidada/lab05/reports/lab05.md |

| CS61B | lab06 | 见报告 URL 中 edidada/ 分支 | 779ce04a7e4663a5afa81d64094e025e856028eb | Maven/Gradle 通过 | https://github.com/edidada/cs61b-fa26/actions/runs/41439679201 | https://github.com/edidada/cs61b-fa26/blob/edidada/lab06/reports/lab06.md |

| CS61B | lab07 | 见报告 URL 中 edidada/ 分支 | 9910ac2bf11747e2a96ce4ea6dbcec84ec93414c | Maven/Gradle 通过 | https://github.com/edidada/cs61b-fa26/actions/runs/41440024769 | https://github.com/edidada/cs61b-fa26/blob/edidada/lab07/reports/lab07.md |

| CS61B | lab09 | 见报告 URL 中 edidada/ 分支 | b178229e0f760400bdfa68705e94397ee3155147 | Maven/Gradle 通过 | https://github.com/edidada/cs61b-fa26/actions/runs/41440773301 | https://github.com/edidada/cs61b-fa26/blob/edidada/lab09/reports/lab09.md |

| CS61B | lab10 | 见报告 URL 中 edidada/ 分支 | b1d9ab59b89cc5339daf6771e3bce60bd4c8931d | Maven/Gradle 通过；另验证 1 个原题预期失败 | https://github.com/edidada/cs61b-fa26/actions/runs/41441408810 | https://github.com/edidada/cs61b-fa26/blob/edidada/lab10/reports/lab10.md |

| CS61B | proj1 | 见报告 URL 中 edidada/ 分支 | ee62670ca4d1fa4b6bf32e8b545ae6df0e0909f9 | Maven/Gradle 通过 | https://github.com/edidada/cs61b-fa26/actions/runs/41443114382 | https://github.com/edidada/cs61b-fa26/blob/edidada/proj1/reports/proj1.md |

| Algo | percolation | 见报告 URL 中 edidada/ 分支 | 6fada68c650693363f1108ea2584196bea21365f | JDK17 Maven/Gradle各4组测试通过；200随机网格逐步BFS对照、backwash、Monte Carlo | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41642716535 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/percolation/reports/percolation.md |

| Algo | queues | 见报告 URL 中 edidada/ 分支 | b1b495f6f6e0905dfc220697f86266d60a685a14 | JDK17 Maven/Gradle各4组测试通过；25000次JDK对照、随机快照、实际Permutation CLI | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41643696898 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/queues/reports/queues.md |

| Algo | collinear | 见报告 URL 中 edidada/ 分支 | dc2c3ee082a178f17923c8074bc78419f183fcb0 | JDK17 Maven/Gradle各5组测试通过；原始input8、300组整数叉积oracle、异常与防御复制、最大线段去重 | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41645301963 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/collinear/reports/collinear.md |

| Algo | 8puzzle | 见报告 URL 中 edidada/ 分支 | af60bba4a48765ec1561627549d96a2b04c3afe4 | JDK17 Maven/Gradle各5组测试通过；24种2x2、100个BFS对照、官方0至31步、原始客户端/CLI | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41645832775 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/8puzzle/reports/8puzzle.md |

| Algo | kdtree | 见报告 URL 中 edidada/ 分支 | 60be106ed24d20a0e75e69bd64c981b7486d1e7a | JDK17 Maven/Gradle各5组测试通过；1800随机查询独立几何oracle、8000点退化树、官方十万点、Xvfb绘图 | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41646577605 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/kdtree/reports/kdtree.md |

| Algo | wordnet | 见报告 URL 中 edidada/ 分支 | c993401d40470dbf4283faf313334746c63b1ee1 | JDK17 Maven/Gradle各6组测试通过；100随机有向图Floyd oracle、20000节点深链、完整词典Outcast与CLI | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41647395338 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/wordnet/reports/wordnet.md |

| Algo | baseball | 见报告 URL 中 edidada/ 分支 | abb0a000d464e951a8a5aeb93d332afe67f3a062 | JDK17 Maven/Gradle各5组测试通过；250随机赛程穷举oracle、逐个验证淘汰证明、官方4/5/12队CLI | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41648098764 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/baseball/reports/baseball.md |

| Algo | boggle | 见报告 URL 中 edidada/ 分支 | 08693200989716f0a1622349afea4dfcf328e58c | JDK17 Maven/Gradle各5组测试通过；100棋盘独立简单路径oracle、原始33/84及YAWL压力分数；吞吐量中位17709.9棋盘/秒 | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41648812211 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/boggle/reports/boggle.md |

| Algo | seam | 见报告 URL 中 edidada/ 分支 | c7ae24259f8ace29c126f64507b6178828eeb444 | JDK17 Maven/Gradle各5组测试通过；120随机小图穷举接缝、30图混合删除至1x1、真实图片删除100列30行并导出PNG | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41655969344 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/seam/reports/seam.md |

| Algo | burrows | 见报告 URL 中 edidada/ 分支 | 894203383ac60ea1c2565bc8f3391a3313d86408 | JDK17 Maven/Gradle各3组CSA测试；1000旋转oracle、30万周期串、官方二进制fixtures、1MB随机及完整Huffman压缩往返 | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656769353 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/burrows/reports/burrows.md |

| Algo | hello | 见报告 URL 中 edidada/ 分支 | e3afe8628bd0cf29c87d900900a64534b31636de | JDK17 Maven/Gradle构建通过；127次实际CLI检查，含20000词流与120次随机抽样观察 | https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656932921 | https://github.com/edidada/princeton-algorithms-starters/blob/edidada/hello/reports/hello.md |

| 6.006 | ps0-programming | 见报告 URL 中 edidada/ 分支 | a9064af478451310f5afdb5c36fec9fbd3dbf004 | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41456806233 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps0-programming/reports/ps0-programming.md |

| 6.006 | ps1-programming | 见报告 URL 中 edidada/ 分支 | 5aa5403af235d1142fe377c972f82fd63378a6bb | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41465901211 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps1-programming/reports/ps1-programming.md |

| 6.006 | ps2-programming | 见报告 URL 中 edidada/ 分支 | dedb2dcf34a4053aac32297189666dd72f7b1a44 | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41465980206 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps2-programming/reports/ps2-programming.md |

| 6.006 | ps3-programming | 见报告 URL 中 edidada/ 分支 | 59e040a4469e0800bca1b48bad88d7faee4d7d17 | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41466073178 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps3-programming/reports/ps3-programming.md |

| 6.006 | ps4-programming | 见报告 URL 中 edidada/ 分支 | 8c3bdca37e644a82b6ea6065e8f5c6f78b46cb6d | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41466196748 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps4-programming/reports/ps4-programming.md |

| 6.006 | ps5-programming | 见报告 URL 中 edidada/ 分支 | 1b8975922ecb0cfbf4b80f08d8413cd055282e37 | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41466289436 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps5-programming/reports/ps5-programming.md |

| 6.006 | ps6-programming | 见报告 URL 中 edidada/ 分支 | 9eb9ed9c05144ca03f7270ba51d448043c6bf636 | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41466387237 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps6-programming/reports/ps6-programming.md |

| 6.006 | ps7-programming | 见报告 URL 中 edidada/ 分支 | 32571d7e64439e66f3b1af399c5ce0701efe06ca | 仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成 | https://github.com/edidada/mit-6006-s20/actions/runs/41466999557 | https://github.com/edidada/mit-6006-s20/blob/edidada/ps7-programming/reports/ps7-programming.md |

| CSAPP | datalab | 见报告 URL 中 edidada/ 分支 | e09a0ded1bbca56d40ef3414d40b72ede0a5fcfc | O0/O2 均 62/62（正确性36/36，操作数26/26） | https://github.com/edidada/csapp-student-handouts/actions/runs/41442593839 | https://github.com/edidada/csapp-student-handouts/blob/edidada/datalab/reports/datalab.md |

| CSAPP | cachelab | 见报告 URL 中 edidada/ 分支 | d673fa50ad75b3b282b5326e788a526d307ef09f | 原评分器 53/53；miss 288/1228/1993 | https://github.com/edidada/csapp-student-handouts/actions/runs/41450654812 | https://github.com/edidada/csapp-student-handouts/blob/edidada/cachelab/reports/cachelab.md |

| N2T | project01 | 见报告 URL 中 edidada/ 分支 | 05da9f84d1ff1a68d37dfb81275dc12b86b9deb9 | 官方模拟器15/15测试脚本通过 | https://github.com/edidada/nand2tetris-projects/actions/runs/41455917075 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project01/reports/project01.md |

| N2T | project02 | 见报告 URL 中 edidada/ 分支 | 940c403be1aed6cfdb2c98ba534e8f910815f806 | 官方模拟器6/6测试脚本通过 | https://github.com/edidada/nand2tetris-projects/actions/runs/41456204908 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project02/reports/project02.md |

| N2T | project03 | 见报告 URL 中 edidada/ 分支 | d566068a031ba55a39a9c4bb48e59465e5fe1da7 | 官方模拟器8/8测试脚本通过 | https://github.com/edidada/nand2tetris-projects/actions/runs/41457825485 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project03/reports/project03.md |

| N2T | project04 | 见报告 URL 中 edidada/ 分支 | 9bffa4365bcc105e5920857d238777a9af9f1d68 | Mult与FillAutomatic原测试2/2通过 | https://github.com/edidada/nand2tetris-projects/actions/runs/41467128585 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project04/reports/project04.md |

| N2T | project05 | 见报告 URL 中 edidada/ 分支 | dad0e4ffc793622d415fd8772614137323b1720e | CPU与整机8项原测试+Memory无按键适配1项通过；人工K/Y未验收 | https://github.com/edidada/nand2tetris-projects/actions/runs/41468021193 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project05/reports/project05.md |

| N2T | project06 | 见报告 URL 中 edidada/ 分支 | d47d44d7d5e0a5897a3e352aa60ba50e53a88fcd | 6组测试通过；原Add/Max/Rect机器码逐行对比及Pong符号对照 | https://github.com/edidada/nand2tetris-projects/actions/runs/41468265720 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project06/reports/project06.md |

| N2T | project07 | 见报告 URL 中 edidada/ 分支 | e11dd736f635877bd2160d4f71420c9ecd3da317 | 5项原CPU测试+18组溢出边界CPU比较通过 | https://github.com/edidada/nand2tetris-projects/actions/runs/41470995774 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project07/reports/project07.md |

| N2T | project08 | 见报告 URL 中 edidada/ 分支 | 1e079e00f9f3fa60d71d75f1da2f883e3d73ad80 | 6项原CPU测试通过；递归、嵌套帧及静态变量隔离 | https://github.com/edidada/nand2tetris-projects/actions/runs/41471060868 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project08/reports/project08.md |

| N2T | project10 | 见报告 URL 中 edidada/ 分支 | cb2020c911eb7c5304b24a8f33f0aa9a1bc496fc | 14份原XML对比及边界测试通过；1份旧token参考明确版本适配 | https://github.com/edidada/nand2tetris-projects/actions/runs/41472064887 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project10/reports/project10.md |

| N2T | project11 | 见报告 URL 中 edidada/ 分支 | 8c7bdcac1ddcb96ade280375e6f4221ace25eb3e | 原Jack示例编译；3份原VM运行测试+13项集成RAM结果通过；交互游戏仅编译 | https://github.com/edidada/nand2tetris-projects/actions/runs/41472329094 | https://github.com/edidada/nand2tetris-projects/blob/edidada/project11/reports/project11.md |

| DDCA | lab6-alu | 见报告 URL 中 edidada/ 分支 | 195a7ffa6a2fa7b3e76d3531e3d4160df41c6530 | 软件功能：1187向量零错误、原故障版661错误、Yosys无锁存器；Vivado/TA未验收 | https://github.com/edidada/eth-ddca-s26/actions/runs/41643390488 | https://github.com/edidada/eth-ddca-s26/blob/edidada/lab6-alu/reports/lab6-alu.md |

| DDCA | lab7-mips | 见报告 URL 中 edidada/ 分支 | a71004ae2d5bddc56be7b8b2d85d924376c8eb55 | 课程原MARS执行968个逻辑案例通过；受限ISA求和、SAD完整内存、递归与O32六参数RGB；双延迟分支模式，TA/Moodle未验收 | https://github.com/edidada/eth-ddca-s26/actions/runs/41659226653 | https://github.com/edidada/eth-ddca-s26/blob/edidada/lab7-mips/reports/lab7.md |

| MIT6.S081 | util | 见报告 URL 中 edidada/ 分支 | 2b3c62b1e516c437193af25588f78f270e7fb607 | 2026 原版 make grade 156/156，Actions 成功 | https://github.com/edidada/mit-xv6-labs-2026/actions/runs/41451025891 | https://github.com/edidada/mit-xv6-labs-2026/blob/edidada/util/reports/util.md |

| NJUOS | M1 | 见报告 URL 中 edidada/ 分支 | 426cfb2b7ff52598bbf4863f8ca38e38587e18cb | 22/22（TestKit argv兼容副本）及500次移动对照通过；未提交私有OJ | https://github.com/edidada/nju-os2026/actions/runs/41451570757 | https://github.com/edidada/nju-os2026/blob/edidada/M1/reports/M1.md |

| topdown | rdt-alternating-bit | 见报告 URL 中 edidada/ 分支 | 44cca367424f8c1172e5eb568679e3df2d5e7e87 | 60组原丢包/损坏模拟+1500消息绕回及空流测试通过；事件排空逐字节核对 | https://github.com/edidada/kurose-ross-official-labs/actions/runs/41641950074 | https://github.com/edidada/kurose-ross-official-labs/blob/edidada/rdt-alternating-bit/reports/rdt-alternating-bit.md |

| CS122 | hw1-storage | 见报告 URL 中 edidada/ 分支 | e0a20e3e78100e96e6a1d27ba4b24928cd3fd4ce | Maven/Gradle各149项通过；全部八种页大小、64KiB缓存、实际65536页边界；三份官方完整SQL与独立全表哈希一致，读页减少97.58-99.03%，文件增0.24-0.61%；写入及估算距离增加如实记录，非课程私有评分 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41743515707 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw1/reports/hw1.md |

| CS122 | hw2-sql-planner | 见报告 URL 中 edidada/ 分支 | f3b9bb2af9f42f6bdd1fcebd88c76229c2bc05f3 | Maven/Gradle各207项含前置通过；125条连接矩阵SQL、派生表、表达式分组/聚合/HAVING、异常pin、重规划与回退；LIMIT/OFFSET、NATURAL/USING含明确历史夹具适配；未宣称完整SQL或学校评分 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41814050872 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw2/reports/hw2.md |

| CS122 | hw3-statistics-costing | 见报告 URL 中 edidada/ 分支 | 10e9f6903b65f41a338dc026dea70abda56335f9 | 单遍统计持久化、选择率/统计传播/节点成本；双构建各215项含前置通过；完整stores-28K四表和11查询，原/改写全结果哈希一致，Oregon实际7行；均匀假设误差如实记录 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41817091763 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw3/reports/hw3.md |

| CS122 | hw4-join-optimizer | 见报告 URL 中 edidada/ 分支 | b73cbcab5629a32ce4d8440d53893db6b779a9d1 | 左深子集DP、最早谓词下推、外连接边界与列序；双构建各221项含前置通过，完整stores-28K十三查询，24顺序独立成本枚举与全结果哈希通过；非学校私有评分 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41852238619 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw4/reports/hw4.md |

| CS122 | hw5-advanced-subqueries | 见报告 URL 中 edidada/ 分支 | dee0dded076e50b5f1177c818fbbbdaa9f6fea2d | 递归子查询规划、相关/祖父环境、SELECT/WHERE/HAVING、三值IN与资源释放、表达式CPU/I/O成本；双构建各244项含前置通过，完整数据十三查询及同模型成本比较通过；标量零行按框架报错，非完整SQL或私有评分 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41852720119 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw5/reports/hw5.md |

| CS122 | hw6-btree-indexes | 见报告 URL 中 edidada/ 分支 | 70ab1b9607549b7b064c7ece4f6f0bd30b4dd494 | B+树导航/分裂/搬移/删除、索引CRUD/UPDATE约束、空树/重复前缀/重启持久化；最终HEAD Maven/Gradle各261项零失败零跳过，原10万行/25万操作保留，完整13查询哈希通过；A1-A8和实际填充率已记录，非私有评分 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42015041004 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw6/reports/hw6.md |

| CS122 | hw7-write-ahead-logging | 见报告 URL 中 edidada/ 分支 | de497d62eb477316be36de82bd257244bb0f1d9c | 默认heap事务与WAL强制顺序、补偿回滚/redo/undo；最终HEAD Maven/Gradle各270项零失败零跳过，7000行跨10MiB日志、64KiB写回顺序/失败重试、true no-op/自动提交/首次事务ID重启通过；13查询哈希一致；BTree事务等边界未覆盖，非私有评分 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42022343852 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw7/reports/hw7.md |

| CS122 | challenge1-tpch-sf001-full-features | 见报告 URL 中 edidada/ 分支 | 34da7072833d61e004ee0e7dfe5f4f34a80d8e30 | 事务/自动索引/主外键全开；官方SF0.01八表86805行、ANALYZE/关闭/恢复、完整独立哈希/分组/16索引键与FilePointer通过；最终HEAD双构建各276项零失败零跳过，stores13查询通过；总池10MiB含写回预留、峰值10223616字节，8次表事务；更大SF和私有评分未验证 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42042508477 | https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/challenge1/reports/challenge1.md |

| CS122 | challenge2-tpch-22queries-sf001 | 见报告 URL 中 edidada/ 分支 | f23fe69731297bdc6bf197f8ec31570301dd3573 | 最终HEAD双构建各307项零失败/错误/跳过、stores13查询、全特性SF0.01八表86805行与索引/重启/严格10MiB总池通过；原22条固定参数SQL全部匹配独立DuckDB，Q7约1.57秒、Q21约6.94秒，保持120秒上限；更大SF/并发隔离/私有评分/TPC认证未验证 | https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42366973078 | https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/CS122-Challenge2.md |

| PKU-Compilers | lv1-main | 见报告 URL 中 edidada/ 分支 | d9d9d40e4d69d728ae3d28fbc8a7dd17eb750595 | 官方compiler-dev Koopa Lv1 7/7；单元及CLI通过 | https://github.com/edidada/pku-sysy-rust/actions/runs/41455541555 | https://github.com/edidada/pku-sysy-rust/blob/edidada/lv1-main/reports/lv1-main.md |

| GAMES101 | hw0 | 见报告 URL 中 edidada/ 分支 | 1b49a664f9066ebc1c3db2e0673396d1af2086d8 | CMake Release构建，题目精确结果+1000组几何不变量，CTest通过 | https://github.com/edidada/games101-official-starters/actions/runs/41468846700 | https://github.com/edidada/games101-official-starters/blob/edidada/hw0/reports/hw0.md |

| GAMES202 | hw0 | 见报告 URL 中 edidada/ 分支 | 1885d5f646c84630b78c00ebb724ae8016a918e6 | 完整Mary两子网格真实WebGL渲染；9945帧缓冲有色像素、3组独立像素oracle通过 | https://github.com/edidada/games202-official-starters/actions/runs/41642263255 | https://github.com/edidada/games202-official-starters/blob/edidada/hw0/reports/hw0.md |

| CS142 | project2 | 见报告 URL 中 edidada/ 分支 | 526c9425fb7f25104950cfb974d4c6f7b07e90ea | 原npm test三题SUCCESS，原ESLint零warning，独立补充验证通过 | https://github.com/edidada/cs142-s23-starters/actions/runs/41469550117 | https://github.com/edidada/cs142-s23-starters/blob/edidada/project2/reports/project2.md |

| CS188 | proj0 | 见报告 URL 中 edidada/ 分支 | 1d83cc64eabaf0ce899f13c6805fe43e5fbbceea | 原autograder 3/3 | https://github.com/edidada/cs188-fa26/actions/runs/41456537589 | https://github.com/edidada/cs188-fa26/blob/edidada/proj0/reports/proj0.md |

| CS188 | proj1 | 见报告 URL 中 edidada/ 分支 | 2066be23ea9ed607ac86237fa72d66a4c6c75cb2 | 原autograder 26/25（q7官方奖励1分） | https://github.com/edidada/cs188-fa26/actions/runs/41457099102 | https://github.com/edidada/cs188-fa26/blob/edidada/proj1/reports/proj1.md |

| CS188 | proj2 | 见报告 URL 中 edidada/ 分支 | 6b7ae605b9403f3e2d155bd15c517cf5214de6e2 | 原autograder 25/25 | https://github.com/edidada/cs188-fa26/actions/runs/41458052693 | https://github.com/edidada/cs188-fa26/blob/edidada/proj2/reports/proj2.md |

| CS188 | proj3 | 见报告 URL 中 edidada/ 分支 | e8abae214fda556abc5f3e0200f9872b8a0ec7ce | 原autograder 26/25（Prioritized Sweeping额外1分） | https://github.com/edidada/cs188-fa26/actions/runs/41458278669 | https://github.com/edidada/cs188-fa26/blob/edidada/proj3/reports/proj3.md |

| CS188 | proj4 | 见报告 URL 中 edidada/ 分支 | e988241db21e6dc8c5b4bbabafb8888430c2256d | 原autograder25/25 | https://github.com/edidada/cs188-fa26/actions/runs/41458830619 | https://github.com/edidada/cs188-fa26/blob/edidada/proj4/reports/proj4.md |

| CS188 | proj5 | 见报告 URL 中 edidada/ 分支 | 37bae83b1c7597c4bb0397e382568263e62c2c21 | 原autograder25/25；CPU真实训练 | https://github.com/edidada/cs188-fa26/actions/runs/41465671737 | https://github.com/edidada/cs188-fa26/blob/edidada/proj5/reports/proj5.md |

| rCore-Tutorial-v3（补充） | ch2-lab | edidada/ch2-lab | cec7a88cce7beaaf435a72cd5b769502b6860989 | 复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆 | https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41290571202 | https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch2-lab/reports/lab2.md |

| rCore-Tutorial-v3（补充） | ch3-lab | edidada/ch3-lab | ac610e3df58f0d340c051eecde1d10d9eaf3a347 | 复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆 | https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41291049929 | https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch3-lab/reports/lab3.md |

| rCore-Tutorial-v3（补充） | ch4-lab | edidada/ch4-lab | 1b95433d17ffb807726c7941c64412f4a9fab740 | 复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆 | https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41292526918 | https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch4-lab/reports/lab4.md |

| rCore-Tutorial-v3（补充） | ch5-lab | edidada/ch5-lab | 337cf7c50e14f3a988b051ee7805bfd948305b38 | 复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆 | https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41292755466 | https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch5-lab/reports/lab5.md |

| rCore-Tutorial-v3（补充） | ch6-lab | edidada/ch6-lab | 919496a65d82f7c2516668bf3c6abd26e92699f9 | 复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆 | https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41292969844 | https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch6-lab/reports/lab6.md |

| rCore-Tutorial-v3（补充） | ch7-lab | edidada/ch7-lab | 82bc685fc53fb95e22983725aa2b3e34db9cd508 | 复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆 | https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41313427358 | https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch7-lab/reports/lab7.md |

| cs224n_gpt（补充） | part-1 | 见报告 URL | bcf31386dc37d823dc6145812de7528569f8b55c | 代码/数值/小样本链路验证通过；全量训练未完成 | https://github.com/edidada/cs224n_gpt/actions/runs/41317823207 | https://github.com/edidada/cs224n_gpt/blob/edidada/part-1/docs/labs.md |

| cs224n_gpt（补充） | part-2 | 见报告 URL | 625aa2261b5f364d25c1dd7afc84c0f9d136cfed | 代码/数值/小样本链路验证通过；全量训练未完成 | https://github.com/edidada/cs224n_gpt/actions/runs/41317818289 | https://github.com/edidada/cs224n_gpt/blob/edidada/part-2/docs/labs.md |

| ECNU-Tiger26（补充） | lab1 | edidada/lab1 | 321ff89a49ca0eeae23f91dc47bc59406a2c18cf | public Release checks passed; no private grader claim | https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877685 | https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab1/reports/lab1.md |

| ECNU-Tiger26（补充） | lab2 | edidada/lab2 | 92d9910d9a77a84e67de379f9059e3e17b0a5e16 | public Release checks passed; no private grader claim | https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877687 | https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab2/reports/lab2.md |

| ECNU-Tiger26（补充） | lab3 | edidada/lab3 | 653adeaad4af84f401c5b57558358b27d75edd04 | public Release checks passed; no private grader claim | https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877395 | https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab3/reports/lab3.md |

| ECNU-Tiger26（补充） | lab4 | edidada/lab4 | 80fdfe2c03fd199274e6bfddc13390e165053cc9 | public Release checks passed; no private grader claim | https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877991 | https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab4/reports/lab4.md |

| ECNU-Tiger26（补充） | lab5-1 | edidada/lab5-1 | 6f6bd440a590ccc8631c5ca51df03b15ee55408f | 77/77 public Release checks: 17 official AST, 20 official output cases, 30 strict IR executions, 8 semantic rejections, frame layout and strict qsort boundary; explicit official qsort memory policy; no native/private grading claim | https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42380946883 | https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab5-1/reports/lab5-1.md |



## 8. 未完成 Lab 清单：逐课程状态（83 门全量）

下表保留每门课的实际剩余说明。“未开始”涵盖尚未逐题实现的实验；具体 Lab 名称若尚未枚举，恢复时必须从固定期次官方作业目录补清单，不能推断为无剩余。表内已完成项仅在记录的公开验证范围内成立。

| 课程 ID | 课程 | 已记录实验数 | 剩余/范围 |

| --- | --- | --- | --- |

| CS61B | UCB CS61B: Data Structures and Algorithms | 8 | 7 个 Lab 和 proj1 已验证；其余作业/项目未完成 |

| Algo | Coursera: Algorithms I & II | 11 | 11个公开作业（含可选hello）均已实现，独立分支/yml，JDK17 Maven和Gradle CI通过；未运行Coursera私有评分与部分可选GUI/挑战 |

| 6.006 | MIT 6.006: Introduction to Algorithms | 8 | PS0-PS7编程题已完成并通过原测试及独立oracle；PS1-PS7其他书面题和PS8未完成 |

| 6.046 | MIT 6.046: Design and Analysis of Algorithms | 0 | 未开始 |

| CS170 | UCB CS170: Efficient Algorithms and Intractable Problems | 0 | 未开始 |

| 6031 | MIT 6.031: Software Construction | 0 | 已确认官方渠道；受限材料尚未获取，实验未完成 |

| CS169 | UCB CS169: software engineering | 0 | 未开始 |

| 17803 | CMU 17-803: Empirical Methods | 0 | 作业未公开；未实现 |

| CSAPP | CMU 15-213: CSAPP | 2 | Data Lab、Cache Lab 已验证；其余实验未验收 |

| CS110 | Stanford CS110: Principles of Computer Systems | 0 | 仅fork/clone历史starter，未实现实验；Stanford校内数据与参考可执行文件不能算完整自学验收 |

| N2T | Coursera: Nand2Tetris | 10 | Project01-08、10、11实现并通过记录的测试；05人工按键与11交互游戏未验收；09、12未完成 |

| CS61C | UCB CS61C: Great Ideas in Computer Architecture | 0 | 未开始 |

| DDCA | ETHz: Digital Design and Computer Architecture | 2 | Lab6功能模拟、Lab7汇编及报告附加题验证通过；其余未实现，Vivado/FPGA和现场TA/Moodle未验收 |

| CA | ETHz: Computer Architecture | 0 | 仅导入starter；未验收实验 |

| MIT6.S081 | MIT 6.1810 (6.S081): Operating System Engineering | 1 | 2026 util 官方评分156/156；其余实验未实现 |

| CS162 | UCB CS162: Operating Systems and Systems Programming | 0 | 未开始 |

| NJUOS | NJU OS: Operating System Design and Implementation | 1 | M1 公开测试22/22及500次移动核对通过；M2-M9未实现 |

| HITOS | HIT OS: Operating System | 0 | 仅fork/clone历史Linux0.11基线，未实现实验或运行旧安装脚本 |

| CS149 | CMU 15-418/Stanford CS149: Parallel Computing | 0 | 未开始 |

| MIT6.824 | MIT 6.5840 (6.824): Distributed System | 0 | 未开始 |

| CS161 | UCB CS161: Computer Security | 0 | 未开始 |

| MIT6.1600 | MIT 6.1600: Foundations of Computer Security | 0 | 未开始 |

| MIT6.858 | MIT 6.858: Computer System Security | 0 | 未开始 |

| CSE365 | ASU CSE365: Introduction to Cybersecurity | 0 | 未开始 |

| CSE466 | ASU CSE466: Computer Systems Security | 0 | 未开始 |

| SEEDLabs | SU SEED Labs | 0 | 未开始 |

| CS168 | UCB CS168: Introduction to the Internet: Architecture and Protocols | 0 | 2026 transport 空仓库待发布；2024 公开起点已准备，未实现 |

| CS144 | Stanford CS144: Computer Network | 0 | 未开始 |

| topdown_ustc | USTC Computer Networking:A Top-Down Approach | 0 | 未开始 |

| topdown | Computer Networking: A Top-Down Approach | 1 | RDT交替位实现并通过原模拟器60组参数和边界测试；其余网络实验未完成 |

| CS186 | UCB CS186: Introduction to Database System | 0 | 未开始 |

| 15445 | CMU 15-445: Database Systems | 0 | 未开始 |

| CS122 | Caltech CS122: Database System Implementation | 9 | HW1–7及Challenge1/2的SF0.01公开验收完成；Challenge2最终HEAD双构建各307项、原22查询全部匹配独立oracle；更大SF与私有评分未验证，非TPC认证 |

| CS346 | Stanford CS346: Database System Implementation | 0 | 未开始 |

| 15799 | CMU 15-799: Special Topics in Database Systems | 0 | 未开始 |

| PKU-Compilers | PKU 编译原理实践 | 1 | Lv1 官方7/7及Rust单元/CLI通过；后续等级未实现 |

| CS143 | Stanford CS143: Compilers | 0 | 已确认官方渠道；受限材料尚未获取，实验未完成 |

| NJU-Compilers | NJU 编译原理 | 0 | 未开始 |

| CS420 | KAIST CS420: Compiler Design | 0 | 未开始 |

| USTC-Compilers | USTC 编译原理与技术 | 0 | Git预备练习占位已克隆；主体编译实验未实现 |

| SJTU-Compilers | SJTU 编译原理 | 0 | 已确认官方渠道；受限材料尚未获取，实验未完成 |

| CS242 | Stanford CS242: Programming Languages | 0 | 未开始 |

| NJU-SoftwareAnalysis | NJU 软件分析 | 0 | 未开始 |

| PKU-SoftwareAnalysis | PKU 软件分析 | 0 | 历史官方材料已导入；含提供的Anderson示例，未计为新实验 |

| Cambridge-Semantics | Cambridge: Semantics of Programming Languages | 0 | 未开始 |

| GAMES101 | GAMES101 | 1 | HW0已实现并通过Actions；HW1/2/4/5/6/7/8仅导入；HW3历史Smartchair直链HTTP500未导入 |

| GAMES202 | GAMES202 | 1 | HW0完整模型和shader像素校验通过（SwiftShader软件GPU）；HW1-HW5未实现 |

| GAMES103 | GAMES103 | 0 | 官方Unity发行包已fork/clone；未完成实验 |

| CS148 | Stanford CS148 | 0 | 未开始 |

| 15462 | CMU 15-462 | 0 | 未开始 |

| USTC-CG | USTC CG | 0 | 已 fork/clone 并建立实验分支；实验待逐项验收 |

| mitweb | MIT web development course | 0 | 已 fork/clone 并建立实验分支；实验待逐项验收 |

| CS142 | Stanford CS142: Web Applications | 1 | Project2已实现并通过原npm test、原ESLint及独立补充验证；其余未实现 |

| fullstackopen | University of Helsinki: Full Stack open 2022 | 0 | 已 fork/clone 并建立实验分支；实验待逐项验收 |

| CS571 | CS571 Building UI (React & React Native) | 0 | Spring2026 HW0-HW11已fork/clone；未实现，外部API身份需按题核实 |

| Data100 | UCB Data100: Principles and Techniques of Data Science | 0 | 未开始 |

| NeuralNets-ZeroToHero | Neural Networks: Zero to Hero | 0 | 未开始 |

| CS50AI | Harvard CS50's Introduction to AI with Python | 0 | 未开始 |

| CS188 | UCB CS188: Introduction to Artificial Intelligence | 6 | 当期全部公开P0-P5实现，原评分全部达到满分，P1/P3各含1分奖励；不代表私有验收 |

| ML | Coursera: Machine Learning | 0 | 未开始 |

| CS229 | Stanford CS229: Machine Learning | 0 | 已确认身份访问边界；当前材料未获取，实验未完成 |

| CS189 | UCB CS189: Introduction to Machine Learning | 0 | 未开始 |

| CMU15-442 | CMU 15-442/642: Machine Learning Systems | 0 | 未开始 |

| AICS | 智能计算系统 | 0 | 未开始 |

| CMU10-414 | CMU 10-414/714: Deep Learning Systems | 0 | 未开始 |

| EML | MIT6.5940: TinyML and Efficient Deep Learning Computing | 0 | 当期Lab0/2/3/4笔记本和Lab1 GPU Basics已导入；未实现/未执行；2026-11-06复查官网仍无Lab5公开下载链接（课表标注11月5日发布） |

| MLC | Machine Learning Compilation | 0 | 未开始 |

| CSE234 | UCSD CSE234: Data Systems for Machine Learning | 0 | 未开始 |

| CS230 | Coursera: Deep Learning | 0 | 未开始 |

| LHY | 国立台湾大学: 李宏毅机器学习 | 0 | 已导入2026教程及HW1-HW10官方Colab共11份；未完成训练/评测 |

| CMU11-785 | CMU 11-785: Introduction to Deep Learning | 0 | 未开始 |

| MIT6-7960 | MIT 6.7960: Deep Learning | 0 | 未开始 |

| NYU-DLSP21 | NYU DLSP21: NYU Deep Learning Spring 2021 | 0 | 未开始 |

| EECS498-007 | UMich EECS 498-007 / 598-005: Deep Learning for Computer Vision | 0 | 未开始 |

| CS231 | Stanford CS231n: CNN for Visual Recognition | 0 | 未开始 |

| CS224n | Stanford CS224n: Natural Language Processing | 0 | 未开始 |

| CS224w | Stanford CS224w: Machine Learning with Graphs | 0 | 已导入HW1-HW3书面题模板；Colab编程实验另需核实，未完成 |

| CS285 | UCB CS285: Deep Reinforcement Learning | 0 | 未开始 |

| MIT6.S184 | MIT 6.S184: Generative AI with Stochastic Differential Equations | 0 | 未开始 |

| CMU10-708 | CMU 10-708: Probabilistic Graphical Models | 0 | 未开始 |

| STAT8201 | Columbia STAT 8201: Deep Generative Models | 0 | 未开始 |

| STA4273 | U Toronto STA 4273 Winter 2021: Minimizing Expectations | 0 | 未开始 |

| CS229M | Stanford STATS214 / CS229M: Machine Learning Theory | 0 | 未开始 |



### 尚无独立公开 starter 的 20 门及证据

# 尚未取得独立公开实验源码的课程

核实日期：2026-11-07。83 门具体课程中，63 门有来源记录，20 门尚无独立公开 starter。来源记录含明确注明的历史版、发行包镜像、空仓库与占位说明；不代表已取得全部当期实验，更不代表课程已完成。

“未确认”表示目前证据不足，不等于课程没有实验。受身份限制的发放渠道单独说明，不使用社区答案替代官方 starter。

| 课程 | 发放渠道 / 当前证据 |
| --- | --- |
| MIT 6.046: Design and Analysis of Algorithms | 已核实Spring2015 OCW公开版为10份书面problem set，要求算法描述/例子/正确性证明/复杂度并交PDF；唯一ZIP是LaTeX排版模板，不是编程Lab。未确证更近期公开同名代码实验，不把论文题答案或LaTeX模板当作代码starter。 [证据/待复核入口](https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/) |
| MIT 6.031: Software Construction | 当前6.102 Spring2026需MIT权限；另核实原CSDIY已引用的[6.005 Spring2016官方PS0–PS4 ZIP](https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/MIT6031-source-audit.md)，仅为前身课程历史补充，不替换当期starter。 [证据/待复核入口](https://web.mit.edu/6.102/www/sp26/psets/ps0/) |
| CMU 17-803: Empirical Methods | Spring2026官网明确Assignments/private announcements在CMU Canvas发放，阅读材料Google Drive需CMU身份；公开GitHub为课程网站与讲义，不冒充实验starter。 [证据/待复核入口](https://bvasiles.github.io/empirical-methods/) |
| USTC Computer Networking:A Top-Down Approach | 原课程 cn.zip 已实际下载核验：7份PDF、零代码；同名社区成品和其他教师的USTC网络实验不能充作本课starter。详见 https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/USTC-topdown-source-audit.md 。仍待确认独立公开实验框架。 [证据/待复核入口](http://staff.ustc.edu.cn/~qzheng/cn.zip) |
| Stanford CS143: Compilers | 2026 PA2/PA3/PA4说明要求登录Stanford myth并运行/afs/ir/class/cs143/bin/pa_fetch。已确认官方发放路径，不将旧社区Cool答案冒充2026 starter。 [证据/待复核入口](https://web.stanford.edu/class/cs143/handouts/PA2.pdf) |
| NJU 编译原理 | 教师组织compilers-labs-antlr的2021–2022档案只有C--/ANTLR指导文档和代码片段，非2022 SysY框架；2024 coding仍是课堂示例。[本轮来源核查](https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/MIT6031-source-audit.md)，未确认新版独立starter。 [证据/待复核入口](https://github.com/courses-at-nju-by-hfwei/compiler-tutorial) |
| SJTU 编译原理 | SJTU官方GitLab仍需课程身份；原CSDIY另引的Gitee25sp已重定向ECNU26sp，现单独保留七分支历史镜像与本地工作区，补充项目Lab1–4及Lab5-1已按各自最终提交通过公开远端验证，Lab5-1为逃逸/帧/IR验收，Lab5-2/6未完成。不同学校补充材料不替换SJTU2026 starter。 [证据/待复核入口](https://ipads.sjtu.edu.cn/courses/compilers/labs/tutorial.html) |
| Cambridge: Semantics of Programming Languages | 已确认当期课程材料；公开L1 OCaml/Java/SML与L2 SML为model implementations，不是待填空Lab模板，未计为本人实现。 [证据/待复核入口](https://www.cl.cam.ac.uk/teaching/2526/Semantics/materials.html) |
| Stanford CS148 | 已核对 Fall2026 当前课程（非旧 Summer26）：HW1～HW8 + Final Project；HW1 PDF 的示例工程 DemoStart/DemoFinished 通过要求 Stanford 邮箱登录的 Google Drive 发放，另有现场演示/问答评分。公开测试脚本不等同完整实验框架；未取得独立公开 starter。11月10日/17日的HW7/8尚未到发布日。 [证据/待复核入口](https://web.stanford.edu/class/cs148/hws/cs148-hw1.pdf) |
| Coursera: Machine Learning | Machine Learning Specialization 官方 MLS Resources 说明使用 Coursera Labs，支持在已打开的课程工作区通过 Lab Files → Download all files 导出 Files.zip，或刷新取得最新版。尚未取得当前课程工作区源码，不把社区解答仓库当空白starter。 [证据/待复核入口](https://community.deeplearning.ai/t/downloading-your-notebook-and-refreshing-your-workspace/163942) |
| Stanford CS229: Machine Learning | 官网明确全部课程材料链接要求Stanford邮箱登录，PS0在Ed发放；未把旧期公开代码冒充Summer2026。 [证据/待复核入口](https://cs229.stanford.edu/) |
| 智能计算系统 | 官方第2版实验经申请账号的DLP云平台及希冀评测环境发放，使用MLU370；官网说明由授课老师收集账号信息申请，尚无匿名公开starter。不把TensorFlow/PyTorch通用SDK当作课程实验。 [证据/待复核入口](https://novel.ict.ac.cn/aics/jxdy/ckjd/) |
| Coursera: Deep Learning | 本条原链接是 Deep Learning Specialization（5门Coursera课程），不与Stanford CS230独立项目框架混淆。已核对 DeepLearning.AI 官方课程页和资源FAQ：编程实验在课程平台，FAQ提供工作区notebook下载/刷新入口；尚未取得当期完整starter，不以已完成答案代替。 [证据/待复核入口](https://www.deeplearning.ai/specializations/deep-learning) |
| CMU 11-785: Introduction to Deep Learning | 2026-11-06重新核实Fall2026官网动态加载的general_logistics与syllabus，内容哈希未变。HW3P2 PyTorch starter和JAX handout分别指向Canvas文件14983536/14994614，匿名访问均跳转CMU SSO；Hohum为课程身份/邀请渠道。尚无可匿名取得的当期完整starter，不把旧期材料、辅助仓库或学生答案替代。 [证据/待复核入口](https://deeplearning.cs.cmu.edu/F26/pages/general_logistics.html) |
| MIT 6.7960: Deep Learning | Fall2026官网已核实：5份含编程的pset经Canvas/Gradescope发放；公开Agentic Coding GitHub为教程，不冒充正式作业starter。 [证据/待复核入口](https://deeplearning6-7960.github.io/) |
| UMich EECS 498-007 / 598-005: Deep Learning for Computer Vision | 官方组织仅两个仓库，已固定完整文件树：starter-code为8文件coutils辅助库，tools为3文件结构校验工具。WI2022作业介绍仍在搜索缓存，但4个实时官方A1入口均404，未取得ZIP。详见 https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/EECS498-source-audit.md 。不以缓存或社区答案充作starter。 [证据/待复核入口](https://github.com/deepvision-class/starter-code) |
| CMU 10-708: Probabilistic Graphical Models | Spring2026官网说明作业通过Piazza发布，包含书面及Python编程部分；未确认匿名可用starter。保留论坛发放渠道，不把讲义当实验仓库。 [证据/待复核入口](https://andrejristeski.github.io/10708S26/) |
| Columbia STAT 8201: Deep Generative Models | 原Cunningham GR8201课程URL当前返回404，尚未取得该Deep Generative Models版本的独立starter。GR8201为可变主题课号：其他教师2023课程包括Empirical Bayes、Nonparametric Theory，不能只按同一编号把这些不同主题替换进来。社区自学实现不冒充官方当期框架。 [证据/待复核入口](https://stat.columbia.edu/~cunningham/teaching/GR8201/) |
| U Toronto STA 4273 Winter 2021: Minimizing Expectations | Winter2021官网明确为论文报告+代码notebook、项目proposal和final report。公开Colab为示范/学生报告材料，不是固定待填空starter；不能按常规逐Lab空框架处理。尚未完成论文复现和最终项目。 [证据/待复核入口](https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/) |
| Stanford STATS214 / CS229M: Machine Learning Theory | 2026–27 Stanford 官方课程目录将 STATS214/CS229M 标为最近开课 Autumn2024。已核对任课教师 Fall2024 网站及 syllabus：4份homework占50%，研究提案项目占50%，作业/答案/讲义经Canvas发放、Gradescope收取；它是证明型理论课，尚未取得当期公开独立实验starter，不把自学数值模拟仓库冒充官方实验。 [证据/待复核入口](https://www.tselilschramm.org/mltheory/syllabus-stats214-f24.pdf) |

USTC 编译 warm_up 仅为准备说明占位；CS224w 归档为书面题 LaTeX 模板；Cambridge 语义学公开代码为示范模型实现。未把这些算作本人完成实验。完整哈希、来源、错误和执行状态见 [机器台账](../csdiy-lab-catalog.json)。


### 补充项目剩余

- rCore-Tutorial-v3：复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆

- cs224n_gpt：既有Part1/2实现与小样本CI成功；全量训练、消融与人工诗歌评价未完成

- ECNU-Tiger26：ECNU26sp补充项目Lab1–4及Lab5-1独立分支/YAML已发布并通过公开Release检查；Lab5-1含77项逃逸/帧/IR检查，非原生后端验收；Lab5-2/6未完成，非SJTU当前starter

## 9. 本地新增脚本、配置与工作区快照

统一管理脚本均已提交在 langnote/scripts/csdiy；下方附完整源码/配置，以便只有本文也能提取。refresh_sources/audit_pages 为网络来源核查；bootstrap fork+clone；mirror_git 镜像非 GitHub 上游；import_archives 导入发行包；import_ntu_notebooks 导入官方笔记本；catalog 是台账基础；render_catalog 更新原 csdiy.md 的生成块和 remaining-sources；validate_catalog 只做静态台账核对。bootstrap/import 等有写操作，恢复时先阅读实现，不要批量重复执行。

| 路径 | SHA256 | 用途/首行 |

| --- | --- | --- |

| scripts/csdiy/audit_pages.py | c9fb51573acee3a79335d776c49d7211992e7278162c9e47e30ab93f66125cdd | """Read official course entrypoints and report live links; never equate HTML access with lab completion.""" |

| scripts/csdiy/bootstrap.py | d9f5d92f1497c21cbff7d653c55e3ded0f9e477f7da892daec07209f1cdf71df | """Fork selected official sources and clone without altering existing worktrees.""" |

| scripts/csdiy/catalog.py | b3515e0ebc899e6f6923725691d0014515d19c0f81cfbe81a9b80cc00efafb47 | """Reproducible inventory of the explicitly requested course list.""" |

| scripts/csdiy/cs142-public-archives.json | 97628be9b05c77b4bbd01c225a8857283334d9c67f410322c4ffd195da7f3e3f | [ |

| scripts/csdiy/eth-2026-archives.json | 438d18a76d0b8d6408884599b624563ce868f0dee91e5ec0ab5e6b29beac03e4 | [ |

| scripts/csdiy/games-official-archives.json | ca39af324df72be7957637622a4f25690088879734aafe377b60aff1685be749 | { |

| scripts/csdiy/import_archives.py | 8a57363d8386def533ba988511fdd0bb4b88c8a4173d15916f05e6c21c2c08b9 | """Import official student distributions when no canonical GitHub starter exists. |

| scripts/csdiy/import_ntu_notebooks.py | ca2272b192babfb32abddbbf50e25105cb9e5168cfb8137b50bb19cc781f1c6c | """Import public instructor-linked notebooks, with hashes and no execution.""" |

| scripts/csdiy/mirror_git.py | 005c8d3ca538b4d4f54d12f7caed9fa1ba3813e22302632f786add94b0209438 | """Preserve official non-GitHub Git distributions as explicitly labeled mirrors.""" |

| scripts/csdiy/mit-65940-f26-notebooks.json | a77f97057adcaf646425e47854e2ad1124f1eba52749da3bb0b7263c23c9238f | [ |

| scripts/csdiy/ntu-2026-notebooks.json | fbd466b0645ced72659b872f77dc4d193234aa8cf7f569e5804e1e3f24e6046c | [ |

| scripts/csdiy/princeton-official-archives.json | b240779a4a5c49f39212e3f42089c1fec59a40a37b935135696d015a84b294cb | [ |

| scripts/csdiy/refresh_sources.py | 6fa1ce06816e0b3a635d141ff6a59fbb7da9ab738860f5ed4c6700513256019d | """Read the current CSDIY source documents, preserving evidence and failures.""" |

| scripts/csdiy/render_catalog.py | 845f285b3db63582a5f3f3de9a2adf3d1671b4bb595b89abe62586bf0a8109f7 | """Append a generated, explicitly incomplete progress table without rewriting user notes.""" |

| scripts/csdiy/selected_sources.json | 45b3c2a1daa88949dca589e61af6e62c0fd46c2900cdb734fe74694965e20d19 | [ |

| scripts/csdiy/validate_catalog.py | 0e7edd24f33b76ab7e28edff64b9eccb37c7a33f9a5ee170bdb25bdfc8b8ddd2 | """Check the course index without network access or changing repositories.""" |



各实验仓库的 scripts/ 和 workflows 文件清单、当前分支/SHA、未提交状态如下。此为旧电脑本次快照，初始来源记录的 work_branch 可能不同；未提交项不能当作已发布。

```json
[
  {
    "path": "D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp",
    "branch": "edidada/lab1",
    "head": "321ff89a49ca0eeae23f91dc47bc59406a2c18cf",
    "status": "",
    "local_lab_branches": "edidada/lab1 321ff89a49ca0eeae23f91dc47bc59406a2c18cf\nedidada/lab2 92d9910d9a77a84e67de379f9059e3e17b0a5e16\nedidada/lab3 653adeaad4af84f401c5b57558358b27d75edd04\nedidada/lab4 80fdfe2c03fd199274e6bfddc13390e165053cc9\nedidada/lab5-1 6f6bd440a590ccc8631c5ca51df03b15ee55408f\nedidada/lab5-2 1e3ebb152c70c1fc8c92e664486557841c2ade6d",
    "scripts_and_workflows": ".github/workflows/lab1.yml\nscripts/grade.sh\nscripts/verify_lab1.py"
  },
  {
    "path": "D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab2",
    "branch": "edidada/lab2",
    "head": "92d9910d9a77a84e67de379f9059e3e17b0a5e16",
    "status": "",
    "local_lab_branches": "edidada/lab1 321ff89a49ca0eeae23f91dc47bc59406a2c18cf\nedidada/lab2 92d9910d9a77a84e67de379f9059e3e17b0a5e16\nedidada/lab3 653adeaad4af84f401c5b57558358b27d75edd04\nedidada/lab4 80fdfe2c03fd199274e6bfddc13390e165053cc9\nedidada/lab5-1 6f6bd440a590ccc8631c5ca51df03b15ee55408f\nedidada/lab5-2 1e3ebb152c70c1fc8c92e664486557841c2ade6d",
    "scripts_and_workflows": ".github/workflows/lab2.yml\nscripts/grade.sh\nscripts/lab2_token_grammar.py\nscripts/verify_lab2.py"
  },
  {
    "path": "D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab3",
    "branch": "edidada/lab3",
    "head": "653adeaad4af84f401c5b57558358b27d75edd04",
    "status": "",
    "local_lab_branches": "edidada/lab1 321ff89a49ca0eeae23f91dc47bc59406a2c18cf\nedidada/lab2 92d9910d9a77a84e67de379f9059e3e17b0a5e16\nedidada/lab3 653adeaad4af84f401c5b57558358b27d75edd04\nedidada/lab4 80fdfe2c03fd199274e6bfddc13390e165053cc9\nedidada/lab5-1 6f6bd440a590ccc8631c5ca51df03b15ee55408f\nedidada/lab5-2 1e3ebb152c70c1fc8c92e664486557841c2ade6d",
    "scripts_and_workflows": ".github/workflows/lab3.yml\nscripts/grade.sh\nscripts/verify_lab3.py"
  },
  {
    "path": "D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab4",
    "branch": "edidada/lab4",
    "head": "80fdfe2c03fd199274e6bfddc13390e165053cc9",
    "status": "",
    "local_lab_branches": "edidada/lab1 321ff89a49ca0eeae23f91dc47bc59406a2c18cf\nedidada/lab2 92d9910d9a77a84e67de379f9059e3e17b0a5e16\nedidada/lab3 653adeaad4af84f401c5b57558358b27d75edd04\nedidada/lab4 80fdfe2c03fd199274e6bfddc13390e165053cc9\nedidada/lab5-1 6f6bd440a590ccc8631c5ca51df03b15ee55408f\nedidada/lab5-2 1e3ebb152c70c1fc8c92e664486557841c2ade6d",
    "scripts_and_workflows": ".github/workflows/lab4.yml\nscripts/grade.sh\nscripts/verify_lab4.py"
  },
  {
    "path": "D:/develops/git/github/cpp/ecnu-tiger-compiler-26sp-lab5-1",
    "branch": "edidada/lab5-1",
    "head": "6f6bd440a590ccc8631c5ca51df03b15ee55408f",
    "status": "",
    "local_lab_branches": "edidada/lab1 321ff89a49ca0eeae23f91dc47bc59406a2c18cf\nedidada/lab2 92d9910d9a77a84e67de379f9059e3e17b0a5e16\nedidada/lab3 653adeaad4af84f401c5b57558358b27d75edd04\nedidada/lab4 80fdfe2c03fd199274e6bfddc13390e165053cc9\nedidada/lab5-1 6f6bd440a590ccc8631c5ca51df03b15ee55408f\nedidada/lab5-2 1e3ebb152c70c1fc8c92e664486557841c2ade6d",
    "scripts_and_workflows": ".github/workflows/lab5-1.yml\nscripts/.grade.sh.swp\nscripts/grade.sh\nscripts/lab5_test/__pycache__/client.cpython-36.pyc\nscripts/lab5_test/__pycache__/debugger.cpython-36.pyc\nscripts/lab5_test/__pycache__/instruction.cpython-36.pyc\nscripts/lab5_test/__pycache__/interpreter.cpython-36.pyc\nscripts/lab5_test/__pycache__/state_table.cpython-36.pyc\nscripts/lab5_test/__pycache__/type.cpython-36.pyc\nscripts/lab5_test/client.py\nscripts/lab5_test/debugger.py\nscripts/lab5_test/instruction.py\nscripts/lab5_test/interpreter.py\nscripts/lab5_test/main.py\nscripts/lab5_test/state_table.py\nscripts/lab5_test/type.py\nscripts/register.py\nscripts/verify_lab5_1.py"
  },
  {
    "path": "D:/develops/git/github/py/cs224n_gpt",
    "branch": "edidada/part-2",
    "head": "625aa2261b5f364d25c1dd7afc84c0f9d136cfed",
    "status": "",
    "local_lab_branches": "edidada/part-1 bcf31386dc37d823dc6145812de7528569f8b55c\nedidada/part-2 625aa2261b5f364d25c1dd7afc84c0f9d136cfed",
    "scripts_and_workflows": ".github/workflows/lab-part-1.yml\n.github/workflows/lab-part-2.yml\nscripts/capacity_probe.py\nscripts/train_smoke.py"
  },
  {
    "path": "D:/develops/git/github/rust/rCore-Tutorial-v3",
    "branch": "edidada/lab",
    "head": "4a7db159128a526825cf4d41fabd8f74b95e53c8",
    "status": "",
    "local_lab_branches": "edidada/ch2-lab cec7a88cce7beaaf435a72cd5b769502b6860989\nedidada/ch3-lab ac610e3df58f0d340c051eecde1d10d9eaf3a347\nedidada/ch4-lab 1b95433d17ffb807726c7941c64412f4a9fab740\nedidada/ch5-lab 337cf7c50e14f3a988b051ee7805bfd948305b38\nedidada/ch6-lab 919496a65d82f7c2516668bf3c6abd26e92699f9\nedidada/ch7-lab 82bc685fc53fb95e22983725aa2b3e34db9cd508\nedidada/lab 4a7db159128a526825cf4d41fabd8f74b95e53c8",
    "scripts_and_workflows": ".github/workflows/doc-and-test.yml\n.github/workflows/lab.yml\nscripts/ci-build.sh\nscripts/ci-test.py"
  },
  {
    "path": "D:\\develops\\git\\github\\asm\\cs61c-fa26-proj2",
    "branch": "edidada/cs61c-labs",
    "head": "0e085da662f7d9296bd900749aa54e2a16723fb6",
    "status": "",
    "local_lab_branches": "edidada/cs61c-labs 0e085da662f7d9296bd900749aa54e2a16723fb6",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\c\\cs162-homework",
    "branch": "edidada/cs162-labs",
    "head": "29e02c39bd3ee6a11db4e5c1bf57e20b2d096194",
    "status": "",
    "local_lab_branches": "edidada/cs162-labs 29e02c39bd3ee6a11db4e5c1bf57e20b2d096194",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\c\\cs162-pintos",
    "branch": "edidada/cs162-labs",
    "head": "8baa8f6f9f5e3071b51b28c1a81f80150128af56",
    "status": "",
    "local_lab_branches": "edidada/cs162-labs 8baa8f6f9f5e3071b51b28c1a81f80150128af56",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\c\\cs61c-fa26-labs",
    "branch": "edidada/cs61c-labs",
    "head": "ae05a0313aad04ed688bb4fbd1aa7df3b8b38132",
    "status": "",
    "local_lab_branches": "edidada/cs61c-labs ae05a0313aad04ed688bb4fbd1aa7df3b8b38132",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\c\\cs61c-fa26-proj1",
    "branch": "edidada/cs61c-labs",
    "head": "83024ffe49b8ecf1f76ed2ec2c5db7d6fea5b88c",
    "status": "",
    "local_lab_branches": "edidada/cs61c-labs 83024ffe49b8ecf1f76ed2ec2c5db7d6fea5b88c",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\c\\csapp-student-handouts",
    "branch": "edidada/cachelab",
    "head": "d673fa50ad75b3b282b5326e788a526d307ef09f",
    "status": "",
    "local_lab_branches": "edidada/cachelab d673fa50ad75b3b282b5326e788a526d307ef09f\nedidada/csapp-student-handouts-labs 806b895a35bed94853a69ae290f7dd024b5d4fd3\nedidada/datalab e09a0ded1bbca56d40ef3414d40b72ede0a5fcfc",
    "scripts_and_workflows": ".github/workflows/cachelab.yml\n.github/workflows/datalab.yml\nscripts/run_cachelab.sh\nscripts/run_datalab.sh"
  },
  {
    "path": "D:\\develops\\git\\github\\c\\cse365-dojo",
    "branch": "edidada/cse365-labs",
    "head": "1f642bdc572a7a478652aec661e5ddadb3e4f89e",
    "status": "",
    "local_lab_branches": "edidada/cse365-labs 1f642bdc572a7a478652aec661e5ddadb3e4f89e",
    "scripts_and_workflows": ".github/workflows/build.yml\n.github/workflows/update.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\c\\cse466-program-security",
    "branch": "edidada/cse466-labs",
    "head": "f542d4d9df29517ba9cfce7985c8109055488114",
    "status": "",
    "local_lab_branches": "edidada/cse466-labs f542d4d9df29517ba9cfce7985c8109055488114",
    "scripts_and_workflows": ".github/workflows/update.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\c\\cse466-system-security",
    "branch": "edidada/cse466-labs",
    "head": "742c00a0271cb9d9f8479bbce31977b6e2672baa",
    "status": "",
    "local_lab_branches": "edidada/cse466-labs 742c00a0271cb9d9f8479bbce31977b6e2672baa",
    "scripts_and_workflows": ".github/workflows/update.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\c\\eth-ca-f26",
    "branch": "edidada/eth-ca-f26-labs",
    "head": "5d1ecc2fee2fc723fd2cda53390654cfeb6da9b8",
    "status": "",
    "local_lab_branches": "edidada/eth-ca-f26-labs 5d1ecc2fee2fc723fd2cda53390654cfeb6da9b8",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\c\\hit-oslab-starter",
    "branch": "edidada/hitos-labs",
    "head": "f604b8ee5fe416b180d37185c13498343465d55a",
    "status": "",
    "local_lab_branches": "edidada/hitos-labs f604b8ee5fe416b180d37185c13498343465d55a",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\c\\mit-xv6-labs-2026",
    "branch": "edidada/util",
    "head": "2b3c62b1e516c437193af25588f78f270e7fb607",
    "status": "",
    "local_lab_branches": "edidada/util 2b3c62b1e516c437193af25588f78f270e7fb607",
    "scripts_and_workflows": ".github/workflows/test.yml\n.github/workflows/util.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\c\\nju-os2026",
    "branch": "edidada/M1",
    "head": "426cfb2b7ff52598bbf4863f8ca38e38587e18cb",
    "status": "",
    "local_lab_branches": "edidada/M1 426cfb2b7ff52598bbf4863f8ca38e38587e18cb\nedidada/njuos-labs debc17aaff8046ca32f02ccc046ecabedb74cbb5",
    "scripts_and_workflows": ".github/workflows/M1.yml\nscripts/check_m1.py"
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\cs110-legacy-starters",
    "branch": "edidada/cs110-labs",
    "head": "cfb8b5e6de0c64023e00e4599382c11c0339779f",
    "status": "",
    "local_lab_branches": "edidada/cs110-labs cfb8b5e6de0c64023e00e4599382c11c0339779f",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\cs144-imp",
    "branch": "edidada/cs144-labs",
    "head": "837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5",
    "status": "",
    "local_lab_branches": "edidada/cs144-labs 837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5",
    "scripts_and_workflows": "scripts/lines-of-code\nscripts/make-parallel.sh\nscripts/tun.sh"
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\cs149-asst1",
    "branch": "edidada/cs149-labs",
    "head": "05e602d3445123eab76ae1d0f81c370c34441e13",
    "status": "",
    "local_lab_branches": "edidada/cs149-labs 05e602d3445123eab76ae1d0f81c370c34441e13",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\cs149-asst2",
    "branch": "edidada/cs149-labs",
    "head": "e2dfbb7b88144fd9e09dc4fdd9e16cd3afa367cf",
    "status": "",
    "local_lab_branches": "edidada/cs149-labs e2dfbb7b88144fd9e09dc4fdd9e16cd3afa367cf",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\cs149-asst3",
    "branch": "edidada/cs149-labs",
    "head": "43bf47221f471ecd9e947ad26c6c658ecd2a2130",
    "status": "",
    "local_lab_branches": "edidada/cs149-labs 43bf47221f471ecd9e947ad26c6c658ecd2a2130",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\cs346-redbase",
    "branch": "edidada/cs346-labs",
    "head": "2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048",
    "status": "",
    "local_lab_branches": "edidada/cs346-labs 2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\csdiy-bustub",
    "branch": "edidada/15445-labs",
    "head": "c0a5431985287e258a6f25f53d822f0d0d2e63e8",
    "status": "",
    "local_lab_branches": "edidada/15445-labs c0a5431985287e258a6f25f53d822f0d0d2e63e8",
    "scripts_and_workflows": ".github/workflows/cmake.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\csdiy-scotty3d",
    "branch": "edidada/15462-labs",
    "head": "2ec857968ce43e6e0330762aa72b1e53779ed4bb",
    "status": "",
    "local_lab_branches": "edidada/15462-labs 2ec857968ce43e6e0330762aa72b1e53779ed4bb",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\ecnu-tiger-compiler-26sp-lab5-2",
    "branch": "edidada/lab5-2",
    "head": "1e3ebb152c70c1fc8c92e664486557841c2ade6d",
    "status": "M CMakeLists.txt\n M src/tiger/output/outout.cc\n?? scripts/lab5_2_cases.json\n?? scripts/run_lab5_2_extended.py\n?? scripts/verify_lab5_1.py\n?? tests/",
    "local_lab_branches": "edidada/lab1 321ff89a49ca0eeae23f91dc47bc59406a2c18cf\nedidada/lab2 92d9910d9a77a84e67de379f9059e3e17b0a5e16\nedidada/lab3 653adeaad4af84f401c5b57558358b27d75edd04\nedidada/lab4 80fdfe2c03fd199274e6bfddc13390e165053cc9\nedidada/lab5-1 6f6bd440a590ccc8631c5ca51df03b15ee55408f\nedidada/lab5-2 1e3ebb152c70c1fc8c92e664486557841c2ade6d",
    "scripts_and_workflows": ".github/workflows/lab5-2.yml\nscripts/.grade.sh.swp\nscripts/grade.sh\nscripts/lab5_test/__pycache__/client.cpython-36.pyc\nscripts/lab5_test/__pycache__/client.cpython-38.pyc\nscripts/lab5_test/__pycache__/debugger.cpython-36.pyc\nscripts/lab5_test/__pycache__/debugger.cpython-38.pyc\nscripts/lab5_test/__pycache__/instruction.cpython-36.pyc\nscripts/lab5_test/__pycache__/instruction.cpython-38.pyc\nscripts/lab5_test/__pycache__/interpreter.cpython-36.pyc\nscripts/lab5_test/__pycache__/interpreter.cpython-38.pyc\nscripts/lab5_test/__pycache__/state_table.cpython-36.pyc\nscripts/lab5_test/__pycache__/state_table.cpython-38.pyc\nscripts/lab5_test/__pycache__/type.cpython-36.pyc\nscripts/lab5_test/__pycache__/type.cpython-38.pyc\nscripts/lab5_test/client.py\nscripts/lab5_test/debugger.py\nscripts/lab5_test/instruction.py\nscripts/lab5_test/interpreter.py\nscripts/lab5_test/main.py\nscripts/lab5_test/state_table.py\nscripts/lab5_test/type.py\nscripts/register.py\nscripts/verify_lab5_2.py"
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\games101-official-starters",
    "branch": "edidada/hw0",
    "head": "1b49a664f9066ebc1c3db2e0673396d1af2086d8",
    "status": "",
    "local_lab_branches": "edidada/games101-official-starters-labs 9d8f389aaab7217ac7cc78aec3409576b984f279\nedidada/hw0 1b49a664f9066ebc1c3db2e0673396d1af2086d8",
    "scripts_and_workflows": ".github/workflows/hw0.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\ustc-cg-2026",
    "branch": "edidada/ustc-cg-labs",
    "head": "504732e0764aaf3445670e6e578edc61ff9f08fa",
    "status": "",
    "local_lab_branches": "edidada/ustc-cg-labs 504732e0764aaf3445670e6e578edc61ff9f08fa",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\cpp\\ustc-compiler-warmup",
    "branch": "edidada/ustc-compilers-labs",
    "head": "dc43033f02a3286254efed7c5237bf2d5b0ca68c",
    "status": "",
    "local_lab_branches": "edidada/ustc-compilers-labs dc43033f02a3286254efed7c5237bf2d5b0ca68c",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\csharp\\games103-official",
    "branch": "edidada/games103-labs",
    "head": "a4e7e8a586568149cc75be1fc36baa8f216106ad",
    "status": "",
    "local_lab_branches": "edidada/games103-labs a4e7e8a586568149cc75be1fc36baa8f216106ad",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\go\\cs161-project2",
    "branch": "edidada/cs161-labs",
    "head": "496cb8fb5977e1c29dd444c707115ea86c3591a2",
    "status": "",
    "local_lab_branches": "edidada/cs161-labs 496cb8fb5977e1c29dd444c707115ea86c3591a2",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\go\\mit-65840-labs-2026",
    "branch": "edidada/mapreduce",
    "head": "513cac0aef010750fc74688da8a395974a83cf7a",
    "status": "",
    "local_lab_branches": "edidada/mapreduce 513cac0aef010750fc74688da8a395974a83cf7a",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\java\\caltech-cs122-nanodb-base",
    "branch": "edidada/challenge2",
    "head": "f23fe69731297bdc6bf197f8ec31570301dd3573",
    "status": "",
    "local_lab_branches": "edidada/challenge1 34da7072833d61e004ee0e7dfe5f4f34a80d8e30\nedidada/challenge2 f23fe69731297bdc6bf197f8ec31570301dd3573\nedidada/cs122-labs a584e359c73b77f1a09e85ca5262cf2bb2e9dc16\nedidada/hw1 e0a20e3e78100e96e6a1d27ba4b24928cd3fd4ce\nedidada/hw2 f3b9bb2af9f42f6bdd1fcebd88c76229c2bc05f3\nedidada/hw3 10e9f6903b65f41a338dc026dea70abda56335f9\nedidada/hw4 b73cbcab5629a32ce4d8440d53893db6b779a9d1\nedidada/hw5 dee0dded076e50b5f1177c818fbbbdaa9f6fea2d\nedidada/hw6 70ab1b9607549b7b064c7ece4f6f0bd30b4dd494\nedidada/hw7 de497d62eb477316be36de82bd257244bb0f1d9c",
    "scripts_and_workflows": ".github/workflows/challenge1.yml\n.github/workflows/challenge2.yml\n.github/workflows/hw1.yml\n.github/workflows/hw2.yml\n.github/workflows/hw3.yml\n.github/workflows/hw4.yml\n.github/workflows/hw5.yml\n.github/workflows/hw6.yml\n.github/workflows/hw7.yml\n.github/workflows/starter-build.yml\nscripts/Challenge1.java\nscripts/Challenge2Query.java\nscripts/Hw1Benchmark.java\nscripts/Hw3Experiments.java\nscripts/challenge1-input-manifest.json\nscripts/challenge1.py\nscripts/challenge2_matrix.py\nscripts/challenge2_oracle.py\nscripts/hw1_performance.py\nscripts/hw3_experiments.py\nscripts/hw4_experiments.py\nscripts/instantiate_tpch_queries.py\nscripts/verify_tpch_queries.py"
  },
  {
    "path": "D:\\develops\\git\\github\\java\\cs186-fa26-proj0",
    "branch": "edidada/cs186-labs",
    "head": "63c9c1bee338f41c5f077a5a9b09bad1234cf10d",
    "status": "",
    "local_lab_branches": "edidada/cs186-labs 63c9c1bee338f41c5f077a5a9b09bad1234cf10d",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\java\\cs186-fa26-rookiedb",
    "branch": "edidada/cs186-labs",
    "head": "dca2c0ad022da280118a6e58bbf3a38d28e3d18f",
    "status": "",
    "local_lab_branches": "edidada/cs186-labs dca2c0ad022da280118a6e58bbf3a38d28e3d18f",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\java\\cs61b-fa26",
    "branch": "edidada/proj1",
    "head": "ee62670ca4d1fa4b6bf32e8b545ae6df0e0909f9",
    "status": "",
    "local_lab_branches": "edidada/cs61b-labs b428f862f54f2a52b8aa48285a0b018e6bc21ac2\nedidada/lab02 957e6e4e90c81b42f1ce5561e4fbe7cfe73549c3\nedidada/lab03 1895466a4302f36a4c9708d20bfc20e9bfaf30ef\nedidada/lab05 ed0b04207f834a9fc1775b1242ae5cb285d8df13\nedidada/lab06 779ce04a7e4663a5afa81d64094e025e856028eb\nedidada/lab07 9910ac2bf11747e2a96ce4ea6dbcec84ec93414c\nedidada/lab09 b178229e0f760400bdfa68705e94397ee3155147\nedidada/lab10 b1d9ab59b89cc5339daf6771e3bce60bd4c8931d\nedidada/proj1 ee62670ca4d1fa4b6bf32e8b545ae6df0e0909f9",
    "scripts_and_workflows": ".github/workflows/lab02.yml\n.github/workflows/lab03.yml\n.github/workflows/lab05.yml\n.github/workflows/lab06.yml\n.github/workflows/lab07.yml\n.github/workflows/lab09.yml\n.github/workflows/lab10.yml\n.github/workflows/proj1.yml\nscripts/check_expected_failure.py\nscripts/setup_dependencies.py\nscripts/smoke_graph.py"
  },
  {
    "path": "D:\\develops\\git\\github\\java\\csdiy-tai-e",
    "branch": "edidada/nju-softwareanalysis-labs",
    "head": "407994d1efae8d31d844791057bb071b43693438",
    "status": "",
    "local_lab_branches": "edidada/nju-softwareanalysis-labs 407994d1efae8d31d844791057bb071b43693438",
    "scripts_and_workflows": ".github/workflows/checkstyle.yml\n.github/workflows/cla.yml\n.github/workflows/release.yml\n.github/workflows/test.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\java\\pku-sa-2020",
    "branch": "edidada/pku-softwareanalysis-labs",
    "head": "34c1b08514488eebdf8f8675939fa5a0c41ca655",
    "status": "",
    "local_lab_branches": "edidada/pku-softwareanalysis-labs 34c1b08514488eebdf8f8675939fa5a0c41ca655",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\java\\princeton-algorithms-starters",
    "branch": "edidada/hello",
    "head": "e3afe8628bd0cf29c87d900900a64534b31636de",
    "status": "",
    "local_lab_branches": "edidada/8puzzle af60bba4a48765ec1561627549d96a2b04c3afe4\nedidada/baseball abb0a000d464e951a8a5aeb93d332afe67f3a062\nedidada/boggle 08693200989716f0a1622349afea4dfcf328e58c\nedidada/burrows 894203383ac60ea1c2565bc8f3391a3313d86408\nedidada/collinear dc2c3ee082a178f17923c8074bc78419f183fcb0\nedidada/hello e3afe8628bd0cf29c87d900900a64534b31636de\nedidada/kdtree 60be106ed24d20a0e75e69bd64c981b7486d1e7a\nedidada/percolation 6fada68c650693363f1108ea2584196bea21365f\nedidada/princeton-algorithms-starters-labs 57751bef77db4c2385b466623449824d5753fb5a\nedidada/queues b1b495f6f6e0905dfc220697f86266d60a685a14\nedidada/seam c7ae24259f8ace29c126f64507b6178828eeb444\nedidada/wordnet c993401d40470dbf4283faf313334746c63b1ee1",
    "scripts_and_workflows": ".github/workflows/8puzzle.yml\n.github/workflows/baseball.yml\n.github/workflows/boggle.yml\n.github/workflows/burrows.yml\n.github/workflows/collinear.yml\n.github/workflows/hello.yml\n.github/workflows/kdtree.yml\n.github/workflows/percolation.yml\n.github/workflows/queues.yml\n.github/workflows/seam.yml\n.github/workflows/wordnet.yml\nscripts/check_burrows.py\nscripts/check_hello.py\nscripts/check_permutation.py"
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs142-s23-starters",
    "branch": "edidada/project2",
    "head": "526c9425fb7f25104950cfb974d4c6f7b07e90ea",
    "status": "",
    "local_lab_branches": "edidada/cs142-s23-starters-labs 5599afe68cf308ac2238fcdbe06deec21f9bc7e7\nedidada/project2 526c9425fb7f25104950cfb974d4c6f7b07e90ea",
    "scripts_and_workflows": ".github/workflows/project2.yml\nscripts/project2-oracle.cjs"
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw0",
    "branch": "edidada/cs571-labs",
    "head": "44abc5f8f99b61765c1331cf85038e7b4790a980",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 44abc5f8f99b61765c1331cf85038e7b4790a980",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw1",
    "branch": "edidada/cs571-labs",
    "head": "8579be1a3e194c24c9b316fffdf621f77caecea7",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 8579be1a3e194c24c9b316fffdf621f77caecea7",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw10",
    "branch": "edidada/cs571-labs",
    "head": "e150dff648337f4a72313b5b23b929e915890f55",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs e150dff648337f4a72313b5b23b929e915890f55",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw11",
    "branch": "edidada/cs571-labs",
    "head": "b4f8587cb3c23738aea91c70ecbb76155d06116a",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs b4f8587cb3c23738aea91c70ecbb76155d06116a",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw2",
    "branch": "edidada/cs571-labs",
    "head": "0ba449979dae22f242e890450e1dd02d9ace8439",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 0ba449979dae22f242e890450e1dd02d9ace8439",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw3",
    "branch": "edidada/cs571-labs",
    "head": "b3c64dd65b1272b27398004f01e9dcaa64ee15fc",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs b3c64dd65b1272b27398004f01e9dcaa64ee15fc",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw4",
    "branch": "edidada/cs571-labs",
    "head": "bba8c9f62f2ae2278a2776aa27812908751af1f7",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs bba8c9f62f2ae2278a2776aa27812908751af1f7",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw5",
    "branch": "edidada/cs571-labs",
    "head": "264f607707ee0c23f35a62dc7619f4ad7ae4d241",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 264f607707ee0c23f35a62dc7619f4ad7ae4d241",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw6",
    "branch": "edidada/cs571-labs",
    "head": "93e95fe5ba36c5a01e0402e4ffb62254b6f027d4",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 93e95fe5ba36c5a01e0402e4ffb62254b6f027d4",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw7",
    "branch": "edidada/cs571-labs",
    "head": "433f8b498013c49347b74b22c9ff52af43787d0a",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 433f8b498013c49347b74b22c9ff52af43787d0a",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw8",
    "branch": "edidada/cs571-labs",
    "head": "5cd10d1097453d3696a2016593a073885faf4250",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 5cd10d1097453d3696a2016593a073885faf4250",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\cs571-s26-hw9",
    "branch": "edidada/cs571-labs",
    "head": "308b2e8dbc222293faaab4152ca9e23bcc06f6d8",
    "status": "",
    "local_lab_branches": "edidada/cs571-labs 308b2e8dbc222293faaab4152ca9e23bcc06f6d8",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\fullstack-routed-anecdotes",
    "branch": "edidada/fullstackopen-labs",
    "head": "cd4b46748ee2aff75fe7bbba6c5937be142a72e3",
    "status": "",
    "local_lab_branches": "edidada/fullstackopen-labs cd4b46748ee2aff75fe7bbba6c5937be142a72e3",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\games202-official-starters",
    "branch": "edidada/hw0",
    "head": "1885d5f646c84630b78c00ebb724ae8016a918e6",
    "status": "",
    "local_lab_branches": "edidada/games202-official-starters-labs 127ee7962255bfb6108440e8ad5c48993b2e9cda\nedidada/hw0 1885d5f646c84630b78c00ebb724ae8016a918e6",
    "scripts_and_workflows": ".github/workflows/hw0.yml\nscripts/check_hw0.py"
  },
  {
    "path": "D:\\develops\\git\\github\\js\\mit-weblab-catbook",
    "branch": "edidada/mitweb-labs",
    "head": "2f62790ecc5feaf97600e94338ba3807982cdbd6",
    "status": "",
    "local_lab_branches": "edidada/mitweb-labs 2f62790ecc5feaf97600e94338ba3807982cdbd6",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\js\\mit-weblab-skeleton",
    "branch": "edidada/mitweb-labs",
    "head": "89144b72ba5369da1edc5677eeb74dd4d7cec448",
    "status": "",
    "local_lab_branches": "edidada/mitweb-labs 89144b72ba5369da1edc5677eeb74dd4d7cec448",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\langnote",
    "branch": "master",
    "head": "87d036a4e2d9017702b2794c33050f0fd6f50621",
    "status": "?? bigdata/Apex.md\n?? \"book/Doris\\346\\237\\245\\350\\257\\242\\344\\274\\230\\345\\214\\226\\344\\270\\216\\346\\211\\247\\350\\241\\214\\350\\256\\241\\345\\210\\222.md\"\n?? book/Inside_SQL_Server_2005_Query_Tuning.md\n?? \"book/MySQL\\345\\206\\205\\346\\240\\270\\350\\256\\276\\350\\256\\241\\344\\270\\216\\345\\256\\236\\347\\216\\260.md\"\n?? \"book/OLAP\\345\\274\\225\\346\\223\\216\\345\\272\\225\\345\\261\\202\\345\\216\\237\\347\\220\\206\\344\\270\\216\\350\\256\\276\\350\\256\\241\\345\\256\\236\\350\\267\\265.md\"\n?? \"book/OceanBase\\346\\225\\260\\346\\215\\256\\345\\272\\223\\346\\211\\247\\350\\241\\214\\350\\256\\241\\345\\210\\222\\347\\254\\224\\350\\256\\260.md\"\n?? \"book/Oracle_Database_12c\\346\\200\\247\\350\\203\\275\\344\\274\\230\\345\\214\\226\\346\\224\\273\\347\\225\\245.md\"\n?? \"book/PostgreSQL\\344\\277\\256\\347\\202\\274\\344\\271\\213\\351\\201\\223\\344\\273\\216\\345\\260\\217\\345\\267\\245\\345\\210\\260\\344\\270\\223\\345\\256\\2662.md\"\n?? \"book/PostgreSQL\\346\\212\\200\\346\\234\\257\\345\\206\\205\\345\\271\\225\\344\\272\\213\\345\\212\\241\\345\\244\\204\\347\\220\\206\\346\\267\\261\\345\\272\\246\\346\\216\\242\\347\\264\\242.md\"\n?? \"book/Spark_SQL\\345\\206\\205\\346\\240\\270\\345\\211\\226\\346\\236\\220.md\"\n?? \"book/\\345\\210\\206\\345\\270\\203\\345\\274\\217\\346\\225\\260\\346\\215\\256\\345\\272\\223TiDB\\345\\216\\237\\347\\220\\206\\344\\274\\230\\345\\214\\226\\344\\270\\216\\346\\236\\266\\346\\236\\204\\350\\256\\276\\350\\256\\241.md\"\n?? \"book/\\345\\244\\247\\346\\225\\260\\346\\215\\256SQL\\344\\274\\230\\345\\214\\226\\345\\216\\237\\347\\220\\206\\344\\270\\216\\345\\256\\236\\350\\267\\265.md\"\n?? \"book/\\346\\225\\260\\346\\215\\256\\345\\272\\223\\347\\263\\273\\347\\273\\237\\345\\256\\236\\347\\216\\260\\345\\216\\237\\344\\271\\246\\347\\254\\2542\\347\\211\\210.md\"\n?? \"book/\\346\\225\\260\\346\\215\\256\\345\\272\\223\\347\\263\\273\\347\\273\\237\\346\\246\\202\\345\\277\\265\\345\\216\\237\\344\\271\\246\\347\\254\\2547\\347\\211\\210.md\"\n?? shell/yanki.md",
    "local_lab_branches": "",
    "scripts_and_workflows": ".github/workflows/courses-build.yml\n.github/workflows/csdiy-catalog.yml\nscripts/csdiy/audit_pages.py\nscripts/csdiy/bootstrap.py\nscripts/csdiy/catalog.py\nscripts/csdiy/cs142-public-archives.json\nscripts/csdiy/eth-2026-archives.json\nscripts/csdiy/games-official-archives.json\nscripts/csdiy/import_archives.py\nscripts/csdiy/import_ntu_notebooks.py\nscripts/csdiy/mirror_git.py\nscripts/csdiy/mit-65940-f26-notebooks.json\nscripts/csdiy/ntu-2026-notebooks.json\nscripts/csdiy/princeton-official-archives.json\nscripts/csdiy/refresh_sources.py\nscripts/csdiy/render_catalog.py\nscripts/csdiy/selected_sources.json\nscripts/csdiy/validate_catalog.py\nscripts/generate_note_summaries.sh"
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs149-asst4-trainium2",
    "branch": "edidada/cs149-labs",
    "head": "67a1f8bf24db0f12e8b95aaf13758b512d5e4b7d",
    "status": "",
    "local_lab_branches": "edidada/cs149-labs 67a1f8bf24db0f12e8b95aaf13758b512d5e4b7d",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs149-asst5-kernels",
    "branch": "edidada/cs149-labs",
    "head": "4ad471ed37259c2ece30633fbb1af65d9279bc1a",
    "status": "",
    "local_lab_branches": "edidada/cs149-labs 4ad471ed37259c2ece30633fbb1af65d9279bc1a",
    "scripts_and_workflows": ".github/workflows/build.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs168-routing",
    "branch": "edidada/cs168-labs",
    "head": "805f5ff89e349f7e87719698feb1e23860ba41c8",
    "status": "",
    "local_lab_branches": "edidada/cs168-labs 805f5ff89e349f7e87719698feb1e23860ba41c8",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs168-traceroute",
    "branch": "edidada/cs168-labs",
    "head": "cc5b943cd4688063e65572a9518c873b5c03e84f",
    "status": "",
    "local_lab_branches": "edidada/cs168-labs cc5b943cd4688063e65572a9518c873b5c03e84f",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs168-transport",
    "branch": "edidada/cs168-labs",
    "head": "c8ee8c3c5975492e8e40350c446d8d1bca01c46f",
    "status": "",
    "local_lab_branches": "edidada/cs168-labs c8ee8c3c5975492e8e40350c446d8d1bca01c46f",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs170-fa26-coding",
    "branch": "edidada/cs170-labs",
    "head": "6e58acaee90a6a325b8686ce5cedb35f2e6d6020",
    "status": "",
    "local_lab_branches": "edidada/cs170-labs 6e58acaee90a6a325b8686ce5cedb35f2e6d6020",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs186-fa26-proj1",
    "branch": "edidada/cs186-labs",
    "head": "4e0bd7ef475cdeb58ea18ce4e623ddf88067717c",
    "status": "",
    "local_lab_branches": "edidada/cs186-labs 4e0bd7ef475cdeb58ea18ce4e623ddf88067717c",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs188-fa26",
    "branch": "edidada/proj5",
    "head": "37bae83b1c7597c4bb0397e382568263e62c2c21",
    "status": "",
    "local_lab_branches": "edidada/cs188-fa26-labs fd1318089fa62fdd8638e7524061609df12e9698\nedidada/proj0 1d83cc64eabaf0ce899f13c6805fe43e5fbbceea\nedidada/proj1 2066be23ea9ed607ac86237fa72d66a4c6c75cb2\nedidada/proj2 6b7ae605b9403f3e2d155bd15c517cf5214de6e2\nedidada/proj3 e8abae214fda556abc5f3e0200f9872b8a0ec7ce\nedidada/proj4 e988241db21e6dc8c5b4bbabafb8888430c2256d\nedidada/proj5 37bae83b1c7597c4bb0397e382568263e62c2c21",
    "scripts_and_workflows": ".github/workflows/proj0.yml\n.github/workflows/proj1.yml\n.github/workflows/proj2.yml\n.github/workflows/proj3.yml\n.github/workflows/proj4.yml\n.github/workflows/proj5.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs189-fa26",
    "branch": "edidada/cs189-labs",
    "head": "235cc19447ee876eaf0353b0c24c9ce574978d44",
    "status": "",
    "local_lab_branches": "edidada/cs189-labs 235cc19447ee876eaf0353b0c24c9ce574978d44",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs224n-w26",
    "branch": "edidada/cs224n-w26-labs",
    "head": "cf16c607e71e9b7eb159773ba951737d028e37af",
    "status": "",
    "local_lab_branches": "edidada/cs224n-w26-labs cf16c607e71e9b7eb159773ba951737d028e37af",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs224n_gpt",
    "branch": "edidada/part-2",
    "head": "625aa2261b5f364d25c1dd7afc84c0f9d136cfed",
    "status": "",
    "local_lab_branches": "edidada/part-1 bcf31386dc37d823dc6145812de7528569f8b55c\nedidada/part-2 625aa2261b5f364d25c1dd7afc84c0f9d136cfed",
    "scripts_and_workflows": ".github/workflows/lab-part-1.yml\n.github/workflows/lab-part-2.yml\nscripts/capacity_probe.py\nscripts/train_smoke.py"
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs224w-f26-templates",
    "branch": "edidada/cs224w-f26-templates-labs",
    "head": "1293077cd2a36018d53d033d473ebd7654ffa08f",
    "status": "",
    "local_lab_branches": "edidada/cs224w-f26-templates-labs 1293077cd2a36018d53d033d473ebd7654ffa08f",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs231n-2026",
    "branch": "edidada/cs231n-2026-labs",
    "head": "8a8ab5b2cfcc9667495390abb110f50d20987a5d",
    "status": "",
    "local_lab_branches": "edidada/cs231n-2026-labs 8a8ab5b2cfcc9667495390abb110f50d20987a5d",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs242-f19-assignments",
    "branch": "edidada/cs242-labs",
    "head": "97ac450ca8a171b25d4c47cfc54457155e287416",
    "status": "",
    "local_lab_branches": "edidada/cs242-labs 97ac450ca8a171b25d4c47cfc54457155e287416",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs285-spring2026",
    "branch": "edidada/cs285-labs",
    "head": "59e40fc035374fd9b29195a4c3bef02690b515b5",
    "status": "",
    "local_lab_branches": "edidada/cs285-labs 59e40fc035374fd9b29195a4c3bef02690b515b5",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cs50ai-projects",
    "branch": "edidada/cs50ai-labs",
    "head": "bc75a421f2e9b13d7e6c1e63dafccea2bc0b8dd2",
    "status": "",
    "local_lab_branches": "edidada/cs50ai-labs bc75a421f2e9b13d7e6c1e63dafccea2bc0b8dd2",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\csdiy-noisepage-pilot",
    "branch": "edidada/15799-labs",
    "head": "0be6b9b52fe4fdddd1ff5cfd9cd13b04a37c348f",
    "status": "",
    "local_lab_branches": "edidada/15799-labs 0be6b9b52fe4fdddd1ff5cfd9cd13b04a37c348f",
    "scripts_and_workflows": ".github/workflows/ci.yaml"
  },
  {
    "path": "D:\\develops\\git\\github\\py\\cse234-w25-pa",
    "branch": "edidada/cse234-labs",
    "head": "f2637b92c8e87f2b58cdf7cff97324429c4395cd",
    "status": "",
    "local_lab_branches": "edidada/cse234-labs f2637b92c8e87f2b58cdf7cff97324429c4395cd",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\data100-fa26",
    "branch": "edidada/data100-labs",
    "head": "492dcad6956b05a2b75fe15a217963d0f6237a3d",
    "status": "",
    "local_lab_branches": "edidada/data100-labs 492dcad6956b05a2b75fe15a217963d0f6237a3d",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\dlsys-hw0",
    "branch": "edidada/cmu10-414-labs",
    "head": "64862053e2d82ca465307a76b25ef0bd30dd08fb",
    "status": "",
    "local_lab_branches": "edidada/cmu10-414-labs 64862053e2d82ca465307a76b25ef0bd30dd08fb",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\dlsys-hw1",
    "branch": "edidada/cmu10-414-labs",
    "head": "aef53fc0a64652fb280a392d9194ee70d14d093a",
    "status": "",
    "local_lab_branches": "edidada/cmu10-414-labs aef53fc0a64652fb280a392d9194ee70d14d093a",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\dlsys-hw2",
    "branch": "edidada/cmu10-414-labs",
    "head": "efd456b97e22fd3ce49d338bad1249a104147816",
    "status": "",
    "local_lab_branches": "edidada/cmu10-414-labs efd456b97e22fd3ce49d338bad1249a104147816",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\dlsys-hw3",
    "branch": "edidada/cmu10-414-labs",
    "head": "b8e8825b983e7f0ef494d978a1e272406b482b72",
    "status": "",
    "local_lab_branches": "edidada/cmu10-414-labs b8e8825b983e7f0ef494d978a1e272406b482b72",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\dlsys-hw4",
    "branch": "edidada/cmu10-414-labs",
    "head": "f12d0b734e3663c8ceb63c4ade615bfd9e9f87af",
    "status": "",
    "local_lab_branches": "edidada/cmu10-414-labs f12d0b734e3663c8ceb63c4ade615bfd9e9f87af",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\kurose-ross-official-labs",
    "branch": "edidada/rdt-alternating-bit",
    "head": "44cca367424f8c1172e5eb568679e3df2d5e7e87",
    "status": "",
    "local_lab_branches": "edidada/kurose-ross-official-labs-labs 8ba07c6f7204e78580e307672a25c421bd73a1e3\nedidada/rdt-alternating-bit 44cca367424f8c1172e5eb568679e3df2d5e7e87",
    "scripts_and_workflows": ".github/workflows/rdt-alternating-bit.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mit-6006-s20",
    "branch": "edidada/ps7-programming",
    "head": "32571d7e64439e66f3b1af399c5ce0701efe06ca",
    "status": "",
    "local_lab_branches": "edidada/mit-6006-s20-labs 57548becb46993d5d4047041b7196ce1622a3ade\nedidada/ps0-programming a9064af478451310f5afdb5c36fec9fbd3dbf004\nedidada/ps1-programming 5aa5403af235d1142fe377c972f82fd63378a6bb\nedidada/ps2-programming dedb2dcf34a4053aac32297189666dd72f7b1a44\nedidada/ps3-programming 59e040a4469e0800bca1b48bad88d7faee4d7d17\nedidada/ps4-programming 8c3bdca37e644a82b6ea6065e8f5c6f78b46cb6d\nedidada/ps5-programming 1b8975922ecb0cfbf4b80f08d8413cd055282e37\nedidada/ps6-programming 9eb9ed9c05144ca03f7270ba51d448043c6bf636\nedidada/ps7-programming 32571d7e64439e66f3b1af399c5ce0701efe06ca",
    "scripts_and_workflows": ".github/workflows/ps0-programming.yml\n.github/workflows/ps1-programming.yml\n.github/workflows/ps2-programming.yml\n.github/workflows/ps3-programming.yml\n.github/workflows/ps4-programming.yml\n.github/workflows/ps5-programming.yml\n.github/workflows/ps6-programming.yml\n.github/workflows/ps7-programming.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mit-61600-labs",
    "branch": "edidada/mit6-1600-labs",
    "head": "5fb58c67d0316ffdfcc2ea57b94487941f49f67a",
    "status": "",
    "local_lab_branches": "edidada/mit6-1600-labs 5fb58c67d0316ffdfcc2ea57b94487941f49f67a",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mit-6566-lab-2026",
    "branch": "edidada/mit6-858-labs",
    "head": "648886fdffe39f600af8a7d383e652d565491853",
    "status": "",
    "local_lab_branches": "edidada/mit6-858-labs 648886fdffe39f600af8a7d383e652d565491853",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mit-65940-f26-lab1",
    "branch": "edidada/mit-65940-f26-lab1-labs",
    "head": "794daf83727b48623829120bbde5b0b6e3b18918",
    "status": "",
    "local_lab_branches": "edidada/mit-65940-f26-lab1-labs 794daf83727b48623829120bbde5b0b6e3b18918",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mit-65940-f26-notebooks",
    "branch": "edidada/mit-65940-f26-notebooks-labs",
    "head": "6cc71789b982c8f21802c862df6f69936941c171",
    "status": "",
    "local_lab_branches": "edidada/mit-65940-f26-notebooks-labs 6cc71789b982c8f21802c862df6f69936941c171",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mit-6s184-diffusion-labs",
    "branch": "edidada/mit6-s184-labs",
    "head": "0a9f2e35fae086510d9d507f024abdcf4511ec74",
    "status": "",
    "local_lab_branches": "edidada/mit6-s184-labs 0a9f2e35fae086510d9d507f024abdcf4511ec74",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mlc-notebooks",
    "branch": "edidada/mlc-labs",
    "head": "ce3d8d3aff45a728ea6a50d4acd38ad75fef3749",
    "status": "",
    "local_lab_branches": "edidada/mlc-labs ce3d8d3aff45a728ea6a50d4acd38ad75fef3749",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mlsys-assignment1",
    "branch": "edidada/cmu15-442-labs",
    "head": "27a402e6cd6218a3c5272c78f32ad97a693d2171",
    "status": "",
    "local_lab_branches": "edidada/cmu15-442-labs 27a402e6cd6218a3c5272c78f32ad97a693d2171",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mlsys-assignment2",
    "branch": "edidada/cmu15-442-labs",
    "head": "730507edb09afe78add4d9a8c1ca10009a141478",
    "status": "",
    "local_lab_branches": "edidada/cmu15-442-labs 730507edb09afe78add4d9a8c1ca10009a141478",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mlsys-distributed-training",
    "branch": "edidada/cmu15-442-labs",
    "head": "d83f14785b70628e494526a11892f52c7b4475d8",
    "status": "",
    "local_lab_branches": "edidada/cmu15-442-labs d83f14785b70628e494526a11892f52c7b4475d8",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\mlsys-tirx-gemm",
    "branch": "edidada/cmu15-442-labs",
    "head": "e806610949b3efa8835704c85eaf15a8f446b14f",
    "status": "",
    "local_lab_branches": "edidada/cmu15-442-labs e806610949b3efa8835704c85eaf15a8f446b14f",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\nn-zero-to-hero",
    "branch": "edidada/neuralnets-zerotohero-labs",
    "head": "73c3fcc741f0ec104ca850b1fb0df90e7e8d4cde",
    "status": "",
    "local_lab_branches": "edidada/neuralnets-zerotohero-labs 73c3fcc741f0ec104ca850b1fb0df90e7e8d4cde",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\ntu-ml-2026",
    "branch": "edidada/ntu-ml-2026-labs",
    "head": "6abb6efec0e60435e3d758a8dfa5afe15f1d3ce2",
    "status": "",
    "local_lab_branches": "edidada/ntu-ml-2026-labs 6abb6efec0e60435e3d758a8dfa5afe15f1d3ce2",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\nyu-dlsp21",
    "branch": "edidada/nyu-dlsp21-labs",
    "head": "814e5a5382d3d414b6af02897ab7ea2a8842ccbb",
    "status": "",
    "local_lab_branches": "edidada/nyu-dlsp21-labs 814e5a5382d3d414b6af02897ab7ea2a8842ccbb",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\py\\seed-labs",
    "branch": "edidada/seedlabs-labs",
    "head": "8422b931e8e6d9fa71980bdb8a9d525ed231863f",
    "status": "",
    "local_lab_branches": "edidada/seedlabs-labs 8422b931e8e6d9fa71980bdb8a9d525ed231863f",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-activerecord-practice",
    "branch": "edidada/cs169-labs",
    "head": "d0c11bc6ff46198b5aa7727d91cea0d614dd7c92",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs d0c11bc6ff46198b5aa7727d91cea0d614dd7c92",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-agile-iterations",
    "branch": "edidada/cs169-labs",
    "head": "d7099192cddf98b49cb3d54b76678f3c94e3a046",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs d7099192cddf98b49cb3d54b76678f3c94e3a046",
    "scripts_and_workflows": ".github/workflows/linters.yml\n.github/workflows/specs.yml"
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-bdd-cucumber",
    "branch": "edidada/cs169-labs",
    "head": "3ce09623d15f6e034469ef6c7321c518b7615bbf",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs 3ce09623d15f6e034469ef6c7321c518b7615bbf",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-bdd-new-feature",
    "branch": "edidada/cs169-labs",
    "head": "276700938a777c6e3f8f99c5ef5a0f148b0a9819",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs 276700938a777c6e3f8f99c5ef5a0f148b0a9819",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-http-intro",
    "branch": "edidada/cs169-labs",
    "head": "4c3dcb7c426e7a7feec57d53562d6c31da84d59a",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs 4c3dcb7c426e7a7feec57d53562d6c31da84d59a",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-rails-intro",
    "branch": "edidada/cs169-labs",
    "head": "ea2b3917ae610de5f0d92ee0601e78f1b1141646",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs ea2b3917ae610de5f0d92ee0601e78f1b1141646",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-rspec-rails-intro",
    "branch": "edidada/cs169-labs",
    "head": "b7a7e309af476f558a5f1e25edeaf013e02721df",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs b7a7e309af476f558a5f1e25edeaf013e02721df",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-ruby-intro",
    "branch": "edidada/cs169-labs",
    "head": "fbccbea61a4324d15f92ccf193e8ee8345ad93fa",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs fbccbea61a4324d15f92ccf193e8ee8345ad93fa",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\ruby\\cs169-hw-sinatra-saas-wordguesser",
    "branch": "edidada/cs169-labs",
    "head": "d79acdb98f30af63e2592b3f1eaa29b502853302",
    "status": "",
    "local_lab_branches": "edidada/cs169-labs d79acdb98f30af63e2592b3f1eaa29b502853302",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\rust\\kaist-cs420",
    "branch": "edidada/cs420-labs",
    "head": "13bf5c78363c3579191fd713cbacd3d31e1671b5",
    "status": "",
    "local_lab_branches": "edidada/cs420-labs 13bf5c78363c3579191fd713cbacd3d31e1671b5",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\rust\\kaist-kecc",
    "branch": "edidada/cs420-labs",
    "head": "1aa18bce300b40a213c540988a4c4234d73244cb",
    "status": "",
    "local_lab_branches": "edidada/cs420-labs 1aa18bce300b40a213c540988a4c4234d73244cb",
    "scripts_and_workflows": ".github/workflows/rustdoc.yaml\nscripts/grade-all.sh\nscripts/grade-asmgen-small.sh\nscripts/grade-asmgen.sh\nscripts/grade-deadcode.sh\nscripts/grade-gvn.sh\nscripts/grade-irgen-small.sh\nscripts/grade-irgen.sh\nscripts/grade-mem2reg.sh\nscripts/grade-simplify_cfg.sh\nscripts/grade-write_c.sh\nscripts/make-submissions.sh"
  },
  {
    "path": "D:\\develops\\git\\github\\rust\\pku-sysy-rust",
    "branch": "edidada/lv1-main",
    "head": "d9d9d40e4d69d728ae3d28fbc8a7dd17eb750595",
    "status": "",
    "local_lab_branches": "edidada/lv1-main d9d9d40e4d69d728ae3d28fbc8a7dd17eb750595\nedidada/pku-compilers-labs 17bb0febbbf83f4d15b3e6466d658bde88f223c4",
    "scripts_and_workflows": ".github/workflows/lv1-main.yml\nscripts/check_cli.py"
  },
  {
    "path": "D:\\develops\\git\\github\\verilog\\cs61c-fa26-proj3",
    "branch": "edidada/cs61c-labs",
    "head": "bfa1b947d2012229c93d3702d691987112730783",
    "status": "",
    "local_lab_branches": "edidada/cs61c-labs bfa1b947d2012229c93d3702d691987112730783",
    "scripts_and_workflows": ""
  },
  {
    "path": "D:\\develops\\git\\github\\verilog\\eth-ddca-s26",
    "branch": "edidada/lab7-mips",
    "head": "a71004ae2d5bddc56be7b8b2d85d924376c8eb55",
    "status": "",
    "local_lab_branches": "edidada/eth-ddca-s26-labs 11b93afb5cdd1a09b55f483dd739a2bda2e4a982\nedidada/lab6-alu 195a7ffa6a2fa7b3e76d3531e3d4160df41c6530\nedidada/lab7-mips a71004ae2d5bddc56be7b8b2d85d924376c8eb55",
    "scripts_and_workflows": ".github/workflows/lab6-alu.yml\n.github/workflows/lab7-mips.yml\nscripts/check_lab7.py\nscripts/lab6_vectors.py"
  },
  {
    "path": "D:\\develops\\git\\github\\verilog\\nand2tetris-projects",
    "branch": "edidada/project11",
    "head": "8c7bdcac1ddcb96ade280375e6f4221ace25eb3e",
    "status": "",
    "local_lab_branches": "edidada/n2t-labs 5bd2184edfd4945ff8a28eb0b237c12cdbe9e498\nedidada/project01 05da9f84d1ff1a68d37dfb81275dc12b86b9deb9\nedidada/project02 940c403be1aed6cfdb2c98ba534e8f910815f806\nedidada/project03 d566068a031ba55a39a9c4bb48e59465e5fe1da7\nedidada/project04 9bffa4365bcc105e5920857d238777a9af9f1d68\nedidada/project05 dad0e4ffc793622d415fd8772614137323b1720e\nedidada/project06 d47d44d7d5e0a5897a3e352aa60ba50e53a88fcd\nedidada/project07 e11dd736f635877bd2160d4f71420c9ecd3da317\nedidada/project08 1e079e00f9f3fa60d71d75f1da2f883e3d73ad80\nedidada/project10 cb2020c911eb7c5304b24a8f33f0aa9a1bc496fc\nedidada/project11 8c7bdcac1ddcb96ade280375e6f4221ace25eb3e",
    "scripts_and_workflows": ".github/workflows/project01.yml\n.github/workflows/project02.yml\n.github/workflows/project03.yml\n.github/workflows/project04.yml\n.github/workflows/project05.yml\n.github/workflows/project06.yml\n.github/workflows/project07.yml\n.github/workflows/project08.yml\n.github/workflows/project10.yml\n.github/workflows/project11.yml\n.github/workflows/release.yml\nscripts/prepare_compiler_integration.py\nscripts/prepare_memory_headless.py\nscripts/prepare_vm_overflow.py\nscripts/run_project01.sh\nscripts/run_project04.sh\nscripts/run_project07.sh\nscripts/run_project08.sh\nscripts/run_project11.sh"
  }
]
```

临时只读交接核查脚本 D:/temp/csdiy_handoff_remote.py，以及此次导出脚本 D:/temp/write_csdiy_todo.py 不属于实验实现；它们的关键产物（远端快照/本文）已内嵌，不需要复制旧 D:/temp 才能恢复。旧工件路径 D:/temp/csdiy-actions/nanodb/run-42366973078/challenge2-progress 与 D:/temp/csdiy-actions/tiger/run-42380946883/tiger-lab5-1-results 只是缓存，恢复依赖 GitHub 报告和下方台账，不依赖该缓存。langnote 其他无关未跟踪笔记保留，不纳入交接提交。

## 10. 更新台账和继续工作的固定步骤

明确恢复后：按第 3 节完成当前 Lab5-2；保持暂停期间不要触发新实验。每次实现完独立 Lab：本地只做静态核对 → 显式暂存本任务文件 → commit/push 到对应 edidada/<lab> → gh 查最终 SHA 的 completed 结论并保存日志/工件摘要 → 写实验报告（设计、改动、命令、成绩、局限）→ 更新 courses/csdiy-lab-catalog.json → `python scripts/csdiy/render_catalog.py` → `python scripts/csdiy/validate_catalog.py` → 提交 langnote 的台账、报告和原 csdiy.md 生成块。不能重写原笔记、吞掉别人的改动。

本 goal 未完成；跨会话恢复时，将下面文字交给新助手即可：

> 请阅读 langnote/todo.md 的全部内容及内嵌台账，恢复 CSDIY 全课程 Lab 长任务。先核对远端与本地状态，从 ECNU Tiger Lab5-2 未提交补丁断点继续；每 Lab 独立分支/YAML，全部构建测试在 GitHub Actions，本地不编译或运行实验，验证最终 HEAD 后写中文报告、更新台账。20 门来源受限事项与其他课程未完成 Lab 继续保留，不用社区答案冒充官方 starter。

## 11. 可独立恢复的 Lab5-2 未提交补丁

基线：1e3ebb152c70c1fc8c92e664486557841c2ade6d。补丁 SHA256（UTF-8/LF）：`bac006118caba2796b70536512f1cd16083b6ccba0d3ad34196511e0aede5d29`。临时独立 Git index 生成，已通过 reverse --cached --check 静态完整性核对；没有更改真实 index、分支或实验代码，没有运行实验。包含 7 个文件；它们尚未提交/测试，不能作为已验收版本。

<!-- WIP_PATCH_BEGIN -->
```diff
diff --git a/CMakeLists.txt b/CMakeLists.txt
index 44649b3..f1523d5 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -21,3 +21,8 @@ file(GLOB SLP_SOURCES src/straightline/*.cc)
 add_executable(test_slp ${SLP_SOURCES})
 add_executable(test_codegen src/tiger/main/test_codegen.cc)
 target_link_libraries(test_codegen tiger_lab5)
+
+add_executable(lab5_ir tests/lab5_ir.cc)
+target_link_libraries(lab5_ir tiger_lab5)
+add_executable(lab5_frame tests/lab5_frame.cc)
+target_link_libraries(lab5_frame tiger_lab5)
diff --git a/scripts/lab5_2_cases.json b/scripts/lab5_2_cases.json
new file mode 100644
index 0000000..bf33d93
--- /dev/null
+++ b/scripts/lab5_2_cases.json
@@ -0,0 +1,212 @@
+[
+  [
+    "literal",
+    "42",
+    "",
+    42
+  ],
+  [
+    "arithmetic",
+    "(7+5)*3-8/2",
+    "",
+    32
+  ],
+  [
+    "factorial",
+    "let function f(n:int):int=if n=0 then 1 else n*f(n-1) in f(5) end",
+    "",
+    120
+  ],
+  [
+    "capture",
+    "let var x:=1 function bump(d:int):int=(x:=x+d;x) in printi(bump(2));printi(bump(3));x end",
+    "36",
+    6
+  ],
+  [
+    "three_levels",
+    "let var x:=5 function outer(a:int):int=let var b:=7 function middle(c:int):int=let function inner(d:int):int=x+a+b+c+d in inner(11) end in middle(3) end in outer(2) end",
+    "",
+    28
+  ],
+  [
+    "mutual",
+    "let function even(n:int):int=if n=0 then 1 else odd(n-1) function odd(n:int):int=if n=0 then 0 else even(n-1) in even(10)+odd(9) end",
+    "",
+    2
+  ],
+  [
+    "stack_formals",
+    "let var z:=10 function f(a:int,b:int,c:int,d:int,e:int,f:int,g:int,h:int):int=a+b+c+d+e+f+g+h+z in f(1,2,3,4,5,6,7,8) end",
+    "",
+    46
+  ],
+  [
+    "arg_order",
+    "let var x:=0 function bump():int=(x:=x+1;x) function combine(a:int,b:int,c:int):int=100*a+10*b+c in combine(bump(),bump(),bump()) end",
+    "",
+    123
+  ],
+  [
+    "record_alias",
+    "let type r={a:int,b:int} var x:=r{a=3,b=4} var y:=x in y.a:=9;x.a+x.b end",
+    "",
+    13
+  ],
+  [
+    "recursive_record",
+    "let type node={value:int,next:node} var x:node:=nil in x:=node{value=7,next=nil};if x.next=nil then x.value else 0 end",
+    "",
+    7
+  ],
+  [
+    "array_alias",
+    "let type a=array of int var x:=a[4] of 2 var y:=x in y[2]:=9;x[0]+x[2] end",
+    "",
+    11
+  ],
+  [
+    "array_init_once",
+    "let type a=array of int var n:=0 function bump():int=(n:=n+1;n) var x:=a[3] of bump() in x[0]+x[2]+n end",
+    "",
+    3
+  ],
+  [
+    "record_init_order",
+    "let type r={a:int,b:int} var n:=0 function bump():int=(n:=n+1;n) var x:=r{a=bump(),b=bump()} in n*100+x.a*10+x.b end",
+    "",
+    212
+  ],
+  [
+    "shadow_initializer",
+    "let var x:=9 var x:=let function get():int=x in get() end in x end",
+    "",
+    9
+  ],
+  [
+    "param_shadow",
+    "let var x:=99 function f(x:int):int=let function g():int=x in g() end in f(7)+x end",
+    "",
+    106
+  ],
+  [
+    "loop_bound_once",
+    "let var calls:=0 var sum:=0 function limit():int=(calls:=calls+1;3) in for i:=0 to limit() do sum:=sum+i;sum+calls*10 end",
+    "",
+    16
+  ],
+  [
+    "loop_max",
+    "let var n:=0 in for i:=2147483647 to 2147483647 do n:=n+1;n end",
+    "",
+    1
+  ],
+  [
+    "empty_loop",
+    "let var n:=0 in for i:=3 to 2 do n:=n+1;n end",
+    "",
+    0
+  ],
+  [
+    "loop_capture",
+    "let var sum:=0 in for i:=1 to 3 do let function get():int=i in sum:=sum+get() end;sum end",
+    "",
+    6
+  ],
+  [
+    "while_break",
+    "let var n:=0 in while n<10 do (n:=n+1;if n=3 then break);n end",
+    "",
+    3
+  ],
+  [
+    "break_inside_eseq",
+    "let var n:=0 in while 1 do n:=n+(if 1 then (break;1) else 2);n end",
+    "",
+    0
+  ],
+  [
+    "short_skip",
+    "let var n:=0 function bump():int=(n:=n+1;n) in 0&bump();1|bump();n end",
+    "",
+    0
+  ],
+  [
+    "short_run",
+    "let var n:=0 function bump():int=(n:=n+1;n) in 1&bump();0|bump();n end",
+    "",
+    2
+  ],
+  [
+    "discard_condition",
+    "let var n:=0 in 1<2;n:=7;if 2<3 then n else 0 end",
+    "",
+    7
+  ],
+  [
+    "nested_if",
+    "if 2<3 then (if 4>1 then 5 else 6) else 7",
+    "",
+    5
+  ],
+  [
+    "nil_join",
+    "let type r={a:int} function f():r=if 1 then nil else r{a=1} in if f()=nil then 1 else 0 end",
+    "",
+    1
+  ],
+  [
+    "string_functions",
+    "(print(concat(\"ab\",substring(\"cdef\",0,2)));ord(\"A\")+size(\"hi\"))",
+    "abcd",
+    67
+  ],
+  [
+    "string_compare",
+    "(if \"abc\"<\"abd\" then 10 else 0)+(if concat(\"a\",\"b\")=\"ab\" then 1 else 0)",
+    "",
+    11
+  ],
+  [
+    "reference_equality",
+    "let type r={a:int} var x:=r{a=1} var y:=r{a=1} var z:=x in (if x=y then 10 else 0)+(if x=z then 1 else 0) end",
+    "",
+    1
+  ],
+  [
+    "type_alias",
+    "let type a=array of int type b=a var x:=a[2] of 4 var y:b:=x in y[1]:=8;x[1] end",
+    "",
+    8
+  ],
+  [
+    "negative_dividend",
+    "(-17)/5",
+    "",
+    -3
+  ],
+  [
+    "negative_divisor",
+    "17/(-5)",
+    "",
+    -3
+  ],
+  [
+    "both_negative",
+    "(-17)/(-5)",
+    "",
+    3
+  ],
+  [
+    "negative_remainder",
+    "(-17)-((-17)/5)*5",
+    "",
+    -2
+  ],
+  [
+    "string_escapes",
+    "(print(\"a\\\"b\\\\c\\000d\");size(\"a\\\"b\\\\c\\000d\"))",
+    "a\"b\\c\u0000d",
+    7
+  ]
+]
diff --git a/scripts/run_lab5_2_extended.py b/scripts/run_lab5_2_extended.py
new file mode 100644
index 0000000..c7de748
--- /dev/null
+++ b/scripts/run_lab5_2_extended.py
@@ -0,0 +1,78 @@
+"""Explicit extensions to the provided assembly interpreter, for extra tests only.
+The official 20 tests always invoke the original main.py without this adapter.
+"""
+import ast
+from pathlib import Path
+import re
+import sys
+sys.path.insert(0,str(Path(__file__).resolve().parent/'lab5_test'))
+import instruction
+import state_table
+import type as operand_types
+from interpreter import Interpreter
+
+# The reference regex recognizes only three-digit temporaries. The emitted
+# instruction format and x86 semantics do not impose that restriction.
+class Pattern:
+    def __init__(self,value):self.value=value
+# Enum members cannot be replaced; use a proxy for the module-level enum class.
+class Operands:
+    Reg=Pattern(r'^(?:%r\w{1,2}|t\d+)$')
+    Imm=operand_types.OperandEnum.Imm
+instruction.OperandEnum=Operands
+state_table.OperandEnum=Operands
+
+def divide(self,state):
+    divisor=state.get_operand(self._arg0);dividend=state.load_reg('%rax')
+    if not divisor:raise ZeroDivisionError('idiv by zero')
+    quotient=abs(dividend)//abs(divisor)
+    if (dividend<0)!=(divisor<0):quotient=-quotient
+    state.store_reg('%rax',quotient);state.store_reg('%rdx',dividend-quotient*divisor)
+instruction.IdivInstruction.execute=divide
+original_call=state_table.StateTable.call
+
+def strict_load(self,address):
+    if address not in self._mem_table:raise RuntimeError(f'Unmapped assembly memory read {address}')
+    return self._mem_table[address]
+state_table.StateTable.load_mem=strict_load
+
+def call(self,label):
+    name=label.replace('@PLT','')
+    def arg(i):return self.load_reg(('%rdi','%rsi','%rdx','%rcx','%r8','%r9')[i])
+    def text(i):
+        value=self.load_mem(arg(i))
+        if not isinstance(value,str):raise TypeError('String argument expected')
+        return value
+    def string(value):
+        self._string_index+=1;address=self._string_address+self._string_index*8
+        self.store_mem(address,value);return address
+    if name=='not':result=int(arg(0)==0)
+    elif name=='size':result=len(text(0))
+    elif name=='concat':result=string(text(0)+text(1))
+    elif name=='substring':
+        value=text(0);start=arg(1);length=arg(2)
+        if start<0 or length<0 or start+length>len(value):raise ValueError('substring bounds')
+        result=string(value[start:start+length])
+    elif name=='string_compare':result=(text(0)>text(1))-(text(0)<text(1))
+    elif name=='flush':sys.stdout.flush();result=0
+    elif name=='exit':raise SystemExit(arg(0))
+    else:return original_call(self,label)
+    self.store_reg('%rax',result)
+state_table.StateTable.call=call
+
+class ExtendedInterpreter(Interpreter):
+    def _scan_lines(self,filename):
+        super()._scan_lines(filename)
+        # Preserve escaped quote/backslash/NUL bytes rather than the reference
+        # scanner's string.replace behavior. Assembly source is not rewritten.
+        label=None;rodata=False
+        for raw in Path(filename).read_text().splitlines():
+            line=raw.strip()
+            if line=='.section .rodata':rodata=True;continue
+            if not rodata:continue
+            if line.endswith(':'):label=line[:-1]
+            elif line.startswith('.string '):self._string_table[label]=ast.literal_eval(line[8:])
+
+if __name__=='__main__':
+    interpreter=ExtendedInterpreter(sys.argv[1]);interpreter.run()
+    print('ASM_RESULT',interpreter._state_table.load_reg('%rax'),file=sys.stderr)
diff --git a/scripts/verify_lab5_1.py b/scripts/verify_lab5_1.py
new file mode 100644
index 0000000..dab2741
--- /dev/null
+++ b/scripts/verify_lab5_1.py
@@ -0,0 +1,107 @@
+"""Actions-only Release build, unchanged official AST refs, and IR execution."""
+import hashlib
+import json
+import os
+from pathlib import Path
+import re
+import subprocess
+
+ROOT=Path(__file__).resolve().parents[1]
+OUT=ROOT/'reports/lab5-1-results'
+POSITIVE=[
+ ('literal','42','',42),
+ ('arithmetic','(7+5)*3-8/2','',32),
+ ('factorial','let function f(n:int):int=if n=0 then 1 else n*f(n-1) in f(5) end','',120),
+ ('capture','let var x:=1 function bump(d:int):int=(x:=x+d;x) in printi(bump(2));printi(bump(3));x end','36',6),
+ ('three_levels','let var x:=5 function outer(a:int):int=let var b:=7 function middle(c:int):int=let function inner(d:int):int=x+a+b+c+d in inner(11) end in middle(3) end in outer(2) end','',28),
+ ('mutual','let function even(n:int):int=if n=0 then 1 else odd(n-1) function odd(n:int):int=if n=0 then 0 else even(n-1) in even(10)+odd(9) end','',2),
+ ('stack_formals','let var z:=10 function f(a:int,b:int,c:int,d:int,e:int,f:int,g:int,h:int):int=a+b+c+d+e+f+g+h+z in f(1,2,3,4,5,6,7,8) end','',46),
+ ('arg_order','let var x:=0 function bump():int=(x:=x+1;x) function combine(a:int,b:int,c:int):int=100*a+10*b+c in combine(bump(),bump(),bump()) end','',123),
+ ('record_alias','let type r={a:int,b:int} var x:=r{a=3,b=4} var y:=x in y.a:=9;x.a+x.b end','',13),
+ ('recursive_record','let type node={value:int,next:node} var x:node:=nil in x:=node{value=7,next=nil};if x.next=nil then x.value else 0 end','',7),
+ ('array_alias','let type a=array of int var x:=a[4] of 2 var y:=x in y[2]:=9;x[0]+x[2] end','',11),
+ ('array_init_once','let type a=array of int var n:=0 function bump():int=(n:=n+1;n) var x:=a[3] of bump() in x[0]+x[2]+n end','',3),
+ ('record_init_order','let type r={a:int,b:int} var n:=0 function bump():int=(n:=n+1;n) var x:=r{a=bump(),b=bump()} in n*100+x.a*10+x.b end','',212),
+ ('shadow_initializer','let var x:=9 var x:=let function get():int=x in get() end in x end','',9),
+ ('param_shadow','let var x:=99 function f(x:int):int=let function g():int=x in g() end in f(7)+x end','',106),
+ ('loop_bound_once','let var calls:=0 var sum:=0 function limit():int=(calls:=calls+1;3) in for i:=0 to limit() do sum:=sum+i;sum+calls*10 end','',16),
+ ('loop_max','let var n:=0 in for i:=2147483647 to 2147483647 do n:=n+1;n end','',1),
+ ('empty_loop','let var n:=0 in for i:=3 to 2 do n:=n+1;n end','',0),
+ ('loop_capture','let var sum:=0 in for i:=1 to 3 do let function get():int=i in sum:=sum+get() end;sum end','',6),
+ ('while_break','let var n:=0 in while n<10 do (n:=n+1;if n=3 then break);n end','',3),
+ ('break_inside_eseq','let var n:=0 in while 1 do n:=n+(if 1 then (break;1) else 2);n end','',0),
+ ('short_skip','let var n:=0 function bump():int=(n:=n+1;n) in 0&bump();1|bump();n end','',0),
+ ('short_run','let var n:=0 function bump():int=(n:=n+1;n) in 1&bump();0|bump();n end','',2),
+ ('discard_condition','let var n:=0 in 1<2;n:=7;if 2<3 then n else 0 end','',7),
+ ('nested_if','if 2<3 then (if 4>1 then 5 else 6) else 7','',5),
+ ('nil_join','let type r={a:int} function f():r=if 1 then nil else r{a=1} in if f()=nil then 1 else 0 end','',1),
+ ('string_functions','(print(concat("ab",substring("cdef",0,2)));ord("A")+size("hi"))','abcd',67),
+ ('string_compare','(if "abc"<"abd" then 10 else 0)+(if concat("a","b")="ab" then 1 else 0)','',11),
+ ('reference_equality','let type r={a:int} var x:=r{a=1} var y:=r{a=1} var z:=x in (if x=y then 10 else 0)+(if x=z then 1 else 0) end','',1),
+ ('type_alias','let type a=array of int type b=a var x:=a[2] of 4 var y:b:=x in y[1]:=8;x[1] end','',8),
+]
+NEGATIVE=[
+ ('unbound','missing'),('outside_break','break'),
+ ('function_break','while 1 do let function f()=break in f() end'),
+ ('readonly_index','for i:=0 to 2 do i:=1'),
+ ('bad_type','let var x:int:="bad" in x end'),
+ ('nil_inference','let var x:=nil in x end'),
+ ('type_cycle','let type a=b type b=a in 0 end'),
+ ('call_arity','let function f(x:int):int=x in f() end'),
+]
+
+def call(args,**kw):
+    return subprocess.run(args,cwd=ROOT,text=True,capture_output=True,**kw)
+
+def main():
+    OUT.mkdir(parents=True,exist_ok=True)
+    records=[]
+    try:
+        for args in [['cmake','-S','.','-B','build','-DCMAKE_BUILD_TYPE=Release'],['cmake','--build','build','--parallel','2','--target','test_translate','lab5_ir','lab5_frame','test_lex','test_parse','test_semant']]:
+            p=call(args,timeout=300)
+            with (OUT/'build.log').open('a',encoding='utf-8') as f:f.write(p.stdout+p.stderr)
+            if p.returncode:raise RuntimeError('Remote Release build failed; inspect build.log')
+        for path in sorted((ROOT/'testdata/lab5or6/testcases').glob('*.tig')):
+            ref=ROOT/'testdata/lab5or6/refs-part1'/f'{path.stem}.out'
+            p=call([str(ROOT/'build/test_translate'),str(path)],timeout=30)
+            actual=p.stdout+p.stderr;expected=ref.read_text()
+            (OUT/f'official-{path.stem}.txt').write_text(actual)
+            records.append({'kind':'official_escape_ast','name':path.stem,'passed':p.returncode==0 and actual==expected,'reference_sha256':hashlib.sha256(ref.read_bytes()).hexdigest()})
+        p=call([str(ROOT/'build/lab5_frame')],timeout=15)
+        (OUT/'frames.txt').write_text(p.stdout+p.stderr)
+        records.append({'kind':'frame_layout','name':'SysV_formals_locals_outgoing','passed':p.returncode==0 and p.stdout=='frame checks passed\n'})
+        # Same whitespace/blank-line tolerance as the official diff -w -B.
+        def normalized(text):
+            return [re.sub(r'[ \t\r\v\f]','',line) for line in text.splitlines() if line.strip()]
+        for source in sorted((ROOT/'testdata/lab5or6/testcases').glob('*.tig')):
+            inputs=sorted((source.parent/'merge').glob('*.in')) if source.stem=='merge' else [None]
+            for stdin in inputs:
+                name=source.stem+('/'+stdin.stem if stdin else '')
+                ref=ROOT/'testdata/lab5or6/refs'/('merge/'+stdin.stem+'.out' if stdin else source.stem+'.out')
+                p=call([str(ROOT/'build/lab5_ir'),str(source),'--official-memory'],input=stdin.read_text() if stdin else '',timeout=30)
+                (OUT/('official-ir-'+name.replace('/','-')+'.txt')).write_text(p.stdout+'\nSTDERR\n'+p.stderr)
+                reads=re.search(r'UNMAPPED_READS (\d+)',p.stderr)
+                records.append({'kind':'official_ir_output','name':name,'passed':p.returncode==0 and 'IR_RESULT' in p.stderr and normalized(p.stdout)==normalized(ref.read_text()) and bool(reads) and int(reads[1])==(1 if source.stem=='qsort' else 0),'unmapped_reads':int(reads[1]) if reads else None,'memory_policy':'provided StateTable.load_mem returns 0xbaadbeef for missing addresses; qsort has one unused out-of-bounds base-case read','reference_sha256':hashlib.sha256(ref.read_bytes()).hexdigest()})
+        strict=call([str(ROOT/'build/lab5_ir'),str(ROOT/'testdata/lab5or6/testcases/qsort.tig')],timeout=30)
+        (OUT/'qsort-strict.txt').write_text(strict.stdout+strict.stderr)
+        records.append({'kind':'fixture_boundary','name':'qsort_strict_rejects_unmapped_read','passed':strict.returncode==3 and 'Unmapped IR memory read' in strict.stderr})
+        cases=OUT/'inputs';cases.mkdir(exist_ok=True)
+        for name,source,stdout,result in POSITIVE:
+            path=cases/f'{name}.tig';path.write_text(source,encoding='utf-8')
+            p=call([str(ROOT/'build/lab5_ir'),str(path)],timeout=15)
+            (OUT/f'ir-{name}.txt').write_text(p.stdout+'\nSTDERR\n'+p.stderr)
+            match=re.search(r'IR_RESULT (-?\d+) STEPS (\d+)',p.stderr)
+            records.append({'kind':'ir_execution','name':name,'passed':p.returncode==0 and p.stdout==stdout and bool(match) and int(match[1])==result and 'UNMAPPED_READS 0' in p.stderr,'expected_stdout':stdout,'actual_stdout':p.stdout,'expected_result':result,'actual_result':int(match[1]) if match else None})
+        for name,source in NEGATIVE:
+            path=cases/f'bad-{name}.tig';path.write_text(source,encoding='utf-8')
+            p=call([str(ROOT/'build/lab5_ir'),str(path)],timeout=15)
+            (OUT/f'bad-{name}.txt').write_text(p.stdout+p.stderr)
+            records.append({'kind':'semantic_rejection','name':name,'passed':p.returncode==1 and 'IR_ERROR' not in p.stderr and 'IR_RESULT' not in p.stderr})
+    finally:
+        sha=os.getenv('GITHUB_SHA') or call(['git','rev-parse','HEAD']).stdout.strip()
+        (OUT/'results.json').write_text(json.dumps({'commit':sha,'scope':'Lab5-1 official escape AST + independent generated IR execution; no native backend acceptance','tests':records,'passed':sum(x['passed'] for x in records),'total':len(records)},indent=2)+'\n')
+    failed=[f"{x['kind']}:{x['name']}" for x in records if not x['passed']]
+    print(f'{len(records)-len(failed)}/{len(records)} checks passed')
+    if failed:raise SystemExit('Failed: '+', '.join(failed))
+
+if __name__=='__main__':main()
diff --git a/src/tiger/output/outout.cc b/src/tiger/output/outout.cc
index eba151e..b42df09 100644
--- a/src/tiger/output/outout.cc
+++ b/src/tiger/output/outout.cc
@@ -114,16 +114,13 @@ void StringFrag::OutputAssem(FILE *out, OutputPhase phase, bool need_ra) const {
   // to print all the charactors instead of using fprintf(str)
   fprintf(out, ".long %d\n", length);
   fprintf(out, ".string \"");
-  for (int i = 0; i < length; i++) {
-    if (str_[i] == '\n') {
-      fprintf(out, "\\n");
-    } else if (str_[i] == '\t') {
-      fprintf(out, "\\t");
-    } else if (str_[i] == '\"') {
-      fprintf(out, "\\\"");
-    } else {
-      fprintf(out, "%c", str_[i]);
-    }
+  for (unsigned char ch : str_) {
+    if(ch=='\n')fprintf(out,"\\n");
+    else if(ch=='\t')fprintf(out,"\\t");
+    else if(ch=='\"')fprintf(out,"\\\"");
+    else if(ch=='\\')fprintf(out,"\\\\");
+    else if(ch<32 || ch>=127)fprintf(out,"\\%03o",ch);
+    else fputc(ch,out);
   }
   fprintf(out, "\"\n");
 }
diff --git a/tests/lab5_frame.cc b/tests/lab5_frame.cc
new file mode 100644
index 0000000..d5c00fb
--- /dev/null
+++ b/tests/lab5_frame.cc
@@ -0,0 +1,55 @@
+#include "tiger/frame/x64frame.h"
+#include <iostream>
+#include <stdexcept>
+#include <vector>
+extern frame::RegManager *reg_manager;
+namespace {
+void check(bool value,const char *message) {if(!value)throw std::runtime_error(message);}
+int offset(tree::Exp *expression) {
+  auto mem=dynamic_cast<tree::MemExp *>(expression);check(mem,"Frame access must be MEM");
+  auto add=dynamic_cast<tree::BinopExp *>(mem->exp_);check(add && add->op_==tree::PLUS_OP,"Frame offset must be FP + constant");
+  auto fp=dynamic_cast<tree::TempExp *>(add->left_);check(fp && fp->temp_==reg_manager->FramePointer(),"Incorrect virtual FP");
+  auto value=dynamic_cast<tree::ConstExp *>(add->right_);check(value,"Nonconstant frame offset");return value->consti_;
+}
+bool same(tree::Exp *a,tree::Exp *b) {
+  if(auto x=dynamic_cast<tree::TempExp *>(a)) {
+    auto y=dynamic_cast<tree::TempExp *>(b);return y && x->temp_==y->temp_;
+  }
+  return dynamic_cast<tree::MemExp *>(a) && dynamic_cast<tree::MemExp *>(b) && offset(a)==offset(b);
+}
+void flatten(tree::Stm *statement,std::vector<tree::MoveStm *> &moves) {
+  if(auto seq=dynamic_cast<tree::SeqStm *>(statement)) {flatten(seq->left_,moves);if(seq->right_)flatten(seq->right_,moves);}
+  else if(auto move=dynamic_cast<tree::MoveStm *>(statement))moves.push_back(move);
+}
+}
+int main() {
+  try {
+    reg_manager=new frame::X64RegManager();check(reg_manager->WordSize()==8,"Word size");
+    auto label=temp::LabelFactory::NamedLabel("frame_test");
+    auto activation=frame::NewFrame(label,{true,false,true,false,false,false,false,true});
+    check(activation->Name()==label && activation->GetLabel()=="frame_test","Frame name");
+    check(activation->Formals()->size()==8,"Formal count including static link");
+    std::vector<frame::Access *> formals(activation->Formals()->begin(),activation->Formals()->end());
+    check(offset(formals[0]->ToExp(new tree::TempExp(reg_manager->FramePointer())))==-8,"First escaping formal");
+    check(offset(formals[2]->ToExp(new tree::TempExp(reg_manager->FramePointer())))==-16,"Second escaping formal");
+    check(offset(formals[7]->ToExp(new tree::TempExp(reg_manager->FramePointer())))==-24,"Last formal static link");
+    for(int i:{1,3,4,5,6})check(dynamic_cast<tree::TempExp *>(formals[i]->ToExp(nullptr)),"Nonescaping formal not in register");
+    std::vector<tree::MoveStm *> moves;
+    flatten(frame::ProcEntryExit1(activation,new tree::ExpStm(new tree::ConstExp(0))),moves);
+    auto arguments=reg_manager->ArgRegs()->GetList();std::vector<temp::Temp *> regs(arguments.begin(),arguments.end());
+    for(int i=0;i<8;i++) {
+      auto dst=formals[i]->ToExp(new tree::TempExp(reg_manager->FramePointer()));tree::MoveStm *found=nullptr;
+      for(auto move:moves)if(same(dst,move->dst_)) {check(!found,"Duplicate formal view shift");found=move;}
+      check(found,"Missing formal view shift");
+      if(i<6) {auto src=dynamic_cast<tree::TempExp *>(found->src_);check(src && src->temp_==regs[i],"Argument register order");}
+      else check(offset(found->src_)==(i-6+1)*8,"Incoming stack argument offset");
+    }
+    auto local=activation->AllocLocal(true);check(offset(local->ToExp(new tree::TempExp(reg_manager->FramePointer())))==-32,"Escaping local overlaps formals");
+    auto a=dynamic_cast<tree::TempExp *>(activation->AllocLocal(false)->ToExp(nullptr));
+    auto b=dynamic_cast<tree::TempExp *>(activation->AllocLocal(false)->ToExp(nullptr));check(a && b && a->temp_!=b->temp_,"Register locals alias");
+    activation->AllocOutgoSpace(24);activation->AllocOutgoSpace(8);check(activation->outgo_size_==24,"Outgoing maximum shrank");
+    check(activation->FrameSize()>=-activation->offset_+activation->outgo_size_,"Frame too small");
+    check(activation->FrameSize()%16==8,"SysV call-site stack alignment");
+    std::cout<<"frame checks passed\n";return 0;
+  } catch(const std::exception &error) {std::cerr<<error.what()<<"\n";return 1;}
+}
diff --git a/tests/lab5_ir.cc b/tests/lab5_ir.cc
new file mode 100644
index 0000000..8623c64
--- /dev/null
+++ b/tests/lab5_ir.cc
@@ -0,0 +1,172 @@
+// Independent executor of the generated IR; never evaluates the source AST.
+#include "tiger/parse/parser.h"
+#include "tiger/escape/escape.h"
+#include "tiger/translate/translate.h"
+#include "tiger/frame/x64frame.h"
+#include <cstdint>
+#include <iostream>
+#include <stdexcept>
+#include <unordered_map>
+#include <vector>
+extern frame::RegManager *reg_manager;
+extern frame::Frags *frags;
+namespace {
+using Word=std::int64_t;
+struct Transfer {temp::Label *target;};
+struct Exit {int code;};
+struct Activation {std::unordered_map<temp::Temp *,Word> regs;};
+class Machine {
+  std::unordered_map<Word,Word> memory;
+  std::unordered_map<Word,std::string> strings;
+  std::unordered_map<temp::Label *,Word> literals;
+  std::unordered_map<temp::Label *,frame::ProcFrag *> procedures;
+  Word next=65536;
+  std::uint64_t steps=0,unmapped_reads=0;
+  bool official_memory;
+  void tick() {if(++steps>50000000)throw std::runtime_error("IR step budget exceeded");}
+  Word alloc(Word words) {
+    if(words<0 || words>1000000)throw std::runtime_error("Invalid allocation");
+    Word address=next;next+=(words+1)*8;
+    for(Word i=0;i<words;i++)memory[address+i*8]=0;
+    return address;
+  }
+  Word string(std::string value) {Word address=alloc(0);strings[address]=std::move(value);return address;}
+  const std::string &text(Word address) {return strings.at(address);}
+  void flatten(tree::Stm *s,std::vector<tree::Stm *> &out) {
+    if(auto seq=dynamic_cast<tree::SeqStm *>(s)) {flatten(seq->left_,out);if(seq->right_)flatten(seq->right_,out);}
+    else if(s)out.push_back(s);
+  }
+  bool compare(tree::RelOp op,Word a,Word b) {
+    switch(op) {
+      case tree::EQ_OP:return a==b;case tree::NE_OP:return a!=b;
+      case tree::LT_OP:return a<b;case tree::LE_OP:return a<=b;
+      case tree::GT_OP:return a>b;case tree::GE_OP:return a>=b;
+      default:throw std::runtime_error("Unsupported unsigned comparison");
+    }
+  }
+  Word external(const std::string &name,const std::vector<Word> &args) {
+    if(name=="print") {std::cout<<text(args.at(0));return 0;}
+    if(name=="printi") {std::cout<<args.at(0);return 0;}
+    if(name=="flush") {std::cout.flush();return 0;}
+    if(name=="not")return args.at(0)==0;
+    if(name=="size")return text(args.at(0)).size();
+    if(name=="ord")return text(args.at(0)).empty()?-1:static_cast<unsigned char>(text(args.at(0))[0]);
+    if(name=="chr") {if(args.at(0)<0 || args[0]>255)throw std::runtime_error("chr range");return string(std::string(1,static_cast<char>(args[0])));}
+    if(name=="getchar") {int c=std::cin.get();return string(c==EOF?"":std::string(1,static_cast<char>(c)));}
+    if(name=="concat")return string(text(args.at(0))+text(args.at(1)));
+    if(name=="substring") {
+      auto value=text(args.at(0));Word start=args.at(1),length=args.at(2);
+      if(start<0 || length<0 || start+length>static_cast<Word>(value.size()))throw std::runtime_error("substring range");
+      return string(value.substr(start,length));
+    }
+    if(name=="string_equal")return text(args.at(0))==text(args.at(1));
+    if(name=="string_compare") {int result=text(args.at(0)).compare(text(args.at(1)));return (result>0)-(result<0);}
+    if(name=="alloc_record")return alloc((args.at(0)+7)/8);
+    if(name=="init_array") {Word pointer=alloc(args.at(0));for(Word i=0;i<args[0];i++)memory[pointer+i*8]=args.at(1);return pointer;}
+    if(name=="exit")throw Exit{static_cast<int>(args.at(0))};
+    throw std::runtime_error("Unknown external call: "+name);
+  }
+  Word eval(tree::Exp *e,Activation &a) {
+    tick();
+    if(auto c=dynamic_cast<tree::ConstExp *>(e))return c->consti_;
+    if(auto t=dynamic_cast<tree::TempExp *>(e))return a.regs.at(t->temp_);
+    if(auto n=dynamic_cast<tree::NameExp *>(e))return literals.at(n->name_);
+    if(auto m=dynamic_cast<tree::MemExp *>(e)) {
+      Word address=eval(m->exp_,a);auto found=memory.find(address);
+      if(found!=memory.end())return found->second;
+      if(official_memory) {++unmapped_reads;return 0xbaadbeef;}
+      throw std::runtime_error("Unmapped IR memory read at "+std::to_string(address));
+    }
+    if(auto s=dynamic_cast<tree::EseqExp *>(e)) {execute(s->stm_,a);return eval(s->exp_,a);}
+    if(auto b=dynamic_cast<tree::BinopExp *>(e)) {
+      Word left=eval(b->left_,a),right=eval(b->right_,a);
+      switch(b->op_) {
+        case tree::PLUS_OP:return left+right;case tree::MINUS_OP:return left-right;
+        case tree::MUL_OP:return left*right;case tree::DIV_OP:if(!right)throw std::runtime_error("division by zero");return left/right;
+        default:throw std::runtime_error("Unsupported binary IR operation");
+      }
+    }
+    if(auto c=dynamic_cast<tree::CallExp *>(e)) {
+      auto name=dynamic_cast<tree::NameExp *>(c->fun_);if(!name)throw std::runtime_error("Indirect call");
+      bool internal=procedures.count(name->name_)!=0;std::vector<Word> args;
+      for(auto arg:c->args_->GetList()) {
+        auto marker=dynamic_cast<tree::NameExp *>(arg);
+        if(!internal && args.empty() && marker && marker->name_->Name()=="staticLink")continue;
+        args.push_back(eval(arg,a));
+      }
+      return internal?invoke(procedures.at(name->name_),args):external(name->name_->Name(),args);
+    }
+    throw std::runtime_error("Unknown IR expression");
+  }
+  void execute(tree::Stm *root,Activation &a) {
+    std::vector<tree::Stm *> code;flatten(root,code);
+    std::unordered_map<temp::Label *,std::size_t> labels;
+    for(std::size_t i=0;i<code.size();i++)if(auto l=dynamic_cast<tree::LabelStm *>(code[i]))labels[l->label_]=i;
+    for(std::size_t pc=0;pc<code.size();pc++) {
+      tick();auto s=code[pc];
+      try {
+        if(dynamic_cast<tree::LabelStm *>(s))continue;
+        if(auto j=dynamic_cast<tree::JumpStm *>(s))throw Transfer{j->exp_->name_};
+        if(auto j=dynamic_cast<tree::CjumpStm *>(s)) {
+          Word left=eval(j->left_,a),right=eval(j->right_,a);
+          throw Transfer{compare(j->op_,left,right)?j->true_label_:j->false_label_};
+        }
+        if(auto m=dynamic_cast<tree::MoveStm *>(s)) {
+          // An lvalue address is evaluated before the rhs (possibly a call).
+          if(auto dst=dynamic_cast<tree::MemExp *>(m->dst_)) {
+            Word address=eval(dst->exp_,a);Word value=eval(m->src_,a);
+            if(!memory.count(address))throw std::runtime_error("Invalid IR store");memory[address]=value;
+          } else if(auto dst=dynamic_cast<tree::TempExp *>(m->dst_))a.regs[dst->temp_]=eval(m->src_,a);
+          else throw std::runtime_error("Invalid MOVE destination");
+        } else if(auto exp=dynamic_cast<tree::ExpStm *>(s))eval(exp->exp_,a);
+        else throw std::runtime_error("Unknown IR statement");
+      } catch(const Transfer &jump) {
+        auto label=labels.find(jump.target);if(label==labels.end())throw;
+        pc=label->second; // The label itself has no effect.
+      }
+    }
+  }
+  Word invoke(frame::ProcFrag *proc,const std::vector<Word> &args) {
+    Activation a;
+    for(auto reg:reg_manager->Registers()->GetList())a.regs[reg]=0;
+    Word fp=next+1000000;next=fp+1000000;
+    a.regs[reg_manager->FramePointer()]=fp;a.regs[reg_manager->StackPointer()]=fp;a.regs[reg_manager->ReturnValue()]=0;
+    for(int offset=-8;offset>=proc->frame_->offset_;offset-=8)memory[fp+offset]=0;
+    auto regs=reg_manager->ArgRegs()->GetList();auto reg=regs.begin();std::size_t index=0;
+    for(Word value:args) {
+      if(reg!=regs.end())a.regs[*reg++]=value;
+      else memory[fp+8+static_cast<Word>(index-6)*8]=value;
+      index++;
+    }
+    execute(proc->body_,a);return a.regs.at(reg_manager->ReturnValue());
+  }
+public:
+  explicit Machine(bool compatibility):official_memory(compatibility) {}
+  Word run() {
+    frame::ProcFrag *main=nullptr;
+    for(auto frag:frags->GetList()) {
+      if(auto s=dynamic_cast<frame::StringFrag *>(frag))literals[s->label_]=string(s->str_);
+      if(auto p=dynamic_cast<frame::ProcFrag *>(frag)) {
+        procedures[p->frame_->Name()]=p;if(p->frame_->GetLabel()=="tigermain")main=p;
+      }
+    }
+    if(!main)throw std::runtime_error("Missing main fragment");
+    Word value=invoke(main,{});std::cerr<<"IR_RESULT "<<value<<" STEPS "<<steps<<" UNMAPPED_READS "<<unmapped_reads<<"\n";return value;
+  }
+};
+}
+int main(int argc,char **argv) {
+  if(argc<2 || argc>3 || (argc==3 && std::string(argv[2])!="--official-memory"))return 2;
+  reg_manager=new frame::X64RegManager();frags=new frame::Frags();
+  try {
+    Parser parser(argv[1],std::cerr);parser.parse();
+    auto tree=parser.TransferAbsynTree();auto errors=parser.TransferErrormsg();
+    if(!tree || errors->AnyErrors())return 1;
+    esc::EscFinder finder(std::move(tree));finder.FindEscape();
+    tr::ProgTr translator(finder.TransferAbsynTree(),std::move(errors));translator.Translate();
+    errors=translator.TransferErrormsg();if(errors->AnyErrors())return 1;
+    Machine machine(argc==3);machine.run();return 0;
+  } catch(const Exit &exit) {return exit.code;}
+  catch(const std::exception &error) {std::cerr<<"IR_ERROR "<<error.what()<<"\n";return 3;}
+  catch(const Transfer &) {std::cerr<<"IR_ERROR unresolved control label\n";return 3;}
+}
```
<!-- WIP_PATCH_END -->

## 12. 完整机器台账快照（含来源证据、版本、哈希和结果）

<!-- CATALOG_JSON_BEGIN -->
```json
{
  "as_of": "2026-11-07",
  "scope": "原 csdiy.md 中 83 门明确课程；学习路线图和大语言模型为主题入口，另列待展开",
  "courses": [
    {
      "id": "CS61B",
      "title": "UCB CS61B: Data Structures and Algorithms",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/CS61B/",
      "course_urls": [
        "https://sp24.datastructur.es/",
        "https://fa23.datastructur.es/",
        "https://sp23.datastructur.es/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS61B",
          "repository": "Berkeley-CS61B/skeleton-fa26",
          "fork_name": "cs61b-fa26",
          "version": "Fall 2026",
          "evidence": "https://fa26.datastructur.es/resources/assignment-workflow/",
          "language": "java",
          "source_commit": "b428f862f54f2a52b8aa48285a0b018e6bc21ac2",
          "source_branch": "main",
          "source_pushed_at": "2026-10-28T20:46:43Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs61b-fa26",
          "local_path": "D:\\develops\\git\\github\\java\\cs61b-fa26",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs61b-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "b428f862f54f2a52b8aa48285a0b018e6bc21ac2"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "7 个 Lab 和 proj1 已验证；其余作业/项目未完成",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据结构与算法/CS61B.md",
      "csdiy_source_blob": "058fa8c643476ae0224a9cd0efc23ca3b6b62eb2",
      "current_document_github_links": [
        "https://github.com/InsideEmpire/CS61B-PathwayToSuccess.git",
        "https://github.com/PKUFlyingPig/CS61B"
      ],
      "current_document_urls": [
        "https://fa23.datastructur.es/",
        "https://github.com/InsideEmpire/CS61B-PathwayToSuccess.git",
        "https://github.com/PKUFlyingPig/CS61B",
        "https://gradescope.com/",
        "https://sp18.datastructur.es/",
        "https://sp21.datastructur.es/",
        "https://sp23.datastructur.es/",
        "https://sp24.datastructur.es/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://fa26.datastructur.es/",
          "resolved_url": "https://fa26.datastructur.es/",
          "http_status": 200,
          "title": "CS 61B Fall 2026 | Data Structures at UC Berkeley",
          "github_links": [
            "https://github.com/Berkeley-CS61B/lectureCode-fa26",
            "https://github.com/just-the-docs/just-the-docs"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://fa26.datastructur.es/homeworks/",
            "https://fa26.datastructur.es/homeworks/hw01",
            "https://fa26.datastructur.es/homeworks/hw01/",
            "https://fa26.datastructur.es/homeworks/hw02",
            "https://fa26.datastructur.es/homeworks/hw02/",
            "https://fa26.datastructur.es/homeworks/hw03",
            "https://fa26.datastructur.es/homeworks/hw03/",
            "https://fa26.datastructur.es/homeworks/hw05",
            "https://fa26.datastructur.es/homeworks/hw05/",
            "https://fa26.datastructur.es/homeworks/hw07",
            "https://fa26.datastructur.es/labs/",
            "https://fa26.datastructur.es/labs/lab01",
            "https://fa26.datastructur.es/labs/lab01/",
            "https://fa26.datastructur.es/labs/lab02",
            "https://fa26.datastructur.es/labs/lab02/",
            "https://fa26.datastructur.es/labs/lab02/faq/",
            "https://fa26.datastructur.es/labs/lab03",
            "https://fa26.datastructur.es/labs/lab03/",
            "https://fa26.datastructur.es/labs/lab03/faq/",
            "https://fa26.datastructur.es/labs/lab04",
            "https://fa26.datastructur.es/labs/lab04/",
            "https://fa26.datastructur.es/labs/lab04/faq/",
            "https://fa26.datastructur.es/labs/lab05",
            "https://fa26.datastructur.es/labs/lab05/",
            "https://fa26.datastructur.es/labs/lab05/faq/",
            "https://fa26.datastructur.es/labs/lab06",
            "https://fa26.datastructur.es/labs/lab06/",
            "https://fa26.datastructur.es/labs/lab06/faq/",
            "https://fa26.datastructur.es/labs/lab07",
            "https://fa26.datastructur.es/labs/lab07/"
          ]
        },
        {
          "url": "https://fa26.datastructur.es/homeworks/",
          "resolved_url": "https://fa26.datastructur.es/homeworks/",
          "http_status": 200,
          "title": "Homeworks | CS 61B Fall 2026",
          "github_links": [
            "https://github.com/just-the-docs/just-the-docs"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://fa26.datastructur.es/homeworks/",
            "https://fa26.datastructur.es/homeworks/#main-content",
            "https://fa26.datastructur.es/homeworks/hw01/",
            "https://fa26.datastructur.es/homeworks/hw02/",
            "https://fa26.datastructur.es/homeworks/hw03/",
            "https://fa26.datastructur.es/homeworks/hw05/",
            "https://fa26.datastructur.es/homeworks/hw07/",
            "https://fa26.datastructur.es/labs/",
            "https://fa26.datastructur.es/labs/lab01/",
            "https://fa26.datastructur.es/labs/lab02/",
            "https://fa26.datastructur.es/labs/lab02/faq/",
            "https://fa26.datastructur.es/labs/lab03/",
            "https://fa26.datastructur.es/labs/lab03/faq/",
            "https://fa26.datastructur.es/labs/lab04/",
            "https://fa26.datastructur.es/labs/lab04/faq/",
            "https://fa26.datastructur.es/labs/lab05/",
            "https://fa26.datastructur.es/labs/lab05/faq/",
            "https://fa26.datastructur.es/labs/lab06/",
            "https://fa26.datastructur.es/labs/lab06/faq/",
            "https://fa26.datastructur.es/labs/lab07/",
            "https://fa26.datastructur.es/labs/lab07/faq/",
            "https://fa26.datastructur.es/labs/lab09/",
            "https://fa26.datastructur.es/labs/lab09/faq/",
            "https://fa26.datastructur.es/labs/lab10/",
            "https://fa26.datastructur.es/projects/",
            "https://fa26.datastructur.es/projects/proj0/",
            "https://fa26.datastructur.es/projects/proj1/",
            "https://fa26.datastructur.es/projects/proj1/proj1a/",
            "https://fa26.datastructur.es/projects/proj1/proj1b/",
            "https://fa26.datastructur.es/projects/proj2/"
          ]
        },
        {
          "url": "https://fa26.datastructur.es/homeworks/hw01",
          "resolved_url": "https://fa26.datastructur.es/homeworks/hw01/",
          "http_status": 200,
          "title": "HW01: Setup | CS 61B Fall 2026",
          "github_links": [
            "https://github.com/Berkeley-CS61B-Student/fa26-s12345",
            "https://github.com/just-the-docs/just-the-docs",
            "https://github.com/settings/ssh/new"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://fa26.datastructur.es/assets/homeworks/hw01/git-diagram.svg",
            "https://fa26.datastructur.es/homeworks/",
            "https://fa26.datastructur.es/homeworks/hw01/",
            "https://fa26.datastructur.es/homeworks/hw01/#appendix-common-issues",
            "https://fa26.datastructur.es/homeworks/hw01/#homework-1-setup",
            "https://fa26.datastructur.es/homeworks/hw01/#main-content",
            "https://fa26.datastructur.es/homeworks/hw01/#task-0-lab-and-discussion-form",
            "https://fa26.datastructur.es/homeworks/hw01/#task-1-install-git",
            "https://fa26.datastructur.es/homeworks/hw01/#task-2-create-github-repository",
            "https://fa26.datastructur.es/homeworks/hw01/#task-3-set-up-git",
            "https://fa26.datastructur.es/homeworks/hw01/#task-4-authenticate-to-github",
            "https://fa26.datastructur.es/homeworks/hw01/#task-5-cloning-repositories",
            "https://fa26.datastructur.es/homeworks/hw01/#task-6-set-up-intellij",
            "https://fa26.datastructur.es/homeworks/hw01/#task-7-install-java",
            "https://fa26.datastructur.es/homeworks/hw01/#task-8-write-code-in-intellij",
            "https://fa26.datastructur.es/homeworks/hw01/#task-9-submitting-your-work",
            "https://fa26.datastructur.es/homeworks/hw01/#tools-overview-git",
            "https://fa26.datastructur.es/homeworks/hw01/#tools-overview-terminal",
            "https://fa26.datastructur.es/homeworks/hw02/",
            "https://fa26.datastructur.es/homeworks/hw03/",
            "https://fa26.datastructur.es/homeworks/hw05/",
            "https://fa26.datastructur.es/labs/",
            "https://fa26.datastructur.es/labs/lab01/",
            "https://fa26.datastructur.es/labs/lab02/",
            "https://fa26.datastructur.es/labs/lab02/faq/",
            "https://fa26.datastructur.es/labs/lab03/",
            "https://fa26.datastructur.es/labs/lab03/faq/",
            "https://fa26.datastructur.es/labs/lab04/",
            "https://fa26.datastructur.es/labs/lab04/faq/",
            "https://fa26.datastructur.es/labs/lab05/"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://fa26.datastructur.es/",
        "https://fa26.datastructur.es/homeworks/",
        "https://fa26.datastructur.es/homeworks/hw01"
      ],
      "lab_results": [
        {
          "lab": "lab02",
          "commit": "957e6e4e90c81b42f1ce5561e4fbe7cfe73549c3",
          "status": "Maven/Gradle 通过",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/lab02/reports/lab02.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41439135159",
          "junit": {
            "tests": 11,
            "failures": 0,
            "errors": 0,
            "skipped": 0
          }
        },
        {
          "lab": "lab03",
          "commit": "1895466a4302f36a4c9708d20bfc20e9bfaf30ef",
          "status": "Maven/Gradle 通过",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/lab03/reports/lab03.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41439125348",
          "junit": {
            "tests": 14,
            "failures": 0,
            "errors": 0,
            "skipped": 0
          }
        },
        {
          "lab": "lab05",
          "commit": "ed0b04207f834a9fc1775b1242ae5cb285d8df13",
          "status": "Maven/Gradle 通过",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/lab05/reports/lab05.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41439624002",
          "junit": {
            "tests": 19,
            "failures": 0,
            "errors": 0,
            "skipped": 0
          }
        },
        {
          "lab": "lab06",
          "commit": "779ce04a7e4663a5afa81d64094e025e856028eb",
          "status": "Maven/Gradle 通过",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/lab06/reports/lab06.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41439679201",
          "junit": {
            "tests": 7,
            "failures": 0,
            "errors": 0,
            "skipped": 0
          }
        },
        {
          "lab": "lab07",
          "commit": "9910ac2bf11747e2a96ce4ea6dbcec84ec93414c",
          "status": "Maven/Gradle 通过",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/lab07/reports/lab07.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41440024769",
          "junit": {
            "tests": 1,
            "failures": 0,
            "errors": 0,
            "skipped": 0
          }
        },
        {
          "lab": "lab09",
          "commit": "b178229e0f760400bdfa68705e94397ee3155147",
          "status": "Maven/Gradle 通过",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/lab09/reports/lab09.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41440773301",
          "junit": {
            "tests": 26,
            "failures": 0,
            "errors": 0,
            "skipped": 0
          }
        },
        {
          "lab": "lab10",
          "commit": "b1d9ab59b89cc5339daf6771e3bce60bd4c8931d",
          "status": "Maven/Gradle 通过；另验证 1 个原题预期失败",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/lab10/reports/lab10.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41441408810",
          "junit": {
            "tests": 16,
            "failures": 1,
            "errors": 0,
            "skipped": 0
          }
        },
        {
          "lab": "proj1",
          "commit": "ee62670ca4d1fa4b6bf32e8b545ae6df0e0909f9",
          "status": "Maven/Gradle 通过",
          "report": "https://github.com/edidada/cs61b-fa26/blob/edidada/proj1/reports/proj1.md",
          "run_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41443114382",
          "junit": {
            "tests": 4,
            "failures": 0,
            "errors": 0,
            "skipped": 0
          }
        }
      ]
    },
    {
      "id": "Algo",
      "title": "Coursera: Algorithms I & II",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/Algo/",
      "course_urls": [
        "https://www.coursera.org/learn/algorithms-part1",
        "https://www.coursera.org/learn/algorithms-part2"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "Algo",
          "name": "princeton-algorithms-starters",
          "language": "java",
          "version": "Princeton Algorithms I/II官方滚动作业ZIP，2026-11-03核实；无明确年度期次",
          "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/percolation/specification.php",
          "archives": [
            {
              "directory": "hello",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/hello/hello.zip",
              "sha256": "257a17cace8461a834318feb5ca1cf1c3f658b4c5f52975db5597625b55aae83",
              "bytes": 1523295
            },
            {
              "directory": "percolation",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/percolation/percolation.zip",
              "sha256": "b40ebae60155ea9672d9930e9fbfa665ed9cba5dfc5a904d4dffd0ffc8c7aaf4",
              "bytes": 2482486
            },
            {
              "directory": "queues",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/queues/queues.zip",
              "sha256": "a39fcb7ef605a96d30f544fa41ff84f093e56aa06e5a4fce8255c8622268be1c",
              "bytes": 1745523
            },
            {
              "directory": "collinear",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/collinear/collinear.zip",
              "sha256": "262a163691a75ffac76a3a4c25bd1643ab1858a01c235c1187a6ecf51b28beca",
              "bytes": 1737702
            },
            {
              "directory": "8puzzle",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/8puzzle/8puzzle.zip",
              "sha256": "153cc3f015d91c3378dbb5b4effa0a114e544a2eb91a37ab177002d88fb9ac4b",
              "bytes": 1485877
            },
            {
              "directory": "kdtree",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/kdtree/kdtree.zip",
              "sha256": "f041e1611be23b2536f88f9b49a0ed1bd1386a610f86ca356197da82bc338fdc",
              "bytes": 21675240
            },
            {
              "directory": "wordnet",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/wordnet/wordnet.zip",
              "sha256": "dc7eb3283a2ed734004e05e53c7f0c67949d728a365a2694587c7dfaeca09156",
              "bytes": 11048452
            },
            {
              "directory": "seam",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/seam/seam.zip",
              "sha256": "ca389626ef575ffde8715b377142409783149e531fa0284dea8f45302b16212d",
              "bytes": 2464836
            },
            {
              "directory": "baseball",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/baseball/baseball.zip",
              "sha256": "e4927719bb1b83acebb6734a72e5e1c4962136a122bdb4c387e002342c965fbb",
              "bytes": 1302326
            },
            {
              "directory": "boggle",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/boggle/boggle.zip",
              "sha256": "bac07fc7086e404b842c4605c87415ef3e81a59819e22d660463057baa99ab79",
              "bytes": 5204816
            },
            {
              "directory": "burrows",
              "url": "https://coursera.cs.princeton.edu/algs4/assignments/burrows/burrows.zip",
              "sha256": "fd01fa5934a9f746531d95b58a04aa9128a7d69b26f1119b96a45697f258a533",
              "bytes": 3481858
            }
          ],
          "repository": "edidada/princeton-algorithms-starters",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/princeton-algorithms-starters",
          "local_path": "D:\\develops\\git\\github\\java\\princeton-algorithms-starters",
          "work_branch": "edidada/princeton-algorithms-starters-labs",
          "local_commit": "57751bef77db4c2385b466623449824d5753fb5a",
          "verified_at": "2026-11-03",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "11个作业实现及CI见lab_results；本条local_commit为官方发行包导入基线"
        }
      ],
      "status": "官方公开starter已导入；期次以来源说明为准",
      "labs_status": "11个公开作业（含可选hello）均已实现，独立分支/yml，JDK17 Maven和Gradle CI通过；未运行Coursera私有评分与部分可选GUI/挑战",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/数据结构与算法/Algo.md",
      "csdiy_source_blob": "1fc8cbb242fd44785b9c51629507e6dd76e4bd5f",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/Princeton-Algorithm"
      ],
      "current_document_urls": [
        "https://algs4.cs.princeton.edu/code/",
        "https://algs4.cs.princeton.edu/home/",
        "https://github.com/PKUFlyingPig/Princeton-Algorithm",
        "https://www.coursera.org",
        "https://www.coursera.org/learn/algorithms-part1",
        "https://www.coursera.org/learn/algorithms-part2"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.coursera.org/learn/algorithms-part1",
          "resolved_url": "https://www.coursera.org/learn/algorithms-part1",
          "http_status": 200,
          "title": "Algorithms, Part I | Coursera",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://coursera.cs.princeton.edu/algs4/assignments/percolation/specification.php"
      ],
      "additional_source_audit": [
        {
          "url": "https://www.coursera.org/learn/algorithms-part1",
          "resolved_url": "https://www.coursera.org/learn/algorithms-part1",
          "http_status": 200,
          "title": "Algorithms, Part I | Coursera",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "lab_results": [
        {
          "lab": "percolation",
          "commit": "6fada68c650693363f1108ea2584196bea21365f",
          "status": "JDK17 Maven/Gradle各4组测试通过；200随机网格逐步BFS对照、backwash、Monte Carlo",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/percolation/reports/percolation.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41642716535"
        },
        {
          "lab": "queues",
          "commit": "b1b495f6f6e0905dfc220697f86266d60a685a14",
          "status": "JDK17 Maven/Gradle各4组测试通过；25000次JDK对照、随机快照、实际Permutation CLI",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/queues/reports/queues.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41643696898"
        },
        {
          "lab": "collinear",
          "commit": "dc2c3ee082a178f17923c8074bc78419f183fcb0",
          "status": "JDK17 Maven/Gradle各5组测试通过；原始input8、300组整数叉积oracle、异常与防御复制、最大线段去重",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/collinear/reports/collinear.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41645301963"
        },
        {
          "lab": "8puzzle",
          "commit": "af60bba4a48765ec1561627549d96a2b04c3afe4",
          "status": "JDK17 Maven/Gradle各5组测试通过；24种2x2、100个BFS对照、官方0至31步、原始客户端/CLI",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/8puzzle/reports/8puzzle.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41645832775"
        },
        {
          "lab": "kdtree",
          "commit": "60be106ed24d20a0e75e69bd64c981b7486d1e7a",
          "status": "JDK17 Maven/Gradle各5组测试通过；1800随机查询独立几何oracle、8000点退化树、官方十万点、Xvfb绘图",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/kdtree/reports/kdtree.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41646577605"
        },
        {
          "lab": "wordnet",
          "commit": "c993401d40470dbf4283faf313334746c63b1ee1",
          "status": "JDK17 Maven/Gradle各6组测试通过；100随机有向图Floyd oracle、20000节点深链、完整词典Outcast与CLI",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/wordnet/reports/wordnet.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41647395338"
        },
        {
          "lab": "baseball",
          "commit": "abb0a000d464e951a8a5aeb93d332afe67f3a062",
          "status": "JDK17 Maven/Gradle各5组测试通过；250随机赛程穷举oracle、逐个验证淘汰证明、官方4/5/12队CLI",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/baseball/reports/baseball.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41648098764"
        },
        {
          "lab": "boggle",
          "commit": "08693200989716f0a1622349afea4dfcf328e58c",
          "status": "JDK17 Maven/Gradle各5组测试通过；100棋盘独立简单路径oracle、原始33/84及YAWL压力分数；吞吐量中位17709.9棋盘/秒",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/boggle/reports/boggle.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41648812211"
        },
        {
          "lab": "seam",
          "commit": "c7ae24259f8ace29c126f64507b6178828eeb444",
          "status": "JDK17 Maven/Gradle各5组测试通过；120随机小图穷举接缝、30图混合删除至1x1、真实图片删除100列30行并导出PNG",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/seam/reports/seam.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41655969344"
        },
        {
          "lab": "burrows",
          "commit": "894203383ac60ea1c2565bc8f3391a3313d86408",
          "status": "JDK17 Maven/Gradle各3组CSA测试；1000旋转oracle、30万周期串、官方二进制fixtures、1MB随机及完整Huffman压缩往返",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/burrows/reports/burrows.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656769353"
        },
        {
          "lab": "hello",
          "commit": "e3afe8628bd0cf29c87d900900a64534b31636de",
          "status": "JDK17 Maven/Gradle构建通过；127次实际CLI检查，含20000词流与120次随机抽样观察",
          "report": "https://github.com/edidada/princeton-algorithms-starters/blob/edidada/hello/reports/hello.md",
          "run_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656932921"
        }
      ]
    },
    {
      "id": "6.006",
      "title": "MIT 6.006: Introduction to Algorithms",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/6.006/",
      "course_urls": [
        "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/",
        "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/pages/assignments/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "6.006",
          "name": "mit-6006-s20",
          "language": "py",
          "version": "Spring 2020 OCW完整公开作业；比原2011版更新，不冒充2026在读期次",
          "evidence": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/pages/assignments/",
          "archives": [
            {
              "directory": "ps0",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/a100caad66c721bdbec9365c4a9d51e3_MIT6_006S20_ps0-template.zip",
              "sha256": "2380cf436a1face46e7d831d3dbd8f067c804b5d16f2b9153e39fdcccf89edf7",
              "bytes": 10723
            },
            {
              "directory": "ps1",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/97dc64778477b4f9522a77fa7df13ac6_MIT6_006S20_ps1-template.zip",
              "sha256": "0910b080475558dfe1a8d6924607266ff884bd199fa5191b78c8a7537ac318db",
              "bytes": 11601
            },
            {
              "directory": "ps2",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/50f2e779676fcca76901549a9d37a1ea_MIT6_006S20_ps2-template.zip",
              "sha256": "b1d83cf94bc96fe800c826ca0a554bde826c166fe0025b575665b9d8ae3de1ef",
              "bytes": 21477
            },
            {
              "directory": "ps3",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/cbac55d8c2eccf892a6bde90e785393a_MIT6_006S20_ps3-template.zip",
              "sha256": "0fe8574e18b5a2d504237dec94b6eb70d10696cfbe506fc395943ae7185a761c",
              "bytes": 10720
            },
            {
              "directory": "ps4",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/f17f5875e08b3c968496d54e79b229c3_MIT6_006S20_ps4-template.zip",
              "sha256": "4ff219e60016eabe2708adc53c942fb74b3651a6c265085f7af3c55084249f35",
              "bytes": 15009
            },
            {
              "directory": "ps5",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/205af4c0fa89edb14def915ecd59a382_MIT6_006S20_ps5-template.zip",
              "sha256": "33a1a2d33a2216014a389c92e6c4ffc84fadd7a347ca20bd51445d19effedfe0",
              "bytes": 11294
            },
            {
              "directory": "ps6",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/347724142015b7f29d89ef586ef85654_MIT6_006S20_ps6-template.zip",
              "sha256": "c94e077d9d46e900b485e1608ec7ca99a51d99340794baf09b936f4c2e78dcce",
              "bytes": 11891
            },
            {
              "directory": "ps7",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/d011a036b639af69793a3611d424163d_MIT6_006S20_ps7-template.zip",
              "sha256": "2e605d82950dde5c3e56b2a9a77c4b19dd13ebaf01f2d5b021d101a70668f4b9",
              "bytes": 16463
            },
            {
              "directory": "ps8",
              "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/9c25a40208e1f4db7ce22cce6c72eead_MIT6_006S20_ps8-template.zip",
              "sha256": "5e9b098632cf5615cb8fd7df9917cf5c81dd50ee566eb98770f31f8714a963dd",
              "bytes": 10567
            }
          ],
          "repository": "edidada/mit-6006-s20",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/mit-6006-s20",
          "local_path": "D:\\develops\\git\\github\\py\\mit-6006-s20",
          "work_branch": "edidada/mit-6006-s20-labs",
          "local_commit": "57548becb46993d5d4047041b7196ce1622a3ade",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "最新已核实完整公开OCW版为Spring2020；非2026期次",
      "labs_status": "PS0-PS7编程题已完成并通过原测试及独立oracle；PS1-PS7其他书面题和PS8未完成",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据结构与算法/6.006.md",
      "csdiy_source_blob": "b5c75cf139eaf2beb430a609b5c4e2b3896a165c",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/",
        "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/pages/assignments/",
        "https://www.bilibili.com/video/BV1b7411e7ZP"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/",
          "resolved_url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/",
          "http_status": 200,
          "title": "Introduction to Algorithms | Electrical Engineering and Computer Science | MIT OpenCourseWare",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/pages/assignments/"
          ]
        },
        {
          "url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/pages/assignments/",
          "resolved_url": "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/pages/assignments/",
          "http_status": 200,
          "title": "Assignments | Introduction to Algorithms | Electrical Engineering and Computer Science | MIT OpenCourseWare",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-fall-2011/pages/assignments/"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/pages/assignments/"
      ],
      "lab_results": [
        {
          "lab": "ps0-programming",
          "commit": "a9064af478451310f5afdb5c36fec9fbd3dbf004",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps0-programming/reports/ps0-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41456806233"
        },
        {
          "lab": "ps1-programming",
          "commit": "5aa5403af235d1142fe377c972f82fd63378a6bb",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps1-programming/reports/ps1-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41465901211"
        },
        {
          "lab": "ps2-programming",
          "commit": "dedb2dcf34a4053aac32297189666dd72f7b1a44",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps2-programming/reports/ps2-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41465980206"
        },
        {
          "lab": "ps3-programming",
          "commit": "59e040a4469e0800bca1b48bad88d7faee4d7d17",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps3-programming/reports/ps3-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41466073178"
        },
        {
          "lab": "ps4-programming",
          "commit": "8c3bdca37e644a82b6ea6065e8f5c6f78b46cb6d",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps4-programming/reports/ps4-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41466196748"
        },
        {
          "lab": "ps5-programming",
          "commit": "1b8975922ecb0cfbf4b80f08d8413cd055282e37",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps5-programming/reports/ps5-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41466289436"
        },
        {
          "lab": "ps6-programming",
          "commit": "9eb9ed9c05144ca03f7270ba51d448043c6bf636",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps6-programming/reports/ps6-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41466387237"
        },
        {
          "lab": "ps7-programming",
          "commit": "32571d7e64439e66f3b1af399c5ce0701efe06ca",
          "status": "仅编程题：原5测试+独立oracle共7项通过；其余书面题未完成",
          "report": "https://github.com/edidada/mit-6006-s20/blob/edidada/ps7-programming/reports/ps7-programming.md",
          "run_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41466999557"
        }
      ]
    },
    {
      "id": "6.046",
      "title": "MIT 6.046: Design and Analysis of Algorithms",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/6.046/",
      "course_urls": [
        "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/",
        "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/数据结构与算法/6.046.md",
      "csdiy_source_blob": "ab9541bc07bf5c9f703e920ebb79f1c98c930843",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/",
        "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/",
        "https://www.bilibili.com/video/BV1A7411E737"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/",
          "resolved_url": "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/",
          "http_status": 200,
          "title": "Design and Analysis of Algorithms | Electrical Engineering and Computer Science | MIT OpenCourseWare",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/"
          ]
        },
        {
          "url": "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/",
          "resolved_url": "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/",
          "http_status": 200,
          "title": "Assignments | Design and Analysis of Algorithms | Electrical Engineering and Computer Science | MIT OpenCourseWare",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/"
      ],
      "additional_source_audit": [
        {
          "url": "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/",
          "resolved_url": "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/",
          "http_status": 200,
          "title": "Design and Analysis of Algorithms | Electrical Engineering and Computer Science | MIT OpenCourseWare",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/"
          ]
        }
      ],
      "source_resolution": {
        "status": "identified-written-problemsets-no-fixed-code",
        "evidence": "https://ocw.mit.edu/courses/6-046j-design-and-analysis-of-algorithms-spring-2015/pages/assignments/",
        "verified_at": "2026-11-03"
      },
      "repository_note": "已核实Spring2015 OCW公开版为10份书面problem set，要求算法描述/例子/正确性证明/复杂度并交PDF；唯一ZIP是LaTeX排版模板，不是编程Lab。未确证更近期公开同名代码实验，不把论文题答案或LaTeX模板当作代码starter。"
    },
    {
      "id": "CS170",
      "title": "UCB CS170: Efficient Algorithms and Intractable Problems",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84%E4%B8%8E%E7%AE%97%E6%B3%95/CS170/",
      "course_urls": [
        "https://cs170.org/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS170",
          "repository": "Berkeley-CS170/cs170-fa26-coding",
          "fork_name": "cs170-fa26-coding",
          "version": "Fall 2026",
          "evidence": "https://github.com/Berkeley-CS170",
          "language": "py",
          "source_commit": "6e58acaee90a6a325b8686ce5cedb35f2e6d6020",
          "source_branch": "main",
          "source_pushed_at": "2026-09-08T20:48:35Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs170-fa26-coding",
          "local_path": "D:\\develops\\git\\github\\py\\cs170-fa26-coding",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs170-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "6e58acaee90a6a325b8686ce5cedb35f2e6d6020"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据结构与算法/CS170.md",
      "csdiy_source_blob": "401008385dd061ec29e02461dd909b0f7c633f06",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/UCB-CS170"
      ],
      "current_document_urls": [
        "https://cs170.org/",
        "https://github.com/PKUFlyingPig/UCB-CS170",
        "https://www.bilibili.com/video/BV1BU4y1b7RK"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs170.org/",
          "resolved_url": "https://cs170.org/",
          "http_status": 200,
          "title": "CS 170 Fall 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://cs170.org/"
      ]
    },
    {
      "id": "6031",
      "title": "MIT 6.031: Software Construction",
      "csdiy": "https://csdiy.wiki/%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/6031/",
      "course_urls": [
        "https://web.mit.edu/6.031/",
        "https://web.mit.edu/6.031/www/sp22/",
        "https://web.mit.edu/6.031/www/sp21/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "已确认官方渠道；受限材料尚未获取，实验未完成",
      "verified_at": null,
      "csdiy_source_path": "docs/软件工程/6031.md",
      "csdiy_source_blob": "91621617fb955ef117c94b0de0b4ba5bd8b86628",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/MIT6.031-software-construction",
        "https://github.com/pengzhangzhi/self-taught-CS/tree/main/Software%20Construction"
      ],
      "current_document_urls": [
        "https://github.com/PKUFlyingPig/MIT6.031-software-construction",
        "https://github.com/pengzhangzhi/self-taught-CS/tree/main/Software%20Construction",
        "https://ocw.mit.edu/courses/electrical-engineering-and-computer-science/6-005-software-construction-spring-2016/",
        "https://web.mit.edu/6.031/",
        "https://web.mit.edu/6.031/www/sp21/",
        "https://web.mit.edu/6.031/www/sp22/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.mit.edu/6.102/www/sp26/",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/",
          "http_status": 200,
          "title": "6.102: Software Construction",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/project/starb/",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/",
            "https://web.mit.edu/6.102/www/sp26/psets/ps1/",
            "https://web.mit.edu/6.102/www/sp26/psets/ps2/",
            "https://web.mit.edu/6.102/www/sp26/psets/ps3/",
            "https://web.mit.edu/6.102/www/sp26/psets/ps4/",
            "https://web.mit.edu/6.102/www/sp26/psets/ps4/reflection/beta.html"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/project/starb/",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/project/starb/",
          "http_status": 200,
          "title": "Project: ⭐️⚔️",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@asking_hint_e-g",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@assignment_only_iteration",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@awesome_animation_celebrate",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@because_short_timeframe",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@before_iteration_1",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@beyond_sending_blank",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@blank_star_battle",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@both_group_members",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@branches_pull_reqs",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@check-ins_your_ta",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@client_may_either",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@client_must_support",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@client_web_page",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@considering_those_two",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@contributions_include_writing",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@design_freedom",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@design_test_implement",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@design_you_need",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@didit_compile_your",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@do_class_constellation",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@don-t_rely_manual",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@drawing_prototype_you",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@during_project_class",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@each_group_member",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@each_manual_test",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@every_team_member",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@ex-dividing_the_work-dividing_the_work",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@ex-spec-specification",
            "https://web.mit.edu/6.102/www/sp26/project/starb/#@example_imagine_you"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://web.mit.edu/6.102/www/sp26/psets/ps0/"
      ],
      "version_note": "Spring 2026 6.102（原6.031后继）",
      "repository_note": "当前6.102 Spring2026需MIT权限；另核实原CSDIY已引用的[6.005 Spring2016官方PS0–PS4 ZIP](https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/MIT6031-source-audit.md)，仅为前身课程历史补充，不替换当期starter。",
      "source_resolution": {
        "status": "identified-authenticated-git",
        "evidence": "https://web.mit.edu/6.102/www/sp26/psets/ps0/",
        "verified_at": "2026-11-02"
      },
      "additional_source_audit": [
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        },
        {
          "url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
          "resolved_url": "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
          "http_status": 200,
          "title": "Problem Set 0: Turtle Graphics",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@6-102_use_mocha",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@actually_commit_changes",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@addition_always_good",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_cloning_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@after_you-ve_finished",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@again_see_your",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@assert_two_numbers",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@autograder_test_cases",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@before_committing_files",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@but_if_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@cd_ps0-username",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_you_can",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@check_your_understanding",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_1_acute",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_acute_angle",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@chordlength_tests_summary",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@clone_your_repo",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@command_line_run",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_implementations_these_functions",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@commit_git_once_you-re_happy_your_solutions_problem_commit",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@copy_entire_command",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@course_about_three",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@create_your_remote",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@deadlines_problem_set",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@detailed_requirements_read",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_feedback_provided",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@didit_you_push",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_change_any",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@don-t_recommend_you",
            "https://web.mit.edu/6.102/www/sp26/psets/ps0/#@drawpersonalart_only_you"
          ]
        }
      ],
      "supplementary_official_archives": {
        "course": "MIT 6.005 Software Construction",
        "term": "Spring2016",
        "relationship": "CSDIY原条目已列出的前身课程OCW资料；非6.031/6.102当期starter",
        "audit_report": "courses/lab-reports/MIT6005-S16-download-audit.json",
        "downloads": [
          {
            "assignment": "ps0",
            "url": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps0/ps0.zip",
            "sha256": "62a60c8bdec655ffa01441580cac04895705f5d517ab68edab41efcd0c68c5b6",
            "bytes": 19500,
            "java_files": 11,
            "todo_markers": 9,
            "official_assignment_page": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps0/",
            "download_link_on_page": true
          },
          {
            "assignment": "ps1",
            "url": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps1/ps1.zip",
            "sha256": "fe0ad6df0e6c552e67f90e8a86301ef31d5a753b19a5d9b26957a7b831a568d1",
            "bytes": 90646,
            "java_files": 10,
            "todo_markers": 3,
            "official_assignment_page": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps1/",
            "download_link_on_page": true
          },
          {
            "assignment": "ps2",
            "url": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps2/ps2.zip",
            "sha256": "ed7bfc0b93618d94a8249a1d9e7a3e4537d29b021b1f66542668218b4e19e080",
            "bytes": 19733,
            "java_files": 10,
            "todo_markers": 49,
            "official_assignment_page": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps2/",
            "download_link_on_page": true
          },
          {
            "assignment": "ps3",
            "url": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps3/ps3.zip",
            "sha256": "34149911909271bb9b0b331c0ccfae241719ed1810ec4c957c0109fd4820dd55",
            "bytes": 1363201,
            "java_files": 9,
            "todo_markers": 6,
            "official_assignment_page": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps3/",
            "download_link_on_page": true
          },
          {
            "assignment": "ps4",
            "url": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps4/ps4.zip",
            "sha256": "0a6582540c691f9055773ec1382fefe41bdcc3d7e33bdeff53ab98fa49aaf312",
            "bytes": 12354,
            "java_files": 4,
            "todo_markers": 20,
            "official_assignment_page": "https://ocw.mit.edu/ans7870/6/6.005/s16/psets/ps4/",
            "download_link_on_page": true
          }
        ],
        "status": "五个官方ZIP已下载静态检查，未fork/clone，未实现或运行实验"
      },
      "source_audit_reports": [
        "courses/lab-reports/MIT6031-source-audit.md"
      ]
    },
    {
      "id": "CS169",
      "title": "UCB CS169: software engineering",
      "csdiy": "https://csdiy.wiki/%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/CS169/",
      "course_urls": [
        "http://www.saasbook.info/courses"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS169",
          "repository": "saasbook/hw-ruby-intro",
          "fork_name": "cs169-hw-ruby-intro",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "fbccbea61a4324d15f92ccf193e8ee8345ad93fa",
          "source_branch": "main",
          "source_pushed_at": "2026-10-15T17:33:01Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-ruby-intro",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-ruby-intro",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "fbccbea61a4324d15f92ccf193e8ee8345ad93fa"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-http-intro",
          "fork_name": "cs169-hw-http-intro",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "4c3dcb7c426e7a7feec57d53562d6c31da84d59a",
          "source_branch": "main",
          "source_pushed_at": "2026-10-15T17:33:00Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-http-intro",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-http-intro",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "4c3dcb7c426e7a7feec57d53562d6c31da84d59a"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-sinatra-saas-wordguesser",
          "fork_name": "cs169-hw-sinatra-saas-wordguesser",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "d79acdb98f30af63e2592b3f1eaa29b502853302",
          "source_branch": "main",
          "source_pushed_at": "2026-10-06T08:42:13Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-sinatra-saas-wordguesser",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-sinatra-saas-wordguesser",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "d79acdb98f30af63e2592b3f1eaa29b502853302"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-rails-intro",
          "fork_name": "cs169-hw-rails-intro",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "ea2b3917ae610de5f0d92ee0601e78f1b1141646",
          "source_branch": "main",
          "source_pushed_at": "2026-10-19T16:48:59Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-rails-intro",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-rails-intro",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "ea2b3917ae610de5f0d92ee0601e78f1b1141646"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-activerecord-practice",
          "fork_name": "cs169-hw-activerecord-practice",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "d0c11bc6ff46198b5aa7727d91cea0d614dd7c92",
          "source_branch": "main",
          "source_pushed_at": "2026-10-15T17:33:02Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-activerecord-practice",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-activerecord-practice",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "d0c11bc6ff46198b5aa7727d91cea0d614dd7c92"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-rspec-rails-intro",
          "fork_name": "cs169-hw-rspec-rails-intro",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "b7a7e309af476f558a5f1e25edeaf013e02721df",
          "source_branch": "main",
          "source_pushed_at": "2026-10-22T18:09:22Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-rspec-rails-intro",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-rspec-rails-intro",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "b7a7e309af476f558a5f1e25edeaf013e02721df"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-bdd-new-feature",
          "fork_name": "cs169-hw-bdd-new-feature",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "276700938a777c6e3f8f99c5ef5a0f148b0a9819",
          "source_branch": "main",
          "source_pushed_at": "2026-10-22T08:19:24Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-bdd-new-feature",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-bdd-new-feature",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "276700938a777c6e3f8f99c5ef5a0f148b0a9819"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-bdd-cucumber",
          "fork_name": "cs169-hw-bdd-cucumber",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "3ce09623d15f6e034469ef6c7321c518b7615bbf",
          "source_branch": "main",
          "source_pushed_at": "2026-10-22T08:19:27Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-bdd-cucumber",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-bdd-cucumber",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "3ce09623d15f6e034469ef6c7321c518b7615bbf"
        },
        {
          "course": "CS169",
          "repository": "saasbook/hw-agile-iterations",
          "fork_name": "cs169-hw-agile-iterations",
          "version": "当前教材官方练习；同名课程学期另核",
          "evidence": "https://github.com/saasbook",
          "language": "ruby",
          "source_commit": "d7099192cddf98b49cb3d54b76678f3c94e3a046",
          "source_branch": "main",
          "source_pushed_at": "2026-11-02T07:54:44Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs169-hw-agile-iterations",
          "local_path": "D:\\develops\\git\\github\\ruby\\cs169-hw-agile-iterations",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs169-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "d7099192cddf98b49cb3d54b76678f3c94e3a046"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/软件工程/CS169.md",
      "csdiy_source_blob": "015cdae3b02442218b0697e24dd450ed10c7fda1",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/CS169-Software-Engineering",
        "https://github.com/PKUFlyingPig/CS169-Software-Engineering/blob/master/saasbook.pdf"
      ],
      "current_document_urls": [
        "http://www.saasbook.info/courses",
        "https://github.com/PKUFlyingPig/CS169-Software-Engineering",
        "https://github.com/PKUFlyingPig/CS169-Software-Engineering/blob/master/saasbook.pdf",
        "https://www.edx.org/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.saasbook.info/courses",
          "error": "HTTP Error 404: Not Found"
        }
      ],
      "reviewed_course_urls": []
    },
    {
      "id": "17803",
      "title": "CMU 17-803: Empirical Methods",
      "csdiy": "https://csdiy.wiki/%E8%BD%AF%E4%BB%B6%E5%B7%A5%E7%A8%8B/17803/",
      "course_urls": [
        "https://bvasiles.github.io/empirical-methods/",
        "https://bvasiles.github.io/empirical-methods/fall-2022/",
        "https://bvasiles.github.io/empirical-methods/spring-2021/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "作业未公开；未实现",
      "verified_at": null,
      "csdiy_source_path": "docs/软件工程/17803.md",
      "csdiy_source_blob": "6dac825f1f968f5c9d14332abb914fe9a7f82403",
      "current_document_github_links": [
        "https://github.com/bvasiles/empirical-methods"
      ],
      "current_document_urls": [
        "https://bvasiles.github.io/",
        "https://bvasiles.github.io/empirical-methods/",
        "https://bvasiles.github.io/empirical-methods/fall-2018/",
        "https://bvasiles.github.io/empirical-methods/fall-2022/",
        "https://bvasiles.github.io/empirical-methods/spring-2021/",
        "https://github.com/bvasiles/empirical-methods",
        "https://www.youtube.com/playlist?list=PLuPUOEODcOmsiOxD7LK5EcQcj34Y9NwYg",
        "https://www.youtube.com/watch?v=IDtePCle3Qc"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://bvasiles.github.io/empirical-methods/",
          "resolved_url": "https://bvasiles.github.io/empirical-methods/",
          "http_status": 200,
          "title": "empirical-methods | Homepage for 17-803 “Empirical Methods” at Carnegie Mellon University",
          "github_links": [
            "https://github.com/bvasiles",
            "https://github.com/bvasiles/empirical-methods"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://bvasiles.github.io/empirical-methods/"
      ],
      "repository_note": "Spring2026官网明确Assignments/private announcements在CMU Canvas发放，阅读材料Google Drive需CMU身份；公开GitHub为课程网站与讲义，不冒充实验starter。",
      "additional_source_audit": [
        {
          "url": "https://bvasiles.github.io/empirical-methods/",
          "resolved_url": "https://bvasiles.github.io/empirical-methods/",
          "http_status": 200,
          "title": "empirical-methods | Homepage for 17-803 “Empirical Methods” at Carnegie Mellon University",
          "github_links": [
            "https://github.com/bvasiles",
            "https://github.com/bvasiles/empirical-methods"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "source_resolution": {
        "status": "identified-authenticated-course-distribution",
        "evidence": "https://bvasiles.github.io/empirical-methods/",
        "verified_at": "2026-11-03"
      },
      "version_note": "Spring2026"
    },
    {
      "id": "CSAPP",
      "title": "CMU 15-213: CSAPP",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E5%9F%BA%E7%A1%80/CSAPP/",
      "course_urls": [
        "http://csapp.cs.cmu.edu/",
        "http://csapp.cs.cmu.edu/3e/labs.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CSAPP",
          "name": "csapp-student-handouts",
          "language": "c",
          "version": "CSAPP 3e 官方公开 student handout；未冒充校内定制期次",
          "evidence": "https://csapp.cs.cmu.edu/3e/labs.html",
          "archives": [
            {
              "directory": "datalab",
              "url": "https://csapp.cs.cmu.edu/3e/datalab-handout.tar",
              "sha256": "a3bd21b752ecc7724d284417b1e19aa9f3839554893a4282ebe8e901c9fb2e02",
              "bytes": 1075200
            },
            {
              "directory": "archlab",
              "url": "https://csapp.cs.cmu.edu/3e/archlab-handout.tar",
              "sha256": "586fc3347214ccd90e1c7cbfa74560c59584f8cf452d81c653acfd73344797d4",
              "bytes": 1392640
            },
            {
              "directory": "cachelab",
              "url": "https://csapp.cs.cmu.edu/3e/cachelab-handout.tar",
              "sha256": "de37f176d21338c65fc5bd5eb163c06df97fda2a3f1d21f577e25247f80ba64b",
              "bytes": 4116480
            },
            {
              "directory": "perflab",
              "url": "https://csapp.cs.cmu.edu/3e/perflab-handout.tar",
              "sha256": "ecd223d4809033a25313eec832626973089b09b9d25abaf17128e0159a57fc0f",
              "bytes": 51200
            },
            {
              "directory": "shlab",
              "url": "https://csapp.cs.cmu.edu/3e/shlab-handout.tar",
              "sha256": "3aaad75abb6654eb5073690a3af2bc82f3ac031daccdb85866095566b4b0b8cc",
              "bytes": 81920
            },
            {
              "directory": "malloclab",
              "url": "https://csapp.cs.cmu.edu/3e/malloclab-handout.tar",
              "sha256": "5f7aaeb98fb90e3b59f44627f5ede3eab1f99cf5047492ed40a489e22a859e2c",
              "bytes": 92160
            },
            {
              "directory": "proxylab",
              "url": "https://csapp.cs.cmu.edu/3e/proxylab-handout.tar",
              "sha256": "9664e70733dc7eb467a15f622f0fcf7f110670e34430478ae4f580aafe964b39",
              "bytes": 133120
            }
          ],
          "repository": "edidada/csapp-student-handouts",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/csapp-student-handouts",
          "local_path": "D:\\develops\\git\\github\\c\\csapp-student-handouts",
          "work_branch": "edidada/csapp-student-handouts-labs",
          "local_commit": "806b895a35bed94853a69ae290f7dd024b5d4fd3",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "官方源码已获取；非 GitHub 分发明确标为镜像",
      "labs_status": "Data Lab、Cache Lab 已验证；其余实验未验收",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/计算机系统基础/CSAPP.md",
      "csdiy_source_blob": "ba7451e319ceca74ea1d9ffd8e8ee51a2af0d196",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://csapp.cs.cmu.edu/",
        "http://csapp.cs.cmu.edu/3e/labs.html",
        "https://arthals.ink/about-me",
        "https://arthals.ink/posts/experience/arch-lab",
        "https://arthals.ink/posts/experience/attack-lab",
        "https://arthals.ink/posts/experience/bomb-lab",
        "https://arthals.ink/posts/experience/cache-lab",
        "https://arthals.ink/posts/experience/data-lab",
        "https://arthals.ink/posts/experience/malloc-lab",
        "https://arthals.ink/posts/experience/proxy-lab",
        "https://arthals.ink/posts/experience/tsh-lab",
        "https://space.bilibili.com/354767108/",
        "https://www.bilibili.com/video/BV1cD4y1D7uR",
        "https://www.bilibili.com/video/BV1iW411d7hd"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://csapp.cs.cmu.edu/",
          "resolved_url": "https://csapp.cs.cmu.edu/",
          "http_status": 200,
          "title": "CS:APP3e, Bryant and O'Hallaron",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://csapp.cs.cmu.edu/"
      ],
      "lab_results": [
        {
          "lab": "datalab",
          "commit": "e09a0ded1bbca56d40ef3414d40b72ede0a5fcfc",
          "status": "O0/O2 均 62/62（正确性36/36，操作数26/26）",
          "report": "https://github.com/edidada/csapp-student-handouts/blob/edidada/datalab/reports/datalab.md",
          "run_url": "https://github.com/edidada/csapp-student-handouts/actions/runs/41442593839"
        },
        {
          "lab": "cachelab",
          "commit": "d673fa50ad75b3b282b5326e788a526d307ef09f",
          "status": "原评分器 53/53；miss 288/1228/1993",
          "report": "https://github.com/edidada/csapp-student-handouts/blob/edidada/cachelab/reports/cachelab.md",
          "run_url": "https://github.com/edidada/csapp-student-handouts/actions/runs/41450654812"
        }
      ]
    },
    {
      "id": "CS110",
      "title": "Stanford CS110: Principles of Computer Systems",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E5%9F%BA%E7%A1%80/CS110/",
      "course_urls": [
        "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS110",
          "repository": "xuzheng465/Stanford_CS110",
          "fork_name": "cs110-legacy-starters",
          "language": "cpp",
          "version": "历史CS110 Stanford框架社区镜像，README说明提取starter；assign1/2仍为空函数，不冒充2026官方发行",
          "evidence": "https://github.com/xuzheng465/Stanford_CS110",
          "source_kind": "community-mirror-of-course-starters-not-current-official-release",
          "source_commit": "cfb8b5e6de0c64023e00e4599382c11c0339779f",
          "source_branch": "main",
          "source_pushed_at": "2025-01-23T06:44:15Z",
          "verified_at": "2026-11-03",
          "fork": "https://github.com/edidada/cs110-legacy-starters",
          "local_path": "D:\\develops\\git\\github\\cpp\\cs110-legacy-starters",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs110-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "cfb8b5e6de0c64023e00e4599382c11c0339779f"
        }
      ],
      "status": "历史框架镜像已核实；非当期官方仓库",
      "labs_status": "仅fork/clone历史starter，未实现实验；Stanford校内数据与参考可执行文件不能算完整自学验收",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/计算机系统基础/CS110.md",
      "csdiy_source_blob": "014765a2a52e8afc75ce0747c399a4505ae2a103",
      "current_document_github_links": [
        "https://github.com/xuzheng465/Stanford_CS110"
      ],
      "current_document_urls": [
        "https://github.com/xuzheng465/Stanford_CS110",
        "https://web.stanford.edu/class/archive/cs/cs107/cs107.1246/calendar",
        "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/",
        "https://www.cs.sfu.ca/~ashriram/Courses/CS295/assets/books/CSAPP_2016.pdf",
        "https://www.youtube.com/playlist?list=PLai-xIlqf4JmTNR9aPCwIAOySs1GOm8sQ"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/",
          "resolved_url": "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/",
          "http_status": 200,
          "title": "CS110",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/cgi-bin/lab_signup"
          ]
        },
        {
          "url": "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/cgi-bin/lab_signup",
          "resolved_url": "https://login.stanford.edu/idp/profile/SAML2/Redirect/SSO?execution=e1s1",
          "http_status": 200,
          "title": "Stanford Login - Stale Request",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/",
        "https://github.com/xuzheng465/Stanford_CS110"
      ],
      "additional_source_audit": [
        {
          "url": "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/",
          "resolved_url": "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/",
          "http_status": 200,
          "title": "CS110",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/cgi-bin/lab_signup"
          ]
        }
      ]
    },
    {
      "id": "N2T",
      "title": "Coursera: Nand2Tetris",
      "csdiy": "https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/N2T/",
      "course_urls": [
        "https://www.coursera.org/learn/build-a-computer/home/week/1",
        "https://www.coursera.org/learn/nand2tetris2/home/welcome"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "N2T",
          "repository": "nand2tetris/projects",
          "fork_name": "nand2tetris-projects",
          "language": "verilog",
          "version": "官方滚动 projects 1-12；以固定 SHA 为基线",
          "evidence": "https://www.nand2tetris.org/software",
          "source_commit": "5bd2184edfd4945ff8a28eb0b237c12cdbe9e498",
          "source_branch": "main",
          "source_pushed_at": "2026-10-25T16:44:51Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/nand2tetris-projects",
          "local_path": "D:\\develops\\git\\github\\verilog\\nand2tetris-projects",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/n2t-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "5bd2184edfd4945ff8a28eb0b237c12cdbe9e498"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "Project01-08、10、11实现并通过记录的测试；05人工按键与11交互游戏未验收；09、12未完成",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/体系结构/N2T.md",
      "csdiy_source_blob": "6aba15f9d5970c075adb4884236946f1830f7aa1",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/NandToTetris",
        "https://github.com/PKUFlyingPig/NandToTetris/blob/master/%5B%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E8%A6%81%E7%B4%A0%EF%BC%9A%E4%BB%8E%E9%9B%B6%E5%BC%80%E5%A7%8B%E6%9E%84%E5%BB%BA%E7%8E%B0%E4%BB%A3%E8%AE%A1%E7%AE%97%E6%9C%BA%5D.(%E5%B0%BC%E8%90%A8"
      ],
      "current_document_urls": [
        "https://github.com/PKUFlyingPig/NandToTetris",
        "https://github.com/PKUFlyingPig/NandToTetris/blob/master/%5B%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%B3%BB%E7%BB%9F%E8%A6%81%E7%B4%A0%EF%BC%9A%E4%BB%8E%E9%9B%B6%E5%BC%80%E5%A7%8B%E6%9E%84%E5%BB%BA%E7%8E%B0%E4%BB%A3%E8%AE%A1%E7%AE%97%E6%9C%BA%5D.(%E5%B0%BC%E8%90%A8",
        "https://www.coursera.org",
        "https://www.coursera.org/learn/build-a-computer/home/week/1",
        "https://www.coursera.org/learn/nand2tetris2/home/welcome"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.coursera.org/learn/build-a-computer/home/week/1",
          "resolved_url": "https://www.coursera.org/learn/build-a-computer/home/week/1",
          "http_status": 200,
          "title": "Coursera | Online Courses &amp; Credentials From Top Educators. Join for Free | Coursera",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://www.coursera.org/learn/build-a-computer/home/week/1"
      ],
      "lab_results": [
        {
          "lab": "project01",
          "commit": "05da9f84d1ff1a68d37dfb81275dc12b86b9deb9",
          "status": "官方模拟器15/15测试脚本通过",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project01/reports/project01.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41455917075"
        },
        {
          "lab": "project02",
          "commit": "940c403be1aed6cfdb2c98ba534e8f910815f806",
          "status": "官方模拟器6/6测试脚本通过",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project02/reports/project02.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41456204908"
        },
        {
          "lab": "project03",
          "commit": "d566068a031ba55a39a9c4bb48e59465e5fe1da7",
          "status": "官方模拟器8/8测试脚本通过",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project03/reports/project03.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41457825485"
        },
        {
          "lab": "project04",
          "commit": "9bffa4365bcc105e5920857d238777a9af9f1d68",
          "status": "Mult与FillAutomatic原测试2/2通过",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project04/reports/project04.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41467128585"
        },
        {
          "lab": "project05",
          "commit": "dad0e4ffc793622d415fd8772614137323b1720e",
          "status": "CPU与整机8项原测试+Memory无按键适配1项通过；人工K/Y未验收",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project05/reports/project05.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41468021193"
        },
        {
          "lab": "project06",
          "commit": "d47d44d7d5e0a5897a3e352aa60ba50e53a88fcd",
          "status": "6组测试通过；原Add/Max/Rect机器码逐行对比及Pong符号对照",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project06/reports/project06.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41468265720"
        },
        {
          "lab": "project07",
          "commit": "e11dd736f635877bd2160d4f71420c9ecd3da317",
          "status": "5项原CPU测试+18组溢出边界CPU比较通过",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project07/reports/project07.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41470995774"
        },
        {
          "lab": "project08",
          "commit": "1e079e00f9f3fa60d71d75f1da2f883e3d73ad80",
          "status": "6项原CPU测试通过；递归、嵌套帧及静态变量隔离",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project08/reports/project08.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41471060868"
        },
        {
          "lab": "project10",
          "commit": "cb2020c911eb7c5304b24a8f33f0aa9a1bc496fc",
          "status": "14份原XML对比及边界测试通过；1份旧token参考明确版本适配",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project10/reports/project10.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41472064887"
        },
        {
          "lab": "project11",
          "commit": "8c7bdcac1ddcb96ade280375e6f4221ace25eb3e",
          "status": "原Jack示例编译；3份原VM运行测试+13项集成RAM结果通过；交互游戏仅编译",
          "report": "https://github.com/edidada/nand2tetris-projects/blob/edidada/project11/reports/project11.md",
          "run_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41472329094"
        }
      ]
    },
    {
      "id": "CS61C",
      "title": "UCB CS61C: Great Ideas in Computer Architecture",
      "csdiy": "https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/CS61C/",
      "course_urls": [
        "https://cs61c.org/",
        "https://www.learncs.site/docs/curriculum-resource/cs61c/syllabus"
      ],
      "candidate_repositories": [
        "InsideEmpire/CS61C-Assignment"
      ],
      "verified_repositories": [
        {
          "course": "CS61C",
          "repository": "61c-teach/fa26-lab-starter",
          "fork_name": "cs61c-fa26-labs",
          "version": "Fall 2026",
          "evidence": "https://cs61c.org/fa26/labs/lab02/",
          "language": "c",
          "source_commit": "ae05a0313aad04ed688bb4fbd1aa7df3b8b38132",
          "source_branch": "main",
          "source_pushed_at": "2026-10-22T02:51:14Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs61c-fa26-labs",
          "local_path": "D:\\develops\\git\\github\\c\\cs61c-fa26-labs",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs61c-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "ae05a0313aad04ed688bb4fbd1aa7df3b8b38132"
        },
        {
          "course": "CS61C",
          "repository": "61c-teach/fa26-proj1-starter",
          "fork_name": "cs61c-fa26-proj1",
          "version": "Fall 2026",
          "evidence": "https://github.com/61c-teach",
          "language": "c",
          "source_commit": "83024ffe49b8ecf1f76ed2ec2c5db7d6fea5b88c",
          "source_branch": "main",
          "source_pushed_at": "2026-09-04T16:27:26Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs61c-fa26-proj1",
          "local_path": "D:\\develops\\git\\github\\c\\cs61c-fa26-proj1",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs61c-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "83024ffe49b8ecf1f76ed2ec2c5db7d6fea5b88c"
        },
        {
          "course": "CS61C",
          "repository": "61c-teach/fa26-proj2-starter",
          "fork_name": "cs61c-fa26-proj2",
          "version": "Fall 2026",
          "evidence": "https://github.com/61c-teach",
          "language": "asm",
          "source_commit": "0e085da662f7d9296bd900749aa54e2a16723fb6",
          "source_branch": "main",
          "source_pushed_at": "2026-09-22T02:40:53Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs61c-fa26-proj2",
          "local_path": "D:\\develops\\git\\github\\asm\\cs61c-fa26-proj2",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs61c-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "0e085da662f7d9296bd900749aa54e2a16723fb6"
        },
        {
          "course": "CS61C",
          "repository": "61c-teach/fa26-proj3-starter",
          "fork_name": "cs61c-fa26-proj3",
          "version": "Fall 2026",
          "evidence": "https://github.com/61c-teach",
          "language": "verilog",
          "source_commit": "bfa1b947d2012229c93d3702d691987112730783",
          "source_branch": "main",
          "source_pushed_at": "2026-10-09T02:40:05Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs61c-fa26-proj3",
          "local_path": "D:\\develops\\git\\github\\verilog\\cs61c-fa26-proj3",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs61c-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "bfa1b947d2012229c93d3702d691987112730783"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/体系结构/CS61C.md",
      "csdiy_source_blob": "cb7e9fb1300662426011e3658e19de5982107294",
      "current_document_github_links": [
        "https://github.com/InsideEmpire/CS61C-Assignment",
        "https://github.com/InsideEmpire/CS61C-PathwayToSuccess",
        "https://github.com/PKUFlyingPig/CS61C-summer20",
        "https://github.com/RisingUppercut/CS61C_2024_Fall"
      ],
      "current_document_urls": [
        "https://cs61c.org/",
        "https://github.com/InsideEmpire/CS61C-Assignment#",
        "https://github.com/InsideEmpire/CS61C-PathwayToSuccess",
        "https://github.com/PKUFlyingPig/CS61C-summer20",
        "https://github.com/RisingUppercut/CS61C_2024_Fall",
        "https://web.archive.org/web/20220120134001/https://inst.eecs.berkeley.edu/~cs61c/fa20/",
        "https://web.archive.org/web/20241219154359/https://cs61c.org/fa24/",
        "https://www.bilibili.com/video/BV17b42177VG/?share_source=copy_web&vd_source=7c3823b46a52fbbef42b79e01d55c300",
        "https://www.bilibili.com/video/BV1fC4y147iZ/?share_source=copy_web&vd_source=7c3823b46a52fbbef42b79e01d55c300",
        "https://www.learncs.site/docs/curriculum-resource/cs61c/syllabus",
        "https://youtube.com/playlist?list=PL0j-r-omG7i0-mnsxN5T4UcVS1Di0isqf&si=CG1EjQiPcw7r7Vs4",
        "https://youtube.com/playlist?list=PLDoI-XvXO0aqgoMQvogzmf7CKiSMSUS3M&si=62aaH5a_PMGrAT2Y"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs61c.org/fa26/",
          "resolved_url": "https://cs61c.org/fa26/",
          "http_status": 200,
          "title": "Home | CS61C Fall 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs61c.org/fa26/labs/lab00/",
            "https://cs61c.org/fa26/labs/lab01/",
            "https://cs61c.org/fa26/labs/lab02/",
            "https://cs61c.org/fa26/labs/lab03/",
            "https://cs61c.org/fa26/labs/lab04/",
            "https://cs61c.org/fa26/labs/lab05/",
            "https://cs61c.org/fa26/labs/lab06/",
            "https://cs61c.org/fa26/projects/proj1/",
            "https://cs61c.org/fa26/projects/proj2/",
            "https://cs61c.org/fa26/projects/proj3/"
          ]
        },
        {
          "url": "https://cs61c.org/fa26/labs/lab00/",
          "resolved_url": "https://cs61c.org/fa26/labs/lab00/",
          "http_status": 200,
          "title": "Lab 0 | CS61C Fall 2026",
          "github_links": [
            "https://github.com/jimfangx/jimfangx/blob/main/.tmux.conf",
            "https://github.com/settings/ssh/new"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs61c.org/fa26/labs/lab00/",
            "https://cs61c.org/fa26/labs/lab00/#accessing-gradar",
            "https://cs61c.org/fa26/labs/lab00/#appendix",
            "https://cs61c.org/fa26/labs/lab00/#campus-vpn-setup",
            "https://cs61c.org/fa26/labs/lab00/#cloning-your-repo",
            "https://cs61c.org/fa26/labs/lab00/#command-line-essentials",
            "https://cs61c.org/fa26/labs/lab00/#configuring-git",
            "https://cs61c.org/fa26/labs/lab00/#configuring-your-instructional-account",
            "https://cs61c.org/fa26/labs/lab00/#configuring-your-local-machine",
            "https://cs61c.org/fa26/labs/lab00/#connecting-to-hive-machines-with-a-shortcut",
            "https://cs61c.org/fa26/labs/lab00/#connecting-to-hive-machines-without-a-password",
            "https://cs61c.org/fa26/labs/lab00/#exercise-1-accessing-services",
            "https://cs61c.org/fa26/labs/lab00/#exercise-2-installing-software",
            "https://cs61c.org/fa26/labs/lab00/#exercise-3-instructional-accounts-and-servers-hive-machines",
            "https://cs61c.org/fa26/labs/lab00/#exercise-4-github-setup",
            "https://cs61c.org/fa26/labs/lab00/#exercise-5-fun-with-git",
            "https://cs61c.org/fa26/labs/lab00/#exercise-6-welcome-survey",
            "https://cs61c.org/fa26/labs/lab00/#exploring-your-repo-files",
            "https://cs61c.org/fa26/labs/lab00/#exploring-your-repo-git",
            "https://cs61c.org/fa26/labs/lab00/#fizzing-and-buzzing",
            "https://cs61c.org/fa26/labs/lab00/#getting-your-lab-repo",
            "https://cs61c.org/fa26/labs/lab00/#instructional-account-setup",
            "https://cs61c.org/fa26/labs/lab00/#macos",
            "https://cs61c.org/fa26/labs/lab00/#note-campus-vpn",
            "https://cs61c.org/fa26/labs/lab00/#other-oses",
            "https://cs61c.org/fa26/labs/lab00/#submission",
            "https://cs61c.org/fa26/labs/lab00/#ubuntu-linux",
            "https://cs61c.org/fa26/labs/lab00/#vim-basics",
            "https://cs61c.org/fa26/labs/lab00/#windows"
          ]
        },
        {
          "url": "https://cs61c.org/fa26/labs/lab01/",
          "resolved_url": "https://cs61c.org/fa26/labs/lab01/",
          "http_status": 200,
          "title": "Lab 1 | CS61C Fall 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs61c.org/fa26/labs/lab00/",
            "https://cs61c.org/fa26/labs/lab01/",
            "https://cs61c.org/fa26/labs/lab01/#compiling-and-running-a-c-program",
            "https://cs61c.org/fa26/labs/lab01/#exercise-1-hello",
            "https://cs61c.org/fa26/labs/lab01/#exercise-2-pointers-and-functions",
            "https://cs61c.org/fa26/labs/lab01/#exercise-3-arrays",
            "https://cs61c.org/fa26/labs/lab01/#exercise-4-pointer-arithmetic",
            "https://cs61c.org/fa26/labs/lab01/#exercise-5-strings",
            "https://cs61c.org/fa26/labs/lab01/#exercise-6-structs",
            "https://cs61c.org/fa26/labs/lab01/#exercise-7-reflection-and-feedback-form",
            "https://cs61c.org/fa26/labs/lab01/#exercise-8-autoremind-survey",
            "https://cs61c.org/fa26/labs/lab01/#faq",
            "https://cs61c.org/fa26/labs/lab01/#optional-typedefs",
            "https://cs61c.org/fa26/labs/lab01/#review-arrays",
            "https://cs61c.org/fa26/labs/lab01/#review-pointer-arithmetic",
            "https://cs61c.org/fa26/labs/lab01/#review-pointers",
            "https://cs61c.org/fa26/labs/lab01/#review-strings",
            "https://cs61c.org/fa26/labs/lab01/#setup",
            "https://cs61c.org/fa26/labs/lab01/#submission",
            "https://cs61c.org/fa26/labs/lab01/#what-is-a-header-file",
            "https://cs61c.org/fa26/labs/lab01/#what-is-a-macro",
            "https://cs61c.org/fa26/labs/lab01/#what-is-a-null-terminator",
            "https://cs61c.org/fa26/labs/lab01/#what-is-a-segfault",
            "https://cs61c.org/fa26/labs/lab01/#what-is-an-executable",
            "https://cs61c.org/fa26/labs/lab01/#what-is-strlen"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://cs61c.org/fa26/",
        "https://cs61c.org/fa26/labs/lab00/",
        "https://cs61c.org/fa26/labs/lab01/"
      ]
    },
    {
      "id": "DDCA",
      "title": "ETHz: Digital Design and Computer Architecture",
      "csdiy": "https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/DDCA/",
      "course_urls": [
        "https://safari.ethz.ch/digitaltechnik/spring2020/",
        "https://safari.ethz.ch/digitaltechnik/spring2023/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "DDCA",
          "name": "eth-ddca-s26",
          "language": "verilog",
          "evidence": "https://safari.ethz.ch/ddca/spring2026/doku.php?id=labs",
          "version": "Spring2026官方Lab6-9代码包，Lab1-5按手册自行实现，含Verilog和MIPS汇编",
          "archives": [
            {
              "directory": "lab6",
              "url": "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=lab6_files.zip",
              "sha256": "e396572a3fc515e155a1397742ffa9c19316bb2f544f62d7df06b590f1d90f24",
              "bytes": 4258
            },
            {
              "directory": "lab7",
              "url": "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=lab7_files.zip",
              "sha256": "8af23702ecb54544e44f89b2d50bac4b3eea25ff83eeb54f9599748b1fdcae0d",
              "bytes": 3029410
            },
            {
              "directory": "lab8",
              "url": "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=lab8_files.zip",
              "sha256": "8bcd101f46d2f1a64eda7c05b3476c80a4136d9d7ed0c5bd1435e1b9fc25f7f5",
              "bytes": 42382
            },
            {
              "directory": "lab9",
              "url": "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=handout-files.zip",
              "sha256": "134e21422c750256394087d1d4dd70a8b32f33d2ed8f3f58c5ff1a7f1621c308",
              "bytes": 29608
            }
          ],
          "repository": "edidada/eth-ddca-s26",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/eth-ddca-s26",
          "local_path": "D:\\develops\\git\\github\\verilog\\eth-ddca-s26",
          "work_branch": "edidada/eth-ddca-s26-labs",
          "local_commit": "11b93afb5cdd1a09b55f483dd739a2bda2e4a982",
          "verified_at": "2026-11-03",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "官方公开starter已导入；期次以来源说明为准",
      "labs_status": "Lab6功能模拟、Lab7汇编及报告附加题验证通过；其余未实现，Vivado/FPGA和现场TA/Moodle未验收",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/体系结构/DDCA.md",
      "csdiy_source_blob": "ce23d0360eefbd9ae7d6f1c6e015ee61adfd74e8",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://china.xilinx.com/products/design-tools/vivado.html",
        "https://safari.ethz.ch/digitaltechnik/spring2020/",
        "https://safari.ethz.ch/digitaltechnik/spring2023/",
        "https://www.bilibili.com/video/BV1MA411s7qq/?vd_source=77d47fcb2bac41ab4ad02f265b3273cf",
        "https://www.youtube.com/playlist?list=PL5Q2soXY2Zi_FRrloMa2fUYWPGiZUBQo2"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://safari.ethz.ch/digitaltechnik/spring2020/",
          "resolved_url": "https://safari.ethz.ch/digitaltechnik/spring2020/doku.php?id=start",
          "http_status": 200,
          "title": "start [Digital Design and Computer Architecture - Spring 2020]",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://safari.ethz.ch/ddca/spring2026/doku.php?id=labs"
      ],
      "additional_source_audit": [
        {
          "url": "https://safari.ethz.ch/digitaltechnik/spring2020/",
          "resolved_url": "https://safari.ethz.ch/digitaltechnik/spring2020/doku.php?id=start",
          "http_status": 200,
          "title": "start [Digital Design and Computer Architecture - Spring 2020]",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "lab_results": [
        {
          "lab": "lab6-alu",
          "commit": "195a7ffa6a2fa7b3e76d3531e3d4160df41c6530",
          "status": "软件功能：1187向量零错误、原故障版661错误、Yosys无锁存器；Vivado/TA未验收",
          "report": "https://github.com/edidada/eth-ddca-s26/blob/edidada/lab6-alu/reports/lab6-alu.md",
          "run_url": "https://github.com/edidada/eth-ddca-s26/actions/runs/41643390488"
        },
        {
          "lab": "lab7-mips",
          "commit": "a71004ae2d5bddc56be7b8b2d85d924376c8eb55",
          "status": "课程原MARS执行968个逻辑案例通过；受限ISA求和、SAD完整内存、递归与O32六参数RGB；双延迟分支模式，TA/Moodle未验收",
          "report": "https://github.com/edidada/eth-ddca-s26/blob/edidada/lab7-mips/reports/lab7.md",
          "run_url": "https://github.com/edidada/eth-ddca-s26/actions/runs/41659226653"
        }
      ]
    },
    {
      "id": "CA",
      "title": "ETHz: Computer Architecture",
      "csdiy": "https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/CA/",
      "course_urls": [
        "https://safari.ethz.ch/architecture/fall2022/doku.php?id=start",
        "https://safari.ethz.ch/architecture/fall2022/doku.php?id=labs"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CA",
          "name": "eth-ca-f26",
          "language": "c",
          "evidence": "https://safari.ethz.ch/architecture/fall2026/doku.php?id=labs",
          "version": "Fall2026官方Lab1 Memory Hierarchy与Lab2 Processing-in-Memory",
          "archives": [
            {
              "directory": "lab1",
              "url": "https://safari.ethz.ch/architecture/fall2026/lib/exe/fetch.php?media=lab1-problem.zip",
              "sha256": "7904d0905504e12433f51b3a93e100149c6c724aed0b50097587f3f56e907f4e",
              "bytes": 114759
            },
            {
              "directory": "lab2",
              "url": "https://safari.ethz.ch/architecture/fall2026/lib/exe/fetch.php?media=problem-2.zip",
              "sha256": "b34b52d180a4bbe51b1baef4ca13b3b7379a027a65b907ae82c46c26803fa89a",
              "bytes": 54001
            }
          ],
          "repository": "edidada/eth-ca-f26",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/eth-ca-f26",
          "local_path": "D:\\develops\\git\\github\\c\\eth-ca-f26",
          "work_branch": "edidada/eth-ca-f26-labs",
          "local_commit": "5d1ecc2fee2fc723fd2cda53390654cfeb6da9b8",
          "verified_at": "2026-11-03",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "官方公开starter已导入；期次以来源说明为准",
      "labs_status": "仅导入starter；未验收实验",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/体系结构/CA.md",
      "csdiy_source_blob": "f82a274149bcc4e28e75e4d4a8dd5ee7f0e34cf6",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://csdiy.wiki/%E4%BD%93%E7%B3%BB%E7%BB%93%E6%9E%84/DDCA/",
        "https://safari.ethz.ch/architecture/fall2022/doku.php?id=labs",
        "https://safari.ethz.ch/architecture/fall2022/doku.php?id=start",
        "https://www.bilibili.com/video/BV1Vf4y1i7YG/?vd_source=77d47fcb2bac41ab4ad02f265b3273cf"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://safari.ethz.ch/architecture/fall2022/doku.php?id=start",
          "resolved_url": "https://safari.ethz.ch/architecture/fall2022/doku.php?id=start",
          "http_status": 200,
          "title": "start [Computer Architecture - Fall 2022]",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://safari.ethz.ch/architecture/fall2026/doku.php?id=labs"
      ],
      "additional_source_audit": [
        {
          "url": "https://safari.ethz.ch/architecture/fall2022/doku.php?id=start",
          "resolved_url": "https://safari.ethz.ch/architecture/fall2022/doku.php?id=start",
          "http_status": 200,
          "title": "start [Computer Architecture - Fall 2022]",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ]
    },
    {
      "id": "MIT6.S081",
      "title": "MIT 6.1810 (6.S081): Operating System Engineering",
      "csdiy": "https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/MIT6.S081/",
      "course_urls": [
        "https://pdos.csail.mit.edu/6.828/2021/schedule.html",
        "https://pdos.csail.mit.edu/6.1810/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "MIT6.S081",
          "name": "mit-xv6-labs-2026",
          "language": "c",
          "url": "git://g.csail.mit.edu/xv6-labs-2026",
          "version": "Fall 2026 官方 Git 镜像，非 GitHub fork",
          "evidence": "https://pdos.csail.mit.edu/6.828/2026/labs/util.html",
          "repository": "edidada/mit-xv6-labs-2026",
          "publication_kind": "official-git-mirror",
          "fork": "https://github.com/edidada/mit-xv6-labs-2026",
          "local_path": "D:\\develops\\git\\github\\c\\mit-xv6-labs-2026",
          "source_branch": "util",
          "source_commit": "8138d07d83441198b898e37d22840f5900cc0c32",
          "local_commit": "8138d07d83441198b898e37d22840f5900cc0c32",
          "work_branch": "edidada/util",
          "verified_at": "2026-11-02",
          "labs_status": "未实现；官方 Git 镜像已建立",
          "checkout_status": "已镜像当期所有公开分支"
        }
      ],
      "status": "官方源码已获取；非 GitHub 分发明确标为镜像",
      "labs_status": "2026 util 官方评分156/156；其余实验未实现",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/操作系统/MIT6.S081.md",
      "csdiy_source_blob": "eb25f244f120d955354bb5f53349c8df742459d5",
      "current_document_github_links": [
        "https://github.com/HelloYJohn/xv6-riscv-book-zh-cn.git",
        "https://github.com/Ko-oK-OS/xv6-rust",
        "https://github.com/KuangjuX/xv6-riscv-solution",
        "https://github.com/PKUFlyingPig/MIT6.S081-2020fall"
      ],
      "current_document_urls": [
        "http://doraemonzzz.com/tags/6-S081/",
        "https://blog.betteryuan.top/archives/xv6-riscv-book-zh-cn",
        "https://blog.csdn.net/u013577996/article/details/108679997",
        "https://blog.miigon.net/categories/mit6-s081/",
        "https://fanxiao.tech/posts/2021-03-02-mit-6s081-notes/",
        "https://github.com/HelloYJohn/xv6-riscv-book-zh-cn.git",
        "https://github.com/Ko-oK-OS/xv6-rust",
        "https://github.com/KuangjuX",
        "https://github.com/KuangjuX/xv6-riscv-solution",
        "https://github.com/PKUFlyingPig/MIT6.S081-2020fall",
        "https://mit-public-courses-cn-translatio.gitbook.io/mit6-s081/",
        "https://pdos.csail.mit.edu/6.1810/",
        "https://pdos.csail.mit.edu/6.828/2021/schedule.html",
        "https://pdos.csail.mit.edu/6.828/2021/xv6/book-riscv-rev2.pdf",
        "https://space.bilibili.com/1040264970/",
        "https://th0ar.gitbooks.io/xv6-chinese/content/index.html",
        "https://ttzytt.com/tags/xv6/",
        "https://walkerzf.github.io/categories/6-S081/index.html",
        "https://www.cnblogs.com/weijunji/tag/XV6/",
        "https://www.yichuny.page/tags/Operating%20System",
        "https://www.youtube.com/playlist?list=PLbtzT1TYeoMhTPzyTZboW_j7TPAnjv9XB",
        "https://www.youtube.com/watch?v=L6YqHxYHa7A"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://pdos.csail.mit.edu/6.828/2026/",
          "resolved_url": "https://pdos.csail.mit.edu/6.828/2026/",
          "http_status": 200,
          "title": "6.1810 / Fall 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://pdos.csail.mit.edu/6.828/2026/labs/cow.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/fs.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/guidance.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/lock.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/mmap.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/net.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/pgtbl.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/syscall.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/traps.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/util.html"
          ]
        },
        {
          "url": "https://pdos.csail.mit.edu/6.828/2026/labs/cow.html",
          "resolved_url": "https://pdos.csail.mit.edu/6.828/2026/labs/cow.html",
          "http_status": 200,
          "title": "6.1810 / Fall 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://pdos.csail.mit.edu/6.828/2026/labs/cow.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/general.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/index.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/cow.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/fs.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/guidance.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/lock.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/mmap.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/net.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/pgtbl.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/syscall.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/traps.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/util.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/overview.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/reference.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/schedule.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/tools.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/xv6.html"
          ]
        },
        {
          "url": "https://pdos.csail.mit.edu/6.828/2026/labs/fs.html",
          "resolved_url": "https://pdos.csail.mit.edu/6.828/2026/labs/fs.html",
          "http_status": 200,
          "title": "6.1810 / Fall 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://pdos.csail.mit.edu/6.828/2026/labs/fs.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/general.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/index.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/cow.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/fs.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/guidance.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/lock.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/mmap.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/net.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/pgtbl.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/syscall.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/traps.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/labs/util.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/overview.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/reference.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/schedule.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/tools.html",
            "https://pdos.csail.mit.edu/6.828/2026/labs/xv6.html"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://pdos.csail.mit.edu/6.828/2026/",
        "https://pdos.csail.mit.edu/6.828/2026/labs/cow.html",
        "https://pdos.csail.mit.edu/6.828/2026/labs/fs.html"
      ],
      "version_note": "旧目录 xv6-2026 实为 2025 实验，不计入 2026 验收；已另建官方 2026 镜像",
      "lab_results": [
        {
          "lab": "util",
          "commit": "2b3c62b1e516c437193af25588f78f270e7fb607",
          "status": "2026 原版 make grade 156/156，Actions 成功",
          "report": "https://github.com/edidada/mit-xv6-labs-2026/blob/edidada/util/reports/util.md",
          "run_url": "https://github.com/edidada/mit-xv6-labs-2026/actions/runs/41451025891"
        }
      ]
    },
    {
      "id": "CS162",
      "title": "UCB CS162: Operating Systems and Systems Programming",
      "csdiy": "https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/CS162/",
      "course_urls": [],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS162",
          "repository": "Berkeley-CS162/student0",
          "fork_name": "cs162-homework",
          "version": "当前官方滚动模板；按当期说明选作业目录",
          "evidence": "https://cs162.org/",
          "language": "c",
          "source_commit": "29e02c39bd3ee6a11db4e5c1bf57e20b2d096194",
          "source_branch": "main",
          "source_pushed_at": "2026-11-01T03:58:52Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs162-homework",
          "local_path": "D:\\develops\\git\\github\\c\\cs162-homework",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs162-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "29e02c39bd3ee6a11db4e5c1bf57e20b2d096194"
        },
        {
          "course": "CS162",
          "repository": "Berkeley-CS162/group0",
          "fork_name": "cs162-pintos",
          "version": "当前官方 Pintos 模板",
          "evidence": "https://cs162.org/policies/",
          "language": "c",
          "source_commit": "8baa8f6f9f5e3071b51b28c1a81f80150128af56",
          "source_branch": "main",
          "source_pushed_at": "2026-10-19T00:55:19Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs162-pintos",
          "local_path": "D:\\develops\\git\\github\\c\\cs162-pintos",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs162-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "8baa8f6f9f5e3071b51b28c1a81f80150128af56"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/操作系统/CS162.md",
      "csdiy_source_blob": "955997c0819cfca5ff8c4fa2d2fa7dda46610689",
      "current_document_github_links": [
        "https://github.com/RisingUppercut/UCB_CS162_2025Fall"
      ],
      "current_document_urls": [
        "http://ospp.cs.washington.edu/",
        "https://benpfaff.org/papers/pintos.pdf",
        "https://cs162.org/",
        "https://github.com/AlfredThiel",
        "https://github.com/RisingUppercut",
        "https://github.com/RisingUppercut/UCB_CS162_2025Fall",
        "https://pdos.csail.mit.edu/6.5840/labs/lab-mr.html",
        "https://pkuflyingpig.gitbook.io/pintos",
        "https://web.archive.org/web/20211216005317/https://cs162.org/",
        "https://web.archive.org/web/20251211080516/https://cs162.org/",
        "https://www.bilibili.com/video/BV1L541117gr?vd_source=e293470ea109e008c4d9516e39ef318f&p=5&spm_id_from=333.788.videopod.episodes",
        "https://www.bilibili.com/video/BV1MwDSYWEKy?spm_id_from=333.788.videopod.sections&vd_source=e293470ea109e008c4d9516e39ef318f&p=24",
        "https://www.quora.com/What-is-it-like-to-take-CS-140-Operating-Systems-at-Stanford"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs162.org/",
          "resolved_url": "https://cs162.org/",
          "http_status": 200,
          "title": "CS 162 &mdash; Fall 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs162.org/static/hw/lab-grpc-rs/",
            "https://cs162.org/static/hw/lab-rpc/"
          ]
        },
        {
          "url": "https://cs162.org/static/hw/lab-grpc-rs/",
          "resolved_url": "https://cs162.org/static/hw/lab-grpc-rs/",
          "http_status": 200,
          "title": "Introduction | CS 162 gRPC Lab",
          "github_links": [
            "https://github.com/hyperium/tonic/blob/master/examples/routeguide-tutorial.md",
            "https://github.com/just-the-docs/just-the-docs"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs162.org/static/hw/lab-grpc-rs/",
            "https://cs162.org/static/hw/lab-grpc-rs/#getting-started",
            "https://cs162.org/static/hw/lab-grpc-rs/#grpc-lab",
            "https://cs162.org/static/hw/lab-grpc-rs/#main-content",
            "https://cs162.org/static/hw/lab-grpc-rs/#top",
            "https://cs162.org/static/hw/lab-grpc-rs/docs/background/",
            "https://cs162.org/static/hw/lab-grpc-rs/docs/issuing-rpcs/",
            "https://cs162.org/static/hw/lab-grpc-rs/docs/kv-store/",
            "https://cs162.org/static/hw/lab-grpc-rs/docs/protocol-buffers/",
            "https://cs162.org/static/hw/lab-grpc-rs/docs/rpc-implementation/"
          ]
        },
        {
          "url": "https://cs162.org/static/hw/lab-rpc/",
          "resolved_url": "https://cs162.org/static/hw/lab-rpc/",
          "http_status": 200,
          "title": "Introduction | CS 162 RPC Lab",
          "github_links": [
            "https://github.com/just-the-docs/just-the-docs",
            "https://github.com/tmux/tmux/wiki"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs162.org/static/hw/lab-rpc/",
            "https://cs162.org/static/hw/lab-rpc/#getting-started",
            "https://cs162.org/static/hw/lab-rpc/#main-content",
            "https://cs162.org/static/hw/lab-rpc/#rpc-lab",
            "https://cs162.org/static/hw/lab-rpc/#top",
            "https://cs162.org/static/hw/lab-rpc/#usage",
            "https://cs162.org/static/hw/lab-rpc/docs/issuing-rpcs/",
            "https://cs162.org/static/hw/lab-rpc/docs/kv-store/",
            "https://cs162.org/static/hw/lab-rpc/docs/protocol-specification/",
            "https://cs162.org/static/hw/lab-rpc/docs/rpc-implementation/"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://cs162.org/",
        "https://cs162.org/static/hw/lab-grpc-rs/",
        "https://cs162.org/static/hw/lab-rpc/"
      ]
    },
    {
      "id": "NJUOS",
      "title": "NJU OS: Operating System Design and Implementation",
      "csdiy": "https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/NJUOS/",
      "course_urls": [
        "https://jyywiki.cn/OS/2022/index.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "NJUOS",
          "name": "nju-os2026",
          "language": "c",
          "url": "https://git.nju.edu.cn/jyy/os2026.git",
          "version": "2026 官方 Git 镜像，非 GitHub fork",
          "branch": "edidada/M1",
          "evidence": "https://jyywiki.cn/OS/2026/labs/Labs.md",
          "repository": "edidada/nju-os2026",
          "publication_kind": "official-git-mirror",
          "fork": "https://github.com/edidada/nju-os2026",
          "local_path": "D:\\develops\\git\\github\\c\\nju-os2026",
          "source_branch": "main",
          "source_commit": "debc17aaff8046ca32f02ccc046ecabedb74cbb5",
          "local_commit": "f122b35cd8ee03e71cf19f980505c83a31cdde07",
          "work_branch": "edidada/M1",
          "verified_at": "2026-11-02",
          "labs_status": "未实现；官方 Git 镜像已建立",
          "checkout_status": "已镜像 main 和 M1-M9；实验分支从官方 M1 建立"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "M1 公开测试22/22及500次移动核对通过；M2-M9未实现",
      "verified_at": null,
      "csdiy_source_path": "docs/操作系统/NJUOS.md",
      "csdiy_source_blob": "5ca9196b7212619e72ae21e0be506b77230f961c",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://pages.cs.wisc.edu/~remzi/OSTEP/",
        "https://jyywiki.cn/OS/2022/index.html",
        "https://space.bilibili.com/202224425/channel/collectiondetail?sid=192498"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://jyywiki.cn/OS/2026/",
          "resolved_url": "https://jyywiki.cn/OS/2026/",
          "http_status": 200,
          "title": "操作系统原理 (2026 春季学期)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://jyywiki.cn/OS/2026/labs/Labs.md",
            "https://jyywiki.cn/OS/2026/labs/M1.md",
            "https://jyywiki.cn/OS/2026/labs/M2.md",
            "https://jyywiki.cn/OS/2026/labs/M3.md",
            "https://jyywiki.cn/OS/2026/labs/M4.md",
            "https://jyywiki.cn/OS/2026/labs/M5.md",
            "https://jyywiki.cn/OS/2026/labs/M6.md",
            "https://jyywiki.cn/OS/2026/labs/M7.md",
            "https://jyywiki.cn/OS/2026/labs/M8.md",
            "https://jyywiki.cn/OS/2026/labs/M9.md"
          ]
        },
        {
          "url": "https://jyywiki.cn/OS/2026/labs/Labs.md",
          "resolved_url": "https://jyywiki.cn/OS/2026/labs/Labs.md",
          "http_status": 200,
          "title": "2026 《操作系统》实验须知",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        },
        {
          "url": "https://jyywiki.cn/OS/2026/labs/M1.md",
          "resolved_url": "https://jyywiki.cn/OS/2026/labs/M1.md",
          "http_status": 200,
          "title": "M1: 迷宫游戏 (labyrinth)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://jyywiki.cn/OS/2026/labs/Labs.md"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://jyywiki.cn/OS/2026/",
        "https://jyywiki.cn/OS/2026/labs/Labs.md",
        "https://jyywiki.cn/OS/2026/labs/M1.md"
      ],
      "lab_results": [
        {
          "lab": "M1",
          "commit": "426cfb2b7ff52598bbf4863f8ca38e38587e18cb",
          "status": "22/22（TestKit argv兼容副本）及500次移动对照通过；未提交私有OJ",
          "report": "https://github.com/edidada/nju-os2026/blob/edidada/M1/reports/M1.md",
          "run_url": "https://github.com/edidada/nju-os2026/actions/runs/41451570757"
        }
      ]
    },
    {
      "id": "HITOS",
      "title": "HIT OS: Operating System",
      "csdiy": "https://csdiy.wiki/%E6%93%8D%E4%BD%9C%E7%B3%BB%E7%BB%9F/HITOS/",
      "course_urls": [
        "https://www.icourse163.org/course/HIT-1002531008",
        "https://www.lanqiao.cn/courses/115"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "HITOS",
          "repository": "DeathKing/hit-oslab",
          "fork_name": "hit-oslab-starter",
          "language": "c",
          "version": "历史HIT Linux0.11实验起点：2014环境脚本，2018归档；非2026新版，维护者署名HIT邮箱",
          "evidence": "https://github.com/DeathKing/hit-oslab",
          "source_kind": "archived-course-environment-not-current-official-release",
          "source_commit": "f604b8ee5fe416b180d37185c13498343465d55a",
          "source_branch": "master",
          "source_pushed_at": "2018-06-23T09:01:43Z",
          "verified_at": "2026-11-03",
          "fork": "https://github.com/edidada/hit-oslab-starter",
          "local_path": "D:\\develops\\git\\github\\c\\hit-oslab-starter",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/hitos-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "f604b8ee5fe416b180d37185c13498343465d55a"
        }
      ],
      "status": "历史实验起点已核实；非当期官方发行",
      "labs_status": "仅fork/clone历史Linux0.11基线，未实现实验或运行旧安装脚本",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/操作系统/HITOS.md",
      "csdiy_source_blob": "5458cfd699d24657a277c700c827819033d2b9a7",
      "current_document_github_links": [
        "https://github.com/NaChen95/Linux0.11"
      ],
      "current_document_urls": [
        "https://book.douban.com/subject/1231236//",
        "https://book.douban.com/subject/30391722/",
        "https://github.com/NaChen95/Linux0.11",
        "https://www.bilibili.com/video/BV19r4y1b7Aw/?p=1",
        "https://www.icourse163.org/course/HIT-1002531008",
        "https://www.lanqiao.cn/courses/115"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.icourse163.org/course/HIT-1002531008",
          "resolved_url": "https://www.icourse163.org/course/HIT-1002531008",
          "http_status": 200,
          "title": "操作系统_哈尔滨工业大学_中国大学MOOC(慕课)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://www.icourse163.org/course/HIT-1002531008"
      ],
      "additional_source_audit": [
        {
          "url": "https://www.icourse163.org/course/HIT-1002531008",
          "resolved_url": "https://www.icourse163.org/course/HIT-1002531008",
          "http_status": 200,
          "title": "操作系统_哈尔滨工业大学_中国大学MOOC(慕课)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "repository_note": "保留归档版环境与原始内核起点，不将社区完整答案当作starter；当前MOOC/Lanqiao内容仍需另行核实"
    },
    {
      "id": "CS149",
      "title": "CMU 15-418/Stanford CS149: Parallel Computing",
      "csdiy": "https://csdiy.wiki/%E5%B9%B6%E8%A1%8C%E4%B8%8E%E5%88%86%E5%B8%83%E5%BC%8F%E7%B3%BB%E7%BB%9F/CS149/",
      "course_urls": [
        "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/index.html",
        "https://gfxcourses.stanford.edu/cs149/fall21"
      ],
      "candidate_repositories": [
        "stanford-cs149/asst1"
      ],
      "verified_repositories": [
        {
          "course": "CS149",
          "repository": "stanford-cs149/asst1",
          "fork_name": "cs149-asst1",
          "version": "官方当前默认分支；滚动发布",
          "evidence": "https://github.com/stanford-cs149",
          "language": "cpp",
          "source_commit": "05e602d3445123eab76ae1d0f81c370c34441e13",
          "source_branch": "master",
          "source_pushed_at": "2025-10-15T10:27:40Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs149-asst1",
          "local_path": "D:\\develops\\git\\github\\cpp\\cs149-asst1",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs149-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "05e602d3445123eab76ae1d0f81c370c34441e13"
        },
        {
          "course": "CS149",
          "repository": "stanford-cs149/asst3",
          "fork_name": "cs149-asst3",
          "version": "官方当前默认分支；滚动发布",
          "evidence": "https://github.com/stanford-cs149",
          "language": "cpp",
          "source_commit": "43bf47221f471ecd9e947ad26c6c658ecd2a2130",
          "source_branch": "master",
          "source_pushed_at": "2025-10-31T03:32:15Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs149-asst3",
          "local_path": "D:\\develops\\git\\github\\cpp\\cs149-asst3",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs149-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "43bf47221f471ecd9e947ad26c6c658ecd2a2130"
        },
        {
          "course": "CS149",
          "repository": "stanford-cs149/asst2",
          "fork_name": "cs149-asst2",
          "version": "官方当前默认分支；滚动发布",
          "evidence": "https://github.com/stanford-cs149",
          "language": "cpp",
          "source_commit": "e2dfbb7b88144fd9e09dc4fdd9e16cd3afa367cf",
          "source_branch": "master",
          "source_pushed_at": "2025-10-15T10:22:47Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs149-asst2",
          "local_path": "D:\\develops\\git\\github\\cpp\\cs149-asst2",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs149-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "e2dfbb7b88144fd9e09dc4fdd9e16cd3afa367cf"
        },
        {
          "course": "CS149",
          "repository": "stanford-cs149/asst4-trainium2",
          "fork_name": "cs149-asst4-trainium2",
          "version": "官方当前公开 Trainium2 实验",
          "evidence": "https://github.com/stanford-cs149",
          "language": "py",
          "source_commit": "67a1f8bf24db0f12e8b95aaf13758b512d5e4b7d",
          "source_branch": "main",
          "source_pushed_at": "2025-11-21T20:45:34Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs149-asst4-trainium2",
          "local_path": "D:\\develops\\git\\github\\py\\cs149-asst4-trainium2",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs149-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "67a1f8bf24db0f12e8b95aaf13758b512d5e4b7d"
        },
        {
          "course": "CS149",
          "repository": "stanford-cs149/asst5-kernels",
          "fork_name": "cs149-asst5-kernels",
          "version": "官方当前公开 kernel 实验",
          "evidence": "https://github.com/stanford-cs149",
          "language": "py",
          "source_commit": "4ad471ed37259c2ece30633fbb1af65d9279bc1a",
          "source_branch": "main",
          "source_pushed_at": "2026-03-08T01:11:45Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs149-asst5-kernels",
          "local_path": "D:\\develops\\git\\github\\py\\cs149-asst5-kernels",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs149-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "4ad471ed37259c2ece30633fbb1af65d9279bc1a"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/并行与分布式系统/CS149.md",
      "csdiy_source_blob": "71aa629d16f9fe10ada1834d30d325a17f3f6119",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/CS149-parallel-computing"
      ],
      "current_document_urls": [
        "http://www.cs.cmu.edu/~kayvonf",
        "https://gfxcourses.stanford.edu/cs149/fall21",
        "https://github.com/PKUFlyingPig/CS149-parallel-computing",
        "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/index.html",
        "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/schedule.html",
        "https://youtube.com/playlist?list=PLoROMvodv4rMp7MTFr4hQsDEcX7Bx6Odp&si=txtQiRDZ9ZZUzyRn"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/index.html",
          "resolved_url": "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/index.html",
          "http_status": 200,
          "title": "15-418/15-618: Parallel Computer Architecture and Programming, Spring 2018",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst1/asst1.pdf",
            "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst2/asst2.pdf",
            "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst3/asst3.pdf",
            "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst4/asst4.pdf",
            "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/project/project.pdf",
            "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignments.html"
          ]
        },
        {
          "url": "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst1/asst1.pdf",
          "resolved_url": "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst1/asst1.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        },
        {
          "url": "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst2/asst2.pdf",
          "resolved_url": "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst2/asst2.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/index.html",
        "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst1/asst1.pdf",
        "https://www.cs.cmu.edu/afs/cs/academic/class/15418-s18/www/assignment_writeups/asst2/asst2.pdf"
      ]
    },
    {
      "id": "MIT6.824",
      "title": "MIT 6.5840 (6.824): Distributed System",
      "csdiy": "https://csdiy.wiki/%E5%B9%B6%E8%A1%8C%E4%B8%8E%E5%88%86%E5%B8%83%E5%BC%8F%E7%B3%BB%E7%BB%9F/MIT6.824/",
      "course_urls": [
        "https://pdos.csail.mit.edu/6.5840/schedule.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "MIT6.824",
          "name": "mit-65840-labs-2026",
          "language": "go",
          "url": "git://g.csail.mit.edu/6.5840-golabs-2026",
          "version": "Spring 2026 官方 Git 镜像，非 GitHub fork",
          "evidence": "https://pdos.csail.mit.edu/6.5840/labs/lab-mr.html",
          "repository": "edidada/mit-65840-labs-2026",
          "publication_kind": "official-git-mirror",
          "fork": "https://github.com/edidada/mit-65840-labs-2026",
          "local_path": "D:\\develops\\git\\github\\go\\mit-65840-labs-2026",
          "source_branch": "master",
          "source_commit": "513cac0aef010750fc74688da8a395974a83cf7a",
          "local_commit": "513cac0aef010750fc74688da8a395974a83cf7a",
          "work_branch": "edidada/mapreduce",
          "verified_at": "2026-11-02",
          "labs_status": "未实现；官方 Git 镜像已建立",
          "checkout_status": "已镜像当期所有公开分支"
        }
      ],
      "status": "官方源码已获取；非 GitHub 分发明确标为镜像",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/并行与分布式系统/MIT6.824.md",
      "csdiy_source_blob": "66b960980e59a97e395ac5c087521c817f63a29c",
      "current_document_github_links": [
        "https://github.com/OneSizeFitsQuorum/MIT6.824-2021",
        "https://github.com/PKUFlyingPig/MIT6.824"
      ],
      "current_document_urls": [
        "https://github.com/OneSizeFitsQuorum",
        "https://github.com/OneSizeFitsQuorum/MIT6.824-2021",
        "https://github.com/PKUFlyingPig/MIT6.824",
        "https://mit-public-courses-cn-translatio.gitbook.io/mit6-824/",
        "https://pdos.csail.mit.edu/6.5840/schedule.html"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://pdos.csail.mit.edu/6.5840/",
          "resolved_url": "https://pdos.csail.mit.edu/6.5840/",
          "http_status": 200,
          "title": "6.5840 Home Page: Spring 2026",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://pdos.csail.mit.edu/6.5840/labs/lab-kvraft1.html",
            "https://pdos.csail.mit.edu/6.5840/labs/lab-kvsrv1.html",
            "https://pdos.csail.mit.edu/6.5840/labs/lab-mr.html",
            "https://pdos.csail.mit.edu/6.5840/labs/lab-raft1.html",
            "https://pdos.csail.mit.edu/6.5840/labs/lab-shard1.html"
          ]
        },
        {
          "url": "https://pdos.csail.mit.edu/6.5840/labs/lab-kvraft1.html",
          "resolved_url": "https://pdos.csail.mit.edu/6.5840/labs/lab-kvraft1.html",
          "http_status": 200,
          "title": "6.5840 Lab 4: Fault-tolerant Key/Value Service",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://pdos.csail.mit.edu/6.5840/labs/collab.html",
            "https://pdos.csail.mit.edu/6.5840/labs/go.html",
            "https://pdos.csail.mit.edu/6.5840/labs/guidance.html",
            "https://pdos.csail.mit.edu/6.5840/labs/lab-kvsrv1.html",
            "https://pdos.csail.mit.edu/6.5840/labs/lab-raft1.html",
            "https://pdos.csail.mit.edu/6.5840/labs/submit.html"
          ]
        },
        {
          "url": "https://pdos.csail.mit.edu/6.5840/labs/lab-kvsrv1.html",
          "resolved_url": "https://pdos.csail.mit.edu/6.5840/labs/lab-kvsrv1.html",
          "http_status": 200,
          "title": "6.5840 Lab 2: Key/Value Server",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://pdos.csail.mit.edu/6.5840/labs/collab.html",
            "https://pdos.csail.mit.edu/6.5840/labs/go.html",
            "https://pdos.csail.mit.edu/6.5840/labs/guidance.html",
            "https://pdos.csail.mit.edu/6.5840/labs/submit.html"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://pdos.csail.mit.edu/6.5840/",
        "https://pdos.csail.mit.edu/6.5840/labs/lab-kvraft1.html",
        "https://pdos.csail.mit.edu/6.5840/labs/lab-kvsrv1.html"
      ]
    },
    {
      "id": "CS161",
      "title": "UCB CS161: Computer Security",
      "csdiy": "https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CS161/",
      "course_urls": [
        "https://su20.cs161.org/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS161",
          "repository": "CS161-staff/project2-starter-code",
          "fork_name": "cs161-project2",
          "version": "官方公开通用模板；2026 校内发放另核",
          "evidence": "https://github.com/CS161-staff/project2-starter-code",
          "language": "go",
          "source_commit": "496cb8fb5977e1c29dd444c707115ea86c3591a2",
          "source_branch": "main",
          "source_pushed_at": "2025-01-27T18:29:09Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs161-project2",
          "local_path": "D:\\develops\\git\\github\\go\\cs161-project2",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs161-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "496cb8fb5977e1c29dd444c707115ea86c3591a2"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/系统安全/CS161.md",
      "csdiy_source_blob": "365637e5bf7d12218c3441428823ed0c5b207664",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/UCB-CS161"
      ],
      "current_document_urls": [
        "https://github.com/PKUFlyingPig/UCB-CS161",
        "https://su20.cs161.org/",
        "https://textbook.cs161.org/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://fa26.cs161.org/",
          "resolved_url": "https://fa26.cs161.org/",
          "http_status": 200,
          "title": "CS161 Fall 2026 | Computer Security at UC Berkeley",
          "github_links": [
            "https://github.com/just-the-docs/just-the-docs"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://fa26.cs161.org/"
      ]
    },
    {
      "id": "MIT6.1600",
      "title": "MIT 6.1600: Foundations of Computer Security",
      "csdiy": "https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/MIT6.1600/",
      "course_urls": [
        "https://61600.csail.mit.edu/2023/",
        "https://61600.csail.mit.edu/2022/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "MIT6.1600",
          "repository": "mit-pdos/6.1600-labs",
          "fork_name": "mit-61600-labs",
          "version": "当前官方实验仓库",
          "evidence": "https://61600-labs.csail.mit.edu/",
          "language": "py",
          "source_commit": "5fb58c67d0316ffdfcc2ea57b94487941f49f67a",
          "source_branch": "main",
          "source_pushed_at": "2026-10-13T16:20:35Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mit-61600-labs",
          "local_path": "D:\\develops\\git\\github\\py\\mit-61600-labs",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/mit6-1600-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "5fb58c67d0316ffdfcc2ea57b94487941f49f67a"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/系统安全/MIT6.1600.md",
      "csdiy_source_blob": "6d7fd718de27147631eefd0604115a3e9c132468",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/MIT6.1600"
      ],
      "current_document_urls": [
        "https://61600.csail.mit.edu/2022/",
        "https://61600.csail.mit.edu/2023/",
        "https://github.com/PKUFlyingPig/MIT6.1600"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://61600-labs.csail.mit.edu/",
          "resolved_url": "https://61600-labs.csail.mit.edu/",
          "http_status": 200,
          "title": "6.1600 Lab Assignments | 6.1600 Labs",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://61600-labs.csail.mit.edu/"
      ]
    },
    {
      "id": "MIT6.858",
      "title": "MIT 6.858: Computer System Security",
      "csdiy": "https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/MIT6.858/",
      "course_urls": [
        "http://css.csail.mit.edu/6.858/2022/"
      ],
      "candidate_repositories": [
        "mit-pdos/secfs-skeleton"
      ],
      "verified_repositories": [
        {
          "course": "MIT6.858",
          "repository": "mit-pdos/6.566-lab-2026",
          "fork_name": "mit-6566-lab-2026",
          "version": "2026；6.858 后续课程，待官网逐实验对齐",
          "evidence": "https://github.com/mit-pdos/6.566-lab-2026",
          "language": "py",
          "source_commit": "648886fdffe39f600af8a7d383e652d565491853",
          "source_branch": "lab1",
          "source_pushed_at": "2026-03-31T17:53:49Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mit-6566-lab-2026",
          "local_path": "D:\\develops\\git\\github\\py\\mit-6566-lab-2026",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/mit6-858-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "648886fdffe39f600af8a7d383e652d565491853"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/系统安全/MIT6.858.md",
      "csdiy_source_blob": "30969f9f22f750c14083169be74eaab72badc5dc",
      "current_document_github_links": [
        "https://github.com/mit-pdos/secfs-skeleton"
      ],
      "current_document_urls": [
        "http://css.csail.mit.edu/6.858/2022/",
        "https://github.com/mit-pdos/secfs-skeleton",
        "https://www.usenix.org/legacy/event/osdi04/tech/full_papers/li_j/li_j.pdf"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://css.csail.mit.edu/6.858/2022/",
          "resolved_url": "https://css.csail.mit.edu/6.858/2022/",
          "http_status": 200,
          "title": "6.858 / Spring 2022",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://css.csail.mit.edu/6.858/2022/labs/handin.html",
            "https://css.csail.mit.edu/6.858/2022/labs/lab1.html",
            "https://css.csail.mit.edu/6.858/2022/labs/lab2.html",
            "https://css.csail.mit.edu/6.858/2022/labs/lab3.html",
            "https://css.csail.mit.edu/6.858/2022/labs/lab4.html",
            "https://css.csail.mit.edu/6.858/2022/labs/lab5.html",
            "https://css.csail.mit.edu/6.858/2022/labs/presentation-schedule.txt",
            "https://css.csail.mit.edu/6.858/2022/projects.html"
          ]
        },
        {
          "url": "https://css.csail.mit.edu/6.858/2022/labs/handin.html",
          "resolved_url": "https://css.csail.mit.edu/6.858/2022/labs/handin.html",
          "http_status": 200,
          "title": "6858 handin",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        },
        {
          "url": "https://css.csail.mit.edu/6.858/2022/labs/lab1.html",
          "resolved_url": "https://css.csail.mit.edu/6.858/2022/labs/lab1.html",
          "http_status": 200,
          "title": "6.858 / Spring 2022",
          "github_links": [
            "https://github.com/JonathanSalwan/ROPgadget"
          ],
          "downloadable_code": [
            "https://web.mit.edu/6.858/2022/6.858-x86_64-v22.zip"
          ],
          "lab_pages": [
            "https://css.csail.mit.edu/6.858/2022/labs/general.html",
            "https://css.csail.mit.edu/6.858/2022/labs/lab1.html",
            "https://css.csail.mit.edu/6.858/2022/labs/lab1.html#ssh",
            "https://css.csail.mit.edu/6.858/2022/labs/labs/handin.html",
            "https://css.csail.mit.edu/6.858/2022/labs/labs/lab1.html",
            "https://css.csail.mit.edu/6.858/2022/labs/labs/lab2.html",
            "https://css.csail.mit.edu/6.858/2022/labs/labs/lab3.html",
            "https://css.csail.mit.edu/6.858/2022/labs/labs/lab4.html",
            "https://css.csail.mit.edu/6.858/2022/labs/labs/lab5.html",
            "https://css.csail.mit.edu/6.858/2022/labs/quiz.html",
            "https://css.csail.mit.edu/6.858/2022/labs/schedule.html"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://css.csail.mit.edu/6.858/2022/",
        "https://css.csail.mit.edu/6.858/2022/labs/handin.html",
        "https://css.csail.mit.edu/6.858/2022/labs/lab1.html"
      ]
    },
    {
      "id": "CSE365",
      "title": "ASU CSE365: Introduction to Cybersecurity",
      "csdiy": "https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CSE365/",
      "course_urls": [
        "https://pwn.college/cse365-s2025/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CSE365",
          "repository": "pwncollege/intro-to-cybersecurity-dojo",
          "fork_name": "cse365-dojo",
          "version": "当前官方 dojo；平台挑战与本地源码分开验收",
          "evidence": "https://github.com/pwncollege/official-dojos",
          "language": "c",
          "source_commit": "1f642bdc572a7a478652aec661e5ddadb3e4f89e",
          "source_branch": "main",
          "source_pushed_at": "2026-10-21T18:05:17Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cse365-dojo",
          "local_path": "D:\\develops\\git\\github\\c\\cse365-dojo",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cse365-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "1f642bdc572a7a478652aec661e5ddadb3e4f89e"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/系统安全/CSE365.md",
      "csdiy_source_blob": "d52302e3cb3c4ea9cc355eff2d433dfdaa81ec3c",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://discord.com/channels/750635557666816031/1328463339528913058",
        "https://github.com/pwncollege",
        "https://pwn.college/cse365-s2025/",
        "https://twitch.tv/pwncollege",
        "https://youtube.com/pwncollege"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://pwn.college/cse365-f2026/",
          "resolved_url": "https://pwn.college/cse365-f2026/",
          "http_status": 200,
          "title": "pwn.college",
          "github_links": [
            "https://github.com/pwncollege",
            "https://github.com/pwncollege/cse365-f2026/edit/main/DESCRIPTION.md#L1"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://pwn.college/cse365-f2026/"
      ]
    },
    {
      "id": "CSE466",
      "title": "ASU CSE466: Computer Systems Security",
      "csdiy": "https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/CSE466/",
      "course_urls": [
        "https://dojo.pwn.college/cse466/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CSE466",
          "repository": "pwncollege/system-security-dojo",
          "fork_name": "cse466-system-security",
          "version": "当前官方 dojo；平台挑战与本地源码分开验收",
          "evidence": "https://github.com/pwncollege/official-dojos",
          "language": "c",
          "source_commit": "742c00a0271cb9d9f8479bbce31977b6e2672baa",
          "source_branch": "main",
          "source_pushed_at": "2025-11-21T21:01:43Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cse466-system-security",
          "local_path": "D:\\develops\\git\\github\\c\\cse466-system-security",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cse466-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "742c00a0271cb9d9f8479bbce31977b6e2672baa"
        },
        {
          "course": "CSE466",
          "repository": "pwncollege/program-security-dojo",
          "fork_name": "cse466-program-security",
          "version": "当前官方 dojo；平台挑战与本地源码分开验收",
          "evidence": "https://github.com/pwncollege/official-dojos",
          "language": "c",
          "source_commit": "f542d4d9df29517ba9cfce7985c8109055488114",
          "source_branch": "main",
          "source_pushed_at": "2025-11-21T21:01:28Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cse466-program-security",
          "local_path": "D:\\develops\\git\\github\\c\\cse466-program-security",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cse466-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "f542d4d9df29517ba9cfce7985c8109055488114"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/系统安全/CSE466.md",
      "csdiy_source_blob": "cf2dc79b1391d723a937c0453b050c86abddd54f",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://dojo.pwn.college/cse466/",
        "https://github.com/pwncollege",
        "https://pwn.college/discord",
        "https://twitch.tv/pwncollege",
        "https://youtube.com/pwncollege"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://pwn.college/",
          "resolved_url": "https://pwn.college/",
          "http_status": 200,
          "title": "pwn.college",
          "github_links": [
            "https://github.com/pwncollege",
            "https://github.com/pwncollege/dojo",
            "https://github.com/zardus/wargame-nexus"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://pwn.college/"
      ]
    },
    {
      "id": "SEEDLabs",
      "title": "SU SEED Labs",
      "csdiy": "https://csdiy.wiki/%E7%B3%BB%E7%BB%9F%E5%AE%89%E5%85%A8/SEEDLabs/",
      "course_urls": [
        "https://seedsecuritylabs.org/index.html",
        "https://seedsecuritylabs.org/labsetup.html",
        "https://seedsecuritylabs.org/Labs_20.04/Software/Buffer_Overflow_Setuid/"
      ],
      "candidate_repositories": [
        "seed-labs/seed-labs"
      ],
      "verified_repositories": [
        {
          "course": "SEEDLabs",
          "repository": "seed-labs/seed-labs",
          "fork_name": "seed-labs",
          "version": "当前官方 Labsetup 和实验手册",
          "evidence": "https://seedsecuritylabs.org/",
          "language": "py",
          "source_commit": "8422b931e8e6d9fa71980bdb8a9d525ed231863f",
          "source_branch": "master",
          "source_pushed_at": "2026-08-26T02:42:46Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/seed-labs",
          "local_path": "D:\\develops\\git\\github\\py\\seed-labs",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/seedlabs-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "8422b931e8e6d9fa71980bdb8a9d525ed231863f"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/系统安全/SEEDLabs.md",
      "csdiy_source_blob": "5e93c77e62b4f2bfbef8892a71d608c1315b5660",
      "current_document_github_links": [
        "https://github.com/LaPhilosophie/seedlab",
        "https://github.com/seed-labs/seed-labs"
      ],
      "current_document_urls": [
        "https://github.com/LaPhilosophie/seedlab",
        "https://github.com/seed-labs/seed-labs",
        "https://seedsecuritylabs.org/Labs_20.04/Files/Buffer_Overflow_Setuid/Buffer_Overflow_Setuid.pdf",
        "https://seedsecuritylabs.org/Labs_20.04/Software/",
        "https://seedsecuritylabs.org/Labs_20.04/Software/Buffer_Overflow_Setuid/",
        "https://seedsecuritylabs.org/index.html",
        "https://seedsecuritylabs.org/labsetup.html",
        "https://www.handsonsecurity.net/files/chapters/buffer_overflow_c.pdf",
        "https://www.handsonsecurity.net/index.html",
        "https://www.handsonsecurity.net/video.html"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://seedsecuritylabs.org/index.html",
          "resolved_url": "https://seedsecuritylabs.org/index.html",
          "http_status": 200,
          "title": "SEED Project",
          "github_links": [
            "https://github.com/seed-labs/seed-labs"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://seedsecuritylabs.org/Labs_20.04/Blockchain/",
            "https://seedsecuritylabs.org/Labs_20.04/Networking/BGP/BGP_Exploration_Attack/",
            "https://seedsecuritylabs.org/Labs_20.04/Networking/DNS/DNSSEC/",
            "https://seedsecuritylabs.org/Labs_20.04/Networking/DNS/DNS_Infrastructure/",
            "https://seedsecuritylabs.org/Labs_20.04/Networking/Firewall_Evasion/",
            "https://seedsecuritylabs.org/Labs_20.04/Networking/Morris_Worm/",
            "https://seedsecuritylabs.org/labs.html"
          ]
        },
        {
          "url": "https://seedsecuritylabs.org/Labs_20.04/Blockchain/",
          "resolved_url": "https://seedsecuritylabs.org/Labs_20.04/Blockchain/",
          "http_status": 200,
          "title": "SEED Project",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://seedsecuritylabs.org/Labs_20.04/Blockchain/Blockchain_Exploration/",
            "https://seedsecuritylabs.org/Labs_20.04/Blockchain/Reentrancy_Attack/",
            "https://seedsecuritylabs.org/Labs_20.04/Blockchain/Smart_Contract/",
            "https://seedsecuritylabs.org/labs.html"
          ]
        },
        {
          "url": "https://seedsecuritylabs.org/Labs_20.04/Networking/BGP/BGP_Exploration_Attack/",
          "resolved_url": "https://seedsecuritylabs.org/Labs_20.04/Networking/BGP/BGP_Exploration_Attack/",
          "http_status": 200,
          "title": "SEED Project",
          "github_links": [
            "https://github.com/seed-labs/seed-labs",
            "https://github.com/seed-labs/seed-labs/blob/master/manuals/docker/SEEDManual-Container.md"
          ],
          "downloadable_code": [
            "https://seedsecuritylabs.org/Labs_20.04/Files/BGP_Exploration_Attack/Labsetup.zip"
          ],
          "lab_pages": [
            "https://seedsecuritylabs.org/Labs_20.04/Files/BGP_Exploration_Attack/BGP_Exploration_Attack.pdf",
            "https://seedsecuritylabs.org/Labs_20.04/Files/BGP_Exploration_Attack/Labsetup.zip",
            "https://seedsecuritylabs.org/Labs_20.04/Networking/BGP/BGP_Exploration_Attack/BGP_Du.pdf",
            "https://seedsecuritylabs.org/labs.html"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://seedsecuritylabs.org/index.html",
        "https://seedsecuritylabs.org/Labs_20.04/Blockchain/",
        "https://seedsecuritylabs.org/Labs_20.04/Networking/BGP/BGP_Exploration_Attack/"
      ]
    },
    {
      "id": "CS168",
      "title": "UCB CS168: Introduction to the Internet: Architecture and Protocols",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/CS168/",
      "course_urls": [
        "https://sp25.cs168.io/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS168",
          "repository": "berkeley-cs168/cs168-fa26-transport-it-your-way-student",
          "fork_name": "cs168-fa26-transport",
          "version": "Fall 2026",
          "evidence": "https://github.com/berkeley-cs168",
          "language": "py",
          "error": "gh api repos/berkeley-cs168/cs168-fa26-transport-it-your-way-student/commits/main: gh: Git Repository is empty. (HTTP 409)\n"
        },
        {
          "course": "CS168",
          "repository": "berkeley-cs168/cs168-sp24-traceroute-student",
          "fork_name": "cs168-traceroute",
          "version": "2024 公开起点；2026 空仓库尚无代码",
          "evidence": "https://github.com/berkeley-cs168",
          "language": "py",
          "source_commit": "cc5b943cd4688063e65572a9518c873b5c03e84f",
          "source_branch": "main",
          "source_pushed_at": "2024-03-08T00:24:16Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs168-traceroute",
          "local_path": "D:\\develops\\git\\github\\py\\cs168-traceroute",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs168-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "cc5b943cd4688063e65572a9518c873b5c03e84f"
        },
        {
          "course": "CS168",
          "repository": "berkeley-cs168/cs168-sp24-routing-student",
          "fork_name": "cs168-routing",
          "version": "2024 公开起点；2026 空仓库尚无代码",
          "evidence": "https://github.com/berkeley-cs168",
          "language": "py",
          "source_commit": "805f5ff89e349f7e87719698feb1e23860ba41c8",
          "source_branch": "main",
          "source_pushed_at": "2024-09-22T12:19:29Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs168-routing",
          "local_path": "D:\\develops\\git\\github\\py\\cs168-routing",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs168-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "805f5ff89e349f7e87719698feb1e23860ba41c8"
        },
        {
          "course": "CS168",
          "repository": "berkeley-cs168/cs168-sp24-transport-student",
          "fork_name": "cs168-transport",
          "version": "2024 最近可用公开起点；2026 transport 仓库为空",
          "evidence": "https://github.com/berkeley-cs168",
          "language": "py",
          "source_commit": "c8ee8c3c5975492e8e40350c446d8d1bca01c46f",
          "source_branch": "main",
          "source_pushed_at": "2024-09-22T12:33:54Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs168-transport",
          "local_path": "D:\\develops\\git\\github\\py\\cs168-transport",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs168-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "c8ee8c3c5975492e8e40350c446d8d1bca01c46f"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "2026 transport 空仓库待发布；2024 公开起点已准备，未实现",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/计算机网络/CS168.md",
      "csdiy_source_blob": "0a8e456dd096266e0d82adb39561c0959618475e",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/UCB-CS168"
      ],
      "current_document_urls": [
        "https://github.com/PKUFlyingPig/UCB-CS168",
        "https://sp25.cs168.io/",
        "https://textbook.cs168.io/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://sp25.cs168.io/",
          "resolved_url": "https://sp25.cs168.io/",
          "http_status": 200,
          "title": "CS 168 Spring 2025 | Introduction to the Internet at UC Berkeley",
          "github_links": [
            "https://github.com/just-the-docs/just-the-docs"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://sp25.cs168.io/"
      ]
    },
    {
      "id": "CS144",
      "title": "Stanford CS144: Computer Network",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/CS144/",
      "course_urls": [
        "https://cs144.github.io/"
      ],
      "candidate_repositories": [
        "cs144/imp"
      ],
      "verified_repositories": [
        {
          "course": "CS144",
          "repository": "cs144/imp",
          "fork_name": "cs144-imp",
          "version": "Fall 2026",
          "evidence": "https://cs144.github.io/assignments/check0.pdf",
          "language": "cpp",
          "source_commit": "837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5",
          "source_branch": "main",
          "source_pushed_at": "2026-10-15T06:04:17Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs144-imp",
          "local_path": "D:\\develops\\git\\github\\cpp\\cs144-imp",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs144-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/计算机网络/CS144.md",
      "csdiy_source_blob": "8a4c5b2c433209485da19e22470ef4741587b86b",
      "current_document_github_links": [
        "https://github.com/CS144/minnow",
        "https://github.com/PKUFlyingPig/CS144-Computer-Network",
        "https://github.com/huangrt01/CS-Notes/blob/master/Notes/Output/Computer-Networking-Lab-CS144-Stanford.md"
      ],
      "current_document_urls": [
        "http://doraemonzzz.com/tags/CS144/",
        "http://yuba.stanford.edu/~nickm/index.html",
        "http://yuzijun.life/2021-02/CS144",
        "https://cs144.github.io/",
        "https://github.com/CS144/minnow",
        "https://github.com/PKUFlyingPig/CS144-Computer-Network",
        "https://github.com/huangrt01/CS-Notes/blob/master/Notes/Output/Computer-Networking-Lab-CS144-Stanford.md",
        "https://github.com/jiangyy",
        "https://github.com/xzhseh",
        "https://kiprey.github.io/tags/CS144/",
        "https://lexssama.github.io/tags/CS144/",
        "https://vixbob.moe/25.html",
        "https://web.archive.org/web/20241209004804/https://cs144.github.io/",
        "https://www.cnblogs.com/EIMadrigal/p/15500472.html",
        "https://www.cnblogs.com/kangyupl/p/stanford_cs144_labs.html",
        "https://www.cnblogs.com/weijunji/tag/CS144/",
        "https://www.epis2048.net/categories/Code/Stanford-CS144/",
        "https://www.inlighting.org/archives/2021-cs144-notes/",
        "https://www.youtube.com/watch?v=r2WZNaFyrbQ&list=PL6RdenZrxrw9inR-IJv-erlOKRHjymxMN",
        "https://zhuanlan.zhihu.com/p/20551290958"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs144.github.io/",
          "resolved_url": "https://cs144.github.io/",
          "http_status": 200,
          "title": "CS 144: Introduction to Computer Networking",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs144.github.io/assignments/check0.pdf",
            "https://cs144.github.io/assignments/check1.pdf",
            "https://cs144.github.io/assignments/check2.pdf",
            "https://cs144.github.io/assignments/check3.pdf",
            "https://cs144.github.io/assignments/check4.pdf",
            "https://cs144.github.io/lab_faq.html"
          ]
        },
        {
          "url": "https://cs144.github.io/assignments/check0.pdf",
          "resolved_url": "https://cs144.github.io/assignments/check0.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        },
        {
          "url": "https://cs144.github.io/assignments/check1.pdf",
          "resolved_url": "https://cs144.github.io/assignments/check1.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://cs144.github.io/",
        "https://cs144.github.io/assignments/check0.pdf",
        "https://cs144.github.io/assignments/check1.pdf"
      ]
    },
    {
      "id": "topdown_ustc",
      "title": "USTC Computer Networking:A Top-Down Approach",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/topdown_ustc/",
      "course_urls": [
        "http://staff.ustc.edu.cn/~qzheng/teaching.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/计算机网络/topdown_ustc.md",
      "csdiy_source_blob": "39c45b7d8afea78f0ae3a48baad35f27bf10ca10",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://staff.ustc.edu.cn/~qzheng/cn.zip",
        "http://staff.ustc.edu.cn/~qzheng/teaching.html",
        "https://www.bilibili.com/video/BV1JV411t7ow/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://staff.ustc.edu.cn/~qzheng/teaching.html",
          "error": "<urlopen error [SSL: UNEXPECTED_EOF_WHILE_READING] EOF occurred in violation of protocol (_ssl.c:1028)>"
        }
      ],
      "reviewed_course_urls": [
        "http://staff.ustc.edu.cn/~qzheng/cn.zip",
        "https://www.icourse163.org/course/USTC-1463123169?tid=1475610452",
        "https://if.ustc.edu.cn/course",
        "https://opennetlab.github.io/OpenNetLab-Edu-Doc/html/index.html"
      ],
      "additional_source_audit": [
        {
          "url": "https://staff.ustc.edu.cn/~qzheng/teaching.html",
          "error": "<urlopen error [SSL: UNEXPECTED_EOF_WHILE_READING] EOF occurred in violation of protocol (_ssl.c:1028)>"
        }
      ],
      "repository_note": "原课程 cn.zip 已实际下载核验：7份PDF、零代码；同名社区成品和其他教师的USTC网络实验不能充作本课starter。详见 https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/USTC-topdown-source-audit.md 。仍待确认独立公开实验框架。",
      "source_resolution": {
        "status": "verified-official-download-slides-not-lab-starter",
        "evidence": "http://staff.ustc.edu.cn/~qzheng/cn.zip",
        "verified_at": "2026-11-04",
        "audit": "courses/lab-reports/USTC-topdown-source-audit.json"
      },
      "source_audit_reports": [
        "courses/lab-reports/USTC-topdown-source-audit.md"
      ]
    },
    {
      "id": "topdown",
      "title": "Computer Networking: A Top-Down Approach",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E7%BD%91%E7%BB%9C/topdown/",
      "course_urls": [
        "https://gaia.cs.umass.edu/kurose_ross/index.php",
        "https://gaia.cs.umass.edu/kurose_ross/wireshark.php"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "topdown",
          "name": "kurose-ross-official-labs",
          "language": "py",
          "version": "教材9e官网指向的2022 RDT Python lab_only starter；只导入RDT，不代表全部套接字/视频实验",
          "evidence": "https://gaia.cs.umass.edu/kurose_ross/programming.php",
          "archives": [
            {
              "directory": "rdtsim_python_lab_only",
              "url": "https://gaia.cs.umass.edu/kurose_ross/programming/RDT/rdtsim_python%20lab_only.zip",
              "sha256": "48347d86d58a2c5fd0bcd8d920bf2af8e90a204681ce89543fa2f710909340e9",
              "bytes": 6219
            }
          ],
          "repository": "edidada/kurose-ross-official-labs",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/kurose-ross-official-labs",
          "local_path": "D:\\develops\\git\\github\\py\\kurose-ross-official-labs",
          "work_branch": "edidada/kurose-ross-official-labs-labs",
          "local_commit": "8ba07c6f7204e78580e307672a25c421bd73a1e3",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter",
          "source_kind": "official-partial-lab-starter"
        }
      ],
      "status": "官方RDT starter已取得，其余材料待导入",
      "labs_status": "RDT交替位实现并通过原模拟器60组参数和边界测试；其余网络实验未完成",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/计算机网络/topdown.md",
      "csdiy_source_blob": "40a19468c641bb28d98374139fe1301ae8cece9f",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/Computer-Network-A-Top-Down-Approach"
      ],
      "current_document_urls": [
        "https://gaia.cs.umass.edu/kurose_ross/index.php",
        "https://gaia.cs.umass.edu/kurose_ross/lectures.php",
        "https://gaia.cs.umass.edu/kurose_ross/wireshark.php",
        "https://github.com/PKUFlyingPig/Computer-Network-A-Top-Down-Approach"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://gaia.cs.umass.edu/kurose_ross/index.php",
          "resolved_url": "https://gaia.cs.umass.edu/kurose_ross/index.php",
          "http_status": 200,
          "title": "Computer Networking 9E",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://gaia.cs.umass.edu/kurose_ross/programming.php"
      ],
      "additional_source_audit": [
        {
          "url": "https://gaia.cs.umass.edu/kurose_ross/index.php",
          "resolved_url": "https://gaia.cs.umass.edu/kurose_ross/index.php",
          "http_status": 200,
          "title": "Computer Networking 9E",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "lab_results": [
        {
          "lab": "rdt-alternating-bit",
          "commit": "44cca367424f8c1172e5eb568679e3df2d5e7e87",
          "status": "60组原丢包/损坏模拟+1500消息绕回及空流测试通过；事件排空逐字节核对",
          "report": "https://github.com/edidada/kurose-ross-official-labs/blob/edidada/rdt-alternating-bit/reports/rdt-alternating-bit.md",
          "run_url": "https://github.com/edidada/kurose-ross-official-labs/actions/runs/41641950074"
        }
      ]
    },
    {
      "id": "CS186",
      "title": "UCB CS186: Introduction to Database System",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS186/",
      "course_urls": [
        "https://cs186berkeley.net/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS186",
          "repository": "berkeley-cs186/fa26-rookiedb",
          "fork_name": "cs186-fa26-rookiedb",
          "version": "Fall 2026",
          "evidence": "https://cs186berkeley.net/projects/2/getting-started/",
          "language": "java",
          "source_commit": "dca2c0ad022da280118a6e58bbf3a38d28e3d18f",
          "source_branch": "main",
          "source_pushed_at": "2026-09-14T00:12:56Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs186-fa26-rookiedb",
          "local_path": "D:\\develops\\git\\github\\java\\cs186-fa26-rookiedb",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs186-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "dca2c0ad022da280118a6e58bbf3a38d28e3d18f"
        },
        {
          "course": "CS186",
          "repository": "berkeley-cs186/fa26-proj0",
          "fork_name": "cs186-fa26-proj0",
          "version": "Fall 2026",
          "evidence": "https://github.com/berkeley-cs186",
          "language": "java",
          "source_commit": "63c9c1bee338f41c5f077a5a9b09bad1234cf10d",
          "source_branch": "main",
          "source_pushed_at": "2026-09-14T21:49:00Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs186-fa26-proj0",
          "local_path": "D:\\develops\\git\\github\\java\\cs186-fa26-proj0",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs186-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "63c9c1bee338f41c5f077a5a9b09bad1234cf10d"
        },
        {
          "course": "CS186",
          "repository": "berkeley-cs186/fa26-proj1",
          "fork_name": "cs186-fa26-proj1",
          "version": "Fall 2026",
          "evidence": "https://github.com/berkeley-cs186",
          "language": "py",
          "source_commit": "4e0bd7ef475cdeb58ea18ce4e623ddf88067717c",
          "source_branch": "main",
          "source_pushed_at": "2026-09-01T02:33:05Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs186-fa26-proj1",
          "local_path": "D:\\develops\\git\\github\\py\\cs186-fa26-proj1",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs186-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "4e0bd7ef475cdeb58ea18ce4e623ddf88067717c"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据库系统/CS186.md",
      "csdiy_source_blob": "7bb326f5c10fb55a2a608ffa42584ad48a44a043",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/CS186"
      ],
      "current_document_urls": [
        "https://cs186berkeley.net/",
        "https://github.com/PKUFlyingPig/CS186",
        "https://www.bilibili.com/video/BV13a411c7Qo"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs186berkeley.net/",
          "resolved_url": "https://cs186berkeley.net/",
          "http_status": 200,
          "title": "Home - CS 186",
          "github_links": [
            "https://github.com/kevinlin1/just-the-class"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs186berkeley.net/projects/",
            "https://cs186berkeley.net/projects/0/",
            "https://cs186berkeley.net/projects/1/",
            "https://cs186berkeley.net/projects/2/",
            "https://cs186berkeley.net/projects/3/",
            "https://cs186berkeley.net/projects/4/"
          ]
        },
        {
          "url": "https://cs186berkeley.net/projects/",
          "resolved_url": "https://cs186berkeley.net/projects/",
          "http_status": 200,
          "title": "Projects - CS 186",
          "github_links": [
            "https://github.com/berkeley-cs186/fa26-rookiedb/",
            "https://github.com/berkeley-cs186/fa26-rookiedb/blob/master/src/test/java/edu/berkeley/cs186/database/TestDatabase.java",
            "https://github.com/kevinlin1/just-the-class"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs186berkeley.net/projects/",
            "https://cs186berkeley.net/projects/#overview",
            "https://cs186berkeley.net/projects/0/",
            "https://cs186berkeley.net/projects/0/getting-started/",
            "https://cs186berkeley.net/projects/0/submitting/",
            "https://cs186berkeley.net/projects/0/your-tasks/",
            "https://cs186berkeley.net/projects/1/",
            "https://cs186berkeley.net/projects/1/getting-started/",
            "https://cs186berkeley.net/projects/1/sql-vs-sqlite/",
            "https://cs186berkeley.net/projects/1/submitting/",
            "https://cs186berkeley.net/projects/1/testing/",
            "https://cs186berkeley.net/projects/1/your-tasks/",
            "https://cs186berkeley.net/projects/2/",
            "https://cs186berkeley.net/projects/2/getting-started/",
            "https://cs186berkeley.net/projects/2/submission/",
            "https://cs186berkeley.net/projects/2/testing/",
            "https://cs186berkeley.net/projects/2/your-tasks/",
            "https://cs186berkeley.net/projects/3/",
            "https://cs186berkeley.net/projects/3/getting-started/",
            "https://cs186berkeley.net/projects/3/part-1-join-algorithms/",
            "https://cs186berkeley.net/projects/3/part-1-join-algorithms/task-1-debugging/",
            "https://cs186berkeley.net/projects/3/part-1-join-algorithms/task-2-common-errors/",
            "https://cs186berkeley.net/projects/3/part-2-query-optimization/",
            "https://cs186berkeley.net/projects/3/skeleton-code/",
            "https://cs186berkeley.net/projects/3/submitting-the-assignment/",
            "https://cs186berkeley.net/projects/3/testing/",
            "https://cs186berkeley.net/projects/4/",
            "https://cs186berkeley.net/projects/4/getting-started/",
            "https://cs186berkeley.net/projects/4/part-1-lockmanager/",
            "https://cs186berkeley.net/projects/4/part-2-lockcontext-and-lockutil/"
          ]
        },
        {
          "url": "https://cs186berkeley.net/projects/0/",
          "resolved_url": "https://cs186berkeley.net/projects/0/",
          "http_status": 200,
          "title": "Project 0: Setup - CS 186",
          "github_links": [
            "https://github.com/kevinlin1/just-the-class"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs186berkeley.net/projects/",
            "https://cs186berkeley.net/projects/0/getting-started/",
            "https://cs186berkeley.net/projects/0/submitting/",
            "https://cs186berkeley.net/projects/0/your-tasks/"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://cs186berkeley.net/",
        "https://cs186berkeley.net/projects/",
        "https://cs186berkeley.net/projects/0/"
      ]
    },
    {
      "id": "15445",
      "title": "CMU 15-445: Database Systems",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/15445/",
      "course_urls": [
        "https://15445.courses.cs.cmu.edu/fall2019/schedule.html",
        "https://15445.courses.cs.cmu.edu/fall2020/schedule.html",
        "https://15445.courses.cs.cmu.edu/fall2021/schedule.html"
      ],
      "candidate_repositories": [
        "cmu-db/bustub"
      ],
      "verified_repositories": [
        {
          "course": "15445",
          "repository": "cmu-db/bustub",
          "fork_name": "csdiy-bustub",
          "version": "当前官方默认分支；具体学期按课程 project 说明核对",
          "evidence": "https://github.com/cmu-db/bustub",
          "language": "cpp",
          "source_commit": "e42a66f171093c138464b8302f5c3677a08e2ce4",
          "source_branch": "master",
          "source_pushed_at": "2026-10-26T05:05:31Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/csdiy-bustub",
          "local_path": "D:\\develops\\git\\github\\cpp\\csdiy-bustub",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/15445-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "c0a5431985287e258a6f25f53d822f0d0d2e63e8",
          "baseline_note": "Fork/local HEAD differs from current upstream; inspect before implementation"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据库系统/15445.md",
      "csdiy_source_blob": "5d61c1a0476a7ac7c4397d3d5a83b9a1dee5c688",
      "current_document_github_links": [
        "https://github.com/cmu-db/bustub",
        "https://github.com/ysj1173886760/Learning/tree/master/db",
        "https://github.com/ysj1173886760/paper_notes/tree/master/db"
      ],
      "current_document_urls": [
        "https://15445.courses.cs.cmu.edu/fall2019/schedule.html",
        "https://15445.courses.cs.cmu.edu/fall2020/schedule.html",
        "https://15445.courses.cs.cmu.edu/fall2021/schedule.html",
        "https://15445.courses.cs.cmu.edu/fall2022/schedule.html",
        "https://15445.courses.cs.cmu.edu/spring2023/schedule.html",
        "https://15721.courses.cs.cmu.edu/spring2020/",
        "https://discord.com/invite/YF7dMCg",
        "https://github.com/cmu-db/bustub",
        "https://github.com/xzhseh",
        "https://github.com/ysj1173886760/Learning/tree/master/db",
        "https://github.com/ysj1173886760/paper_notes/tree/master/db",
        "https://www.youtube.com/playlist?list=PLSE8ODhjZXjaKScG3l0nuOiDTTqpfnWFf",
        "https://zhuanlan.zhihu.com/p/637960746"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://15445.courses.cs.cmu.edu/fall2026/",
          "resolved_url": "https://15445.courses.cs.cmu.edu/fall2026/",
          "http_status": 200,
          "title": "CMU 15-445/645 :: Intro to Database Systems (Fall 2026)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://15445.courses.cs.cmu.edu/fall2026/assignments.html"
          ]
        },
        {
          "url": "https://15445.courses.cs.cmu.edu/fall2026/assignments.html",
          "resolved_url": "https://15445.courses.cs.cmu.edu/fall2026/assignments.html",
          "http_status": 200,
          "title": "Assignments | CMU 15-445/645 :: Intro to Database Systems (Fall 2026)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://15445.courses.cs.cmu.edu/fall2026/assignments.html"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://15445.courses.cs.cmu.edu/fall2026/",
        "https://15445.courses.cs.cmu.edu/fall2026/assignments.html"
      ]
    },
    {
      "id": "CS122",
      "title": "Caltech CS122: Database System Implementation",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS122/",
      "course_urls": [
        "http://courses.cms.caltech.edu/cs122/",
        "https://gitlab.caltech.edu/cs122-19wi"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS122",
          "repository": "edidada/caltech-cs122-nanodb-base",
          "upstream_repository": "https://gitlab.caltech.edu/cs122-19wi/nanodb-base",
          "upstream_service": "gitlab",
          "gitlab_project_id": 421,
          "publication_kind": "official-gitlab-history-mirror",
          "fork_name": "caltech-cs122-nanodb-base",
          "version": "Winter2019官方NanoDB基线；非CS121 Winter2026，不冒充2026新版CS122",
          "evidence": "https://courses.cms.caltech.edu/cs122/assignments/intro.html",
          "language": "java",
          "source_commit": "366f2bbf4bb7a5e8658260c54c7981ac947d907e",
          "source_branch": "master",
          "source_committed_at": "2019-03-15T08:43:57-07:00",
          "verified_at": "2026-11-03",
          "fork": "https://github.com/edidada/caltech-cs122-nanodb-base",
          "local_path": "D:\\develops\\git\\github\\java\\caltech-cs122-nanodb-base",
          "work_branch": "edidada/challenge1",
          "local_commit": "34da7072833d61e004ee0e7dfe5f4f34a80d8e30",
          "checkout_status": "官方GitLab完整历史已镜像到GitHub并本地检出实验分支",
          "labs_status": "HW1-7及Challenge1 SF0.01全特性公开验收完成；Challenge1双构建各276项/官方八表86805行全内容与16索引通过，严格10MiB总池；Challenge2及更大SF未验证，非私有评分",
          "mirror_commit": "366f2bbf4bb7a5e8658260c54c7981ac947d907e",
          "preparation_run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41660223937"
        }
      ],
      "status": "官方历史框架已同步；HW1-HW7与Challenge1 SF0.01完成，Challenge2待实现",
      "labs_status": "HW1–7及Challenge1/2的SF0.01公开验收完成；Challenge2最终HEAD双构建各307项、原22查询全部匹配独立oracle；更大SF与私有评分未验证，非TPC认证",
      "verified_at": "2026-11-05",
      "csdiy_source_path": "docs/数据库系统/CS122.md",
      "csdiy_source_blob": "a14165d422f140f2ef713289cde51b7f67b4784f",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://courses.cms.caltech.edu/cs122/",
        "https://gitlab.caltech.edu/cs122-19wi"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://courses.cms.caltech.edu/cs122/",
          "error": "<urlopen error [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1028)>"
        }
      ],
      "reviewed_course_urls": [
        "https://courses.cms.caltech.edu/cs122/assignments/intro.html",
        "https://gitlab.caltech.edu/api/v4/projects/421",
        "https://gitlab.caltech.edu/cs122-19wi/nanodb-base",
        "https://courses.cms.caltech.edu/cs122/assignments/lab1.html",
        "https://courses.cms.caltech.edu/cs122/assignments/lab2.html",
        "https://courses.cms.caltech.edu/cs122/assignments/lab3.html",
        "https://courses.cms.caltech.edu/cs122/assignments/challenge1.html",
        "https://courses.cms.caltech.edu/cs122/assignments/challenge2.html"
      ],
      "additional_source_audit": [
        {
          "url": "https://courses.cms.caltech.edu/cs122/",
          "error": "<urlopen error [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1028)>"
        }
      ],
      "repository_note": "Caltech匿名GitLab API明确公开cs122-19wi/nanodb-base（project421），官方intro也列为上游；已保留完整Git历史镜像到GitHub。团队仓库登录限制不等于基线也私有。站内cs121-26wi/nanodb为不同课程，未替换本课版本。",
      "source_resolution": {
        "status": "verified-public-official-gitlab-starter-mirrored",
        "evidence": "https://gitlab.caltech.edu/cs122-19wi/nanodb-base",
        "verified_at": "2026-11-03"
      },
      "lab_results": [
        {
          "lab": "hw1-storage",
          "commit": "e0a20e3e78100e96e6a1d27ba4b24928cd3fd4ce",
          "status": "Maven/Gradle各149项通过；全部八种页大小、64KiB缓存、实际65536页边界；三份官方完整SQL与独立全表哈希一致，读页减少97.58-99.03%，文件增0.24-0.61%；写入及估算距离增加如实记录，非课程私有评分",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw1/reports/hw1.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41743515707"
        },
        {
          "lab": "hw2-sql-planner",
          "commit": "f3b9bb2af9f42f6bdd1fcebd88c76229c2bc05f3",
          "status": "Maven/Gradle各207项含前置通过；125条连接矩阵SQL、派生表、表达式分组/聚合/HAVING、异常pin、重规划与回退；LIMIT/OFFSET、NATURAL/USING含明确历史夹具适配；未宣称完整SQL或学校评分",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw2/reports/hw2.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41814050872"
        },
        {
          "lab": "hw3-statistics-costing",
          "commit": "10e9f6903b65f41a338dc026dea70abda56335f9",
          "status": "单遍统计持久化、选择率/统计传播/节点成本；双构建各215项含前置通过；完整stores-28K四表和11查询，原/改写全结果哈希一致，Oregon实际7行；均匀假设误差如实记录",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw3/reports/hw3.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41817091763"
        },
        {
          "lab": "hw4-join-optimizer",
          "commit": "b73cbcab5629a32ce4d8440d53893db6b779a9d1",
          "status": "左深子集DP、最早谓词下推、外连接边界与列序；双构建各221项含前置通过，完整stores-28K十三查询，24顺序独立成本枚举与全结果哈希通过；非学校私有评分",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw4/reports/hw4.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41852238619"
        },
        {
          "lab": "hw5-advanced-subqueries",
          "commit": "dee0dded076e50b5f1177c818fbbbdaa9f6fea2d",
          "status": "递归子查询规划、相关/祖父环境、SELECT/WHERE/HAVING、三值IN与资源释放、表达式CPU/I/O成本；双构建各244项含前置通过，完整数据十三查询及同模型成本比较通过；标量零行按框架报错，非完整SQL或私有评分",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw5/reports/hw5.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/41852720119"
        },
        {
          "lab": "hw6-btree-indexes",
          "commit": "70ab1b9607549b7b064c7ece4f6f0bd30b4dd494",
          "status": "B+树导航/分裂/搬移/删除、索引CRUD/UPDATE约束、空树/重复前缀/重启持久化；最终HEAD Maven/Gradle各261项零失败零跳过，原10万行/25万操作保留，完整13查询哈希通过；A1-A8和实际填充率已记录，非私有评分",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw6/reports/hw6.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42015041004"
        },
        {
          "lab": "hw7-write-ahead-logging",
          "commit": "de497d62eb477316be36de82bd257244bb0f1d9c",
          "status": "默认heap事务与WAL强制顺序、补偿回滚/redo/undo；最终HEAD Maven/Gradle各270项零失败零跳过，7000行跨10MiB日志、64KiB写回顺序/失败重试、true no-op/自动提交/首次事务ID重启通过；13查询哈希一致；BTree事务等边界未覆盖，非私有评分",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/hw7/reports/hw7.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42022343852"
        },
        {
          "lab": "challenge1-tpch-sf001-full-features",
          "commit": "34da7072833d61e004ee0e7dfe5f4f34a80d8e30",
          "status": "事务/自动索引/主外键全开；官方SF0.01八表86805行、ANALYZE/关闭/恢复、完整独立哈希/分组/16索引键与FilePointer通过；最终HEAD双构建各276项零失败零跳过，stores13查询通过；总池10MiB含写回预留、峰值10223616字节，8次表事务；更大SF和私有评分未验证",
          "report": "https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/challenge1/reports/challenge1.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42042508477"
        },
        {
          "lab": "challenge2-tpch-22queries-sf001",
          "commit": "f23fe69731297bdc6bf197f8ec31570301dd3573",
          "status": "最终HEAD双构建各307项零失败/错误/跳过、stores13查询、全特性SF0.01八表86805行与索引/重启/严格10MiB总池通过；原22条固定参数SQL全部匹配独立DuckDB，Q7约1.57秒、Q21约6.94秒，保持120秒上限；更大SF/并发隔离/私有评分/TPC认证未验证",
          "report": "https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/CS122-Challenge2.md",
          "run_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42366973078"
        }
      ],
      "source_audit_reports": [
        "courses/lab-reports/CS122-HW4-HW5.md",
        "courses/lab-reports/CS122-HW6.md",
        "courses/lab-reports/CS122-challenges.md",
        "courses/lab-reports/CS122-HW7.md",
        "courses/lab-reports/CS122-Challenge1.md"
      ]
    },
    {
      "id": "CS346",
      "title": "Stanford CS346: Database System Implementation",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/CS346/",
      "course_urls": [
        "https://web.stanford.edu/class/cs346/2015/"
      ],
      "candidate_repositories": [
        "junkumar/redbase"
      ],
      "verified_repositories": [
        {
          "course": "CS346",
          "repository": "junkumar/redbase",
          "fork_name": "cs346-redbase",
          "version": "历史 RedBase 公开课程代码备份；非 2026 新课",
          "evidence": "https://web.stanford.edu/class/cs346/2015/",
          "language": "cpp",
          "source_commit": "2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048",
          "source_branch": "master",
          "source_pushed_at": "2025-08-09T03:48:33Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs346-redbase",
          "local_path": "D:\\develops\\git\\github\\cpp\\cs346-redbase",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs346-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据库系统/CS346.md",
      "csdiy_source_blob": "b06cca40e4082ea01488c0dc060fdb1ab7ae7756",
      "current_document_github_links": [
        "https://github.com/junkumar/redbase.git"
      ],
      "current_document_urls": [
        "https://github.com/junkumar/redbase.git",
        "https://web.stanford.edu/class/cs346/2015/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/cs346/2015/",
          "resolved_url": "https://web.stanford.edu/class/cs346/2015/",
          "http_status": 200,
          "title": "Database System Implementation - CS346 Spring 2015",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/cs346/2015/"
      ]
    },
    {
      "id": "15799",
      "title": "CMU 15-799: Special Topics in Database Systems",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E5%BA%93%E7%B3%BB%E7%BB%9F/15799/",
      "course_urls": [],
      "candidate_repositories": [
        "cmu-db/noisepage-pilot"
      ],
      "verified_repositories": [
        {
          "course": "15799",
          "repository": "cmu-db/noisepage-pilot",
          "fork_name": "csdiy-noisepage-pilot",
          "version": "官方当前 Pilot 项目源码；课程期次另核",
          "evidence": "https://github.com/cmu-db/noisepage-pilot",
          "language": "py",
          "source_commit": "0be6b9b52fe4fdddd1ff5cfd9cd13b04a37c348f",
          "source_branch": "main",
          "source_pushed_at": "2022-04-19T16:31:03Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/csdiy-noisepage-pilot",
          "local_path": "D:\\develops\\git\\github\\py\\csdiy-noisepage-pilot",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/15799-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "0be6b9b52fe4fdddd1ff5cfd9cd13b04a37c348f"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据库系统/15799.md",
      "csdiy_source_blob": "235bbfb29aa8099f392de4af44b5519de79c2116",
      "current_document_github_links": [
        "https://github.com/cmu-db/noisepage-pilot"
      ],
      "current_document_urls": [
        "https://15799.courses.cs.cmu.edu/fall2013",
        "https://15799.courses.cs.cmu.edu/spring2022/",
        "https://github.com/cmu-db/noisepage-pilot"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [],
      "reviewed_course_urls": []
    },
    {
      "id": "PKU-Compilers",
      "title": "PKU 编译原理实践",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/PKU-Compilers/",
      "course_urls": [
        "https://blog.maxxsoft.net/index.php/archives/145/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "PKU-Compilers",
          "repository": "pku-minic/sysy-cargo-template",
          "fork_name": "pku-sysy-rust",
          "language": "rust",
          "version": "官方 Cargo 模板（2024 edition）；滚动文档核实于2026-11-02",
          "evidence": "https://github.com/pku-minic/sysy-cargo-template",
          "source_commit": "17bb0febbbf83f4d15b3e6466d658bde88f223c4",
          "source_branch": "master",
          "source_pushed_at": "2025-11-11T02:50:06Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/pku-sysy-rust",
          "local_path": "D:\\develops\\git\\github\\rust\\pku-sysy-rust",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/pku-compilers-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "17bb0febbbf83f4d15b3e6466d658bde88f223c4"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "Lv1 官方7/7及Rust单元/CLI通过；后续等级未实现",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/编译原理/PKU-Compilers.md",
      "csdiy_source_blob": "8d3748d029ca463a26d0df4ba8fbd931c31d0fae",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://blog.maxxsoft.net/index.php/archives/145/",
        "https://github.com/MaxXSoft",
        "https://pku-minic.github.io/online-doc/#/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://blog.maxxsoft.net/index.php/archives/145/",
          "resolved_url": "https://blog.maxxsoft.net/index.php/archives/145/",
          "http_status": 200,
          "title": "【教程】从零开始，写个编译器！ - Max's Zone",
          "github_links": [
            "https://github.com/pku-minic"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://blog.maxxsoft.net/index.php/archives/145/"
      ],
      "lab_results": [
        {
          "lab": "lv1-main",
          "commit": "d9d9d40e4d69d728ae3d28fbc8a7dd17eb750595",
          "status": "官方compiler-dev Koopa Lv1 7/7；单元及CLI通过",
          "report": "https://github.com/edidada/pku-sysy-rust/blob/edidada/lv1-main/reports/lv1-main.md",
          "run_url": "https://github.com/edidada/pku-sysy-rust/actions/runs/41455541555"
        }
      ]
    },
    {
      "id": "CS143",
      "title": "Stanford CS143: Compilers",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/CS143/",
      "course_urls": [
        "http://web.stanford.edu/class/cs143/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "已确认官方渠道；受限材料尚未获取，实验未完成",
      "verified_at": null,
      "csdiy_source_path": "docs/编译原理/CS143.md",
      "csdiy_source_blob": "b1609dd4d9c7949131525deaeca04ba1dde89707",
      "current_document_github_links": [
        "https://github.com/skyzluo/CS143-Compilers-Stanford"
      ],
      "current_document_urls": [
        "http://web.stanford.edu/class/cs143/",
        "https://github.com/skyzluo/CS143-Compilers-Stanford",
        "https://www.bilibili.com/video/BV17K4y147Bz"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/cs143/",
          "resolved_url": "https://web.stanford.edu/class/cs143/",
          "http_status": 200,
          "title": "CS143: Compilers",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/cs143/handouts/PA2.pdf"
      ],
      "version_note": "Spring 2026",
      "repository_note": "2026 PA2/PA3/PA4说明要求登录Stanford myth并运行/afs/ir/class/cs143/bin/pa_fetch。已确认官方发放路径，不将旧社区Cool答案冒充2026 starter。",
      "source_resolution": {
        "status": "identified-campus-filesystem",
        "evidence": "https://web.stanford.edu/class/cs143/handouts/PA2.pdf",
        "verified_at": "2026-11-02"
      },
      "additional_source_audit": [
        {
          "url": "https://web.stanford.edu/class/cs143/",
          "resolved_url": "https://web.stanford.edu/class/cs143/",
          "http_status": 200,
          "title": "CS143: Compilers",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ]
    },
    {
      "id": "NJU-Compilers",
      "title": "NJU 编译原理",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/NJU-Compilers/",
      "course_urls": [
        "https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/",
        "http://docs.compilers.cpl.icu/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/编译原理/NJU-Compilers.md",
      "csdiy_source_blob": "a79b1f6a6642590e41cb755b6cc4f617ce169add",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://docs.compilers.cpl.icu/",
        "https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/",
        "https://space.bilibili.com/479141149/lists/2312309"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/",
          "resolved_url": "https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/",
          "http_status": 200,
          "title": "Sign up | Zulip",
          "github_links": [
            "https://github.com/zulip/zulip/"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/",
        "https://github.com/courses-at-nju-by-hfwei/compiler-tutorial",
        "https://github.com/courses-at-nju-by-hfwei/2024-compilers-coding",
        "https://github.com/courses-at-nju-by-hfwei/compilers-labs-antlr"
      ],
      "additional_source_audit": [
        {
          "url": "https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/",
          "resolved_url": "https://2024-compilers-at-software-nju.zulipchat.com/join/wxwq3fib56ltlff2mk6qyrz5/",
          "http_status": 200,
          "title": "Sign up | Zulip",
          "github_links": [
            "https://github.com/zulip/zulip/"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "repository_note": "教师组织compilers-labs-antlr的2021–2022档案只有C--/ANTLR指导文档和代码片段，非2022 SysY框架；2024 coding仍是课堂示例。[本轮来源核查](https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/MIT6031-source-audit.md)，未确认新版独立starter。",
      "source_resolution": {
        "status": "identified-official-lab-specifications-and-lecture-code-not-full-starter",
        "evidence": "https://github.com/courses-at-nju-by-hfwei/compiler-tutorial",
        "verified_at": "2026-11-03"
      },
      "source_audit_reports": [
        "courses/lab-reports/MIT6031-source-audit.md"
      ]
    },
    {
      "id": "CS420",
      "title": "KAIST CS420: Compiler Design",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/CS420/",
      "course_urls": [],
      "candidate_repositories": [
        "kaist-cp/cs420"
      ],
      "verified_repositories": [
        {
          "course": "CS420",
          "repository": "kaist-cp/cs420",
          "fork_name": "kaist-cs420",
          "version": "官方课程索引（README）；实际实验在 KECC 仓库",
          "evidence": "https://github.com/kaist-cp/cs420",
          "language": "rust",
          "source_commit": "13bf5c78363c3579191fd713cbacd3d31e1671b5",
          "source_branch": "main",
          "source_pushed_at": "2025-04-03T07:18:33Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/kaist-cs420",
          "local_path": "D:\\develops\\git\\github\\rust\\kaist-cs420",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs420-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "13bf5c78363c3579191fd713cbacd3d31e1671b5",
          "source_kind": "course-index-only"
        },
        {
          "course": "CS420",
          "repository": "kaist-cp/kecc-public",
          "fork_name": "kaist-kecc",
          "version": "当前官方 KECC 实验框架",
          "evidence": "https://github.com/kaist-cp/cs420#textbook",
          "language": "rust",
          "source_commit": "1aa18bce300b40a213c540988a4c4234d73244cb",
          "source_branch": "main",
          "source_pushed_at": "2026-04-14T03:33:28Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/kaist-kecc",
          "local_path": "D:\\develops\\git\\github\\rust\\kaist-kecc",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs420-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "1aa18bce300b40a213c540988a4c4234d73244cb"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/编译原理/CS420.md",
      "csdiy_source_blob": "b9a0214dc944078e9e71ba426afea21b0be58184",
      "current_document_github_links": [
        "https://github.com/kaist-cp/cs420"
      ],
      "current_document_urls": [
        "https://github.com/kaist-cp/cs420",
        "https://github.com/kaist-cp/cs420?tab=readme-ov-file#homework-60",
        "https://github.com/kaist-cp/cs420?tab=readme-ov-file#textbook",
        "https://www.youtube.com/playlist?list=PL5aMzERQ_OZ8RWqn-XiZLXm1IJuaQbXp0"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [],
      "reviewed_course_urls": []
    },
    {
      "id": "USTC-Compilers",
      "title": "USTC 编译原理与技术",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/USTC-Compilers/",
      "course_urls": [
        "https://ustc-compiler-principles.github.io/2023",
        "https://ustc-compiler-principles.github.io/textbook"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "USTC-Compilers",
          "repository": "USTC-Compiler-2026/warm_up",
          "fork_name": "ustc-compiler-warmup",
          "language": "cpp",
          "version": "2026 Lab0 Git练习占位仓库，仅warm_up.txt；不是编译实验代码",
          "evidence": "https://github.com/USTC-Compiler-2026/homepage/blob/main/docs/lab0/index.md",
          "source_commit": "dc43033f02a3286254efed7c5237bf2d5b0ca68c",
          "source_branch": "master",
          "source_pushed_at": "2025-03-13T06:44:48Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/ustc-compiler-warmup",
          "local_path": "D:\\develops\\git\\github\\cpp\\ustc-compiler-warmup",
          "labs_status": "仅Git练习占位，主体starter未获得",
          "work_branch": "edidada/ustc-compilers-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "dc43033f02a3286254efed7c5237bf2d5b0ca68c",
          "source_kind": "placeholder-not-lab-starter"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "Git预备练习占位已克隆；主体编译实验未实现",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/编译原理/USTC-Compilers.md",
      "csdiy_source_blob": "1baa9a1d0d133f4dee05a2f36d469e6e3a34bad7",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://ustc-compiler-principles.github.io/2023",
        "https://ustc-compiler-principles.github.io/textbook",
        "https://www.bilibili.com/video/BV1D7421N7c4"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://ustc-compiler.github.io/2026fall/",
          "resolved_url": "https://ustc-compiler.github.io/2026fall/",
          "http_status": 200,
          "title": "USTC 编译原理和技术(H) 2026",
          "github_links": [
            "https://github.com/ustc-compiler/2026fall"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://ustc-compiler.github.io/2026fall/"
      ],
      "repository_note": "warm_up仅含warm_up.txt，不将其算作主体实验starter；继续核实官方主体实验发放平台"
    },
    {
      "id": "SJTU-Compilers",
      "title": "SJTU 编译原理",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86/SJTU-Compilers/",
      "course_urls": [
        "https://ipads.se.sjtu.edu.cn/courses/compilers"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "已确认官方渠道；受限材料尚未获取，实验未完成",
      "verified_at": null,
      "csdiy_source_path": "docs/编译原理/SJTU-Compilers.md",
      "csdiy_source_blob": "259c326d5adfeffe85faba5f1a2da13457639ff4",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://gitee.com/east-china-normal-university_ttb_cs/tiger-compiler-25sp",
        "https://ipads.se.sjtu.edu.cn/courses/compilers",
        "https://ipads.se.sjtu.edu.cn/courses/compilers/Schedule.html",
        "https://ipads.se.sjtu.edu.cn/courses/compilers/textbook/TigerBook-Chinese.pdf"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://ipads.sjtu.edu.cn/courses/compilers/",
          "resolved_url": "https://ipads.sjtu.edu.cn/courses/compilers/",
          "http_status": 200,
          "title": "Home - SE3355 Compilers (2026)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://ipads.sjtu.edu.cn/courses/compilers/labs/tutorial.html"
      ],
      "version_note": "2026 SE3355",
      "repository_note": "SJTU官方GitLab仍需课程身份；原CSDIY另引的Gitee25sp已重定向ECNU26sp，现单独保留七分支历史镜像与本地工作区，补充项目Lab1–4及Lab5-1已按各自最终提交通过公开远端验证，Lab5-1为逃逸/帧/IR验收，Lab5-2/6未完成。不同学校补充材料不替换SJTU2026 starter。",
      "source_resolution": {
        "status": "identified-authenticated-gitlab",
        "evidence": "https://ipads.sjtu.edu.cn/courses/compilers/labs/tutorial.html",
        "verified_at": "2026-11-02"
      },
      "additional_source_audit": [
        {
          "url": "https://ipads.sjtu.edu.cn/courses/compilers/",
          "resolved_url": "https://ipads.sjtu.edu.cn/courses/compilers/",
          "http_status": 200,
          "title": "Home - SE3355 Compilers (2026)",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "supplementary_repositories": [
        {
          "repository": "edidada/ecnu-tiger-compiler-26sp",
          "upstream": "https://gitee.com/east-china-normal-university_ttb_cs/tiger-compiler-26sp",
          "version": "ECNU 26sp; not SJTU SE3355 2026",
          "report": "courses/lab-reports/ECNU-Tiger26.md",
          "local_path": "D:\\develops\\git\\github\\cpp\\ecnu-tiger-compiler-26sp",
          "branches": {
            "lab1": "38daecedcbabd9fcde2e66d6f464bfc91aac8ec6",
            "lab2": "624226351fb3cde7acb677613f11d60c8f9749a7",
            "lab3": "7681461c2ab9a184805ba17aa6ab9dce87827c84",
            "lab4": "bf1ae63a3ce3caf48ffebf6c1f1bff0ac369ad92",
            "lab5-1": "f4cd34c8e0c46921084a2a41c5dda0b828d7074e",
            "lab5-2": "d2aeaa89a8efddf713d09bac4dcfb187e6bfb3d8",
            "lab6": "10e1f69e199a17c8514d41f281096c7b96ec6f66"
          }
        }
      ],
      "source_audit_reports": [
        "courses/lab-reports/ECNU-Tiger26.md"
      ]
    },
    {
      "id": "CS242",
      "title": "Stanford CS242: Programming Languages",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/CS242/",
      "course_urls": [
        "https://web.stanford.edu/class/cs242/",
        "https://stanford-cs242.github.io/f19/",
        "https://stanford-cs242.github.io/f19/assignments/"
      ],
      "candidate_repositories": [
        "stanford-cs242/f19-assignments"
      ],
      "verified_repositories": [
        {
          "course": "CS242",
          "repository": "stanford-cs242/f19-assignments",
          "fork_name": "cs242-f19-assignments",
          "version": "Fall 2019 公开框架；不能标作 2026 当期模板",
          "evidence": "https://github.com/stanford-cs242",
          "language": "py",
          "source_commit": "97ac450ca8a171b25d4c47cfc54457155e287416",
          "source_branch": "master",
          "source_pushed_at": "2020-05-27T18:01:19Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs242-f19-assignments",
          "local_path": "D:\\develops\\git\\github\\py\\cs242-f19-assignments",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs242-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "97ac450ca8a171b25d4c47cfc54457155e287416"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/编程语言设计与分析/CS242.md",
      "csdiy_source_blob": "41215cc5ec52d638901e39972fceb5ff757bd07f",
      "current_document_github_links": [
        "https://github.com/stanford-cs242/f19-assignments"
      ],
      "current_document_urls": [
        "https://arxiv.org/abs/1904.06750",
        "https://github.com/stanford-cs242/f19-assignments",
        "https://stanford-cs242.github.io/f19/",
        "https://stanford-cs242.github.io/f19/assignments/",
        "https://web.stanford.edu/class/cs242/",
        "https://www.cis.upenn.edu/~bcpierce/tapl/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/cs242/",
          "resolved_url": "https://web.stanford.edu/class/cs242/",
          "http_status": 200,
          "title": "CS242 website",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/cs242/"
      ]
    },
    {
      "id": "NJU-SoftwareAnalysis",
      "title": "NJU 软件分析",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/NJU-SoftwareAnalysis/",
      "course_urls": [
        "https://tai-e.pascal-lab.net/lectures.html",
        "https://tai-e.pascal-lab.net/intro/overview.html"
      ],
      "candidate_repositories": [
        "pascal-lab/Tai-e"
      ],
      "verified_repositories": [
        {
          "course": "NJU-SoftwareAnalysis",
          "repository": "pascal-lab/Tai-e",
          "fork_name": "csdiy-tai-e",
          "version": "当前官方框架；PA 分支须匹配课程手册",
          "evidence": "https://tai-e.pascal-lab.net/",
          "language": "java",
          "source_commit": "407994d1efae8d31d844791057bb071b43693438",
          "source_branch": "master",
          "source_pushed_at": "2026-10-29T11:56:18Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/csdiy-tai-e",
          "local_path": "D:\\develops\\git\\github\\java\\csdiy-tai-e",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/nju-softwareanalysis-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "407994d1efae8d31d844791057bb071b43693438"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/编程语言设计与分析/NJU-SoftwareAnalysis.md",
      "csdiy_source_blob": "41bd58098b75364e5955601f13367d58373162e5",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://oj.pascal-lab.net/problem",
        "https://tai-e.pascal-lab.net/intro/overview.html",
        "https://tai-e.pascal-lab.net/lectures.html",
        "https://www.bilibili.com/video/BV1b7411K7P4/?spm_id_from=333.999.0.0&vd_source=b58da8cd0259ee873ef3dc2c9aa36d74"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://tai-e.pascal-lab.net/lectures.html",
          "resolved_url": "https://tai-e.pascal-lab.net/lectures.html",
          "http_status": 200,
          "title": "Static Program Analysis | Tai-e",
          "github_links": [
            "https://github.com/pascal-lab/Tai-e",
            "https://github.com/pascal-lab/Tai-e-assignments"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://tai-e.pascal-lab.net/lectures.html"
      ]
    },
    {
      "id": "PKU-SoftwareAnalysis",
      "title": "PKU 软件分析",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/PKU-SoftwareAnalysis/",
      "course_urls": [
        "https://xiongyingfei.github.io/SA/2020/main.htm",
        "https://xiongyingfei.github.io/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "PKU-SoftwareAnalysis",
          "name": "pku-sa-2020",
          "language": "java",
          "version": "官方2020历史课程project2和2019 project1；未证实有2026公开版本",
          "evidence": "https://xiongyingfei.github.io/SA/2020/main.htm",
          "archives": [
            {
              "directory": "project1",
              "url": "https://xiongyingfei.github.io/SA/2019/course_project_1.zip",
              "sha256": "11b736dfe1d5f3af7ff23dd68b9547abe16fd17581f24d7ead7669b64dae80c7",
              "bytes": 50950487
            },
            {
              "directory": "project2",
              "url": "https://xiongyingfei.github.io/SA/2020/course_project_2.zip",
              "sha256": "d4bab6ef0e8fe255583dc6e6e5db2d8f017a70835fed4c9a880e8a31a20636e5",
              "bytes": 183213
            }
          ],
          "repository": "edidada/pku-sa-2020",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/pku-sa-2020",
          "source_kind": "official-teaching-archive-includes-provided-reference",
          "local_path": "D:\\develops\\git\\github\\java\\pku-sa-2020",
          "work_branch": "edidada/pku-softwareanalysis-labs",
          "local_commit": "34c1b08514488eebdf8f8675939fa5a0c41ca655",
          "checkout_status": "已导入历史官方材料；含教师示例，非空白起点",
          "labs_status": "未实现；未把已提供算法算作本人实验",
          "verified_at": "2026-11-02"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "历史官方材料已导入；含提供的Anderson示例，未计为新实验",
      "verified_at": null,
      "csdiy_source_path": "docs/编程语言设计与分析/PKU-SoftwareAnalysis.md",
      "csdiy_source_blob": "334e95a522727939365d66d2b857554535bb0ea3",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://liveclass.org.cn/cloudCourse/#/courseDetail/8mI06L2eRqk8GcsW",
        "https://xiongyingfei.github.io/",
        "https://xiongyingfei.github.io/SA/2020/main.htm"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://xiongyingfei.github.io/SA/2020/main.htm",
          "resolved_url": "https://xiongyingfei.github.io/SA/2020/main.htm",
          "http_status": 200,
          "title": "软件分析技术",
          "github_links": [],
          "downloadable_code": [
            "https://xiongyingfei.github.io/SA/2019/course_project_1.zip",
            "https://xiongyingfei.github.io/SA/2020/course_project_2.zip"
          ],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://xiongyingfei.github.io/SA/2020/main.htm"
      ]
    },
    {
      "id": "Cambridge-Semantics",
      "title": "Cambridge: Semantics of Programming Languages",
      "csdiy": "https://csdiy.wiki/%E7%BC%96%E7%A8%8B%E8%AF%AD%E8%A8%80%E8%AE%BE%E8%AE%A1%E4%B8%8E%E5%88%86%E6%9E%90/Cambridge-Semantics/",
      "course_urls": [
        "https://www.cl.cam.ac.uk/teaching/2324/Semantics/",
        "https://www.cl.cam.ac.uk/teaching/exams/pastpapers/t-SemanticsofProgrammingLanguages.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/编程语言设计与分析/Cambridge-Semantics.md",
      "csdiy_source_blob": "824de6cbc1b2c7a9b95fa76560fff30f7775577e",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://www.cl.cam.ac.uk/teaching/2324/Semantics/",
        "https://www.cl.cam.ac.uk/teaching/exams/pastpapers/t-SemanticsofProgrammingLanguages.html",
        "https://www.youtube.com/playlist?list=PL-2hPK7m5S3hVagseKDPxCBZEqg0PqZhs"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.cl.cam.ac.uk/teaching/2324/Semantics/",
          "resolved_url": "https://www.cl.cam.ac.uk/teaching/2324/Semantics/",
          "http_status": 200,
          "title": "Department of Computer Science and Technology &#8211; Course pages 2023&#8211;24: Semantics of Programming Languages",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://www.cl.cam.ac.uk/teaching/2526/Semantics/materials.html"
      ],
      "additional_source_audit": [
        {
          "url": "https://www.cl.cam.ac.uk/teaching/2324/Semantics/",
          "resolved_url": "https://www.cl.cam.ac.uk/teaching/2324/Semantics/",
          "http_status": 200,
          "title": "Department of Computer Science and Technology &#8211; Course pages 2023&#8211;24: Semantics of Programming Languages",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "version_note": "2025-26 Lent；材料页标注更新2026-02-12",
      "repository_note": "已确认当期课程材料；公开L1 OCaml/Java/SML与L2 SML为model implementations，不是待填空Lab模板，未计为本人实现。",
      "source_resolution": {
        "status": "identified-official-model-implementations",
        "evidence": "https://www.cl.cam.ac.uk/teaching/2526/Semantics/materials.html",
        "verified_at": "2026-11-02"
      }
    },
    {
      "id": "GAMES101",
      "title": "GAMES101",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES101/",
      "course_urls": [
        "http://games-cn.org/intro-graphics/",
        "https://sites.cs.ucsb.edu/~lingqi/teaching/games101.html",
        "http://games-cn.org/forums/topic/allhw/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "GAMES101",
          "name": "games101-official-starters",
          "language": "cpp",
          "version": "2020官方发行包；HW0/1/2/4/5/6/7/8已核实下载，HW3历史Smartchair直链HTTP500",
          "evidence": "https://games-cn.org/forums/topic/allhw/",
          "archives": [
            {
              "directory": "hw0",
              "url": "https://games-cn.org/wp-content/uploads/2020/02/pa0.zip",
              "sha256": "fbaf74803f1ca352fb4934c126119119f5842445e1c09466282cdeedc7d8fd24",
              "bytes": 875525
            },
            {
              "directory": "hw1",
              "url": "https://games-cn.org/wp-content/uploads/2020/02/Assignment1.zip",
              "sha256": "1c37bf69b724e77c433cbd8b872c425dec2af79a30b21ee17d9ccb175386de1f",
              "bytes": 319694
            },
            {
              "directory": "hw2",
              "url": "https://games-cn.org/wp-content/uploads/2020/03/Assignment2.zip",
              "sha256": "f26e1218ab5c953d6432dd84b41110350f55f80b2ea8da4d6e1bd62ccfcde909",
              "bytes": 300897
            },
            {
              "directory": "hw4",
              "url": "https://games-cn.org/wp-content/uploads/2020/03/Assignment4.zip",
              "sha256": "07075285fce9db11d1331274bd23dd49f33bc01dd4d8dab64e4cf6d2b54330c6",
              "bytes": 173269
            },
            {
              "directory": "hw5",
              "url": "https://games-cn.org/wp-content/uploads/2020/03/Assignment5.zip",
              "sha256": "33ecbe6a4c4165c61090d5c9ebb14cf168b5b6400f658579235fc0a86e16a02c",
              "bytes": 333519
            },
            {
              "directory": "hw6",
              "url": "https://games-cn.org/wp-content/uploads/2020/03/PA6.zip",
              "sha256": "fcbe1ee4fc23ecd37240c5a850963267ec366536acfe2eea8b2f65079ba4b384",
              "bytes": 334204
            },
            {
              "directory": "hw7",
              "url": "https://games-cn.org/wp-content/uploads/2020/04/PA7-1.zip",
              "sha256": "ec83b507ecf79c026816d607a878a0efa24e524f78d33721bb2071f809c2cede",
              "bytes": 1699016
            },
            {
              "directory": "hw8",
              "url": "https://games-cn.org/wp-content/uploads/2020/04/assignment8.zip",
              "sha256": "01ea87002acefd4c8c4992fc39aa792f42cab4e6eec8930c8a506b1d886d10eb",
              "bytes": 2098534
            }
          ],
          "repository": "edidada/games101-official-starters",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/games101-official-starters",
          "local_path": "D:\\develops\\git\\github\\cpp\\games101-official-starters",
          "work_branch": "edidada/games101-official-starters-labs",
          "local_commit": "9d8f389aaab7217ac7cc78aec3409576b984f279",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter",
          "source_kind": "official-archive-starters-partial"
        }
      ],
      "status": "官方历史starter已取得；未确证更近期次",
      "labs_status": "HW0已实现并通过Actions；HW1/2/4/5/6/7/8仅导入；HW3历史Smartchair直链HTTP500未导入",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/计算机图形学/GAMES101.md",
      "csdiy_source_blob": "105424b273443e95443e02c04e5c11a1c3c07afd",
      "current_document_github_links": [
        "https://github.com/ysj1173886760/Learning/tree/master/graphics/GAMES101"
      ],
      "current_document_urls": [
        "http://games-cn.org/forums/topic/allhw/",
        "http://games-cn.org/graphics-intro-ppt-video/",
        "http://games-cn.org/intro-graphics/",
        "https://github.com/ysj1173886760/Learning/tree/master/graphics/GAMES101",
        "https://sites.cs.ucsb.edu/~lingqi/teaching/games101.html",
        "https://www.bilibili.com/video/BV1X7411F744?p=1"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://games-cn.org/intro-graphics/",
          "resolved_url": "https://games-cn.org/intro-graphics/",
          "http_status": 200,
          "title": "GAMES101:现代计算机图形学入门 &#8211; 计算机图形学与混合现实在线平台",
          "github_links": [
            "https://github.com/GAMES-105/GAMES-105/discussions"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://games-cn.org/forums/topic/allhw/"
      ],
      "additional_source_audit": [
        {
          "url": "https://games-cn.org/intro-graphics/",
          "resolved_url": "https://games-cn.org/intro-graphics/",
          "http_status": 200,
          "title": "GAMES101:现代计算机图形学入门 &#8211; 计算机图形学与混合现实在线平台",
          "github_links": [
            "https://github.com/GAMES-105/GAMES-105/discussions"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "lab_results": [
        {
          "lab": "hw0",
          "commit": "1b49a664f9066ebc1c3db2e0673396d1af2086d8",
          "status": "CMake Release构建，题目精确结果+1000组几何不变量，CTest通过",
          "report": "https://github.com/edidada/games101-official-starters/blob/edidada/hw0/reports/hw0.md",
          "run_url": "https://github.com/edidada/games101-official-starters/actions/runs/41468846700"
        }
      ]
    },
    {
      "id": "GAMES202",
      "title": "GAMES202",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES202/",
      "course_urls": [
        "https://sites.cs.ucsb.edu/~lingqi/teaching/games202.html",
        "http://games-cn.org/forums/topic/games202zuoyehuizong/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "GAMES202",
          "name": "games202-official-starters",
          "language": "js",
          "version": "2021官方HW0-HW5归档，2026-11-02复核；未确证新版",
          "evidence": "https://games-cn.org/forums/topic/games202zuoyehuizong/",
          "archives": [
            {
              "directory": "hw0",
              "url": "https://games-cn.org/wp-content/uploads/2021/03/HW0.zip",
              "sha256": "e9ae12db30b18aef28c1b596305456f2b9869d52a593ece1769c75745688859a",
              "bytes": 2008823
            },
            {
              "directory": "hw1",
              "url": "https://games-cn.org/wp-content/uploads/2021/03/hw1.zip",
              "sha256": "664c84175fefc22da9641bd59a4c8877ad811a31a7ea4e5b02430361b0db67eb",
              "bytes": 4123210
            },
            {
              "directory": "hw2",
              "url": "https://games-cn.org/wp-content/uploads/2021/04/GAMES202_Assignment2.zip",
              "sha256": "106f86e628ecfcada545029ceb121716e579260820c1925c0a0a813717132c6a",
              "bytes": 49002001
            },
            {
              "directory": "hw3",
              "url": "https://games-cn.org/wp-content/uploads/2021/05/GAMES202_homework3.zip",
              "sha256": "aafe2922b7fd70b297869d997440585324d89bfb57f2ed5efc501eb3646a5e1d",
              "bytes": 39155524
            },
            {
              "directory": "hw4",
              "url": "https://games-cn.org/wp-content/uploads/2021/06/GAMES202-homework4.zip",
              "sha256": "df1e9c7576b1f1e16a99fb49536d588d5e52d1fb958238d3bee5403c8b58febc",
              "bytes": 19548787
            },
            {
              "directory": "hw5",
              "url": "https://games-cn.org/wp-content/uploads/2021/08/GAMES202-homework5.zip",
              "sha256": "3d3b5637ebe94ed2cced52871b8d5ea905bb29c80dc82d675096771fc0140885",
              "bytes": 359763
            }
          ],
          "repository": "edidada/games202-official-starters",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/games202-official-starters",
          "local_path": "D:\\develops\\git\\github\\js\\games202-official-starters",
          "work_branch": "edidada/games202-official-starters-labs",
          "local_commit": "127ee7962255bfb6108440e8ad5c48993b2e9cda",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方starter"
        }
      ],
      "status": "官方2021 HW0-HW5归档已取得；未确证更新期次",
      "labs_status": "HW0完整模型和shader像素校验通过（SwiftShader软件GPU）；HW1-HW5未实现",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/计算机图形学/GAMES202.md",
      "csdiy_source_blob": "8fd2a5e186c6b77950244603bf69a923359e2703",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://games-cn.org/forums/topic/games202zuoyehuizong/",
        "https://sites.cs.ucsb.edu/~lingqi/teaching/games202.html",
        "https://www.bilibili.com/video/BV1YK4y1T7yY"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://sites.cs.ucsb.edu/~lingqi/teaching/games202.html",
          "resolved_url": "https://sites.cs.ucsb.edu/~lingqi/teaching/games202.html",
          "http_status": 200,
          "title": "GAMES202: 高质量实时渲染",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://games-cn.org/forums/topic/games202zuoyehuizong/"
      ],
      "additional_source_audit": [
        {
          "url": "https://sites.cs.ucsb.edu/~lingqi/teaching/games202.html",
          "resolved_url": "https://sites.cs.ucsb.edu/~lingqi/teaching/games202.html",
          "http_status": 200,
          "title": "GAMES202: 高质量实时渲染",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "lab_results": [
        {
          "lab": "hw0",
          "commit": "1885d5f646c84630b78c00ebb724ae8016a918e6",
          "status": "完整Mary两子网格真实WebGL渲染；9945帧缓冲有色像素、3组独立像素oracle通过",
          "report": "https://github.com/edidada/games202-official-starters/blob/edidada/hw0/reports/hw0.md",
          "run_url": "https://github.com/edidada/games202-official-starters/actions/runs/41642263255"
        }
      ]
    },
    {
      "id": "GAMES103",
      "title": "GAMES103",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/GAMES103/",
      "course_urls": [
        "http://games-cn.org/games103/"
      ],
      "candidate_repositories": [
        "indevn/GAMES103"
      ],
      "verified_repositories": [
        {
          "course": "GAMES103",
          "repository": "games-webinar/GAMES103",
          "fork_name": "games103-official",
          "language": "csharp",
          "version": "官方2021课程HW1-HW4 Unity教学发行包；未发现更新期次",
          "evidence": "https://games103.games-cn.org/HW1/",
          "source_commit": "a4e7e8a586568149cc75be1fc36baa8f216106ad",
          "source_branch": "main",
          "source_pushed_at": "2022-01-03T09:37:37Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/games103-official",
          "local_path": "D:\\develops\\git\\github\\csharp\\games103-official",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/games103-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "a4e7e8a586568149cc75be1fc36baa8f216106ad"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "官方Unity发行包已fork/clone；未完成实验",
      "verified_at": null,
      "csdiy_source_path": "docs/计算机图形学/GAMES103.md",
      "csdiy_source_blob": "6ae938e1a99b7c9d2b4f1a5d147fe02309058963",
      "current_document_github_links": [
        "https://github.com/indevn/GAMES103",
        "https://github.com/indevn/GAMES103/tree/main/HW"
      ],
      "current_document_urls": [
        "http://games-cn.org/games103/",
        "https://github.com/indevn/GAMES103",
        "https://github.com/indevn/GAMES103/tree/main/HW",
        "https://www.aliyundrive.com/s/YGuzfDCzw4n/folder/61824d985307bbf3920044b4afd48abb633441f6",
        "https://www.bilibili.com/video/BV12Q4y1S73g"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://games-cn.org/games103/",
          "resolved_url": "https://games-cn.org/games103/",
          "http_status": 200,
          "title": "GAMES103：基于物理的计算机动画入门 &#8211; 计算机图形学与混合现实在线平台",
          "github_links": [
            "https://github.com/GAMES-105/GAMES-105/discussions"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://games-cn.org/games103/"
      ]
    },
    {
      "id": "CS148",
      "title": "Stanford CS148",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/CS148/",
      "course_urls": [
        "https://web.stanford.edu/class/cs148/index.html",
        "https://web.stanford.edu/class/cs148/assignments.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/计算机图形学/CS148.md",
      "csdiy_source_blob": "3227b45e66d8f0baed1a669148e8d3ed692e3087",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://web.stanford.edu/class/cs148/assignments.html",
        "https://web.stanford.edu/class/cs148/index.html",
        "https://web.stanford.edu/class/cs148/lectures.html"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/cs148/summer26/assignments.html",
          "resolved_url": "https://web.stanford.edu/class/cs148/summer26/assignments.html",
          "http_status": 200,
          "title": "CS 148: Introduction to Computer Graphics and Imaging",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/cs148/summer26/materials/Project-Specs.pdf"
          ]
        },
        {
          "url": "https://web.stanford.edu/class/cs148/summer26/materials/Project-Specs.pdf",
          "resolved_url": "https://web.stanford.edu/class/cs148/summer26/materials/Project-Specs.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/cs148/summer26/assignments.html",
        "https://web.stanford.edu/class/cs148/summer26/materials/Project-Specs.pdf",
        "https://web.stanford.edu/class/cs148/index.html",
        "https://web.stanford.edu/class/cs148/assignments.html",
        "https://web.stanford.edu/class/cs148/hws/cs148-hw1.pdf"
      ],
      "additional_source_audit": [
        {
          "url": "https://web.stanford.edu/class/cs148/summer26/assignments.html",
          "resolved_url": "https://web.stanford.edu/class/cs148/summer26/assignments.html",
          "http_status": 200,
          "title": "CS 148: Introduction to Computer Graphics and Imaging",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/cs148/summer26/materials/Project-Specs.pdf"
          ]
        }
      ],
      "repository_note": "已核对 Fall2026 当前课程（非旧 Summer26）：HW1～HW8 + Final Project；HW1 PDF 的示例工程 DemoStart/DemoFinished 通过要求 Stanford 邮箱登录的 Google Drive 发放，另有现场演示/问答评分。公开测试脚本不等同完整实验框架；未取得独立公开 starter。11月10日/17日的HW7/8尚未到发布日。",
      "source_resolution": {
        "status": "identified-authenticated-assets-and-live-demo-course",
        "evidence": "https://web.stanford.edu/class/cs148/hws/cs148-hw1.pdf",
        "verified_at": "2026-11-03"
      }
    },
    {
      "id": "15462",
      "title": "CMU 15-462",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/15462/",
      "course_urls": [
        "http://15462.courses.cs.cmu.edu/fall2022/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "15462",
          "repository": "CMU-Graphics/Scotty3D",
          "fork_name": "csdiy-scotty3d",
          "version": "当前官方 starter",
          "evidence": "https://cmu-graphics.github.io/Scotty3D-docs/",
          "language": "cpp",
          "source_commit": "2ec857968ce43e6e0330762aa72b1e53779ed4bb",
          "source_branch": "main",
          "source_pushed_at": "2026-10-21T05:04:17Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/csdiy-scotty3d",
          "local_path": "D:\\develops\\git\\github\\cpp\\csdiy-scotty3d",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/15462-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "2ec857968ce43e6e0330762aa72b1e53779ed4bb"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/计算机图形学/15462.md",
      "csdiy_source_blob": "ad9a29b15c6e920bceb745036a6e88c9904a386f",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://15462.courses.cs.cmu.edu/fall2022/",
        "http://www.amazon.com/Computer-Graphics-Principles-Practice-3rd/dp/0321399528/ref=sr_1_2?s=books&ie=UTF8&qid=1440872554&sr=1-2&keywords=foundations+of+3d+computer+graphics",
        "http://www.amazon.com/Fundamentals-Computer-Graphics-Peter-Shirley/dp/1568814690",
        "http://www.amazon.com/gp/product/0123750792?ie=UTF8&tag=pharr-20&linkCode=as2&camp=1789&creative=390957&creativeASIN=0123750792",
        "https://www.bilibili.com/video/BV1QZ4y1K7ga",
        "https://www.youtube.com/watch?v=W6yEALqsD7k&list=PL9_jI1bdZmz2emSh0UQ5iOdT2xRHFHL7E&index=1"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://15462.courses.cs.cmu.edu/fall2022/",
          "error": "<urlopen error [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:1028)>"
        }
      ],
      "reviewed_course_urls": []
    },
    {
      "id": "USTC-CG",
      "title": "USTC CG",
      "csdiy": "https://csdiy.wiki/%E8%AE%A1%E7%AE%97%E6%9C%BA%E5%9B%BE%E5%BD%A2%E5%AD%A6/USTC%20ComputerGraphics/",
      "course_urls": [
        "http://staff.ustc.edu.cn/~lgliu/Courses/ComputerGraphics_2020_spring-summer/default.htm"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "USTC-CG",
          "repository": "USTC-CG/USTC_CG_26",
          "fork_name": "ustc-cg-2026",
          "language": "cpp",
          "version": "Spring 2026",
          "evidence": "https://github.com/USTC-CG/USTC_CG_26",
          "source_commit": "504732e0764aaf3445670e6e578edc61ff9f08fa",
          "source_branch": "main",
          "source_pushed_at": "2026-05-18T07:43:56Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/ustc-cg-2026",
          "local_path": "D:\\develops\\git\\github\\cpp\\ustc-cg-2026",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/ustc-cg-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "504732e0764aaf3445670e6e578edc61ff9f08fa"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "已 fork/clone 并建立实验分支；实验待逐项验收",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/计算机图形学/USTC ComputerGraphics.md",
      "csdiy_source_blob": "ec5db7b5b286a75808a4740f751e8c474d8051ef",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://staff.ustc.edu.cn/~lgliu/Courses/ComputerGraphics_2020_spring-summer/default.htm",
        "https://www.bilibili.com/video/BV1iT4y1o7oM/?spm_id_from=333.880.my_history.page.click&vd_source=eea47a16439992e41b232bc5d5684e27"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://staff.ustc.edu.cn/~lgliu/Courses/ComputerGraphics_2020_spring-summer/default.htm",
          "error": "<urlopen error [SSL: UNEXPECTED_EOF_WHILE_READING] EOF occurred in violation of protocol (_ssl.c:1028)>"
        }
      ],
      "reviewed_course_urls": []
    },
    {
      "id": "mitweb",
      "title": "MIT web development course",
      "csdiy": "https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/mitweb/",
      "course_urls": [
        "https://weblab.mit.edu/schedule/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "mitweb",
          "repository": "weblab-workshops/catbook-react",
          "fork_name": "mit-weblab-catbook",
          "language": "js",
          "version": "2026 workshops 分支需逐项对应；主分支包含教学示例",
          "evidence": "https://site.weblab.is/schedule",
          "source_kind": "official-workshop-examples",
          "source_commit": "2f62790ecc5feaf97600e94338ba3807982cdbd6",
          "source_branch": "main",
          "source_pushed_at": "2026-01-14T04:10:33Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mit-weblab-catbook",
          "local_path": "D:\\develops\\git\\github\\js\\mit-weblab-catbook",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/mitweb-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "2f62790ecc5feaf97600e94338ba3807982cdbd6"
        },
        {
          "course": "mitweb",
          "repository": "weblab-workshops/skeleton",
          "fork_name": "mit-weblab-skeleton",
          "language": "js",
          "version": "官方 React/Express skeleton，最近发布2025；不是2026期次证明",
          "evidence": "https://github.com/weblab-workshops/skeleton",
          "source_commit": "89144b72ba5369da1edc5677eeb74dd4d7cec448",
          "source_branch": "main",
          "source_pushed_at": "2025-01-24T01:58:22Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mit-weblab-skeleton",
          "local_path": "D:\\develops\\git\\github\\js\\mit-weblab-skeleton",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/mitweb-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "89144b72ba5369da1edc5677eeb74dd4d7cec448"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "已 fork/clone 并建立实验分支；实验待逐项验收",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/Web开发/mitweb.md",
      "csdiy_source_blob": "6521546823dba71db922c9c176beeb858cd65a48",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://elo.mit.edu/iap/",
        "https://weblab.mit.edu/schedule/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://webdevelopment.mit.edu/",
          "error": "<urlopen error [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: Hostname mismatch, certificate is not valid for 'webdevelopment.mit.edu'. (_ssl.c:1028)>"
        }
      ],
      "reviewed_course_urls": []
    },
    {
      "id": "CS142",
      "title": "Stanford CS142: Web Applications",
      "csdiy": "https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/CS142/",
      "course_urls": [
        "https://web.stanford.edu/class/cs142/index.html",
        "https://web.stanford.edu/class/cs142/projects.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS142",
          "name": "cs142-s23-starters",
          "language": "js",
          "version": "Spring2023官网公开项目starter，2026-11-02复核；不声称2026新版",
          "evidence": "https://web.stanford.edu/class/cs142/projects.html",
          "archives": [
            {
              "directory": "project2",
              "url": "https://web.stanford.edu/class/cs142/downloads/project2.zip",
              "sha256": "1d55fe748dcf91f82d2975d90cda888871e259f89c639f4d2b8052c880b284f4",
              "bytes": 34983
            },
            {
              "directory": "project3",
              "url": "https://web.stanford.edu/class/cs142/downloads/project3.zip",
              "sha256": "c89871af597c22d7713f148debdebc0cd60b49e8b3ceb7d4ffcd0cebd8c0e5d1",
              "bytes": 23869
            },
            {
              "directory": "project4",
              "url": "https://web.stanford.edu/class/cs142/downloads/project4.zip",
              "sha256": "91f419b68d8428618e9866642da3cce44e26364b0702cb3e8780de8dbc92d1e3",
              "bytes": 136968
            },
            {
              "directory": "project6",
              "url": "https://web.stanford.edu/class/cs142/downloads/project6.zip",
              "sha256": "ce0b7efdc735a34bd9d1f6177922acb5d0e80d86304c05b803dc457f18ceaf15",
              "bytes": 113521
            },
            {
              "directory": "project5",
              "url": "https://web.stanford.edu/class/cs142/downloads/project5.zip",
              "sha256": "6df687e1ca55673513fefa7a4d3440806b4a1bf6f00eb309f1122f728134fd74",
              "bytes": 1184862
            },
            {
              "directory": "project7",
              "url": "https://web.stanford.edu/class/cs142/downloads/project7.zip",
              "sha256": "edabd2d156f8b6f5e72b84cb9fad33bcbda7b2e74ad04128e80a6d2ae367f9d5",
              "bytes": 669988
            }
          ],
          "repository": "edidada/cs142-s23-starters",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/cs142-s23-starters",
          "local_path": "D:\\develops\\git\\github\\js\\cs142-s23-starters",
          "work_branch": "edidada/cs142-s23-starters-labs",
          "local_commit": "5599afe68cf308ac2238fcdbe06deec21f9bc7e7",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "官网Spring2023公开starter已取得；未确证更新期次",
      "labs_status": "Project2已实现并通过原npm test、原ESLint及独立补充验证；其余未实现",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/Web开发/CS142.md",
      "csdiy_source_blob": "1b3ba91bfb89abccbe2c0213c8c1f125dbb28072",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://web.stanford.edu/class/cs142/index.html",
        "https://web.stanford.edu/class/cs142/lectures.html",
        "https://web.stanford.edu/class/cs142/projects.html"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/cs142/index.html",
          "resolved_url": "https://web.stanford.edu/class/cs142/index.html",
          "http_status": 200,
          "title": "CS142: Web Applications",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/cs142/projects.html"
          ]
        },
        {
          "url": "https://web.stanford.edu/class/cs142/projects.html",
          "resolved_url": "https://web.stanford.edu/class/cs142/projects.html",
          "http_status": 200,
          "title": "CS142 Projects",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/cs142/projects.html"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/cs142/projects.html"
      ],
      "additional_source_audit": [
        {
          "url": "https://web.stanford.edu/class/cs142/index.html",
          "resolved_url": "https://web.stanford.edu/class/cs142/index.html",
          "http_status": 200,
          "title": "CS142: Web Applications",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/cs142/projects.html"
          ]
        }
      ],
      "lab_results": [
        {
          "lab": "project2",
          "commit": "526c9425fb7f25104950cfb974d4c6f7b07e90ea",
          "status": "原npm test三题SUCCESS，原ESLint零warning，独立补充验证通过",
          "report": "https://github.com/edidada/cs142-s23-starters/blob/edidada/project2/reports/project2.md",
          "run_url": "https://github.com/edidada/cs142-s23-starters/actions/runs/41469550117"
        }
      ]
    },
    {
      "id": "fullstackopen",
      "title": "University of Helsinki: Full Stack open 2022",
      "csdiy": "https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/fullstackopen/",
      "course_urls": [
        "https://fullstackopen.com/zh/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "fullstackopen",
          "repository": "fullstack-hy2020/routed-anecdotes",
          "fork_name": "fullstack-routed-anecdotes",
          "language": "js",
          "version": "滚动课程2026：路由练习起点；课程已取消年度版本",
          "evidence": "https://fullstackopen.com/en/part0/general_info/",
          "source_commit": "cd4b46748ee2aff75fe7bbba6c5937be142a72e3",
          "source_branch": "main",
          "source_pushed_at": "2026-04-06T17:10:22Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/fullstack-routed-anecdotes",
          "local_path": "D:\\develops\\git\\github\\js\\fullstack-routed-anecdotes",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/fullstackopen-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "cd4b46748ee2aff75fe7bbba6c5937be142a72e3"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "已 fork/clone 并建立实验分支；实验待逐项验收",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/Web开发/fullstackopen.md",
      "csdiy_source_blob": "f9ef333b17af2248105441bf4d90bfbaa16f672e",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://fullstackopen.com/zh/",
        "https://study.cs.helsinki.fi/discord/join/fullstack/",
        "https://t.me/fullstackcourse/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://fullstackopen.com/zh/",
          "resolved_url": "https://fullstackopen.com/zh/",
          "http_status": 200,
          "title": "全栈公开课",
          "github_links": [
            "https://github.com/Kaltsoon",
            "https://github.com/cynthiamv",
            "https://github.com/fullstack-hy2020/fullstack-hy2020.github.io",
            "https://github.com/fullstack-hy2020/misc/blob/master/contributors.md",
            "https://github.com/jakousa",
            "https://github.com/mluukkai",
            "https://github.com/sebastiantorres86"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://fullstackopen.com/en/part0/general_info/"
      ],
      "version_note": "滚动课程；官方已取消年度版本，2026部分扩展迁移courses.mooc.fi"
    },
    {
      "id": "CS571",
      "title": "CS571 Building UI (React & React Native)",
      "csdiy": "https://csdiy.wiki/Web%E5%BC%80%E5%8F%91/CS571/",
      "course_urls": [
        "https://cs571.org"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS571",
          "repository": "CS571-S26/hw0",
          "fork_name": "cs571-s26-hw0",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw0",
          "source_commit": "44abc5f8f99b61765c1331cf85038e7b4790a980",
          "source_branch": "main",
          "source_pushed_at": "2026-01-19T17:19:35Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw0",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw0",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "44abc5f8f99b61765c1331cf85038e7b4790a980"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw1",
          "fork_name": "cs571-s26-hw1",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw1",
          "source_commit": "8579be1a3e194c24c9b316fffdf621f77caecea7",
          "source_branch": "main",
          "source_pushed_at": "2026-01-26T03:10:44Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw1",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw1",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "8579be1a3e194c24c9b316fffdf621f77caecea7"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw2",
          "fork_name": "cs571-s26-hw2",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw2",
          "source_commit": "0ba449979dae22f242e890450e1dd02d9ace8439",
          "source_branch": "main",
          "source_pushed_at": "2026-01-29T21:15:56Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw2",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw2",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "0ba449979dae22f242e890450e1dd02d9ace8439"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw3",
          "fork_name": "cs571-s26-hw3",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw3",
          "source_commit": "b3c64dd65b1272b27398004f01e9dcaa64ee15fc",
          "source_branch": "main",
          "source_pushed_at": "2026-01-29T21:15:58Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw3",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw3",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "b3c64dd65b1272b27398004f01e9dcaa64ee15fc"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw4",
          "fork_name": "cs571-s26-hw4",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw4",
          "source_commit": "bba8c9f62f2ae2278a2776aa27812908751af1f7",
          "source_branch": "main",
          "source_pushed_at": "2026-02-16T20:22:04Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw4",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw4",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "bba8c9f62f2ae2278a2776aa27812908751af1f7"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw5",
          "fork_name": "cs571-s26-hw5",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw5",
          "source_commit": "264f607707ee0c23f35a62dc7619f4ad7ae4d241",
          "source_branch": "main",
          "source_pushed_at": "2026-01-29T21:16:04Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw5",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw5",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "264f607707ee0c23f35a62dc7619f4ad7ae4d241"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw6",
          "fork_name": "cs571-s26-hw6",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw6",
          "source_commit": "93e95fe5ba36c5a01e0402e4ffb62254b6f027d4",
          "source_branch": "main",
          "source_pushed_at": "2026-03-01T22:19:27Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw6",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw6",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "93e95fe5ba36c5a01e0402e4ffb62254b6f027d4"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw7",
          "fork_name": "cs571-s26-hw7",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw7",
          "source_commit": "433f8b498013c49347b74b22c9ff52af43787d0a",
          "source_branch": "main",
          "source_pushed_at": "2026-03-16T22:22:47Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw7",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw7",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "433f8b498013c49347b74b22c9ff52af43787d0a"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw8",
          "fork_name": "cs571-s26-hw8",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw8",
          "source_commit": "5cd10d1097453d3696a2016593a073885faf4250",
          "source_branch": "main",
          "source_pushed_at": "2026-03-23T14:28:49Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw8",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw8",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "5cd10d1097453d3696a2016593a073885faf4250"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw9",
          "fork_name": "cs571-s26-hw9",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw9",
          "source_commit": "308b2e8dbc222293faaab4152ca9e23bcc06f6d8",
          "source_branch": "main",
          "source_pushed_at": "2026-04-06T23:41:17Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw9",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw9",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "308b2e8dbc222293faaab4152ca9e23bcc06f6d8"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw10",
          "fork_name": "cs571-s26-hw10",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw10",
          "source_commit": "e150dff648337f4a72313b5b23b929e915890f55",
          "source_branch": "main",
          "source_pushed_at": "2026-04-20T12:50:33Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw10",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw10",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "e150dff648337f4a72313b5b23b929e915890f55"
        },
        {
          "course": "CS571",
          "repository": "CS571-S26/hw11",
          "fork_name": "cs571-s26-hw11",
          "language": "js",
          "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
          "evidence": "https://github.com/CS571-S26/hw11",
          "source_commit": "b4f8587cb3c23738aea91c70ecbb76155d06116a",
          "source_branch": "main",
          "source_pushed_at": "2026-04-21T02:31:14Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs571-s26-hw11",
          "local_path": "D:\\develops\\git\\github\\js\\cs571-s26-hw11",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs571-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "b4f8587cb3c23738aea91c70ecbb76155d06116a"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "Spring2026 HW0-HW11已fork/clone；未实现，外部API身份需按题核实",
      "verified_at": null,
      "csdiy_source_path": "docs/Web开发/CS571.md",
      "csdiy_source_blob": "e3a95bc080d21ab3e5e5ccd772f21acae71c5de5",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://cs571.org",
        "https://cs571.org/auth",
        "https://react.dev/reference/react"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs571.org",
          "resolved_url": "https://cs571.org",
          "http_status": 200,
          "title": "CS571",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://cs571.org"
      ],
      "repository_note": "Fall2026组织目前无公开仓库；采用最近已核实的Spring2026官方材料"
    },
    {
      "id": "Data100",
      "title": "UCB Data100: Principles and Techniques of Data Science",
      "csdiy": "https://csdiy.wiki/%E6%95%B0%E6%8D%AE%E7%A7%91%E5%AD%A6/Data100/",
      "course_urls": [
        "https://ds100.org/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "Data100",
          "repository": "DS-100/fa26-student",
          "fork_name": "data100-fa26",
          "version": "Fall 2026",
          "evidence": "https://github.com/DS-100",
          "language": "py",
          "source_commit": "492dcad6956b05a2b75fe15a217963d0f6237a3d",
          "source_branch": "main",
          "source_pushed_at": "2026-11-01T00:07:46Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/data100-fa26",
          "local_path": "D:\\develops\\git\\github\\py\\data100-fa26",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/data100-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "492dcad6956b05a2b75fe15a217963d0f6237a3d"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/数据科学/Data100.md",
      "csdiy_source_blob": "d91221fc7c661055b146052dd94513fa8ef9694d",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://ds100.org/",
        "https://www.textbook.ds100.org/intro.html"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://ds100.org/fa26/",
          "resolved_url": "https://ds100.org/fa26/",
          "http_status": 200,
          "title": "Schedule | Data 100",
          "github_links": [
            "https://github.com/just-the-docs/just-the-docs",
            "https://github.com/kevinlin1/just-the-class"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://ds100.org/fa26/"
      ]
    },
    {
      "id": "NeuralNets-ZeroToHero",
      "title": "Neural Networks: Zero to Hero",
      "csdiy": "https://csdiy.wiki/%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/Neural%20Networks%EF%BC%9AZero%20to%20Hero/",
      "course_urls": [],
      "candidate_repositories": [
        "karpathy/nn-zero-to-hero"
      ],
      "verified_repositories": [
        {
          "course": "NeuralNets-ZeroToHero",
          "repository": "karpathy/nn-zero-to-hero",
          "fork_name": "nn-zero-to-hero",
          "version": "作者当前课程代码，包含演示实现",
          "evidence": "https://github.com/karpathy/nn-zero-to-hero",
          "language": "py",
          "source_commit": "73c3fcc741f0ec104ca850b1fb0df90e7e8d4cde",
          "source_branch": "master",
          "source_pushed_at": "2024-08-18T12:16:26Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/nn-zero-to-hero",
          "local_path": "D:\\develops\\git\\github\\py\\nn-zero-to-hero",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/neuralnets-zerotohero-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "73c3fcc741f0ec104ca850b1fb0df90e7e8d4cde"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/人工智能/Neural Networks：Zero to Hero.md",
      "csdiy_source_blob": "0d71383117c52fd056dcf4bfe3b2cf7ee2b2d4d6",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://www.youtube.com/watch?v=VMj-3S1tku0&list=PLAqhIrjkxbuWI23v9cThsA9GvCAUhRvKZ"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [],
      "reviewed_course_urls": []
    },
    {
      "id": "CS50AI",
      "title": "Harvard CS50's Introduction to AI with Python",
      "csdiy": "https://csdiy.wiki/%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/CS50/",
      "course_urls": [
        "https://cs50.harvard.edu/ai/2024/",
        "https://cs50.harvard.edu/ai/2020/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS50AI",
          "repository": "ai50/projects",
          "fork_name": "cs50ai-projects",
          "version": "最新公开 2024/x 分发分支；非 2026 新版",
          "evidence": "https://cs50.harvard.edu/ai/projects/",
          "language": "py",
          "branch": "2024/x",
          "source_commit": "bc75a421f2e9b13d7e6c1e63dafccea2bc0b8dd2",
          "source_branch": "2024/x",
          "source_pushed_at": "2024-07-06T16:50:23Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs50ai-projects",
          "local_path": "D:\\develops\\git\\github\\py\\cs50ai-projects",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs50ai-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "bc75a421f2e9b13d7e6c1e63dafccea2bc0b8dd2"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/人工智能/CS50.md",
      "csdiy_source_blob": "71a70116831d173144d695de8fbfe0309b789138",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/cs50_ai"
      ],
      "current_document_urls": [
        "https://cs50.harvard.edu/ai/2020/",
        "https://cs50.harvard.edu/ai/2024/",
        "https://github.com/PKUFlyingPig/cs50_ai"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs50.harvard.edu/ai/projects/",
          "resolved_url": "https://cs50.harvard.edu/ai/projects/",
          "http_status": 200,
          "title": "Projects - CS50's Introduction to Artificial Intelligence with Python",
          "github_links": [
            "https://github.com/cs50",
            "https://github.com/dmalan"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs50.harvard.edu/ai/projects/0/",
            "https://cs50.harvard.edu/ai/projects/1/",
            "https://cs50.harvard.edu/ai/projects/2/",
            "https://cs50.harvard.edu/ai/projects/3/",
            "https://cs50.harvard.edu/ai/projects/4/",
            "https://cs50.harvard.edu/ai/projects/5/",
            "https://cs50.harvard.edu/ai/projects/6/"
          ]
        },
        {
          "url": "https://cs50.harvard.edu/ai/projects/0/",
          "resolved_url": "https://cs50.harvard.edu/ai/projects/0/",
          "http_status": 200,
          "title": "Project 0 - CS50's Introduction to Artificial Intelligence with Python",
          "github_links": [
            "https://github.com/cs50",
            "https://github.com/dmalan"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs50.harvard.edu/ai/projects/0/degrees/",
            "https://cs50.harvard.edu/ai/projects/0/tictactoe/"
          ]
        },
        {
          "url": "https://cs50.harvard.edu/ai/projects/1/",
          "resolved_url": "https://cs50.harvard.edu/ai/projects/1/",
          "http_status": 200,
          "title": "Project 1 - CS50's Introduction to Artificial Intelligence with Python",
          "github_links": [
            "https://github.com/cs50",
            "https://github.com/dmalan"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs50.harvard.edu/ai/projects/1/knights/",
            "https://cs50.harvard.edu/ai/projects/1/minesweeper/"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://cs50.harvard.edu/ai/projects/",
        "https://cs50.harvard.edu/ai/projects/0/",
        "https://cs50.harvard.edu/ai/projects/1/"
      ]
    },
    {
      "id": "CS188",
      "title": "UCB CS188: Introduction to Artificial Intelligence",
      "csdiy": "https://csdiy.wiki/%E4%BA%BA%E5%B7%A5%E6%99%BA%E8%83%BD/CS188/",
      "course_urls": [
        "https://inst.eecs.berkeley.edu/~cs188/sp24/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS188",
          "name": "cs188-fa26",
          "language": "py",
          "version": "Fall2026官方P0-P5归档；P5已核实公开并下载",
          "evidence": "https://inst.eecs.berkeley.edu/~cs188/fa26/projects/",
          "archives": [
            {
              "directory": "proj0",
              "url": "https://inst.eecs.berkeley.edu/~cs188/fa26/assets/projects/tutorial.zip",
              "sha256": "4189fbe932fc4a25028ba5c7a9b0a405a1e3fe211b57522be2d8ff165f972cd5",
              "bytes": 46713
            },
            {
              "directory": "proj1",
              "url": "https://inst.eecs.berkeley.edu/~cs188/fa26/assets/projects/search.zip",
              "sha256": "d212f664b97ee38548dd868dfc5ce187f1a2147cfb90b0469e4fffe6e0a160c3",
              "bytes": 131605
            },
            {
              "directory": "proj2",
              "url": "https://inst.eecs.berkeley.edu/~cs188/fa26/assets/projects/multiagent.zip",
              "sha256": "cc762e929d867acb92302c00610c91f9c7560a7406758e517df9964e2d1c0f15",
              "bytes": 155141
            },
            {
              "directory": "proj3",
              "url": "https://inst.eecs.berkeley.edu/~cs188/fa26/assets/projects/reinforcement.zip",
              "sha256": "93180c14ee1fa6f95cb7539e53d566229ee807eec690b562daa17ec83e98ad44",
              "bytes": 161292
            },
            {
              "directory": "proj4",
              "url": "https://inst.eecs.berkeley.edu/~cs188/fa26/assets/projects/tracking.zip",
              "sha256": "513f923a4bbbffc46dfe7f0750527f165ea48fa05f461a9cd877f144acf2497d",
              "bytes": 2124309
            },
            {
              "directory": "proj5",
              "url": "https://inst.eecs.berkeley.edu/~cs188/fa26/assets/projects/machinelearning.zip",
              "sha256": "49da679a3f4f290003b5bd77bd5f17f9383d4a888877e1fd5b48a360fed5649c",
              "bytes": 18500888
            }
          ],
          "repository": "edidada/cs188-fa26",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/cs188-fa26",
          "local_path": "D:\\develops\\git\\github\\py\\cs188-fa26",
          "work_branch": "edidada/cs188-fa26-labs",
          "local_commit": "fd1318089fa62fdd8638e7524061609df12e9698",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "Fall2026当期官方全部公开项目已核实",
      "labs_status": "当期全部公开P0-P5实现，原评分全部达到满分，P1/P3各含1分奖励；不代表私有验收",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/人工智能/CS188.md",
      "csdiy_source_blob": "7bb61ffe3441e22446be4409af8bb924ee0c88e0",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://inst.eecs.berkeley.edu/~cs188/sp24/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://inst.eecs.berkeley.edu/~cs188/",
          "resolved_url": "https://inst.eecs.berkeley.edu/~cs188/",
          "http_status": 200,
          "title": "CS188 Home Page",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://inst.eecs.berkeley.edu/~cs188/fa26/projects/"
      ],
      "lab_results": [
        {
          "lab": "proj0",
          "commit": "1d83cc64eabaf0ce899f13c6805fe43e5fbbceea",
          "status": "原autograder 3/3",
          "report": "https://github.com/edidada/cs188-fa26/blob/edidada/proj0/reports/proj0.md",
          "run_url": "https://github.com/edidada/cs188-fa26/actions/runs/41456537589"
        },
        {
          "lab": "proj1",
          "commit": "2066be23ea9ed607ac86237fa72d66a4c6c75cb2",
          "status": "原autograder 26/25（q7官方奖励1分）",
          "report": "https://github.com/edidada/cs188-fa26/blob/edidada/proj1/reports/proj1.md",
          "run_url": "https://github.com/edidada/cs188-fa26/actions/runs/41457099102"
        },
        {
          "lab": "proj2",
          "commit": "6b7ae605b9403f3e2d155bd15c517cf5214de6e2",
          "status": "原autograder 25/25",
          "report": "https://github.com/edidada/cs188-fa26/blob/edidada/proj2/reports/proj2.md",
          "run_url": "https://github.com/edidada/cs188-fa26/actions/runs/41458052693"
        },
        {
          "lab": "proj3",
          "commit": "e8abae214fda556abc5f3e0200f9872b8a0ec7ce",
          "status": "原autograder 26/25（Prioritized Sweeping额外1分）",
          "report": "https://github.com/edidada/cs188-fa26/blob/edidada/proj3/reports/proj3.md",
          "run_url": "https://github.com/edidada/cs188-fa26/actions/runs/41458278669"
        },
        {
          "lab": "proj4",
          "commit": "e988241db21e6dc8c5b4bbabafb8888430c2256d",
          "status": "原autograder25/25",
          "report": "https://github.com/edidada/cs188-fa26/blob/edidada/proj4/reports/proj4.md",
          "run_url": "https://github.com/edidada/cs188-fa26/actions/runs/41458830619"
        },
        {
          "lab": "proj5",
          "commit": "37bae83b1c7597c4bb0397e382568263e62c2c21",
          "status": "原autograder25/25；CPU真实训练",
          "report": "https://github.com/edidada/cs188-fa26/blob/edidada/proj5/reports/proj5.md",
          "run_url": "https://github.com/edidada/cs188-fa26/actions/runs/41465671737"
        }
      ]
    },
    {
      "id": "ML",
      "title": "Coursera: Machine Learning",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/ML/",
      "course_urls": [
        "https://www.coursera.org/specializations/machine-learning-introduction"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/机器学习/ML.md",
      "csdiy_source_blob": "f8658817b179bf93009241a19ac4ca68317ac01c",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://www.coursera.org",
        "https://www.coursera.org/specializations/machine-learning-introduction"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.coursera.org/specializations/machine-learning-introduction",
          "resolved_url": "https://www.coursera.org/specializations/machine-learning-introduction",
          "http_status": 200,
          "title": "Machine Learning | Coursera",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://www.coursera.org/specializations/machine-learning-introduction"
      ],
      "additional_source_audit": [
        {
          "url": "https://www.coursera.org/specializations/machine-learning-introduction",
          "resolved_url": "https://www.coursera.org/specializations/machine-learning-introduction",
          "http_status": 200,
          "title": "Machine Learning | Coursera",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "repository_note": "Machine Learning Specialization 官方 MLS Resources 说明使用 Coursera Labs，支持在已打开的课程工作区通过 Lab Files → Download all files 导出 Files.zip，或刷新取得最新版。尚未取得当前课程工作区源码，不把社区解答仓库当空白starter。",
      "source_resolution": {
        "status": "identified-course-platform-lab-download",
        "evidence": "https://community.deeplearning.ai/t/downloading-your-notebook-and-refreshing-your-workspace/163942",
        "verified_at": "2026-11-03"
      }
    },
    {
      "id": "CS229",
      "title": "Stanford CS229: Machine Learning",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/CS229/",
      "course_urls": [
        "http://cs229.stanford.edu"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "已确认身份访问边界；当前材料未获取，实验未完成",
      "verified_at": null,
      "csdiy_source_path": "docs/机器学习/CS229.md",
      "csdiy_source_blob": "afcc57e51d445e0491c8b9674595f908053fd767",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/CS229"
      ],
      "current_document_urls": [
        "http://cs229.stanford.edu",
        "https://github.com/PKUFlyingPig/CS229",
        "https://www.bilibili.com/video/BV1JE411w7Ub"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs229.stanford.edu",
          "resolved_url": "https://cs229.stanford.edu",
          "http_status": 200,
          "title": "CS229: Machine Learning",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://cs229.stanford.edu/"
      ],
      "version_note": "Summer 2026（官网当前显示）",
      "repository_note": "官网明确全部课程材料链接要求Stanford邮箱登录，PS0在Ed发放；未把旧期公开代码冒充Summer2026。",
      "source_resolution": {
        "status": "identified-authenticated-course-documents",
        "evidence": "https://cs229.stanford.edu/",
        "verified_at": "2026-11-02"
      },
      "additional_source_audit": [
        {
          "url": "https://cs229.stanford.edu",
          "resolved_url": "https://cs229.stanford.edu",
          "http_status": 200,
          "title": "CS229: Machine Learning",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ]
    },
    {
      "id": "CS189",
      "title": "UCB CS189: Introduction to Machine Learning",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0/CS189/",
      "course_urls": [
        "https://www.eecs189.org/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS189",
          "repository": "BerkeleyML/fa26-student",
          "fork_name": "cs189-fa26",
          "version": "Fall 2026",
          "evidence": "https://eecs189.org/fa26/",
          "language": "py",
          "source_commit": "235cc19447ee876eaf0353b0c24c9ce574978d44",
          "source_branch": "main",
          "source_pushed_at": "2026-10-29T20:07:24Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs189-fa26",
          "local_path": "D:\\develops\\git\\github\\py\\cs189-fa26",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs189-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "235cc19447ee876eaf0353b0c24c9ce574978d44"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/机器学习/CS189.md",
      "csdiy_source_blob": "63e17f398d3684c6c3d3c141b5ed42d4b8e0845c",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://www.eecs189.org/",
        "https://www.youtube.com/playlist?list=PLOOm2AoWIPEyZazQVnIcaK2KnezpGZV-X"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://eecs189.org/fa26/",
          "resolved_url": "https://eecs189.org/fa26/",
          "http_status": 200,
          "title": "Home / Schedule | CS 189/289A Fall 2026 - Introduction to Machine Learning",
          "github_links": [
            "https://github.com/BerkeleyML/fa26-student",
            "https://github.com/just-the-docs/just-the-docs",
            "https://github.com/kevinlin1/just-the-class"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://eecs189.org/fa26/"
      ]
    },
    {
      "id": "CMU15-442",
      "title": "CMU 15-442/642: Machine Learning Systems",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CMU15-442/",
      "course_urls": [
        "https://mlsyscourse.org/"
      ],
      "candidate_repositories": [
        "mlsyscourse/assignment1",
        "mlsyscourse/assignment-distributed-training",
        "mlsyscourse/assignment-tirx-gemm"
      ],
      "verified_repositories": [
        {
          "course": "CMU15-442",
          "repository": "mlsyscourse/assignment1",
          "fork_name": "mlsys-assignment1",
          "version": "当前官方 Assignment 1",
          "evidence": "https://github.com/mlsyscourse",
          "language": "py",
          "source_commit": "27a402e6cd6218a3c5272c78f32ad97a693d2171",
          "source_branch": "main",
          "source_pushed_at": "2026-01-26T15:21:19Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mlsys-assignment1",
          "local_path": "D:\\develops\\git\\github\\py\\mlsys-assignment1",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu15-442-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "27a402e6cd6218a3c5272c78f32ad97a693d2171"
        },
        {
          "course": "CMU15-442",
          "repository": "mlsyscourse/assignment2",
          "fork_name": "mlsys-assignment2",
          "version": "当前官方 Assignment 2",
          "evidence": "https://github.com/mlsyscourse",
          "language": "py",
          "source_commit": "730507edb09afe78add4d9a8c1ca10009a141478",
          "source_branch": "main",
          "source_pushed_at": "2025-02-06T20:50:56Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mlsys-assignment2",
          "local_path": "D:\\develops\\git\\github\\py\\mlsys-assignment2",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu15-442-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "730507edb09afe78add4d9a8c1ca10009a141478"
        },
        {
          "course": "CMU15-442",
          "repository": "mlsyscourse/assignment-tirx-gemm",
          "fork_name": "mlsys-tirx-gemm",
          "version": "当前官方 GEMM 实验",
          "evidence": "https://github.com/mlsyscourse",
          "language": "py",
          "source_commit": "e806610949b3efa8835704c85eaf15a8f446b14f",
          "source_branch": "main",
          "source_pushed_at": "2026-04-07T06:51:30Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mlsys-tirx-gemm",
          "local_path": "D:\\develops\\git\\github\\py\\mlsys-tirx-gemm",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu15-442-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "e806610949b3efa8835704c85eaf15a8f446b14f"
        },
        {
          "course": "CMU15-442",
          "repository": "mlsyscourse/assignment-distributed-training",
          "fork_name": "mlsys-distributed-training",
          "version": "当前官方分布式训练实验",
          "evidence": "https://github.com/mlsyscourse",
          "language": "py",
          "source_commit": "d83f14785b70628e494526a11892f52c7b4475d8",
          "source_branch": "main",
          "source_pushed_at": "2026-02-15T20:49:16Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mlsys-distributed-training",
          "local_path": "D:\\develops\\git\\github\\py\\mlsys-distributed-training",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu15-442-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "d83f14785b70628e494526a11892f52c7b4475d8"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/机器学习系统/CMU15-442.md",
      "csdiy_source_blob": "5beb949f9fad0aa1eb889b8371414db9afce159a",
      "current_document_github_links": [
        "https://github.com/RisingUppercut/CMU_15442_2026Spring",
        "https://github.com/mlsyscourse/assignment-distributed-training",
        "https://github.com/mlsyscourse/assignment-tirx-gemm",
        "https://github.com/mlsyscourse/assignment1"
      ],
      "current_document_urls": [
        "https://github.com/RisingUppercut/CMU_15442_2026Spring",
        "https://github.com/mlsyscourse/assignment-distributed-training",
        "https://github.com/mlsyscourse/assignment-tirx-gemm",
        "https://github.com/mlsyscourse/assignment1",
        "https://mlsyscourse.org/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://mlsyscourse.org/",
          "resolved_url": "https://mlsyscourse.org/",
          "http_status": 200,
          "title": "15-442/15-642 | Home",
          "github_links": [
            "https://github.com/ubospica"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://mlsyscourse.org/"
      ]
    },
    {
      "id": "AICS",
      "title": "智能计算系统",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/AICS/",
      "course_urls": [
        "https://novel.ict.ac.cn/aics/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/机器学习系统/AICS.md",
      "csdiy_source_blob": "431493b05562c28fcbafa261bbe77d9d25c8b232",
      "current_document_github_links": [
        "https://github.com/Yuichi1001/2024-AICS-EXP",
        "https://github.com/ysj1173886760/Learning/tree/master/ai-system",
        "https://github.com/ysj1173886760/PyToy"
      ],
      "current_document_urls": [
        "https://forum.cambricon.com/index.php?m=content&c=index&a=show&catid=155&id=708",
        "https://github.com/Yuichi1001/2024-AICS-EXP",
        "https://github.com/ysj1173886760/Learning/tree/master/ai-system",
        "https://github.com/ysj1173886760/PyToy",
        "https://novel.ict.ac.cn/aics/",
        "https://sanzo.top/categories/AI-Computing-Systems/",
        "https://space.bilibili.com/494117284"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://novel.ict.ac.cn/aics/",
          "error": "<urlopen error [SSL: UNEXPECTED_EOF_WHILE_READING] EOF occurred in violation of protocol (_ssl.c:1028)>"
        }
      ],
      "reviewed_course_urls": [
        "https://novel.ict.ac.cn/aics/kcjj/kcsy/",
        "https://novel.ict.ac.cn/aics/jxdy/ckjd/"
      ],
      "additional_source_audit": [
        {
          "url": "https://novel.ict.ac.cn/aics/",
          "error": "<urlopen error [WinError 10053] 你的主机中的软件中止了一个已建立的连接。>"
        }
      ],
      "source_resolution": {
        "status": "identified-authenticated-cloud-lab",
        "evidence": "https://novel.ict.ac.cn/aics/jxdy/ckjd/",
        "verified_at": "2026-11-03"
      },
      "repository_note": "官方第2版实验经申请账号的DLP云平台及希冀评测环境发放，使用MLU370；官网说明由授课老师收集账号信息申请，尚无匿名公开starter。不把TensorFlow/PyTorch通用SDK当作课程实验。",
      "version_note": "第2版课程体系（2024版教材，2026-11-03官网复核）"
    },
    {
      "id": "CMU10-414",
      "title": "CMU 10-414/714: Deep Learning Systems",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CMU10-414/",
      "course_urls": [
        "https://dlsyscourse.org",
        "https://dlsyscourse.org/assignments/"
      ],
      "candidate_repositories": [
        "dlsyscourse/hw0"
      ],
      "verified_repositories": [
        {
          "course": "CMU10-414",
          "repository": "dlsyscourse/hw0",
          "fork_name": "dlsys-hw0",
          "version": "当前官方 HW0",
          "evidence": "https://dlsyscourse.org/assignments/",
          "language": "py",
          "source_commit": "64862053e2d82ca465307a76b25ef0bd30dd08fb",
          "source_branch": "main",
          "source_pushed_at": "2025-09-03T19:23:48Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/dlsys-hw0",
          "local_path": "D:\\develops\\git\\github\\py\\dlsys-hw0",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu10-414-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "64862053e2d82ca465307a76b25ef0bd30dd08fb"
        },
        {
          "course": "CMU10-414",
          "repository": "dlsyscourse/hw1",
          "fork_name": "dlsys-hw1",
          "version": "当前官方 HW1",
          "evidence": "https://dlsyscourse.org/assignments/",
          "language": "py",
          "source_commit": "aef53fc0a64652fb280a392d9194ee70d14d093a",
          "source_branch": "main",
          "source_pushed_at": "2025-09-25T15:23:33Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/dlsys-hw1",
          "local_path": "D:\\develops\\git\\github\\py\\dlsys-hw1",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu10-414-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "aef53fc0a64652fb280a392d9194ee70d14d093a"
        },
        {
          "course": "CMU10-414",
          "repository": "dlsyscourse/hw2",
          "fork_name": "dlsys-hw2",
          "version": "当前官方 HW2",
          "evidence": "https://dlsyscourse.org/assignments/",
          "language": "py",
          "source_commit": "efd456b97e22fd3ce49d338bad1249a104147816",
          "source_branch": "main",
          "source_pushed_at": "2026-09-24T17:04:52Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/dlsys-hw2",
          "local_path": "D:\\develops\\git\\github\\py\\dlsys-hw2",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu10-414-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "efd456b97e22fd3ce49d338bad1249a104147816"
        },
        {
          "course": "CMU10-414",
          "repository": "dlsyscourse/hw3",
          "fork_name": "dlsys-hw3",
          "version": "当前官方 HW3",
          "evidence": "https://dlsyscourse.org/assignments/",
          "language": "py",
          "source_commit": "b8e8825b983e7f0ef494d978a1e272406b482b72",
          "source_branch": "main",
          "source_pushed_at": "2026-10-09T03:08:48Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/dlsys-hw3",
          "local_path": "D:\\develops\\git\\github\\py\\dlsys-hw3",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu10-414-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "b8e8825b983e7f0ef494d978a1e272406b482b72"
        },
        {
          "course": "CMU10-414",
          "repository": "dlsyscourse/hw4",
          "fork_name": "dlsys-hw4",
          "version": "当前官方 HW4",
          "evidence": "https://dlsyscourse.org/assignments/",
          "language": "py",
          "source_commit": "f12d0b734e3663c8ceb63c4ade615bfd9e9f87af",
          "source_branch": "main",
          "source_pushed_at": "2025-11-08T02:38:33Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/dlsys-hw4",
          "local_path": "D:\\develops\\git\\github\\py\\dlsys-hw4",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cmu10-414-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "f12d0b734e3663c8ceb63c4ade615bfd9e9f87af"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/机器学习系统/CMU10-414.md",
      "csdiy_source_blob": "0a2a8877805aa9b45d8cc80f71fbb3be546e3d08",
      "current_document_github_links": [
        "https://github.com/Crazy-Ryan/CMU-10-714",
        "https://github.com/PKUFlyingPig/CMU10-714"
      ],
      "current_document_urls": [
        "https://dlsyscourse.org",
        "https://dlsyscourse.org/assignments/",
        "https://github.com/Crazy-Ryan/CMU-10-714",
        "https://github.com/PKUFlyingPig/CMU10-714",
        "https://tqchen.com/",
        "https://www.youtube.com/watch?v=qbJqOFMyIwg",
        "https://zicokolter.com/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://dlsyscourse.org/assignments/",
          "resolved_url": "https://dlsyscourse.org/assignments/",
          "http_status": 200,
          "title": "Assignments",
          "github_links": [
            "https://github.com/dlsyscourse/hw0",
            "https://github.com/dlsyscourse/hw1",
            "https://github.com/dlsyscourse/hw2",
            "https://github.com/dlsyscourse/hw3",
            "https://github.com/dlsyscourse/hw4",
            "https://github.com/dlsyscourse/hw4_extra"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://dlsyscourse.org/assignments",
            "https://dlsyscourse.org/project"
          ]
        },
        {
          "url": "https://dlsyscourse.org/assignments",
          "resolved_url": "https://dlsyscourse.org/assignments/",
          "http_status": 200,
          "title": "Assignments",
          "github_links": [
            "https://github.com/dlsyscourse/hw0",
            "https://github.com/dlsyscourse/hw1",
            "https://github.com/dlsyscourse/hw2",
            "https://github.com/dlsyscourse/hw3",
            "https://github.com/dlsyscourse/hw4",
            "https://github.com/dlsyscourse/hw4_extra"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://dlsyscourse.org/assignments",
            "https://dlsyscourse.org/project"
          ]
        },
        {
          "url": "https://dlsyscourse.org/project",
          "resolved_url": "https://dlsyscourse.org/project/",
          "http_status": 200,
          "title": "Final Project",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://dlsyscourse.org/assignments",
            "https://dlsyscourse.org/project/[https:/forms.gle/QGnLDQ2jHZd2UiYP7](https:/docs.google.com/forms/d/e/1FAIpQLSfRPMtCEim9A0ZnAuE79LRMe42fBKtNAHpE2IUHG7WIe7pYpA/viewform?usp=publish-editor)"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://dlsyscourse.org/assignments/",
        "https://dlsyscourse.org/assignments",
        "https://dlsyscourse.org/project"
      ]
    },
    {
      "id": "EML",
      "title": "MIT6.5940: TinyML and Efficient Deep Learning Computing",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/EML/",
      "course_urls": [
        "https://hanlab.mit.edu/courses/2024-fall-65940",
        "https://hanlab.mit.edu/courses/2023-fall-65940"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "EML",
          "repository": "edidada/mit-65940-f26-notebooks",
          "fork": "https://github.com/edidada/mit-65940-f26-notebooks",
          "publication_kind": "official-notebook-import",
          "language": "py",
          "version": "Fall 2026 official Lab0 Lab2 Lab3 Lab4 notebook imports",
          "evidence": "https://hanlab.mit.edu/courses/2026-fall-65940",
          "notebooks": [
            {
              "name": "lab0",
              "url": "https://colab.research.google.com/drive/1PfVYxikSaVpCSD-cnmNLN4l7yx_4odmg",
              "title": "Lab 0",
              "export_url": "https://drive.google.com/uc?export=download&id=1PfVYxikSaVpCSD-cnmNLN4l7yx_4odmg",
              "bytes": 14851,
              "sha256": "15a903c4aa428e7b1fa94ba6c179ff0b623e90fcf9c99cd5a88fcce0661440ea"
            },
            {
              "name": "lab2",
              "url": "https://colab.research.google.com/drive/1-HEcO8qxlbOgccAg6TyuDTOqWt1Jx45W",
              "title": "Lab 2",
              "export_url": "https://drive.google.com/uc?export=download&id=1-HEcO8qxlbOgccAg6TyuDTOqWt1Jx45W",
              "bytes": 411542,
              "sha256": "937520aa4fcc19973f21586e9af67ece82d4efcf4581ebcf8374a8d7ea7672fa"
            },
            {
              "name": "lab3",
              "url": "https://colab.research.google.com/drive/1g_o6v2EErRJKZx5pmX3r8dCsInVkVC7h",
              "title": "Lab 3",
              "export_url": "https://drive.google.com/uc?export=download&id=1g_o6v2EErRJKZx5pmX3r8dCsInVkVC7h",
              "bytes": 2544447,
              "sha256": "6ad6a71f955867044b6d1183676e6e975f3652a0de1f6188b4f2004b46f62339"
            },
            {
              "name": "lab4",
              "url": "https://colab.research.google.com/drive/1r26Togpim59OcHDCD2UInWYQZKz6_wSO",
              "title": "Lab 4",
              "export_url": "https://drive.google.com/uc?export=download&id=1r26Togpim59OcHDCD2UInWYQZKz6_wSO",
              "bytes": 3374707,
              "sha256": "e0307d10e642cb52449d265ae7d7fab748249da3e2862c3d0d3acf9456ae4180"
            }
          ],
          "local_path": "D:\\develops\\git\\github\\py\\mit-65940-f26-notebooks",
          "local_commit": "6cc71789b982c8f21802c862df6f69936941c171",
          "work_branch": "edidada/mit-65940-f26-notebooks-labs",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入4个官方Colab笔记本并保存哈希",
          "labs_status": "未实现；仅导入官方笔记本"
        },
        {
          "course": "EML",
          "name": "mit-65940-f26-lab1",
          "language": "py",
          "version": "Fall2026 Lab1 GPU Basics 官方ZIP；不是旧2023 pruning题",
          "evidence": "https://hanlab.mit.edu/courses/2026-fall-65940",
          "archives": [
            {
              "directory": "lab1",
              "url": "https://www.dropbox.com/scl/fi/y2zmly5aoekmsg7jq4954/lab1_gpu_basics.zip?rlkey=29v29mlm2muvm0c5teleiusvc&st=2xh5vnk3&dl=1",
              "sha256": "0aabf7e7add98941986b71632bf6a320c325ed41d32bf2a7998bd6124889bd41",
              "bytes": 2786265
            }
          ],
          "repository": "edidada/mit-65940-f26-lab1",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/mit-65940-f26-lab1",
          "local_path": "D:\\develops\\git\\github\\py\\mit-65940-f26-lab1",
          "work_branch": "edidada/mit-65940-f26-lab1-labs",
          "local_commit": "794daf83727b48623829120bbde5b0b6e3b18918",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "Fall2026公开材料已核实；实现未完成",
      "labs_status": "当期Lab0/2/3/4笔记本和Lab1 GPU Basics已导入；未实现/未执行；2026-11-06复查官网仍无Lab5公开下载链接（课表标注11月5日发布）",
      "verified_at": "2026-11-06",
      "csdiy_source_path": "docs/机器学习系统/EML.md",
      "csdiy_source_blob": "b31c33e1dff01906701113142efc779ae20a8208",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/MIT6.5940_TinyML"
      ],
      "current_document_urls": [
        "https://github.com/PKUFlyingPig/MIT6.5940_TinyML",
        "https://hanlab.mit.edu/courses/2023-fall-65940",
        "https://hanlab.mit.edu/courses/2024-fall-65940",
        "https://hanlab.mit.edu/songhan",
        "https://www.youtube.com/playlist?list=PL80kAHvQbh-pT4lCkDT53zT8DKmhE0idB",
        "https://www.youtube.com/playlist?list=PL80kAHvQbh-qGtNc54A6KW4i4bkTPjiRF"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://hanlab.mit.edu/courses/2024-fall-65940",
          "resolved_url": "https://hanlab.mit.edu/courses/2024-fall-65940",
          "http_status": 200,
          "title": "MIT 6.5940 Fall 2024 TinyML and Efficient Deep Learning Computing",
          "github_links": [
            "https://github.com/mit-han-lab"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://hanlab.mit.edu/courses/2026-fall-65940"
      ],
      "additional_source_audit": [
        {
          "url": "https://hanlab.mit.edu/courses/2024-fall-65940",
          "resolved_url": "https://hanlab.mit.edu/courses/2024-fall-65940",
          "http_status": 200,
          "title": "MIT 6.5940 Fall 2024 TinyML and Efficient Deep Learning Computing",
          "github_links": [
            "https://github.com/mit-han-lab"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "source_resolution": {
        "checked_at": "2026-11-06",
        "status": "partial_public_materials",
        "evidence": "courses/lab-reports/EML-F26-source-audit.json",
        "note": "官方公开HTML有Lab0至Lab4五个链接，尚无Lab5链接；不推断登录后的发布状态。"
      }
    },
    {
      "id": "MLC",
      "title": "Machine Learning Compilation",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/MLC/",
      "course_urls": [
        "https://mlc.ai/summer22-zh/"
      ],
      "candidate_repositories": [
        "mlc-ai/notebooks"
      ],
      "verified_repositories": [
        {
          "course": "MLC",
          "repository": "mlc-ai/notebooks",
          "fork_name": "mlc-notebooks",
          "version": "当前官方 assignment 目录",
          "evidence": "https://github.com/mlc-ai/notebooks/tree/main/assignment",
          "language": "py",
          "source_commit": "ce3d8d3aff45a728ea6a50d4acd38ad75fef3749",
          "source_branch": "main",
          "source_pushed_at": "2024-11-22T01:50:34Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mlc-notebooks",
          "local_path": "D:\\develops\\git\\github\\py\\mlc-notebooks",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/mlc-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "ce3d8d3aff45a728ea6a50d4acd38ad75fef3749"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/机器学习系统/MLC.md",
      "csdiy_source_blob": "71be0d702bb9ebee73465bd5737c95a19769d643",
      "current_document_github_links": [
        "https://github.com/mlc-ai/notebooks/blob/main/assignment"
      ],
      "current_document_urls": [
        "https://github.com/mlc-ai/notebooks/blob/main/assignment",
        "https://mlc.ai/summer22-zh/",
        "https://mlc.ai/zh/index.html",
        "https://tvm.apache.org/",
        "https://www.bilibili.com/video/BV15v4y1g7EU?spm_id_from=333.337.search-card.all.click&vd_source=a4d76d1247665a7e7bec15d15fd12349"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://mlc.ai/summer22-zh/",
          "resolved_url": "https://mlc.ai/summer22-zh/",
          "http_status": 200,
          "title": "MLC | 主页",
          "github_links": [
            "https://github.com/jinhongyii",
            "https://github.com/mlc-ai/mlc-en/discussions",
            "https://github.com/mlc-ai/mlc-zh/discussions"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://mlc.ai/summer22-zh/"
      ]
    },
    {
      "id": "CSE234",
      "title": "UCSD CSE234: Data Systems for Machine Learning",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E7%B3%BB%E7%BB%9F/CSE234/",
      "course_urls": [
        "https://hao-ai-lab.github.io/cse234-w25/",
        "https://hao-ai-lab.github.io/cse234-w25/assignments/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CSE234",
          "repository": "hao-ai-lab/cse234-w25-PA",
          "fork_name": "cse234-w25-pa",
          "version": "Winter 2025 官网公开框架；更新期次待核",
          "evidence": "https://hao-ai-lab.github.io/cse234-w25/",
          "language": "py",
          "source_commit": "f2637b92c8e87f2b58cdf7cff97324429c4395cd",
          "source_branch": "main",
          "source_pushed_at": "2025-03-14T19:33:51Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cse234-w25-pa",
          "local_path": "D:\\develops\\git\\github\\py\\cse234-w25-pa",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cse234-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "f2637b92c8e87f2b58cdf7cff97324429c4395cd"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/机器学习系统/CSE234.md",
      "csdiy_source_blob": "e228b9e6c335c50372a6f0c32de492caa265bf40",
      "current_document_github_links": [
        "https://github.com/GeeeekExplorer/nano-vllm",
        "https://github.com/karpathy/micrograd",
        "https://github.com/karpathy/nanoGPT"
      ],
      "current_document_urls": [
        "https://github.com/GeeeekExplorer/nano-vllm",
        "https://github.com/karpathy/micrograd",
        "https://github.com/karpathy/nanoGPT",
        "https://hao-ai-lab.github.io/cse234-w25/",
        "https://hao-ai-lab.github.io/cse234-w25/assignments/",
        "https://hao-ai-lab.github.io/cse234-w25/resources/",
        "https://hao-ai-lab.github.io/cse234-w25/resources/#book-related-documentation-and-courses",
        "https://www.youtube.com/@GPUMODE",
        "https://www.youtube.com/watch?v=VPslgC9piIw",
        "https://www.youtube.com/watch?v=njgow_zaJMw",
        "https://www.youtube.com/watch?v=tIPDwUepXcA"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://hao-ai-lab.github.io/cse234-w25/",
          "resolved_url": "https://haoailab.com/cse234-w25/",
          "http_status": 200,
          "title": "Home | CSE 234",
          "github_links": [
            "https://github.com/pmarsceill/just-the-docs"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://haoailab.com/cse234-w25/assignments/"
          ]
        },
        {
          "url": "https://haoailab.com/cse234-w25/assignments/",
          "resolved_url": "https://haoailab.com/cse234-w25/assignments/",
          "http_status": 200,
          "title": "Assignments | CSE 234",
          "github_links": [
            "https://github.com/hao-ai-lab/cse234-w25-PA/tree/main/pa1",
            "https://github.com/hao-ai-lab/cse234-w25-PA/tree/main/pa2",
            "https://github.com/hao-ai-lab/cse234-w25-PA/tree/main/pa3",
            "https://github.com/pmarsceill/just-the-docs"
          ],
          "downloadable_code": [],
          "lab_pages": [
            "https://haoailab.com/cse234-w25/assignments/",
            "https://haoailab.com/cse234-w25/assignments/#instructions-and-caveats",
            "https://haoailab.com/cse234-w25/assignments/#programming-assignments-pa"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://hao-ai-lab.github.io/cse234-w25/",
        "https://haoailab.com/cse234-w25/assignments/"
      ]
    },
    {
      "id": "CS230",
      "title": "Coursera: Deep Learning",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS230/",
      "course_urls": [
        "https://www.coursera.org/specializations/deep-learning"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/深度学习/CS230.md",
      "csdiy_source_blob": "2f9587cc38c1593f72b97ac7cbcad1610bd45967",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://www.coursera.org/specializations/deep-learning",
        "https://www.kaggle.com/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.coursera.org/specializations/deep-learning",
          "resolved_url": "https://www.coursera.org/specializations/deep-learning",
          "http_status": 200,
          "title": "Deep Learning | Coursera",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://www.coursera.org/specializations/deep-learning"
      ],
      "additional_source_audit": [
        {
          "url": "https://www.coursera.org/specializations/deep-learning",
          "resolved_url": "https://www.coursera.org/specializations/deep-learning",
          "http_status": 200,
          "title": "Deep Learning | Coursera",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "repository_note": "本条原链接是 Deep Learning Specialization（5门Coursera课程），不与Stanford CS230独立项目框架混淆。已核对 DeepLearning.AI 官方课程页和资源FAQ：编程实验在课程平台，FAQ提供工作区notebook下载/刷新入口；尚未取得当期完整starter，不以已完成答案代替。",
      "source_resolution": {
        "status": "identified-course-platform-lab-download",
        "evidence": "https://www.deeplearning.ai/specializations/deep-learning",
        "verified_at": "2026-11-03"
      }
    },
    {
      "id": "LHY",
      "title": "国立台湾大学: 李宏毅机器学习",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/LHY/",
      "course_urls": [
        "https://speech.ee.ntu.edu.tw/~hylee/ml/2023-spring.php",
        "https://speech.ee.ntu.edu.tw/~hylee/ml/2025-spring.php"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "LHY",
          "repository": "edidada/ntu-ml-2026",
          "fork": "https://github.com/edidada/ntu-ml-2026",
          "publication_kind": "official-notebook-import",
          "language": "py",
          "version": "Spring 2026 official tutorial and HW1-HW10 Colab notebooks",
          "evidence": "https://speech.ee.ntu.edu.tw/~hylee/ml/2026-spring.php",
          "notebooks": [
            {
              "name": "tutorial",
              "url": "https://colab.research.google.com/drive/14CEwML9XSpxSvZoHfvZTB1h8ZWC8CYyT?usp=sharing",
              "title": "x 3/6 Colab and Kaggle Tutorial N/A N/A N/A",
              "export_url": "https://drive.google.com/uc?export=download&id=14CEwML9XSpxSvZoHfvZTB1h8ZWC8CYyT",
              "bytes": 8901,
              "sha256": "837ef9edb6a438aeea56214557c17003414e59eefd86794b96eb1da309dc039b"
            },
            {
              "name": "hw1",
              "url": "https://colab.research.google.com/drive/1kgy1Nas2uu7RoWTn-pZfyF1Sj3WpuJdy?usp=sharing",
              "title": "HW 1 3/6 LLM Malicious Instruction Defense 03/26/2026 23:59 董家愷、陳思齊、許筠曼",
              "export_url": "https://drive.google.com/uc?export=download&id=1kgy1Nas2uu7RoWTn-pZfyF1Sj3WpuJdy",
              "bytes": 13072,
              "sha256": "dd6ee3710193cde763b639f10741b8dfaba7db089b6f1bea2645edc0c14ba7fa"
            },
            {
              "name": "hw2",
              "url": "https://colab.research.google.com/drive/1hAT97f4GmBQFpWKHiRymIDJiXEsPlXS1?usp=sharing",
              "title": "HW 2 3/13 AI Agent as an AI Engineer 04/02/2026 23:59 林禹融 劉建蘴 楊樂霖",
              "export_url": "https://drive.google.com/uc?export=download&id=1hAT97f4GmBQFpWKHiRymIDJiXEsPlXS1",
              "bytes": 52901,
              "sha256": "741fb20f7e86dacbbb3943915e9d0ef1b002ed137abd643b5c0314c4d8e503be"
            },
            {
              "name": "hw3",
              "url": "https://colab.research.google.com/drive/1vZNo6_PlaP2fvMqr3g5KoQA0rN79m24O?usp=sharing",
              "title": "HW 3 3/20 LLM Fast Inference NTUCOOL 04/09/2026 23:59 馮柏翰, 吳岳霖, 蘇炳揚",
              "export_url": "https://drive.google.com/uc?export=download&id=1vZNo6_PlaP2fvMqr3g5KoQA0rN79m24O",
              "bytes": 458416,
              "sha256": "9ad71520b0ed3b2e072ed0e1b07065cf0fae7c7ca5ddd2db43f17513d913e77e"
            },
            {
              "name": "hw4",
              "url": "https://colab.research.google.com/drive/1G9CgvnhqQ5AwHc6nbVzVGCoe-xUXdSWB?usp=sharing",
              "title": "HW 4 3/27 Training Transformer 04/16/2026 23:59 劉建蘴、馮柏翰、陳品睿",
              "export_url": "https://drive.google.com/uc?export=download&id=1G9CgvnhqQ5AwHc6nbVzVGCoe-xUXdSWB",
              "bytes": 165486,
              "sha256": "f11d1e6c8643291e5f806aa6421dfda166b7dfeb8a73cf16fcc2ba89c513b8dd"
            },
            {
              "name": "hw5",
              "url": "https://colab.research.google.com/drive/1H5FZA-l5n7QD1Q8vnBEUSlldVKlpchku#scrollTo=S3jAr39UAp8B",
              "title": "HW 5 4/10 Finetuning without Forgetting 04/30/2026 23:59 謝翔、尹廷安、蘇炳揚",
              "export_url": "https://drive.google.com/uc?export=download&id=1H5FZA-l5n7QD1Q8vnBEUSlldVKlpchku",
              "bytes": 20555,
              "sha256": "66825747172285542b094a883ff75c45b60658e3de80a111d427a9eb20b1f1eb"
            },
            {
              "name": "hw6",
              "url": "https://colab.research.google.com/drive/1gnaowsSzOT3VSw8j_MIDnksQiaZeKikA?usp=sharing",
              "title": "HW 6 4/24 Model Editing NTUCOOL 05/14/2026 23:59 鄭安妤、楊樂霖、尹廷安、林育正",
              "export_url": "https://drive.google.com/uc?export=download&id=1gnaowsSzOT3VSw8j_MIDnksQiaZeKikA",
              "bytes": 52276,
              "sha256": "ee7268a30afe2bf6a587b96de43efed3396c9b1d1bc36c68dc9680aadcfb8273"
            },
            {
              "name": "hw7",
              "url": "https://colab.research.google.com/drive/1B9692EHFAZFh5-8Q5LsVhzk9nTH1MEyD",
              "title": "HW 7 5/8 Model Merging 05/28/2026 23:59 黃郁涵、陳思齊、董家愷、吳岳霖",
              "export_url": "https://drive.google.com/uc?export=download&id=1B9692EHFAZFh5-8Q5LsVhzk9nTH1MEyD",
              "bytes": 22801,
              "sha256": "9101eadf3f7b24494ec8d260d4ef69d93210b5061837e7ac680a67a8c2e2b9a2"
            },
            {
              "name": "hw8",
              "url": "https://colab.research.google.com/drive/1_z4JryPWnITLAwtytVwu75FZMx9giT3R?usp=sharing",
              "title": "HW 8 5/15 Test-Time Scaling NTUCOOL 06/04/2026 23:59 江履方、陳品睿、尹廷安、林育正",
              "export_url": "https://drive.google.com/uc?export=download&id=1_z4JryPWnITLAwtytVwu75FZMx9giT3R",
              "bytes": 180458,
              "sha256": "9bb655f7f5f99a095d7bf862df0542b713c9a93a9ebbce62592096cf3b58ca03"
            },
            {
              "name": "hw9",
              "url": "https://colab.research.google.com/drive/1R1CNujj6-kVPkl53RQLt5kE7tYVS-Zmp?usp=sharing",
              "title": "HW 9 5/22 Flow Matching NTUCOOL 06/11/2026 23:59 林育正、吳岳霖、林禹融、 蘇炳揚、陳品睿、江履方",
              "export_url": "https://drive.google.com/uc?export=download&id=1R1CNujj6-kVPkl53RQLt5kE7tYVS-Zmp",
              "bytes": 2509772,
              "sha256": "ed0263410781e4b3ca07e53f7b13f29b8b3933761340811bb735b83f64076451"
            },
            {
              "name": "hw10",
              "url": "https://colab.research.google.com/drive/1QBtp0lQrjQbTKB1sLIxoavqhSU7EhG_g?usp=sharing",
              "title": "HW 10 5/29 Spoken Language Model NTUCOOL 06/18/2026 23:59 陳竣瑋、陳思齊、鄭安妤、尹廷安",
              "export_url": "https://drive.google.com/uc?export=download&id=1QBtp0lQrjQbTKB1sLIxoavqhSU7EhG_g",
              "bytes": 2439858,
              "sha256": "383a8c6109eebfa9484c7b3078ab5504501f5d086f7cc53a5c072159a2726a8c"
            }
          ],
          "local_path": "D:\\develops\\git\\github\\py\\ntu-ml-2026",
          "local_commit": "6abb6efec0e60435e3d758a8dfa5afe15f1d3ce2",
          "work_branch": "edidada/ntu-ml-2026-labs",
          "verified_at": "2026-11-02",
          "checkout_status": "11 notebooks imported with hashes",
          "labs_status": "未实现；仅导入官方笔记本"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "已导入2026教程及HW1-HW10官方Colab共11份；未完成训练/评测",
      "verified_at": null,
      "csdiy_source_path": "docs/深度学习/LHY.md",
      "csdiy_source_blob": "3ca1b96b88b970df7a9a9b08fb152d6b643bb779",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://speech.ee.ntu.edu.tw/~hylee/ml/2023-spring.php",
        "https://speech.ee.ntu.edu.tw/~hylee/ml/2025-spring.php"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://speech.ee.ntu.edu.tw/~hylee/ml/2023-spring.php",
          "resolved_url": "https://speech.ee.ntu.edu.tw/~hylee/ml/2023-spring.php",
          "http_status": 200,
          "title": "ML 2023 Spring",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://speech.ee.ntu.edu.tw/~hylee/ml/2026-spring.php"
      ],
      "additional_source_audit": [
        {
          "url": "https://speech.ee.ntu.edu.tw/~hylee/ml/2023-spring.php",
          "resolved_url": "https://speech.ee.ntu.edu.tw/~hylee/ml/2023-spring.php",
          "http_status": 200,
          "title": "ML 2023 Spring",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ]
    },
    {
      "id": "CMU11-785",
      "title": "CMU 11-785: Introduction to Deep Learning",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CMU11-785/",
      "course_urls": [
        "https://deeplearning.cs.cmu.edu/F26/index.html",
        "https://deeplearning.cs.cmu.edu/S26/index.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "已核实Fall2026官方作业发放，匿名公开starter仍未取得",
      "labs_status": "未开始",
      "verified_at": "2026-11-06",
      "csdiy_source_path": "docs/深度学习/CMU11-785.md",
      "csdiy_source_blob": "21ac3e865a89f2459a9257ec397d79c8081c97ce",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://deeplearning.cs.cmu.edu/S26/index.html"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://deeplearning.cs.cmu.edu/S26/index.html",
          "resolved_url": "https://deeplearning.cs.cmu.edu/S26/index.html",
          "http_status": 200,
          "title": "11-785 Deep Learning",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://deeplearning.cs.cmu.edu/S26/index.html",
        "https://deeplearning.cs.cmu.edu/F26/index.html",
        "https://deeplearning.cs.cmu.edu/F26/pages/general_logistics.html",
        "https://deeplearning.cs.cmu.edu/F26/pages/syllabus.html"
      ],
      "additional_source_audit": [
        {
          "url": "https://deeplearning.cs.cmu.edu/S26/index.html",
          "resolved_url": "https://deeplearning.cs.cmu.edu/S26/index.html",
          "http_status": 200,
          "title": "11-785 Deep Learning",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "source_resolution": {
        "status": "identified-authenticated-course-distribution",
        "evidence": "https://deeplearning.cs.cmu.edu/F26/pages/general_logistics.html",
        "verified_at": "2026-11-06"
      },
      "repository_note": "2026-11-06重新核实Fall2026官网动态加载的general_logistics与syllabus，内容哈希未变。HW3P2 PyTorch starter和JAX handout分别指向Canvas文件14983536/14994614，匿名访问均跳转CMU SSO；Hohum为课程身份/邀请渠道。尚无可匿名取得的当期完整starter，不把旧期材料、辅助仓库或学生答案替代。",
      "source_audit_reports": [
        "courses/lab-reports/CMU11785-F26-source-audit.md"
      ]
    },
    {
      "id": "MIT6-7960",
      "title": "MIT 6.7960: Deep Learning",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/MIT6-7960/",
      "course_urls": [
        "https://ocw.mit.edu/courses/6-7960-deep-learning-fall-2024/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": "2026-11-03",
      "csdiy_source_path": "docs/深度学习/MIT6-7960.md",
      "csdiy_source_blob": "a1d942bd9d7f6290d4615e00eba35b694081be1f",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://ocw.mit.edu/courses/6-7960-deep-learning-fall-2024/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://deeplearning6-7960.github.io/",
          "resolved_url": "https://deeplearning6-7960.github.io/",
          "http_status": 200,
          "title": "6.7960 Deep Learning, Fall 2026",
          "github_links": [
            "https://github.com/anakhag07/deep-learning-agentic-coding-tutorial"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://deeplearning6-7960.github.io/"
      ],
      "additional_source_audit": [
        {
          "url": "https://deeplearning6-7960.github.io/",
          "resolved_url": "https://deeplearning6-7960.github.io/",
          "http_status": 200,
          "title": "6.7960 Deep Learning, Fall 2026",
          "github_links": [
            "https://github.com/anakhag07/deep-learning-agentic-coding-tutorial"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "source_resolution": {
        "status": "identified-authenticated-course-distribution",
        "evidence": "https://deeplearning6-7960.github.io/",
        "verified_at": "2026-11-03"
      },
      "repository_note": "Fall2026官网已核实：5份含编程的pset经Canvas/Gradescope发放；公开Agentic Coding GitHub为教程，不冒充正式作业starter。",
      "version_note": "Fall2026"
    },
    {
      "id": "NYU-DLSP21",
      "title": "NYU DLSP21: NYU Deep Learning Spring 2021",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/NYU-DLSP21/",
      "course_urls": [
        "https://atcold.github.io/NYU-DLSP21/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "NYU-DLSP21",
          "repository": "Atcold/NYU-DLSP21",
          "fork_name": "nyu-dlsp21",
          "version": "题名对应 Spring 2021 官方课程/演示代码",
          "evidence": "https://atcold.github.io/NYU-DLSP21/",
          "language": "py",
          "source_commit": "814e5a5382d3d414b6af02897ab7ea2a8842ccbb",
          "source_branch": "master",
          "source_pushed_at": "2025-11-11T22:01:56Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/nyu-dlsp21",
          "local_path": "D:\\develops\\git\\github\\py\\nyu-dlsp21",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/nyu-dlsp21-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "814e5a5382d3d414b6af02897ab7ea2a8842ccbb"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/深度学习/NYU-DLSP21.md",
      "csdiy_source_blob": "50e03864149c802662a204b636abd90f13f48068",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://atcold.github.io/NYU-DLSP21/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://atcold.github.io/NYU-DLSP21/",
          "resolved_url": "https://atcold.github.io/NYU-DLSP21/",
          "http_status": 200,
          "title": "DEEP LEARNING &middot; Deep Learning",
          "github_links": [
            "https://github.com/Atcold/NYU-DLSP20/blob/master/02-space_stretching.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/04-spiral_classification.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/05-regression.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/06-convnet.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/08-seq_classification.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/09-echo_data.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/14-truck_backer-upper.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/15-transformer.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/16-gated_GCN.ipynb",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/slides/01%20-%20Spiral%20classification.pdf",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/slides/02%20-%20CNN.pdf",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/slides/04%20-%20RNN.pdf",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/slides/09%20-%20Controller%20learning.pdf",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/slides/11%20-%20GCN.pdf",
            "https://github.com/Atcold/NYU-DLSP20/blob/master/slides/12%20-%20EBM.pdf",
            "https://github.com/Atcold/NYU-DLSP21",
            "https://github.com/Atcold/NYU-DLSP21/blob/master/10-autoencoder.ipynb",
            "https://github.com/Atcold/NYU-DLSP21/blob/master/11-VAE.ipynb",
            "https://github.com/Atcold/NYU-DLSP21/blob/master/README.md",
            "https://github.com/atcold/NYU-DLSP21"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://atcold.github.io/NYU-DLSP21/"
      ]
    },
    {
      "id": "EECS498-007",
      "title": "UMich EECS 498-007 / 598-005: Deep Learning for Computer Vision",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/EECS498-007/",
      "course_urls": [
        "https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/深度学习/EECS498-007.md",
      "csdiy_source_blob": "e92d1f6fe55e704e9ed29b13355e947d7b8ff96d",
      "current_document_github_links": [
        "https://github.com/Michael-Jetson/ML_DL_CV_with_pytorch"
      ],
      "current_document_urls": [
        "https://github.com/Michael-Jetson/ML_DL_CV_with_pytorch",
        "https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/",
        "https://www.deeplearningbook.org/",
        "https://www.youtube.com/playlist?list=PL5-TkQAfAZFbzxjBHtzdVCWE0Zbhomg7r"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/",
          "error": "HTTP Error 404: Not Found"
        }
      ],
      "reviewed_course_urls": [
        "https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/assignment1.html",
        "https://github.com/deepvision-class/starter-code",
        "https://github.com/deepvision-class/tools"
      ],
      "additional_source_audit": [
        {
          "url": "https://web.eecs.umich.edu/~justincj/teaching/eecs498/WI2022/",
          "error": "HTTP Error 404: Not Found"
        }
      ],
      "repository_note": "官方组织仅两个仓库，已固定完整文件树：starter-code为8文件coutils辅助库，tools为3文件结构校验工具。WI2022作业介绍仍在搜索缓存，但4个实时官方A1入口均404，未取得ZIP。详见 https://github.com/edidada/langnote/blob/edidada/csdiy-labs-2026/courses/lab-reports/EECS498-source-audit.md 。不以缓存或社区答案充作starter。",
      "source_resolution": {
        "status": "identified-public-helper-repository-not-assignment-starters",
        "evidence": "https://github.com/deepvision-class/starter-code",
        "verified_at": "2026-11-04"
      },
      "source_audit_reports": [
        "courses/lab-reports/EECS498-source-audit.md"
      ]
    },
    {
      "id": "CS231",
      "title": "Stanford CS231n: CNN for Visual Recognition",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS231/",
      "course_urls": [
        "http://cs231n.stanford.edu/",
        "http://cs231n.stanford.edu/schedule.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS231",
          "name": "cs231n-2026",
          "language": "py",
          "version": "Spring 2026 官方作业 ZIP 导入，非 GitHub fork",
          "evidence": "https://cs231n.stanford.edu/assignments.html",
          "archives": [
            {
              "directory": "assignment1",
              "url": "https://cs231n.github.io/assignments/2026/assignment1.zip",
              "sha256": "9f806dab2d993e2252994e3c88c0c5cc6514f439582641055b9f25028dd8b608",
              "bytes": 65517
            },
            {
              "directory": "assignment2",
              "url": "https://cs231n.github.io/assignments/2026/assignment2.zip",
              "sha256": "59b7ae6c93af99358fac93bd9f040d8583afa5385faee0a8423db100a235d83f",
              "bytes": 314812
            },
            {
              "directory": "assignment3",
              "url": "https://cs231n.github.io/assignments/2026/assignment3.zip",
              "sha256": "7dfd59e1072c5b5ea0f1e38d85636f434ec904fc5b45d6df9c3ee97fc7b84894",
              "bytes": 24322078
            }
          ],
          "repository": "edidada/cs231n-2026",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/cs231n-2026",
          "local_path": "D:\\develops\\git\\github\\py\\cs231n-2026",
          "work_branch": "edidada/cs231n-2026-labs",
          "local_commit": "8a8ab5b2cfcc9667495390abb110f50d20987a5d",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "官方源码已获取；非 GitHub 分发明确标为镜像",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/深度学习/CS231.md",
      "csdiy_source_blob": "6f2d9bf736486cc6fb48f36171f7ff8ae1fa6d80",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://cs231n.stanford.edu/",
        "http://cs231n.stanford.edu/schedule.html",
        "https://www.bilibili.com/video/BV1nJ411z7fe",
        "https://www.youtube.com/playlist?list=PLoROMvodv4rOmsNzYBMe0gJY2XS8AQg16"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://cs231n.stanford.edu/assignments.html",
          "resolved_url": "https://cs231n.stanford.edu/assignments.html",
          "http_status": 200,
          "title": "Stanford University CS231n: Deep Learning for Computer Vision",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://cs231n.stanford.edu/assignments.html",
            "https://cs231n.stanford.edu/project.html"
          ]
        },
        {
          "url": "https://cs231n.stanford.edu/project.html",
          "resolved_url": "https://cs231n.stanford.edu/project.html",
          "http_status": 200,
          "title": "Stanford University CS231n: Deep Learning for Computer Vision",
          "github_links": [
            "https://github.com/kjw0612/awesome-deep-vision",
            "https://github.com/simonw/claude-code-transcripts"
          ],
          "downloadable_code": [
            "https://cs231n.stanford.edu/handouts/2026/cs231n-proposal-template.zip",
            "https://cvpr2017.thecvf.com/files/cvpr2017AuthorKit.zip"
          ],
          "lab_pages": [
            "https://cs231n.stanford.edu/assignments.html",
            "https://cs231n.stanford.edu/project.html",
            "https://cs231n.stanford.edu/project.html#collaboration",
            "https://cs231n.stanford.edu/project.html#dates",
            "https://cs231n.stanford.edu/project.html#late-policy",
            "https://cs231n.stanford.edu/project.html#milestone",
            "https://cs231n.stanford.edu/project.html#overview",
            "https://cs231n.stanford.edu/project.html#presentation",
            "https://cs231n.stanford.edu/project.html#proposal",
            "https://cs231n.stanford.edu/project.html#report"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://cs231n.stanford.edu/assignments.html",
        "https://cs231n.stanford.edu/project.html"
      ]
    },
    {
      "id": "CS224n",
      "title": "Stanford CS224n: Natural Language Processing",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS224n/",
      "course_urls": [
        "http://web.stanford.edu/class/cs224n/index.html"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS224n",
          "repository": "stanfordnlp/cs224n_gpt",
          "fork_name": "cs224n_gpt",
          "version": "2025 GPT-2 项目；2026 a1-a4 官方 ZIP 另列，a5 地址尚未确认",
          "evidence": "https://github.com/stanfordnlp/cs224n_gpt",
          "language": "py",
          "source_commit": "306e163a0430dcc26697debebeefedffdd016bc7",
          "source_branch": "main",
          "source_pushed_at": "2026-01-27T06:01:50Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs224n_gpt",
          "local_path": "D:\\develops\\git\\github\\py\\cs224n_gpt",
          "labs_status": "已有实现；完整训练验收需逐项复核，未按初始化状态覆盖",
          "checkout_status": "已有 checkout；未切换或修改工作区",
          "local_commit": "625aa2261b5f364d25c1dd7afc84c0f9d136cfed",
          "baseline_note": "Fork/local HEAD differs from current upstream; inspect before implementation",
          "work_branch": "edidada/part-2"
        },
        {
          "course": "CS224n",
          "name": "cs224n-w26",
          "language": "py",
          "version": "Winter 2026 官方 a1-a4 ZIP 导入，非 GitHub fork",
          "evidence": "https://web.stanford.edu/class/cs224n/",
          "archives": [
            {
              "directory": "a1",
              "url": "https://web.stanford.edu/class/cs224n/assignments_w26/a1.zip",
              "sha256": "adbae7acc45bdcdd4bf21c35f25116ca1fc9698140cdcacec458295f9dffe87e",
              "bytes": 92860
            },
            {
              "directory": "a2",
              "url": "https://web.stanford.edu/class/cs224n/assignments_w26/a2.zip",
              "sha256": "68854395ef802cb974222e4d0a843bf8c1ca04d8c49de1ebe88fa5129d72ca56",
              "bytes": 38968442
            },
            {
              "directory": "a3",
              "url": "https://web.stanford.edu/class/cs224n/assignments_w26/a3.zip",
              "sha256": "73f8b3a336f54ae7101698da06bf99df2dac7aa5219c547ad78e397e3ac711df",
              "bytes": 267809
            },
            {
              "directory": "a4",
              "url": "https://web.stanford.edu/class/cs224n/assignments_w26/a4.zip",
              "sha256": "279350df778f85d791e53a8c97b7b7ea9a2baec1e15547105327c7ca6c3278a0",
              "bytes": 39702
            }
          ],
          "repository": "edidada/cs224n-w26",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/cs224n-w26",
          "local_path": "D:\\develops\\git\\github\\py\\cs224n-w26",
          "work_branch": "edidada/cs224n-w26-labs",
          "local_commit": "cf16c607e71e9b7eb159773ba951737d028e37af",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter"
        }
      ],
      "status": "官方源码已获取；非 GitHub 分发明确标为镜像",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/深度学习/CS224n.md",
      "csdiy_source_blob": "a3f915b3aeb10364ee54b5b4ed1b3b3b36feb1e7",
      "current_document_github_links": [
        "https://github.com/PKUFlyingPig/CS224n"
      ],
      "current_document_urls": [
        "http://web.stanford.edu/class/cs224n/index.html",
        "https://github.com/PKUFlyingPig/CS224n"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/cs224n/",
          "resolved_url": "https://web.stanford.edu/class/cs224n/",
          "http_status": 200,
          "title": "Stanford CS 224N | Natural Language Processing with Deep Learning",
          "github_links": [
            "https://github.com/jacobeisenstein/gt-nlp-class/blob/master/notes/eisenstein-nlp-notes.pdf"
          ],
          "downloadable_code": [
            "https://web.stanford.edu/class/cs224n/assignments_w26/a1.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a2.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a2_tex.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a3.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a3_tex.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a4.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a4_tex.zip"
          ],
          "lab_pages": [
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1194/project.html",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1204/project.html",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1214/project.html",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1224/project.html",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1234/project.html",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1244/project.html",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1246/project.html",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a1.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a2.pdf",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a2.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a2_tex.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a3.pdf",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a3.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a3_tex.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a4.pdf",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a4.zip",
            "https://web.stanford.edu/class/cs224n/assignments_w26/a4_tex.zip",
            "https://web.stanford.edu/class/cs224n/project.html",
            "https://web.stanford.edu/class/cs224n/project/DFP_Instructions.pdf",
            "https://web.stanford.edu/class/cs224n/project/Project_Milestone_Instructions.pdf",
            "https://web.stanford.edu/class/cs224n/project/Project_Proposal_Instructions.pdf",
            "https://web.stanford.edu/class/cs224n/project/Project_Report_Instructions.pdf",
            "https://web.stanford.edu/class/cs224n/project/custom-final-project-tips.pdf",
            "https://web.stanford.edu/class/cs224n/project_w25/CS_224n__Default_Final_Project__Build_GPT_2.pdf"
          ]
        },
        {
          "url": "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1194/project.html",
          "resolved_url": "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1194/project.html",
          "http_status": 200,
          "title": "CS 224N | Project",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1194/project.html#custom",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1194/project.html#default"
          ]
        },
        {
          "url": "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1204/project.html",
          "resolved_url": "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1204/project.html",
          "http_status": 200,
          "title": "Stanford CS 224N | Project Reports",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1204/project.html",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1204/project.html#custom",
            "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1204/project.html#default"
          ]
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/cs224n/",
        "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1194/project.html",
        "https://web.stanford.edu/class/archive/cs/cs224n/cs224n.1204/project.html"
      ]
    },
    {
      "id": "CS224w",
      "title": "Stanford CS224w: Machine Learning with Graphs",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS224w/",
      "course_urls": [
        "http://web.stanford.edu/class/cs224w/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "CS224w",
          "name": "cs224w-f26-templates",
          "language": "py",
          "version": "Autumn 2026-27 HW1-HW3 官方 ZIP，内容待检查，非GitHub fork",
          "evidence": "https://web.stanford.edu/class/cs224w/",
          "archives": [
            {
              "directory": "hw1",
              "url": "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1_template.zip",
              "sha256": "e686ea75b4a1ecaf4d0ce31af1f5c385a91c468ebcb6f7f8a765d610e5eca93e",
              "bytes": 1236053
            },
            {
              "directory": "hw2",
              "url": "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW2_template.zip",
              "sha256": "3bf5c67dc17305ed7be7fefecb53c792f22598f14ea68d35bb74f504855734b9",
              "bytes": 157038
            },
            {
              "directory": "hw3",
              "url": "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW3_template.zip",
              "sha256": "07c36164a0afceaa715e119f800f7bbe85ea1ef070e075a3a51ca0f6ffdb6898",
              "bytes": 268836
            }
          ],
          "repository": "edidada/cs224w-f26-templates",
          "publication_kind": "official-archive-import",
          "fork": "https://github.com/edidada/cs224w-f26-templates",
          "local_path": "D:\\develops\\git\\github\\py\\cs224w-f26-templates",
          "work_branch": "edidada/cs224w-f26-templates-labs",
          "local_commit": "1293077cd2a36018d53d033d473ebd7654ffa08f",
          "verified_at": "2026-11-02",
          "checkout_status": "已导入官方发行包并建立实验分支",
          "labs_status": "未实现；仅导入官方 starter",
          "source_kind": "written-homework-templates-not-code-labs"
        }
      ],
      "status": "待核实最新期次",
      "labs_status": "已导入HW1-HW3书面题模板；Colab编程实验另需核实，未完成",
      "verified_at": null,
      "csdiy_source_path": "docs/深度学习/CS224w.md",
      "csdiy_source_blob": "53d83eaa1d72daa9c33821e63efce75b8c88803f",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://web.stanford.edu/class/cs224w/",
        "https://www.youtube.com/watch?v=JAB_plj2rbA"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/cs224w/",
          "resolved_url": "https://web.stanford.edu/class/cs224w/",
          "http_status": 200,
          "title": "CS224W | Home",
          "github_links": [],
          "downloadable_code": [
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1_template.zip",
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW2_template.zip",
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW3_template.zip"
          ],
          "lab_pages": [
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1.pdf",
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1_template.zip",
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW2.pdf",
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW2_template.zip",
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW3.pdf",
            "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW3_template.zip",
            "https://web.stanford.edu/class/cs224w/projects.html"
          ]
        },
        {
          "url": "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1.pdf",
          "resolved_url": "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        },
        {
          "url": "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1_template.zip",
          "resolved_url": "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1_template.zip",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/cs224w/",
        "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1.pdf",
        "https://web.stanford.edu/class/cs224w/homework/CS224W_Aut2627_HW1_template.zip"
      ]
    },
    {
      "id": "CS285",
      "title": "UCB CS285: Deep Reinforcement Learning",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E5%AD%A6%E4%B9%A0/CS285/",
      "course_urls": [
        "http://rail.eecs.berkeley.edu/deeprlcourse/"
      ],
      "candidate_repositories": [
        "berkeleydeeprlcourse/homework"
      ],
      "verified_repositories": [
        {
          "course": "CS285",
          "repository": "berkeleydeeprlcourse/homework_spring2026",
          "fork_name": "cs285-spring2026",
          "version": "Spring 2026 官方作业",
          "evidence": "https://github.com/berkeleydeeprlcourse",
          "language": "py",
          "source_commit": "59e40fc035374fd9b29195a4c3bef02690b515b5",
          "source_branch": "main",
          "source_pushed_at": "2026-05-04T05:09:24Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/cs285-spring2026",
          "local_path": "D:\\develops\\git\\github\\py\\cs285-spring2026",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/cs285-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "59e40fc035374fd9b29195a4c3bef02690b515b5"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/深度学习/CS285.md",
      "csdiy_source_blob": "435ed15a3c3ae85485a48512da2e86db04854438",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://rail.eecs.berkeley.edu/deeprlcourse/",
        "https://www.youtube.com/playlist?list=PL_iWQOsE6TfX7MaC6C3HcdOf1g337dlC9"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://rail.eecs.berkeley.edu/deeprlcourse/",
          "resolved_url": "https://rail.eecs.berkeley.edu/deeprlcourse/",
          "http_status": 200,
          "title": "CS 185/285",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw1.pdf",
            "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw2.pdf",
            "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw3.pdf",
            "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw4.pdf",
            "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf"
          ]
        },
        {
          "url": "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw1.pdf",
          "resolved_url": "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw1.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        },
        {
          "url": "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw2.pdf",
          "resolved_url": "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw2.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://rail.eecs.berkeley.edu/deeprlcourse/",
        "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw1.pdf",
        "https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw2.pdf"
      ]
    },
    {
      "id": "MIT6.S184",
      "title": "MIT 6.S184: Generative AI with Stochastic Differential Equations",
      "csdiy": "https://csdiy.wiki/%E6%B7%B1%E5%BA%A6%E7%94%9F%E6%88%90%E6%A8%A1%E5%9E%8B/MIT6.S184/",
      "course_urls": [
        "https://diffusion.csail.mit.edu/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [
        {
          "course": "MIT6.S184",
          "repository": "eje24/iap-diffusion-labs",
          "fork_name": "mit-6s184-diffusion-labs",
          "version": "IAP 2026，官方 2026 分支",
          "evidence": "https://diffusion.csail.mit.edu/",
          "language": "py",
          "branch": "2026",
          "source_commit": "0a9f2e35fae086510d9d507f024abdcf4511ec74",
          "source_branch": "2026",
          "source_pushed_at": "2026-03-16T01:35:36Z",
          "verified_at": "2026-11-02",
          "fork": "https://github.com/edidada/mit-6s184-diffusion-labs",
          "local_path": "D:\\develops\\git\\github\\py\\mit-6s184-diffusion-labs",
          "labs_status": "未实现；仅建立源码工作区",
          "work_branch": "edidada/mit6-s184-labs",
          "checkout_status": "已克隆并建立实验分支",
          "local_commit": "0a9f2e35fae086510d9d507f024abdcf4511ec74"
        }
      ],
      "status": "公开源码已核实；期次以各仓库说明为准",
      "labs_status": "未开始",
      "verified_at": "2026-11-02",
      "csdiy_source_path": "docs/深度生成模型/MIT6.S184.md",
      "csdiy_source_blob": "b4578285d6a84cc795d9583976603850aca8d4d3",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://arxiv.org/abs/2506.02070",
        "https://diffusion.csail.mit.edu/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://diffusion.csail.mit.edu/",
          "resolved_url": "https://diffusion.csail.mit.edu/",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://diffusion.csail.mit.edu/"
      ]
    },
    {
      "id": "CMU10-708",
      "title": "CMU 10-708: Probabilistic Graphical Models",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/CMU10-708/",
      "course_urls": [
        "https://sailinglab.github.io/pgm-spring-2019/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/机器学习进阶/CMU10-708.md",
      "csdiy_source_blob": "d30ef773a7d0d20b736b1e2fb446f80443f8e10d",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://sailinglab.github.io/pgm-spring-2019/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://andrejristeski.github.io/10708S26/",
          "resolved_url": "https://andrejristeski.github.io/10708S26/",
          "http_status": 200,
          "title": "10708 Spring 2026 : Probabilistic Graphical Models",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://andrejristeski.github.io/10708S26/"
      ],
      "additional_source_audit": [
        {
          "url": "https://andrejristeski.github.io/10708S26/",
          "resolved_url": "https://andrejristeski.github.io/10708S26/",
          "http_status": 200,
          "title": "10708 Spring 2026 : Probabilistic Graphical Models",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "repository_note": "Spring2026官网说明作业通过Piazza发布，包含书面及Python编程部分；未确认匿名可用starter。保留论坛发放渠道，不把讲义当实验仓库。",
      "source_resolution": {
        "status": "identified-course-forum-distribution",
        "evidence": "https://andrejristeski.github.io/10708S26/",
        "verified_at": "2026-11-02"
      }
    },
    {
      "id": "STAT8201",
      "title": "Columbia STAT 8201: Deep Generative Models",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/STAT8201/",
      "course_urls": [
        "http://stat.columbia.edu/~cunningham/teaching/GR8201/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/机器学习进阶/STAT8201.md",
      "csdiy_source_blob": "f44aabb130522c0aafbb821833b103b9fd645f6b",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://stat.columbia.edu/~cunningham/teaching/GR8201/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://stat.columbia.edu/~cunningham/teaching/GR8201/",
          "error": "HTTP Error 403: Forbidden"
        }
      ],
      "reviewed_course_urls": [
        "https://stat.columbia.edu/~cunningham/teaching/GR8201/",
        "https://www.columbia.edu/~skk2175/courses.html",
        "https://raw.githubusercontent.com/nignatiadis/nignatiadis.github.io/release/teaching.md"
      ],
      "additional_source_audit": [
        {
          "url": "https://stat.columbia.edu/~cunningham/teaching/GR8201/",
          "error": "HTTP Error 403: Forbidden"
        }
      ],
      "repository_note": "原Cunningham GR8201课程URL当前返回404，尚未取得该Deep Generative Models版本的独立starter。GR8201为可变主题课号：其他教师2023课程包括Empirical Bayes、Nonparametric Theory，不能只按同一编号把这些不同主题替换进来。社区自学实现不冒充官方当期框架。",
      "source_resolution": {
        "status": "unresolved-original-course-page-404-and-reused-course-number",
        "evidence": "https://stat.columbia.edu/~cunningham/teaching/GR8201/",
        "verified_at": "2026-11-03"
      }
    },
    {
      "id": "STA4273",
      "title": "U Toronto STA 4273 Winter 2021: Minimizing Expectations",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/STA4273/",
      "course_urls": [
        "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/机器学习进阶/STA4273.md",
      "csdiy_source_blob": "9682104b95f76755ece726dda20ca0070e5bc839",
      "current_document_github_links": [],
      "current_document_urls": [
        "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/",
          "resolved_url": "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/",
          "http_status": 200,
          "title": "Minimizing Expectations",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/project.pdf"
          ]
        },
        {
          "url": "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/project.pdf",
          "resolved_url": "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/project.pdf",
          "http_status": 200,
          "title": "",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/"
      ],
      "additional_source_audit": [
        {
          "url": "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/",
          "resolved_url": "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/",
          "http_status": 200,
          "title": "Minimizing Expectations",
          "github_links": [],
          "downloadable_code": [],
          "lab_pages": [
            "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/project.pdf"
          ]
        }
      ],
      "source_resolution": {
        "status": "identified-seminar-presentation-and-project",
        "evidence": "https://www.cs.toronto.edu/~cmaddis/courses/sta4273_w21/",
        "verified_at": "2026-11-03"
      },
      "repository_note": "Winter2021官网明确为论文报告+代码notebook、项目proposal和final report。公开Colab为示范/学生报告材料，不是固定待填空starter；不能按常规逐Lab空框架处理。尚未完成论文复现和最终项目。",
      "version_note": "Winter2021公开研讨课，未确证更新同名期次"
    },
    {
      "id": "CS229M",
      "title": "Stanford STATS214 / CS229M: Machine Learning Theory",
      "csdiy": "https://csdiy.wiki/%E6%9C%BA%E5%99%A8%E5%AD%A6%E4%B9%A0%E8%BF%9B%E9%98%B6/CS229M/",
      "course_urls": [
        "http://web.stanford.edu/class/stats214/"
      ],
      "candidate_repositories": [],
      "verified_repositories": [],
      "status": "待核实最新期次",
      "labs_status": "未开始",
      "verified_at": null,
      "csdiy_source_path": "docs/机器学习进阶/CS229M.md",
      "csdiy_source_blob": "817f5196a34e76b6dd718cdcd5c1642d89465106",
      "current_document_github_links": [],
      "current_document_urls": [
        "http://web.stanford.edu/class/stats214/"
      ],
      "source_read_at": "2026-11-02",
      "official_page_audit": [
        {
          "url": "https://web.stanford.edu/class/stats214/",
          "resolved_url": "https://web.stanford.edu/class/stats214/",
          "http_status": 200,
          "title": "",
          "github_links": [
            "https://github.com/tengyuma/cs229m_notes/blob/main/master.pdf"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "reviewed_course_urls": [
        "https://web.stanford.edu/class/stats214/",
        "https://tselilschramm.org/mltheory/stats214-fall24.html",
        "https://www.tselilschramm.org/mltheory/syllabus-stats214-f24.pdf",
        "https://explorecourses.stanford.edu/search?academicYear=20262027&filter-catalognumber-stats=on&page=2&q=stats&view=catalog"
      ],
      "additional_source_audit": [
        {
          "url": "https://web.stanford.edu/class/stats214/",
          "resolved_url": "https://web.stanford.edu/class/stats214/",
          "http_status": 200,
          "title": "",
          "github_links": [
            "https://github.com/tengyuma/cs229m_notes/blob/main/master.pdf"
          ],
          "downloadable_code": [],
          "lab_pages": []
        }
      ],
      "repository_note": "2026–27 Stanford 官方课程目录将 STATS214/CS229M 标为最近开课 Autumn2024。已核对任课教师 Fall2024 网站及 syllabus：4份homework占50%，研究提案项目占50%，作业/答案/讲义经Canvas发放、Gradescope收取；它是证明型理论课，尚未取得当期公开独立实验starter，不把自学数值模拟仓库冒充官方实验。",
      "source_resolution": {
        "status": "identified-theory-homework-and-research-proposal-authenticated-distribution",
        "evidence": "https://www.tselilschramm.org/mltheory/syllabus-stats214-f24.pdf",
        "verified_at": "2026-11-03"
      }
    }
  ],
  "csdiy_source_commit": "2c591834a1e4101e2e7579dc7f49bdeb4a6153a2",
  "additional_projects": [
    {
      "id": "rCore-Tutorial-v3",
      "repository": "edidada/rCore-Tutorial-v3",
      "status": "复核既有ch2-ch7章节实现；非本轮新增；不与现行新版章节编号混淆",
      "report": "courses/lab-reports/rCore-Tutorial-v3.md",
      "results": [
        {
          "lab": "ch2-lab",
          "branch": "edidada/ch2-lab",
          "commit": "cec7a88cce7beaaf435a72cd5b769502b6860989",
          "run_url": "https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41290571202",
          "report": "https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch2-lab/reports/lab2.md"
        },
        {
          "lab": "ch3-lab",
          "branch": "edidada/ch3-lab",
          "commit": "ac610e3df58f0d340c051eecde1d10d9eaf3a347",
          "run_url": "https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41291049929",
          "report": "https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch3-lab/reports/lab3.md"
        },
        {
          "lab": "ch4-lab",
          "branch": "edidada/ch4-lab",
          "commit": "1b95433d17ffb807726c7941c64412f4a9fab740",
          "run_url": "https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41292526918",
          "report": "https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch4-lab/reports/lab4.md"
        },
        {
          "lab": "ch5-lab",
          "branch": "edidada/ch5-lab",
          "commit": "337cf7c50e14f3a988b051ee7805bfd948305b38",
          "run_url": "https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41292755466",
          "report": "https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch5-lab/reports/lab5.md"
        },
        {
          "lab": "ch6-lab",
          "branch": "edidada/ch6-lab",
          "commit": "919496a65d82f7c2516668bf3c6abd26e92699f9",
          "run_url": "https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41292969844",
          "report": "https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch6-lab/reports/lab6.md"
        },
        {
          "lab": "ch7-lab",
          "branch": "edidada/ch7-lab",
          "commit": "82bc685fc53fb95e22983725aa2b3e34db9cd508",
          "run_url": "https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41313427358",
          "report": "https://github.com/edidada/rCore-Tutorial-v3/blob/edidada/ch7-lab/reports/lab7.md"
        }
      ]
    },
    {
      "id": "cs224n_gpt",
      "repository": "edidada/cs224n_gpt",
      "status": "既有Part1/2实现与小样本CI成功；全量训练、消融与人工诗歌评价未完成",
      "report": "courses/lab-reports/cs224n-gpt.md",
      "results": [
        {
          "lab": "part-1",
          "commit": "bcf31386dc37d823dc6145812de7528569f8b55c",
          "run_url": "https://github.com/edidada/cs224n_gpt/actions/runs/41317823207",
          "report": "https://github.com/edidada/cs224n_gpt/blob/edidada/part-1/docs/labs.md",
          "status": "代码/数值/小样本链路验证通过；全量训练未完成"
        },
        {
          "lab": "part-2",
          "commit": "625aa2261b5f364d25c1dd7afc84c0f9d136cfed",
          "run_url": "https://github.com/edidada/cs224n_gpt/actions/runs/41317818289",
          "report": "https://github.com/edidada/cs224n_gpt/blob/edidada/part-2/docs/labs.md",
          "status": "代码/数值/小样本链路验证通过；全量训练未完成"
        }
      ]
    },
    {
      "id": "ECNU-Tiger26",
      "repository": "edidada/ecnu-tiger-compiler-26sp",
      "status": "ECNU26sp补充项目Lab1–4及Lab5-1独立分支/YAML已发布并通过公开Release检查；Lab5-1含77项逃逸/帧/IR检查，非原生后端验收；Lab5-2/6未完成，非SJTU当前starter",
      "report": "courses/lab-reports/ECNU-Tiger26.md",
      "results": [
        {
          "lab": "lab1",
          "branch": "edidada/lab1",
          "commit": "321ff89a49ca0eeae23f91dc47bc59406a2c18cf",
          "run_url": "https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877685",
          "report": "https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab1/reports/lab1.md",
          "status": "public Release checks passed; no private grader claim",
          "evidence": "courses/lab-reports/ECNU-Tiger26-Lab1-results.json"
        },
        {
          "lab": "lab2",
          "branch": "edidada/lab2",
          "commit": "92d9910d9a77a84e67de379f9059e3e17b0a5e16",
          "run_url": "https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877687",
          "report": "https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab2/reports/lab2.md",
          "status": "public Release checks passed; no private grader claim",
          "evidence": "courses/lab-reports/ECNU-Tiger26-Lab2-results.json"
        },
        {
          "lab": "lab3",
          "branch": "edidada/lab3",
          "commit": "653adeaad4af84f401c5b57558358b27d75edd04",
          "run_url": "https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877395",
          "report": "https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab3/reports/lab3.md",
          "status": "public Release checks passed; no private grader claim",
          "evidence": "courses/lab-reports/ECNU-Tiger26-Lab3-results.json"
        },
        {
          "lab": "lab4",
          "branch": "edidada/lab4",
          "commit": "80fdfe2c03fd199274e6bfddc13390e165053cc9",
          "run_url": "https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42336877991",
          "report": "https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab4/reports/lab4.md",
          "status": "public Release checks passed; no private grader claim",
          "evidence": "courses/lab-reports/ECNU-Tiger26-Lab4-results.json"
        },
        {
          "lab": "lab5-1",
          "branch": "edidada/lab5-1",
          "commit": "6f6bd440a590ccc8631c5ca51df03b15ee55408f",
          "run_url": "https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42380946883",
          "report": "https://github.com/edidada/ecnu-tiger-compiler-26sp/blob/edidada/lab5-1/reports/lab5-1.md",
          "status": "77/77 public Release checks: 17 official AST, 20 official output cases, 30 strict IR executions, 8 semantic rejections, frame layout and strict qsort boundary; explicit official qsort memory policy; no native/private grading claim",
          "evidence": "courses/lab-reports/ECNU-Tiger26-Lab5-1-results.json"
        }
      ]
    }
  ]
}
```
<!-- CATALOG_JSON_END -->

## 13. 完整远端只读快照

```json
{
  "edidada/caltech-cs122-nanodb-base": {
    "repository": {
      "nameWithOwner": "edidada/caltech-cs122-nanodb-base",
      "url": "https://github.com/edidada/caltech-cs122-nanodb-base",
      "isFork": false,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "366f2bbf4bb7a5e8658260c54c7981ac947d907e"
        }
      }
    },
    "latest_action": [
      {
        "id": 42366973078,
        "name": "CS122 Challenge2 query features",
        "head_branch": "edidada/challenge2",
        "head_sha": "f23fe69731297bdc6bf197f8ec31570301dd3573",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42366973078",
        "created_at": "2026-11-07T11:09:24Z",
        "updated_at": "2026-11-07T11:36:34Z"
      }
    ]
  },
  "edidada/cs110-legacy-starters": {
    "repository": {
      "nameWithOwner": "edidada/cs110-legacy-starters",
      "url": "https://github.com/edidada/cs110-legacy-starters",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "cfb8b5e6de0c64023e00e4599382c11c0339779f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs142-s23-starters": {
    "repository": {
      "nameWithOwner": "edidada/cs142-s23-starters",
      "url": "https://github.com/edidada/cs142-s23-starters",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "5599afe68cf308ac2238fcdbe06deec21f9bc7e7"
        }
      }
    },
    "latest_action": [
      {
        "id": 41469550117,
        "name": "CS142 Project2",
        "head_branch": "edidada/project2",
        "head_sha": "526c9425fb7f25104950cfb974d4c6f7b07e90ea",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/cs142-s23-starters/actions/runs/41469550117",
        "created_at": "2026-11-02T15:14:00Z",
        "updated_at": "2026-11-02T15:14:14Z"
      }
    ]
  },
  "edidada/cs144-imp": {
    "repository": {
      "nameWithOwner": "edidada/cs144-imp",
      "url": "https://github.com/edidada/cs144-imp",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs149-asst1": {
    "repository": {
      "nameWithOwner": "edidada/cs149-asst1",
      "url": "https://github.com/edidada/cs149-asst1",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "05e602d3445123eab76ae1d0f81c370c34441e13"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs149-asst2": {
    "repository": {
      "nameWithOwner": "edidada/cs149-asst2",
      "url": "https://github.com/edidada/cs149-asst2",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "e2dfbb7b88144fd9e09dc4fdd9e16cd3afa367cf"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs149-asst3": {
    "repository": {
      "nameWithOwner": "edidada/cs149-asst3",
      "url": "https://github.com/edidada/cs149-asst3",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "43bf47221f471ecd9e947ad26c6c658ecd2a2130"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs149-asst4-trainium2": {
    "repository": {
      "nameWithOwner": "edidada/cs149-asst4-trainium2",
      "url": "https://github.com/edidada/cs149-asst4-trainium2",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "67a1f8bf24db0f12e8b95aaf13758b512d5e4b7d"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs149-asst5-kernels": {
    "repository": {
      "nameWithOwner": "edidada/cs149-asst5-kernels",
      "url": "https://github.com/edidada/cs149-asst5-kernels",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "4ad471ed37259c2ece30633fbb1af65d9279bc1a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs161-project2": {
    "repository": {
      "nameWithOwner": "edidada/cs161-project2",
      "url": "https://github.com/edidada/cs161-project2",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "496cb8fb5977e1c29dd444c707115ea86c3591a2"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs162-homework": {
    "repository": {
      "nameWithOwner": "edidada/cs162-homework",
      "url": "https://github.com/edidada/cs162-homework",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "29e02c39bd3ee6a11db4e5c1bf57e20b2d096194"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs162-pintos": {
    "repository": {
      "nameWithOwner": "edidada/cs162-pintos",
      "url": "https://github.com/edidada/cs162-pintos",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "8baa8f6f9f5e3071b51b28c1a81f80150128af56"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs168-routing": {
    "repository": {
      "nameWithOwner": "edidada/cs168-routing",
      "url": "https://github.com/edidada/cs168-routing",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "805f5ff89e349f7e87719698feb1e23860ba41c8"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs168-traceroute": {
    "repository": {
      "nameWithOwner": "edidada/cs168-traceroute",
      "url": "https://github.com/edidada/cs168-traceroute",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "cc5b943cd4688063e65572a9518c873b5c03e84f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs168-transport": {
    "repository": {
      "nameWithOwner": "edidada/cs168-transport",
      "url": "https://github.com/edidada/cs168-transport",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "c8ee8c3c5975492e8e40350c446d8d1bca01c46f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-activerecord-practice": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-activerecord-practice",
      "url": "https://github.com/edidada/cs169-hw-activerecord-practice",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "d0c11bc6ff46198b5aa7727d91cea0d614dd7c92"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-agile-iterations": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-agile-iterations",
      "url": "https://github.com/edidada/cs169-hw-agile-iterations",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "d7099192cddf98b49cb3d54b76678f3c94e3a046"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-bdd-cucumber": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-bdd-cucumber",
      "url": "https://github.com/edidada/cs169-hw-bdd-cucumber",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "3ce09623d15f6e034469ef6c7321c518b7615bbf"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-bdd-new-feature": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-bdd-new-feature",
      "url": "https://github.com/edidada/cs169-hw-bdd-new-feature",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "276700938a777c6e3f8f99c5ef5a0f148b0a9819"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-http-intro": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-http-intro",
      "url": "https://github.com/edidada/cs169-hw-http-intro",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "4c3dcb7c426e7a7feec57d53562d6c31da84d59a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-rails-intro": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-rails-intro",
      "url": "https://github.com/edidada/cs169-hw-rails-intro",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "ea2b3917ae610de5f0d92ee0601e78f1b1141646"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-rspec-rails-intro": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-rspec-rails-intro",
      "url": "https://github.com/edidada/cs169-hw-rspec-rails-intro",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "b7a7e309af476f558a5f1e25edeaf013e02721df"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-ruby-intro": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-ruby-intro",
      "url": "https://github.com/edidada/cs169-hw-ruby-intro",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "fbccbea61a4324d15f92ccf193e8ee8345ad93fa"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs169-hw-sinatra-saas-wordguesser": {
    "repository": {
      "nameWithOwner": "edidada/cs169-hw-sinatra-saas-wordguesser",
      "url": "https://github.com/edidada/cs169-hw-sinatra-saas-wordguesser",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "d79acdb98f30af63e2592b3f1eaa29b502853302"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs170-fa26-coding": {
    "repository": {
      "nameWithOwner": "edidada/cs170-fa26-coding",
      "url": "https://github.com/edidada/cs170-fa26-coding",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "6e58acaee90a6a325b8686ce5cedb35f2e6d6020"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs186-fa26-proj0": {
    "repository": {
      "nameWithOwner": "edidada/cs186-fa26-proj0",
      "url": "https://github.com/edidada/cs186-fa26-proj0",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "63c9c1bee338f41c5f077a5a9b09bad1234cf10d"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs186-fa26-proj1": {
    "repository": {
      "nameWithOwner": "edidada/cs186-fa26-proj1",
      "url": "https://github.com/edidada/cs186-fa26-proj1",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "4e0bd7ef475cdeb58ea18ce4e623ddf88067717c"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs186-fa26-rookiedb": {
    "repository": {
      "nameWithOwner": "edidada/cs186-fa26-rookiedb",
      "url": "https://github.com/edidada/cs186-fa26-rookiedb",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "dca2c0ad022da280118a6e58bbf3a38d28e3d18f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs188-fa26": {
    "repository": {
      "nameWithOwner": "edidada/cs188-fa26",
      "url": "https://github.com/edidada/cs188-fa26",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "fd1318089fa62fdd8638e7524061609df12e9698"
        }
      }
    },
    "latest_action": [
      {
        "id": 41465671737,
        "name": "CS188 Fall 2026 Project 5",
        "head_branch": "edidada/proj5",
        "head_sha": "37bae83b1c7597c4bb0397e382568263e62c2c21",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/cs188-fa26/actions/runs/41465671737",
        "created_at": "2026-11-02T14:49:51Z",
        "updated_at": "2026-11-02T14:51:33Z"
      }
    ]
  },
  "edidada/cs189-fa26": {
    "repository": {
      "nameWithOwner": "edidada/cs189-fa26",
      "url": "https://github.com/edidada/cs189-fa26",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "235cc19447ee876eaf0353b0c24c9ce574978d44"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs224n-w26": {
    "repository": {
      "nameWithOwner": "edidada/cs224n-w26",
      "url": "https://github.com/edidada/cs224n-w26",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "cf16c607e71e9b7eb159773ba951737d028e37af"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs224n_gpt": {
    "repository": {
      "nameWithOwner": "edidada/cs224n_gpt",
      "url": "https://github.com/edidada/cs224n_gpt",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "306e163a0430dcc26697debebeefedffdd016bc7"
        }
      }
    },
    "latest_action": [
      {
        "id": 41317823207,
        "name": "Lab Part 1 - GPT2 implementation",
        "head_branch": "edidada/part-1",
        "head_sha": "bcf31386dc37d823dc6145812de7528569f8b55c",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/cs224n_gpt/actions/runs/41317823207",
        "created_at": "2026-11-01T14:46:14Z",
        "updated_at": "2026-11-01T14:47:12Z"
      }
    ]
  },
  "edidada/cs224w-f26-templates": {
    "repository": {
      "nameWithOwner": "edidada/cs224w-f26-templates",
      "url": "https://github.com/edidada/cs224w-f26-templates",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "1293077cd2a36018d53d033d473ebd7654ffa08f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs231n-2026": {
    "repository": {
      "nameWithOwner": "edidada/cs231n-2026",
      "url": "https://github.com/edidada/cs231n-2026",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "8a8ab5b2cfcc9667495390abb110f50d20987a5d"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs242-f19-assignments": {
    "repository": {
      "nameWithOwner": "edidada/cs242-f19-assignments",
      "url": "https://github.com/edidada/cs242-f19-assignments",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "97ac450ca8a171b25d4c47cfc54457155e287416"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs285-spring2026": {
    "repository": {
      "nameWithOwner": "edidada/cs285-spring2026",
      "url": "https://github.com/edidada/cs285-spring2026",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "59e40fc035374fd9b29195a4c3bef02690b515b5"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs346-redbase": {
    "repository": {
      "nameWithOwner": "edidada/cs346-redbase",
      "url": "https://github.com/edidada/cs346-redbase",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs50ai-projects": {
    "repository": {
      "nameWithOwner": "edidada/cs50ai-projects",
      "url": "https://github.com/edidada/cs50ai-projects",
      "isFork": true,
      "defaultBranchRef": {
        "name": "2020/spring",
        "target": {
          "oid": "ed1860abe631a4d47959fc408303b1b0c8d4f829"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw0": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw0",
      "url": "https://github.com/edidada/cs571-s26-hw0",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "44abc5f8f99b61765c1331cf85038e7b4790a980"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw1": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw1",
      "url": "https://github.com/edidada/cs571-s26-hw1",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "8579be1a3e194c24c9b316fffdf621f77caecea7"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw10": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw10",
      "url": "https://github.com/edidada/cs571-s26-hw10",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "e150dff648337f4a72313b5b23b929e915890f55"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw11": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw11",
      "url": "https://github.com/edidada/cs571-s26-hw11",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "b4f8587cb3c23738aea91c70ecbb76155d06116a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw2": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw2",
      "url": "https://github.com/edidada/cs571-s26-hw2",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "0ba449979dae22f242e890450e1dd02d9ace8439"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw3": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw3",
      "url": "https://github.com/edidada/cs571-s26-hw3",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "b3c64dd65b1272b27398004f01e9dcaa64ee15fc"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw4": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw4",
      "url": "https://github.com/edidada/cs571-s26-hw4",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "bba8c9f62f2ae2278a2776aa27812908751af1f7"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw5": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw5",
      "url": "https://github.com/edidada/cs571-s26-hw5",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "264f607707ee0c23f35a62dc7619f4ad7ae4d241"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw6": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw6",
      "url": "https://github.com/edidada/cs571-s26-hw6",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "93e95fe5ba36c5a01e0402e4ffb62254b6f027d4"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw7": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw7",
      "url": "https://github.com/edidada/cs571-s26-hw7",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "433f8b498013c49347b74b22c9ff52af43787d0a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw8": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw8",
      "url": "https://github.com/edidada/cs571-s26-hw8",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "5cd10d1097453d3696a2016593a073885faf4250"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs571-s26-hw9": {
    "repository": {
      "nameWithOwner": "edidada/cs571-s26-hw9",
      "url": "https://github.com/edidada/cs571-s26-hw9",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "308b2e8dbc222293faaab4152ca9e23bcc06f6d8"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs61b-fa26": {
    "repository": {
      "nameWithOwner": "edidada/cs61b-fa26",
      "url": "https://github.com/edidada/cs61b-fa26",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "b428f862f54f2a52b8aa48285a0b018e6bc21ac2"
        }
      }
    },
    "latest_action": [
      {
        "id": 41443114382,
        "name": "CS61B Project 1",
        "head_branch": "edidada/proj1",
        "head_sha": "ee62670ca4d1fa4b6bf32e8b545ae6df0e0909f9",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/cs61b-fa26/actions/runs/41443114382",
        "created_at": "2026-11-02T12:14:53Z",
        "updated_at": "2026-11-02T12:15:41Z"
      }
    ]
  },
  "edidada/cs61c-fa26-labs": {
    "repository": {
      "nameWithOwner": "edidada/cs61c-fa26-labs",
      "url": "https://github.com/edidada/cs61c-fa26-labs",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "ae05a0313aad04ed688bb4fbd1aa7df3b8b38132"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs61c-fa26-proj1": {
    "repository": {
      "nameWithOwner": "edidada/cs61c-fa26-proj1",
      "url": "https://github.com/edidada/cs61c-fa26-proj1",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "83024ffe49b8ecf1f76ed2ec2c5db7d6fea5b88c"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs61c-fa26-proj2": {
    "repository": {
      "nameWithOwner": "edidada/cs61c-fa26-proj2",
      "url": "https://github.com/edidada/cs61c-fa26-proj2",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "0e085da662f7d9296bd900749aa54e2a16723fb6"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cs61c-fa26-proj3": {
    "repository": {
      "nameWithOwner": "edidada/cs61c-fa26-proj3",
      "url": "https://github.com/edidada/cs61c-fa26-proj3",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "bfa1b947d2012229c93d3702d691987112730783"
        }
      }
    },
    "latest_action": []
  },
  "edidada/csapp-student-handouts": {
    "repository": {
      "nameWithOwner": "edidada/csapp-student-handouts",
      "url": "https://github.com/edidada/csapp-student-handouts",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "806b895a35bed94853a69ae290f7dd024b5d4fd3"
        }
      }
    },
    "latest_action": [
      {
        "id": 41450654812,
        "name": "CSAPP Cache Lab",
        "head_branch": "edidada/cachelab",
        "head_sha": "d673fa50ad75b3b282b5326e788a526d307ef09f",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/csapp-student-handouts/actions/runs/41450654812",
        "created_at": "2026-11-02T13:10:17Z",
        "updated_at": "2026-11-02T13:10:53Z"
      }
    ]
  },
  "edidada/csdiy-bustub": {
    "repository": {
      "nameWithOwner": "edidada/csdiy-bustub",
      "url": "https://github.com/edidada/csdiy-bustub",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "c0a5431985287e258a6f25f53d822f0d0d2e63e8"
        }
      }
    },
    "latest_action": []
  },
  "edidada/csdiy-noisepage-pilot": {
    "repository": {
      "nameWithOwner": "edidada/csdiy-noisepage-pilot",
      "url": "https://github.com/edidada/csdiy-noisepage-pilot",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "0be6b9b52fe4fdddd1ff5cfd9cd13b04a37c348f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/csdiy-scotty3d": {
    "repository": {
      "nameWithOwner": "edidada/csdiy-scotty3d",
      "url": "https://github.com/edidada/csdiy-scotty3d",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "2ec857968ce43e6e0330762aa72b1e53779ed4bb"
        }
      }
    },
    "latest_action": []
  },
  "edidada/csdiy-tai-e": {
    "repository": {
      "nameWithOwner": "edidada/csdiy-tai-e",
      "url": "https://github.com/edidada/csdiy-tai-e",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "407994d1efae8d31d844791057bb071b43693438"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cse234-w25-pa": {
    "repository": {
      "nameWithOwner": "edidada/cse234-w25-pa",
      "url": "https://github.com/edidada/cse234-w25-pa",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "f2637b92c8e87f2b58cdf7cff97324429c4395cd"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cse365-dojo": {
    "repository": {
      "nameWithOwner": "edidada/cse365-dojo",
      "url": "https://github.com/edidada/cse365-dojo",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "1f642bdc572a7a478652aec661e5ddadb3e4f89e"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cse466-program-security": {
    "repository": {
      "nameWithOwner": "edidada/cse466-program-security",
      "url": "https://github.com/edidada/cse466-program-security",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "f542d4d9df29517ba9cfce7985c8109055488114"
        }
      }
    },
    "latest_action": []
  },
  "edidada/cse466-system-security": {
    "repository": {
      "nameWithOwner": "edidada/cse466-system-security",
      "url": "https://github.com/edidada/cse466-system-security",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "742c00a0271cb9d9f8479bbce31977b6e2672baa"
        }
      }
    },
    "latest_action": []
  },
  "edidada/data100-fa26": {
    "repository": {
      "nameWithOwner": "edidada/data100-fa26",
      "url": "https://github.com/edidada/data100-fa26",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "492dcad6956b05a2b75fe15a217963d0f6237a3d"
        }
      }
    },
    "latest_action": []
  },
  "edidada/dlsys-hw0": {
    "repository": {
      "nameWithOwner": "edidada/dlsys-hw0",
      "url": "https://github.com/edidada/dlsys-hw0",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "64862053e2d82ca465307a76b25ef0bd30dd08fb"
        }
      }
    },
    "latest_action": []
  },
  "edidada/dlsys-hw1": {
    "repository": {
      "nameWithOwner": "edidada/dlsys-hw1",
      "url": "https://github.com/edidada/dlsys-hw1",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "aef53fc0a64652fb280a392d9194ee70d14d093a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/dlsys-hw2": {
    "repository": {
      "nameWithOwner": "edidada/dlsys-hw2",
      "url": "https://github.com/edidada/dlsys-hw2",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "efd456b97e22fd3ce49d338bad1249a104147816"
        }
      }
    },
    "latest_action": []
  },
  "edidada/dlsys-hw3": {
    "repository": {
      "nameWithOwner": "edidada/dlsys-hw3",
      "url": "https://github.com/edidada/dlsys-hw3",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "b8e8825b983e7f0ef494d978a1e272406b482b72"
        }
      }
    },
    "latest_action": []
  },
  "edidada/dlsys-hw4": {
    "repository": {
      "nameWithOwner": "edidada/dlsys-hw4",
      "url": "https://github.com/edidada/dlsys-hw4",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "f12d0b734e3663c8ceb63c4ade615bfd9e9f87af"
        }
      }
    },
    "latest_action": []
  },
  "edidada/ecnu-tiger-compiler-26sp": {
    "repository": {
      "nameWithOwner": "edidada/ecnu-tiger-compiler-26sp",
      "url": "https://github.com/edidada/ecnu-tiger-compiler-26sp",
      "isFork": false,
      "defaultBranchRef": {
        "name": "lab1",
        "target": {
          "oid": "38daecedcbabd9fcde2e66d6f464bfc91aac8ec6"
        }
      }
    },
    "latest_action": [
      {
        "id": 42423551604,
        "name": "Tiger Lab5-2 instruction selection",
        "head_branch": "edidada/lab5-2",
        "head_sha": "1e3ebb152c70c1fc8c92e664486557841c2ade6d",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/ecnu-tiger-compiler-26sp/actions/runs/42423551604",
        "created_at": "2026-11-07T23:04:35Z",
        "updated_at": "2026-11-07T23:05:07Z"
      }
    ]
  },
  "edidada/eth-ca-f26": {
    "repository": {
      "nameWithOwner": "edidada/eth-ca-f26",
      "url": "https://github.com/edidada/eth-ca-f26",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "5d1ecc2fee2fc723fd2cda53390654cfeb6da9b8"
        }
      }
    },
    "latest_action": []
  },
  "edidada/eth-ddca-s26": {
    "repository": {
      "nameWithOwner": "edidada/eth-ddca-s26",
      "url": "https://github.com/edidada/eth-ddca-s26",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "11b93afb5cdd1a09b55f483dd739a2bda2e4a982"
        }
      }
    },
    "latest_action": [
      {
        "id": 41659226653,
        "name": "ETH DDCA Spring2026 Lab7 MIPS",
        "head_branch": "edidada/lab7-mips",
        "head_sha": "a71004ae2d5bddc56be7b8b2d85d924376c8eb55",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/eth-ddca-s26/actions/runs/41659226653",
        "created_at": "2026-11-03T14:59:48Z",
        "updated_at": "2026-11-03T15:01:36Z"
      }
    ]
  },
  "edidada/fullstack-routed-anecdotes": {
    "repository": {
      "nameWithOwner": "edidada/fullstack-routed-anecdotes",
      "url": "https://github.com/edidada/fullstack-routed-anecdotes",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "cd4b46748ee2aff75fe7bbba6c5937be142a72e3"
        }
      }
    },
    "latest_action": []
  },
  "edidada/games101-official-starters": {
    "repository": {
      "nameWithOwner": "edidada/games101-official-starters",
      "url": "https://github.com/edidada/games101-official-starters",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "9d8f389aaab7217ac7cc78aec3409576b984f279"
        }
      }
    },
    "latest_action": [
      {
        "id": 41468846700,
        "name": "GAMES101 HW0",
        "head_branch": "edidada/hw0",
        "head_sha": "1b49a664f9066ebc1c3db2e0673396d1af2086d8",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/games101-official-starters/actions/runs/41468846700",
        "created_at": "2026-11-02T15:09:43Z",
        "updated_at": "2026-11-02T15:10:05Z"
      }
    ]
  },
  "edidada/games103-official": {
    "repository": {
      "nameWithOwner": "edidada/games103-official",
      "url": "https://github.com/edidada/games103-official",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "a4e7e8a586568149cc75be1fc36baa8f216106ad"
        }
      }
    },
    "latest_action": []
  },
  "edidada/games202-official-starters": {
    "repository": {
      "nameWithOwner": "edidada/games202-official-starters",
      "url": "https://github.com/edidada/games202-official-starters",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "127ee7962255bfb6108440e8ad5c48993b2e9cda"
        }
      }
    },
    "latest_action": [
      {
        "id": 41642263255,
        "name": "GAMES202 HW0",
        "head_branch": "edidada/hw0",
        "head_sha": "1885d5f646c84630b78c00ebb724ae8016a918e6",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/games202-official-starters/actions/runs/41642263255",
        "created_at": "2026-11-03T13:12:23Z",
        "updated_at": "2026-11-03T13:13:22Z"
      }
    ]
  },
  "edidada/hit-oslab-starter": {
    "repository": {
      "nameWithOwner": "edidada/hit-oslab-starter",
      "url": "https://github.com/edidada/hit-oslab-starter",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "f604b8ee5fe416b180d37185c13498343465d55a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/kaist-cs420": {
    "repository": {
      "nameWithOwner": "edidada/kaist-cs420",
      "url": "https://github.com/edidada/kaist-cs420",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "13bf5c78363c3579191fd713cbacd3d31e1671b5"
        }
      }
    },
    "latest_action": []
  },
  "edidada/kaist-kecc": {
    "repository": {
      "nameWithOwner": "edidada/kaist-kecc",
      "url": "https://github.com/edidada/kaist-kecc",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "1aa18bce300b40a213c540988a4c4234d73244cb"
        }
      }
    },
    "latest_action": []
  },
  "edidada/kurose-ross-official-labs": {
    "repository": {
      "nameWithOwner": "edidada/kurose-ross-official-labs",
      "url": "https://github.com/edidada/kurose-ross-official-labs",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "8ba07c6f7204e78580e307672a25c421bd73a1e3"
        }
      }
    },
    "latest_action": [
      {
        "id": 41641950074,
        "name": "Kurose Ross reliable transport alternating bit",
        "head_branch": "edidada/rdt-alternating-bit",
        "head_sha": "44cca367424f8c1172e5eb568679e3df2d5e7e87",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/kurose-ross-official-labs/actions/runs/41641950074",
        "created_at": "2026-11-03T13:10:16Z",
        "updated_at": "2026-11-03T13:10:32Z"
      }
    ]
  },
  "edidada/langnote": {
    "repository": {
      "nameWithOwner": "edidada/langnote",
      "url": "https://github.com/edidada/langnote",
      "isFork": false,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "87d036a4e2d9017702b2794c33050f0fd6f50621"
        }
      }
    },
    "latest_action": [
      {
        "id": 42390146100,
        "name": "courses-build",
        "head_branch": "master",
        "head_sha": "836af3f7b12dc3afbc561b050ae197d0b78d1337",
        "status": "completed",
        "conclusion": "failure",
        "html_url": "https://github.com/edidada/langnote/actions/runs/42390146100",
        "created_at": "2026-11-07T16:12:49Z",
        "updated_at": "2026-11-07T16:12:53Z"
      }
    ]
  },
  "edidada/mit-6006-s20": {
    "repository": {
      "nameWithOwner": "edidada/mit-6006-s20",
      "url": "https://github.com/edidada/mit-6006-s20",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "57548becb46993d5d4047041b7196ce1622a3ade"
        }
      }
    },
    "latest_action": [
      {
        "id": 41466999557,
        "name": "MIT 6.006 PS7 programming",
        "head_branch": "edidada/ps7-programming",
        "head_sha": "32571d7e64439e66f3b1af399c5ce0701efe06ca",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/mit-6006-s20/actions/runs/41466999557",
        "created_at": "2026-11-02T14:58:18Z",
        "updated_at": "2026-11-02T14:58:29Z"
      }
    ]
  },
  "edidada/mit-61600-labs": {
    "repository": {
      "nameWithOwner": "edidada/mit-61600-labs",
      "url": "https://github.com/edidada/mit-61600-labs",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "5fb58c67d0316ffdfcc2ea57b94487941f49f67a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-6566-lab-2026": {
    "repository": {
      "nameWithOwner": "edidada/mit-6566-lab-2026",
      "url": "https://github.com/edidada/mit-6566-lab-2026",
      "isFork": true,
      "defaultBranchRef": {
        "name": "lab1",
        "target": {
          "oid": "648886fdffe39f600af8a7d383e652d565491853"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-65840-labs-2026": {
    "repository": {
      "nameWithOwner": "edidada/mit-65840-labs-2026",
      "url": "https://github.com/edidada/mit-65840-labs-2026",
      "isFork": false,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "513cac0aef010750fc74688da8a395974a83cf7a"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-65940-f26-lab1": {
    "repository": {
      "nameWithOwner": "edidada/mit-65940-f26-lab1",
      "url": "https://github.com/edidada/mit-65940-f26-lab1",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "794daf83727b48623829120bbde5b0b6e3b18918"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-65940-f26-notebooks": {
    "repository": {
      "nameWithOwner": "edidada/mit-65940-f26-notebooks",
      "url": "https://github.com/edidada/mit-65940-f26-notebooks",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "6cc71789b982c8f21802c862df6f69936941c171"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-6s184-diffusion-labs": {
    "repository": {
      "nameWithOwner": "edidada/mit-6s184-diffusion-labs",
      "url": "https://github.com/edidada/mit-6s184-diffusion-labs",
      "isFork": true,
      "defaultBranchRef": {
        "name": "2026",
        "target": {
          "oid": "0a9f2e35fae086510d9d507f024abdcf4511ec74"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-weblab-catbook": {
    "repository": {
      "nameWithOwner": "edidada/mit-weblab-catbook",
      "url": "https://github.com/edidada/mit-weblab-catbook",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "2f62790ecc5feaf97600e94338ba3807982cdbd6"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-weblab-skeleton": {
    "repository": {
      "nameWithOwner": "edidada/mit-weblab-skeleton",
      "url": "https://github.com/edidada/mit-weblab-skeleton",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "89144b72ba5369da1edc5677eeb74dd4d7cec448"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mit-xv6-labs-2026": {
    "repository": {
      "nameWithOwner": "edidada/mit-xv6-labs-2026",
      "url": "https://github.com/edidada/mit-xv6-labs-2026",
      "isFork": false,
      "defaultBranchRef": {
        "name": "util",
        "target": {
          "oid": "8138d07d83441198b898e37d22840f5900cc0c32"
        }
      }
    },
    "latest_action": [
      {
        "id": 41451025891,
        "name": "MIT 6.1810 2026 util",
        "head_branch": "edidada/util",
        "head_sha": "2b3c62b1e516c437193af25588f78f270e7fb607",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/mit-xv6-labs-2026/actions/runs/41451025891",
        "created_at": "2026-11-02T13:12:51Z",
        "updated_at": "2026-11-02T13:13:55Z"
      }
    ]
  },
  "edidada/mlc-notebooks": {
    "repository": {
      "nameWithOwner": "edidada/mlc-notebooks",
      "url": "https://github.com/edidada/mlc-notebooks",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "ce3d8d3aff45a728ea6a50d4acd38ad75fef3749"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mlsys-assignment1": {
    "repository": {
      "nameWithOwner": "edidada/mlsys-assignment1",
      "url": "https://github.com/edidada/mlsys-assignment1",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "27a402e6cd6218a3c5272c78f32ad97a693d2171"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mlsys-assignment2": {
    "repository": {
      "nameWithOwner": "edidada/mlsys-assignment2",
      "url": "https://github.com/edidada/mlsys-assignment2",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "730507edb09afe78add4d9a8c1ca10009a141478"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mlsys-distributed-training": {
    "repository": {
      "nameWithOwner": "edidada/mlsys-distributed-training",
      "url": "https://github.com/edidada/mlsys-distributed-training",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "d83f14785b70628e494526a11892f52c7b4475d8"
        }
      }
    },
    "latest_action": []
  },
  "edidada/mlsys-tirx-gemm": {
    "repository": {
      "nameWithOwner": "edidada/mlsys-tirx-gemm",
      "url": "https://github.com/edidada/mlsys-tirx-gemm",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "e806610949b3efa8835704c85eaf15a8f446b14f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/nand2tetris-projects": {
    "repository": {
      "nameWithOwner": "edidada/nand2tetris-projects",
      "url": "https://github.com/edidada/nand2tetris-projects",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "5bd2184edfd4945ff8a28eb0b237c12cdbe9e498"
        }
      }
    },
    "latest_action": [
      {
        "id": 41472329094,
        "name": "Nand2Tetris Project 11",
        "head_branch": "edidada/project11",
        "head_sha": "8c7bdcac1ddcb96ade280375e6f4221ace25eb3e",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/nand2tetris-projects/actions/runs/41472329094",
        "created_at": "2026-11-02T15:30:55Z",
        "updated_at": "2026-11-02T15:31:22Z"
      }
    ]
  },
  "edidada/nju-os2026": {
    "repository": {
      "nameWithOwner": "edidada/nju-os2026",
      "url": "https://github.com/edidada/nju-os2026",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "debc17aaff8046ca32f02ccc046ecabedb74cbb5"
        }
      }
    },
    "latest_action": [
      {
        "id": 41451570757,
        "name": "NJU OS 2026 M1",
        "head_branch": "edidada/M1",
        "head_sha": "426cfb2b7ff52598bbf4863f8ca38e38587e18cb",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/nju-os2026/actions/runs/41451570757",
        "created_at": "2026-11-02T13:16:35Z",
        "updated_at": "2026-11-02T13:16:45Z"
      }
    ]
  },
  "edidada/nn-zero-to-hero": {
    "repository": {
      "nameWithOwner": "edidada/nn-zero-to-hero",
      "url": "https://github.com/edidada/nn-zero-to-hero",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "73c3fcc741f0ec104ca850b1fb0df90e7e8d4cde"
        }
      }
    },
    "latest_action": []
  },
  "edidada/ntu-ml-2026": {
    "repository": {
      "nameWithOwner": "edidada/ntu-ml-2026",
      "url": "https://github.com/edidada/ntu-ml-2026",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "6abb6efec0e60435e3d758a8dfa5afe15f1d3ce2"
        }
      }
    },
    "latest_action": []
  },
  "edidada/nyu-dlsp21": {
    "repository": {
      "nameWithOwner": "edidada/nyu-dlsp21",
      "url": "https://github.com/edidada/nyu-dlsp21",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "814e5a5382d3d414b6af02897ab7ea2a8842ccbb"
        }
      }
    },
    "latest_action": []
  },
  "edidada/pku-sa-2020": {
    "repository": {
      "nameWithOwner": "edidada/pku-sa-2020",
      "url": "https://github.com/edidada/pku-sa-2020",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "34c1b08514488eebdf8f8675939fa5a0c41ca655"
        }
      }
    },
    "latest_action": []
  },
  "edidada/pku-sysy-rust": {
    "repository": {
      "nameWithOwner": "edidada/pku-sysy-rust",
      "url": "https://github.com/edidada/pku-sysy-rust",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "17bb0febbbf83f4d15b3e6466d658bde88f223c4"
        }
      }
    },
    "latest_action": [
      {
        "id": 41455541555,
        "name": "PKU SysY Lv1 main",
        "head_branch": "edidada/lv1-main",
        "head_sha": "d9d9d40e4d69d728ae3d28fbc8a7dd17eb750595",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/pku-sysy-rust/actions/runs/41455541555",
        "created_at": "2026-11-02T13:44:12Z",
        "updated_at": "2026-11-02T13:45:06Z"
      }
    ]
  },
  "edidada/princeton-algorithms-starters": {
    "repository": {
      "nameWithOwner": "edidada/princeton-algorithms-starters",
      "url": "https://github.com/edidada/princeton-algorithms-starters",
      "isFork": false,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "57751bef77db4c2385b466623449824d5753fb5a"
        }
      }
    },
    "latest_action": [
      {
        "id": 41656932921,
        "name": "Princeton hello",
        "head_branch": "edidada/hello",
        "head_sha": "e3afe8628bd0cf29c87d900900a64534b31636de",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/princeton-algorithms-starters/actions/runs/41656932921",
        "created_at": "2026-11-03T14:46:03Z",
        "updated_at": "2026-11-03T14:47:58Z"
      }
    ]
  },
  "edidada/rCore-Tutorial-v3": {
    "repository": {
      "nameWithOwner": "edidada/rCore-Tutorial-v3",
      "url": "https://github.com/edidada/rCore-Tutorial-v3",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "c91bd3752b53ff48555aef4e3c7b8d5ddc8ee6e1"
        }
      }
    },
    "latest_action": [
      {
        "id": 41313887528,
        "name": "aggregate lab experiments",
        "head_branch": "edidada/lab",
        "head_sha": "4a7db159128a526825cf4d41fabd8f74b95e53c8",
        "status": "completed",
        "conclusion": "success",
        "html_url": "https://github.com/edidada/rCore-Tutorial-v3/actions/runs/41313887528",
        "created_at": "2026-11-01T13:59:14Z",
        "updated_at": "2026-11-01T14:01:34Z"
      }
    ]
  },
  "edidada/seed-labs": {
    "repository": {
      "nameWithOwner": "edidada/seed-labs",
      "url": "https://github.com/edidada/seed-labs",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "8422b931e8e6d9fa71980bdb8a9d525ed231863f"
        }
      }
    },
    "latest_action": []
  },
  "edidada/ustc-cg-2026": {
    "repository": {
      "nameWithOwner": "edidada/ustc-cg-2026",
      "url": "https://github.com/edidada/ustc-cg-2026",
      "isFork": true,
      "defaultBranchRef": {
        "name": "main",
        "target": {
          "oid": "504732e0764aaf3445670e6e578edc61ff9f08fa"
        }
      }
    },
    "latest_action": []
  },
  "edidada/ustc-compiler-warmup": {
    "repository": {
      "nameWithOwner": "edidada/ustc-compiler-warmup",
      "url": "https://github.com/edidada/ustc-compiler-warmup",
      "isFork": true,
      "defaultBranchRef": {
        "name": "master",
        "target": {
          "oid": "dc43033f02a3286254efed7c5237bf2d5b0ca68c"
        }
      }
    },
    "latest_action": []
  }
}
```

## 14. 统一脚本与配置完整内容

### scripts/csdiy/audit_pages.py

`````python
"""Read official course entrypoints and report live links; never equate HTML access with lab completion."""
import concurrent.futures
import json
import re
import urllib.error
import urllib.parse
import urllib.request
from html.parser import HTMLParser
from catalog import CATALOG, save

OVERRIDES = {
    'CS61B': ['https://fa26.datastructur.es/'],
    'CS61C': ['https://cs61c.org/fa26/'],
    'CS170': ['https://cs170.org/'],
    '6031': ['https://web.mit.edu/6.102/www/sp26/'],
    'CS162': ['https://cs162.org/'],
    'MIT6.S081': ['https://pdos.csail.mit.edu/6.828/2026/'],
    'MIT6.824': ['https://pdos.csail.mit.edu/6.5840/'],
    'CS161': ['https://fa26.cs161.org/'],
    'CS186': ['https://cs186berkeley.net/'],
    'NJUOS': ['https://jyywiki.cn/OS/2026/'],
    'MIT6.1600': ['https://61600-labs.csail.mit.edu/'],
    'CSE365': ['https://pwn.college/cse365-f2026/'],
    'CSE466': ['https://pwn.college/'],
    'CS144': ['https://cs144.github.io/'],
    '15445': ['https://15445.courses.cs.cmu.edu/fall2026/'],
    'Data100': ['https://ds100.org/fa26/'],
    'CS50AI': ['https://cs50.harvard.edu/ai/projects/'],
    'CS188': ['https://inst.eecs.berkeley.edu/~cs188/'],
    'CS189': ['https://eecs189.org/fa26/'],
    'CS231': ['https://cs231n.stanford.edu/assignments.html'],
    'CS224n': ['https://web.stanford.edu/class/cs224n/'],
    'CS224w': ['https://web.stanford.edu/class/cs224w/'],
    'CMU10-414': ['https://dlsyscourse.org/assignments/'],
    'MIT6-7960': ['https://deeplearning6-7960.github.io/'],
    'MIT6.S184': ['https://diffusion.csail.mit.edu/'],
    'CS148': ['https://web.stanford.edu/class/cs148/summer26/assignments.html'],
    'mitweb': ['https://webdevelopment.mit.edu/'],
    'CMU10-708': ['https://andrejristeski.github.io/10708S26/'],
    'USTC-Compilers': ['https://ustc-compiler.github.io/2026fall/'],
    'SJTU-Compilers': ['https://ipads.sjtu.edu.cn/courses/compilers/'],
}


class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []

    def handle_starttag(self, tag, attrs):
        if tag == 'a':
            self.links += [value for key, value in attrs if key == 'href' and value]


def read_page(url):
    if url.startswith('http://'):
        url = 'https://' + url[7:]
    request = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 (compatible; CourseSourceAudit/1.0)'})
    try:
        with urllib.request.urlopen(request, timeout=20) as response:
            raw = response.read(2_000_000)
            html = raw.decode(response.headers.get_content_charset() or 'utf-8', errors='replace')
            resolved = response.url
            parser = Links()
            parser.feed(html)
            links = sorted(set(urllib.parse.urljoin(resolved, x) for x in parser.links))
            title = re.search(r'<title[^>]*>(.*?)</title>', html, re.S | re.I)
            return dict(url=url, resolved_url=resolved, http_status=response.status,
                        title=re.sub(r'\s+', ' ', title.group(1)).strip() if title else '',
                        github_links=[x for x in links if x.startswith('https://github.com/')],
                        downloadable_code=[x for x in links if re.search(r'\.(?:zip|tar\.gz|tgz)(?:[?#]|$)', x)],
                        lab_pages=[x for x in links if urllib.parse.urlparse(x).netloc == urllib.parse.urlparse(resolved).netloc
                                   and re.search(r'/(?:labs?|assignments?|projects?|psets?|homeworks?)(?:[/._-]|$)', urllib.parse.urlparse(x).path, re.I)][:30])
    except Exception as exc:
        return dict(url=url, error=str(exc))


def audit(course):
    urls = OVERRIDES.get(course['id'], course['course_urls'][:1])
    pages = [read_page(url) for url in urls]
    if pages and 'error' not in pages[0]:
        followed = [u for u in pages[0]['lab_pages'] if u not in urls][:2]
        pages += [read_page(url) for url in followed]
    course['official_page_audit'] = pages
    course['reviewed_course_urls'] = [p['url'] for p in pages if 'error' not in p]
    return course


if __name__ == '__main__':
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
        data['courses'] = list(pool.map(audit, data['courses']))
    save(data)
    print(json.dumps({'courses': len(data['courses']), 'reachable': sum(bool(c['reviewed_course_urls']) for c in data['courses']),
                      'failed_entrypoints': [c['id'] for c in data['courses'] if not c['reviewed_course_urls']]}, ensure_ascii=False))

`````

### scripts/csdiy/bootstrap.py

`````python
"""Fork selected official sources and clone without altering existing worktrees."""
import concurrent.futures
import json
from datetime import date
import re
import subprocess
from pathlib import Path
from catalog import CATALOG, ROOT, save

WORKSPACE = Path('D:/develops/git/github')


def command(args, check=True):
    p = subprocess.run(args, capture_output=True, text=True, encoding='utf-8', errors='replace')
    if check and p.returncode:
        raise RuntimeError(' '.join(args[:4]) + ': ' + p.stderr[-1800:])
    return p


def api(endpoint, optional=False):
    p = command(['gh', 'api', endpoint], check=not optional)
    if p.returncode:
        if '404' in p.stderr:
            return None
        raise RuntimeError(p.stderr[-1000:])
    return json.loads(p.stdout)


def bootstrap(item):
    result = dict(item)
    try:
        if not re.fullmatch(r'[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+', item['repository']):
            raise ValueError('Invalid source repository')
        meta = api('repos/' + item['repository'])
        branch = item.get('branch', meta['default_branch'])
        head = api('repos/' + item['repository'] + '/commits/' + branch)['sha']
        result.update(source_commit=head, source_branch=branch, source_pushed_at=meta['pushed_at'], verified_at=date.today().isoformat())
        fork_name = item['fork_name']
        if not re.fullmatch(r'[A-Za-z0-9_.-]+', fork_name):
            raise ValueError('Invalid fork name')
        fork = api('repos/edidada/' + fork_name, optional=True)
        if fork is None:
            command(['gh', 'repo', 'fork', item['repository'], '--fork-name', fork_name, '--clone=false'])
            fork = api('repos/edidada/' + fork_name)
        if not fork.get('fork') or fork.get('parent', {}).get('full_name', '').lower() != meta['full_name'].lower():
            raise RuntimeError('Existing destination has a different parent; left unchanged')
        language = item['language']
        if language not in {'c', 'cpp', 'java', 'py', 'rust', 'js', 'go', 'verilog', 'asm', 'ruby', 'ocaml', 'scala', 'haskell', 'csharp'}:
            raise ValueError('Unknown language directory')
        dest = WORKSPACE / language / fork_name
        result.update(fork=fork['html_url'], local_path=str(dest), labs_status='未实现；仅建立源码工作区')
        print(json.dumps({'event': 'fork-ready', 'course': item['course'], 'repo': fork['full_name']}, ensure_ascii=False), flush=True)
        dest.parent.mkdir(exist_ok=True)
        if dest.exists():
            actual = command(['git', '-C', str(dest), 'remote', 'get-url', 'origin']).stdout.strip()
            if fork['full_name'].lower() not in actual.lower():
                raise RuntimeError('Local path has a different origin; left unchanged')
            result['checkout_status'] = '已有 checkout；未切换或修改工作区'
        else:
            command(['git', 'clone', '--depth', '1', '--branch', branch, 'https://github.com/' + fork['full_name'] + '.git', str(dest)])
            task_branch = 'edidada/' + re.sub(r'[^a-z0-9-]+', '-', item['course'].lower()).strip('-') + '-labs'
            command(['git', '-C', str(dest), 'checkout', '-b', task_branch])
            result.update(work_branch=task_branch, checkout_status='已克隆并建立实验分支')
        result['local_commit'] = command(['git', '-C', str(dest), 'rev-parse', 'HEAD']).stdout.strip()
        if result['local_commit'] != head:
            result['baseline_note'] = 'Fork/local HEAD differs from current upstream; inspect before implementation'
        print(json.dumps({'event': 'clone-ready', 'course': item['course'], 'repo': fork['full_name'], 'path': str(dest)}, ensure_ascii=False), flush=True)
    except Exception as exc:
        result['error'] = str(exc)
        print(json.dumps({'event': 'error', 'course': item['course'], 'repo': item['repository'], 'error': str(exc)}, ensure_ascii=False), flush=True)
    return result


def main():
    selected = json.loads((Path(__file__).parent / 'selected_sources.json').read_text(encoding='utf-8'))
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    by_id = {c['id']: c for c in data['courses']}
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        futures = [pool.submit(bootstrap, item) for item in selected
                   if not any(r.get('local_commit') and r['repository'] == item['repository']
                              for r in by_id[item['course']]['verified_repositories'])]
        for f in concurrent.futures.as_completed(futures):
            result = f.result()
            course = by_id[result['course']]
            rows = course['verified_repositories']
            rows[:] = [r for r in rows if r['repository'] != result['repository']]
            rows.append(result)
            course['verified_at'] = date.today().isoformat()
            course['status'] = '公开源码已核实；期次以各仓库说明为准'
            save(data)


if __name__ == '__main__':
    main()

`````

### scripts/csdiy/catalog.py

`````python
"""Reproducible inventory of the explicitly requested course list."""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CATALOG = ROOT / 'courses/csdiy-lab-catalog.json'
IDS = 'CS61B,Algo,6.006,6.046,CS170,6031,CS169,17803,CSAPP,CS110,N2T,CS61C,DDCA,CA,MIT6.S081,CS162,NJUOS,HITOS,CS149,MIT6.824,CS161,MIT6.1600,MIT6.858,CSE365,CSE466,SEEDLabs,CS168,CS144,topdown_ustc,topdown,CS186,15445,CS122,CS346,15799,PKU-Compilers,CS143,NJU-Compilers,CS420,USTC-Compilers,SJTU-Compilers,CS242,NJU-SoftwareAnalysis,PKU-SoftwareAnalysis,Cambridge-Semantics,GAMES101,GAMES202,GAMES103,CS148,15462,USTC-CG,mitweb,CS142,fullstackopen,CS571,Data100,NeuralNets-ZeroToHero,CS50AI,CS188,ML,CS229,CS189,CMU15-442,AICS,CMU10-414,EML,MLC,CSE234,CS230,LHY,CMU11-785,MIT6-7960,NYU-DLSP21,EECS498-007,CS231,CS224n,CS224w,CS285,MIT6.S184,CMU10-708,STAT8201,STA4273,CS229M'.split(',')


def initialize():
    text = (ROOT / '其他在线课程/csdiy.md').read_text(encoding='utf-8-sig').split('<!-- csdiy-lab-catalog:start -->')[0]
    index = (ROOT / 'courses/csdiy-lab-repositories.md').read_text(encoding='utf-8-sig')
    sections = {m.group(1): m.group(2) for m in re.finditer(r'^### ([^\n]+)\n(.*?)(?=^### |\Z)', index, re.M | re.S)}
    titles = []
    for line in text.splitlines():
        line = line.strip()
        if not line or line.startswith(('#', 'http')) or line == 'Web开发':
            continue
        if not re.search(r'[A-Za-z0-9:]', line) and line != '智能计算系统':
            continue
        titles.append(line)
    assert len(titles) == len(IDS), (len(titles), len(IDS))
    entries = []
    for title, key in zip(titles, IDS):
        section = sections[key]
        starters = []
        for line in section.splitlines():
            if line.startswith('- 实验起点：'):
                starters += re.findall(r'https://github.com/([A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+)', line)
        entries.append(dict(id=key, title=title, csdiy=re.search(r'\[csdiy 来源\]\(([^)]+)\)', section).group(1),
                            course_urls=re.findall(r'\[入口 \d+\]\(([^)]+)\)', section), candidate_repositories=starters,
                            verified_repositories=[], status='待核实最新期次', labs_status='未开始', verified_at=None))
    save(dict(as_of='2026-11-02', scope='原 csdiy.md 中 83 门明确课程；学习路线图和大语言模型为主题入口，另列待展开', courses=entries))


def save(data):
    CATALOG.write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


if __name__ == '__main__':
    if not CATALOG.exists():
        initialize()
    print(len(json.loads(CATALOG.read_text(encoding='utf-8'))['courses']))

`````

### scripts/csdiy/cs142-public-archives.json

`````json
[
  {
    "url": "https://web.stanford.edu/class/cs142/project1.html",
    "archives": []
  },
  {
    "url": "https://web.stanford.edu/class/cs142/project2.html",
    "archives": [
      "https://web.stanford.edu/class/cs142/downloads/project2.zip"
    ]
  },
  {
    "url": "https://web.stanford.edu/class/cs142/project3.html",
    "archives": [
      "https://web.stanford.edu/class/cs142/downloads/project3.zip"
    ]
  },
  {
    "url": "https://web.stanford.edu/class/cs142/project4-react.html",
    "archives": [
      "https://web.stanford.edu/class/cs142/downloads/project4.zip"
    ]
  },
  {
    "url": "https://web.stanford.edu/class/cs142/project6-react.html",
    "archives": [
      "https://web.stanford.edu/class/cs142/downloads/project6.zip"
    ]
  },
  {
    "url": "https://web.stanford.edu/class/cs142/project5-react.html",
    "archives": [
      "https://web.stanford.edu/class/cs142/downloads/project5.zip"
    ]
  },
  {
    "url": "https://web.stanford.edu/class/cs142/project7-react.html",
    "archives": [
      "https://web.stanford.edu/class/cs142/downloads/project7.zip"
    ]
  },
  {
    "url": "https://web.stanford.edu/class/cs142/project8-react.html",
    "archives": []
  }
]

`````

### scripts/csdiy/eth-2026-archives.json

`````json
[
  {
    "course": "DDCA",
    "name": "eth-ddca-s26",
    "language": "verilog",
    "evidence": "https://safari.ethz.ch/ddca/spring2026/doku.php?id=labs",
    "version": "Spring2026官方Lab6-9代码包，Lab1-5按手册自行实现，含Verilog和MIPS汇编",
    "archives": [
      [
        "lab6",
        "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=lab6_files.zip"
      ],
      [
        "lab7",
        "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=lab7_files.zip"
      ],
      [
        "lab8",
        "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=lab8_files.zip"
      ],
      [
        "lab9",
        "https://safari.ethz.ch/ddca/spring2026/lib/exe/fetch.php?media=handout-files.zip"
      ]
    ]
  },
  {
    "course": "CA",
    "name": "eth-ca-f26",
    "language": "c",
    "evidence": "https://safari.ethz.ch/architecture/fall2026/doku.php?id=labs",
    "version": "Fall2026官方Lab1 Memory Hierarchy与Lab2 Processing-in-Memory",
    "archives": [
      [
        "lab1",
        "https://safari.ethz.ch/architecture/fall2026/lib/exe/fetch.php?media=lab1-problem.zip"
      ],
      [
        "lab2",
        "https://safari.ethz.ch/architecture/fall2026/lib/exe/fetch.php?media=problem-2.zip"
      ]
    ]
  }
]

`````

### scripts/csdiy/games-official-archives.json

`````json
{
  "GAMES101": [
    {
      "title": "作业0",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw0",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/02/pa0.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/a475c/F1/Hw0.zip"
      ]
    },
    {
      "title": "作业1",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw1",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/02/Assignment1.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/75aa1/F2/Hw1.zip"
      ]
    },
    {
      "title": "作业2",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw2",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/03/Assignment2.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/1962e/F3/Hw2.zip"
      ]
    },
    {
      "title": "作业3",
      "evidence": "http://games-cn.org/forums/topic/%e4%bd%9c%e4%b8%9a3%e6%9b%b4%e6%ad%a3%e5%85%ac%e5%91%8a/",
      "archives": [
        "http://www.smartchair.org/general_file_upload/serve/Hw3.zip?f_key=AMIfv95i9nBv3Uf1h8xqjK4LIK8T9DcLi4x0bxruE1gmbPRy5SUCAhG-6Pvwbet2J08kVaw80yqRhF-_AuOvGxZFA8gPTnEDk1E00C4eAu6Ujp22J2xprRkOGx4zNtZN-z8VBS-D5phswYYwTqIDpadyxfB1D6ruHzu0QUPUTuCp8YWp3bpve9pttZeM8gtZ1XTf0WDRNoaqwv1o1CjCgsDcSd4Ni5s9qEdlWd4HfJMzyZCdXteEqqox6IEm_Kau_iMZhedTm_Hv99esET-XKzFcik-K7xiZU22tyYCRNNxP5cu58PHqf1VIA5_Osok3zIIIItQNWGKL"
      ]
    },
    {
      "title": "作业4",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw4",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/03/Assignment4.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/99853/F5/Hw4.zip"
      ]
    },
    {
      "title": "作业4更正",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw4-rectify/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/03/Assignment4.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/99853/F5/Hw4.zip"
      ]
    },
    {
      "title": "作业5",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw5",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/03/Assignment5.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/ac6df/F6/Hw5.zip"
      ]
    },
    {
      "title": "作业6",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw6/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/03/PA6.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/217a7/F7/Hw6.zip"
      ]
    },
    {
      "title": "作业7",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw7/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/04/PA7-1.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/f5b4f/F8/PA7.zip"
      ]
    },
    {
      "title": "作业8",
      "evidence": "http://games-cn.org/forums/topic/graphics-intro-hw8/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2020/04/assignment8.zip",
        "http://www.smartchair.org/f_/GAMES2020Course-YLQ/a8da5/F9/assignment8.zip"
      ]
    }
  ],
  "GAMES202": [
    {
      "title": "作业0",
      "evidence": "http://games-cn.org/forums/topic/zuoye0fabugonggao/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2021/03/HW0.zip"
      ]
    },
    {
      "title": "作业1",
      "evidence": "http://games-cn.org/forums/topic/zuoye1fabugonggao/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2021/03/hw1.zip"
      ]
    },
    {
      "title": "作业2",
      "evidence": "http://games-cn.org/forums/topic/zuoye2fabugonggao/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2021/04/GAMES202_Assignment2.zip"
      ]
    },
    {
      "title": "作业3",
      "evidence": "http://games-cn.org/forums/topic/zuoye3fabugonggao/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2021/05/GAMES202_homework3.zip"
      ]
    },
    {
      "title": "作业4",
      "evidence": "http://games-cn.org/forums/topic/zuoye4fabugonggao/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2021/06/GAMES202-homework4.zip"
      ]
    },
    {
      "title": "作业5",
      "evidence": "http://games-cn.org/forums/topic/zuoye5fabugonggao/",
      "archives": [
        "http://games-cn.org/wp-content/uploads/2021/08/GAMES202-homework5.zip"
      ]
    }
  ]
}

`````

### scripts/csdiy/import_archives.py

`````python
"""Import official student distributions when no canonical GitHub starter exists.

These repositories are explicitly archives imported by us, not claimed GitHub forks.
"""
import concurrent.futures
import hashlib
import io
import json
from datetime import date
from pathlib import Path, PurePosixPath
import subprocess
import tarfile
import urllib.request
import zipfile
from catalog import ROOT

TASKS = [
    dict(course='CS231', name='cs231n-2026', language='py', version='Spring 2026 官方作业 ZIP 导入，非 GitHub fork',
         evidence='https://cs231n.stanford.edu/assignments.html',
         archives=[(f'assignment{i}', f'https://cs231n.github.io/assignments/2026/assignment{i}.zip') for i in range(1, 4)]),
    dict(course='CS224n', name='cs224n-w26', language='py', version='Winter 2026 官方 a1-a4 ZIP 导入，非 GitHub fork',
         evidence='https://web.stanford.edu/class/cs224n/',
         archives=[(f'a{i}', f'https://web.stanford.edu/class/cs224n/assignments_w26/a{i}.zip') for i in range(1, 5)]),
    dict(course='CSAPP', name='csapp-student-handouts', language='c', version='CSAPP 3e 官方公开 student handout；未冒充校内定制期次',
         evidence='https://csapp.cs.cmu.edu/3e/labs.html',
         archives=[(name, f'https://csapp.cs.cmu.edu/3e/{name}-handout.tar')
                   for name in ['datalab', 'archlab', 'cachelab', 'perflab', 'shlab', 'malloclab', 'proxylab']]),
]


def run(args, cwd=None):
    p = subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding='utf-8', errors='replace')
    if p.returncode:
        raise RuntimeError(p.stderr[-1400:])
    return p.stdout.strip()


def unpack(payload, target):
    if zipfile.is_zipfile(io.BytesIO(payload)):
        archive = zipfile.ZipFile(io.BytesIO(payload))
        records = [(i.filename, i.file_size, (i.external_attr >> 16) & 0o777,
                    lambda i=i: archive.read(i)) for i in archive.infolist() if not i.is_dir()]
    else:
        archive = tarfile.open(fileobj=io.BytesIO(payload), mode='r:*')
        if any(i.issym() or i.islnk() for i in archive.getmembers()):
            raise RuntimeError('Archive links require explicit inspection')
        records = [(i.name, i.size, i.mode, lambda i=i: archive.extractfile(i).read())
                   for i in archive.getmembers() if i.isfile()]
    records = [r for r in records if '__MACOSX' not in r[0] and not PurePosixPath(r[0]).name.startswith(('._', '.DS_Store'))]
    parts = [PurePosixPath(r[0].replace('\\', '/')).parts for r in records]
    if any(not p or p[0] == '/' or '..' in p or ':' in p[0] or '.git' in p for p in parts):
        raise RuntimeError('Unsafe archive member path')
    strip_root = len({p[0] for p in parts}) == 1 and all(len(p) > 1 for p in parts)
    if sum(r[1] for r in records) > 512 * 1024 * 1024:
        raise RuntimeError('Distribution exceeds inspection size budget')
    executable = []
    for record, path_parts in zip(records, parts):
        relative = Path(*(path_parts[1:] if strip_root else path_parts))
        path = target / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        contents = record[3]()
        if path.exists() and path.read_bytes() != contents:
            raise RuntimeError('Existing imported file differs; left unchanged: ' + str(path))
        path.write_bytes(contents)
        if record[2] & 0o111:
            executable.append(path)
    archive.close()
    return executable


def import_course(task):
    destination = Path('D:/develops/git/github') / task['language'] / task['name']
    result = dict(task)
    try:
        marker = destination / '.csdiy-import-state.json'
        if destination.exists():
            if not marker.exists() or (destination / '.git').exists():
                raise RuntimeError('Destination already exists without a resumable import marker; not overwritten')
            state = json.loads(marker.read_text(encoding='utf-8'))
            if state.get('name') != task['name']:
                raise RuntimeError('Import marker does not match task')
        else:
            destination.mkdir()
            marker.write_text(json.dumps(dict(name=task['name'], phase='importing')), encoding='utf-8')
        locks, executable = [], []
        for label, url in task['archives']:
            request = urllib.request.Request(url, headers={'User-Agent': 'CourseSourceImport/1.0'})
            with urllib.request.urlopen(request, timeout=90) as response:
                payload = response.read()
            locks.append(dict(directory=label, url=url, sha256=hashlib.sha256(payload).hexdigest(), bytes=len(payload)))
            executable += unpack(payload, destination / label)
            print(json.dumps({'event': 'archive-imported', 'course': task['course'], 'label': label, 'bytes': len(payload)}), flush=True)
        (destination / 'SOURCE.json').write_text(json.dumps(dict(publication_kind='official-archive-import', imported_at=date.today().isoformat(),
                                                               evidence=task['evidence'], archives=locks), indent=2) + '\n', encoding='utf-8')
        (destination / '.gitignore').write_text('.DS_Store\n._*\n__MACOSX/\n__pycache__/\n*.pyc\n.venv/\n**/target/\n.csdiy-import-state.json\n', encoding='utf-8')
        (destination / 'README-source.md').write_text('# Official student starter distributions\n\n' + task['version'] + '\n\nSource: ' + task['evidence'] +
                                                    '\n\nOriginal student starter code is stored under one directory per archive. SOURCE.json records exact downloads and SHA256 hashes. '
                                                    'This is an imported source mirror, not an upstream GitHub fork. Importing it is not lab completion.\n', encoding='utf-8')
        run(['git', 'init', '-b', 'main'], destination)
        run(['git', 'add', '.'], destination)
        for path in executable:
            relative = path.relative_to(destination).as_posix()
            tracked = subprocess.run(['git', 'ls-files', '--error-unmatch', relative], cwd=destination, capture_output=True)
            if tracked.returncode == 0:
                run(['git', 'update-index', '--chmod=+x', relative], destination)
        run(['git', 'commit', '-m', 'Import official student starter archives with source hashes'], destination)
        run(['gh', 'repo', 'create', 'edidada/' + task['name'], '--public', '--description', task['version'], '--source', str(destination), '--remote', 'origin', '--push'])
        branch = 'edidada/' + task['name'] + '-labs'
        run(['git', 'checkout', '-b', branch], destination)
        result.update(repository='edidada/' + task['name'], publication_kind='official-archive-import',
                      fork='https://github.com/edidada/' + task['name'], local_path=str(destination), work_branch=branch,
                      local_commit=run(['git', 'rev-parse', 'HEAD'], destination), archives=locks, verified_at=date.today().isoformat(),
                      checkout_status='已导入官方发行包并建立实验分支', labs_status='未实现；仅导入官方 starter')
    except Exception as exc:
        result['error'] = str(exc)
    print(json.dumps({'event': 'mirror-result', 'course': task['course'], 'error': result.get('error'), 'path': str(destination)}, ensure_ascii=False), flush=True)
    return result


if __name__ == '__main__':
    saved = ROOT / '.git/csdiy-cache/archive-import-results.json'
    previous = json.loads(saved.read_text(encoding='utf-8')) if saved.exists() else []
    completed = {r['course']: r for r in previous if not r.get('error')}
    remaining = [t for t in TASKS if t['course'] not in completed]
    with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
        results = list(completed.values()) + list(pool.map(import_course, remaining))
    (ROOT / '.git/csdiy-cache/archive-import-results.json').write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding='utf-8')

`````

### scripts/csdiy/import_ntu_notebooks.py

`````python
"""Import public instructor-linked notebooks, with hashes and no execution."""
import concurrent.futures
import hashlib
import json
from datetime import date
from pathlib import Path
import re
import subprocess
import urllib.request

ROOT = Path(__file__).resolve().parents[2]
DEST = Path('D:/develops/git/github/py/ntu-ml-2026')

def fetch(item):
    ident = re.search(r'/drive/([^?#]+)', item['url'])[1]
    url = 'https://drive.google.com/uc?export=download&id=' + ident
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 CourseSourceImport'})
    with urllib.request.urlopen(req, timeout=30) as response:
        payload = response.read(20_000_001)
    assert len(payload) <= 20_000_000, item['name']
    notebook = json.loads(payload)
    assert notebook.get('nbformat') == 4 and isinstance(notebook.get('cells'), list), item['name']
    path = DEST / (item['name'] + '.ipynb')
    if path.exists() and path.read_bytes() != payload:
        raise RuntimeError('Existing notebook differs; preserved: ' + str(path))
    path.write_bytes(payload)
    print('Imported', item['name'], len(payload), 'bytes', flush=True)
    return dict(**item, export_url=url, bytes=len(payload), sha256=hashlib.sha256(payload).hexdigest())

def run(args):
    return subprocess.check_output(args, cwd=DEST, text=True, encoding='utf-8').strip()

if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument('--manifest', type=Path, default=Path(__file__).with_name('ntu-2026-notebooks.json'))
    parser.add_argument('--repository', default='ntu-ml-2026')
    parser.add_argument('--course', default='LHY')
    parser.add_argument('--evidence', default='https://speech.ee.ntu.edu.tw/~hylee/ml/2026-spring.php')
    parser.add_argument('--version', default='Spring 2026 official tutorial and HW1-HW10 Colab notebooks')
    args = parser.parse_args()
    assert re.fullmatch(r'[a-zA-Z0-9_-]+', args.repository)
    DEST = Path('D:/develops/git/github/py') / args.repository
    if DEST.exists():
        raise RuntimeError('Existing workspace preserved; do not re-import over lab work')
    DEST.mkdir()
    items = json.loads(args.manifest.read_text(encoding='utf-8'))
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        records = list(pool.map(fetch, items))
    source = dict(publication_kind='official-notebook-import', evidence=args.evidence, imported_at=date.today().isoformat(), notebooks=records)
    (DEST / 'SOURCE.json').write_text(json.dumps(source, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
    (DEST / '.gitignore').write_text('.DS_Store\n._*\n__pycache__/\n.ipynb_checkpoints/\n.venv/\n', encoding='utf-8')
    (DEST / 'README-source.md').write_text('# Official course notebooks\n\nPublic instructor-linked notebooks imported from Google Drive. SOURCE.json records original links and hashes. This is an imported mirror, not a GitHub fork. No homework execution or score is claimed.\n', encoding='utf-8')
    run(['git','init','-b','main']); run(['git','add','.']); run(['git','commit','-m','Import official course notebooks with source hashes'])
    run(['gh','repo','create','edidada/' + args.repository,'--public','--description',args.version,'--source','.','--remote','origin','--push'])
    run(['git','switch','-c','edidada/' + args.repository + '-labs'])
    result = dict(course=args.course, repository='edidada/' + args.repository, fork='https://github.com/edidada/' + args.repository, publication_kind='official-notebook-import', language='py', version=args.version, evidence=source['evidence'], notebooks=records, local_path=str(DEST), local_commit=run(['git','rev-parse','HEAD']), work_branch='edidada/' + args.repository + '-labs', verified_at=date.today().isoformat(), checkout_status=str(len(records)) + ' notebooks imported with hashes', labs_status='未实现；仅导入官方笔记本')
    (ROOT / ('.git/csdiy-cache/' + args.repository + '-result.json')).write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding='utf-8')

`````

### scripts/csdiy/mirror_git.py

`````python
"""Preserve official non-GitHub Git distributions as explicitly labeled mirrors."""
import concurrent.futures
import json
from pathlib import Path
import subprocess
from catalog import ROOT

TASKS = [
    dict(course='NJUOS', name='nju-os2026', language='c',
         url='https://git.nju.edu.cn/jyy/os2026.git', version='2026 官方 Git 镜像，非 GitHub fork',
         branch='edidada/M1', start_branch='M1', evidence='https://jyywiki.cn/OS/2026/labs/Labs.md'),
    dict(course='MIT6.S081', name='mit-xv6-labs-2026', language='c',
         url='git://g.csail.mit.edu/xv6-labs-2026', version='Fall 2026 官方 Git 镜像，非 GitHub fork',
         evidence='https://pdos.csail.mit.edu/6.828/2026/labs/util.html'),
    dict(course='MIT6.824', name='mit-65840-labs-2026', language='go',
         url='git://g.csail.mit.edu/6.5840-golabs-2026', version='Spring 2026 官方 Git 镜像，非 GitHub fork',
         evidence='https://pdos.csail.mit.edu/6.5840/labs/lab-mr.html'),
]


def run(args, cwd=None):
    p = subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding='utf-8', errors='replace')
    if p.returncode:
        raise RuntimeError(p.stderr[-1200:])
    return p.stdout.strip()


def mirror(task):
    result = dict(task)
    dest = Path('D:/develops/git/github') / task['language'] / task['name']
    try:
        if dest.exists():
            if run(['git', 'remote', 'get-url', 'upstream'], dest) != task['url']:
                raise RuntimeError('Existing checkout has a different upstream; preserved')
            if run(['git', 'branch', '--show-current'], dest).startswith('edidada/'):
                raise RuntimeError('Existing lab checkout preserved; do not republish lab HEAD as upstream baseline')
            if run(['git', 'status', '--porcelain'], dest):
                raise RuntimeError('Existing checkout has uncommitted work; preserved')
            if run(['git', 'rev-parse', '--is-shallow-repository'], dest) == 'true':
                run(['git', 'fetch', '--unshallow', 'upstream'], dest)
        else:
            run(['git', 'clone', '--origin', 'upstream', task['url'], str(dest)])
        source_branch = run(['git', 'branch', '--show-current'], dest)
        source_commit = run(['git', 'rev-parse', 'HEAD'], dest)
        existing = subprocess.run(['gh', 'repo', 'view', 'edidada/' + task['name']], capture_output=True)
        if existing.returncode:
            run(['gh', 'repo', 'create', 'edidada/' + task['name'], '--public', '--description', task['version'],
                 '--source', str(dest), '--remote', 'origin', '--push'])
        else:
            origin = run(['git', 'remote', 'get-url', 'origin'], dest)
            if 'edidada/' + task['name'] not in origin:
                raise RuntimeError('Existing origin differs; preserved')
            run(['git', 'push', '-u', 'origin', 'HEAD:refs/heads/' + source_branch], dest)
        refs = run(['git', 'for-each-ref', '--format=%(refname:strip=3)', 'refs/remotes/upstream'], dest).splitlines()
        for branch in refs:
            if branch == 'HEAD' or branch == source_branch:
                continue
            run(['git', 'push', 'origin', 'refs/remotes/upstream/' + branch + ':refs/heads/' + branch], dest)
        task_branch = task.get('branch') or 'edidada/' + ('util' if task['course'] == 'MIT6.S081' else 'mapreduce')
        run(['git', 'checkout', '-b', task_branch, 'upstream/' + task.get('start_branch', source_branch)], dest)
        result.update(repository='edidada/' + task['name'], publication_kind='official-git-mirror',
                      fork='https://github.com/edidada/' + task['name'], local_path=str(dest), source_branch=source_branch,
                      source_commit=source_commit, local_commit=source_commit, work_branch=task_branch,
                      verified_at='2026-11-02', labs_status='未实现；官方 Git 镜像已建立',
                      checkout_status='已镜像当期所有公开分支')
    except Exception as exc:
        result['error'] = str(exc)
    print(json.dumps(result, ensure_ascii=False), flush=True)
    return result


if __name__ == '__main__':
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        results = list(pool.map(mirror, TASKS))
    (ROOT / '.git/csdiy-cache/git-mirror-results.json').write_text(json.dumps(results, ensure_ascii=False, indent=2), encoding='utf-8')

`````

### scripts/csdiy/mit-65940-f26-notebooks.json

`````json
[
  {
    "name": "lab0",
    "url": "https://colab.research.google.com/drive/1PfVYxikSaVpCSD-cnmNLN4l7yx_4odmg",
    "title": "Lab 0"
  },
  {
    "name": "lab2",
    "url": "https://colab.research.google.com/drive/1-HEcO8qxlbOgccAg6TyuDTOqWt1Jx45W",
    "title": "Lab 2"
  },
  {
    "name": "lab3",
    "url": "https://colab.research.google.com/drive/1g_o6v2EErRJKZx5pmX3r8dCsInVkVC7h",
    "title": "Lab 3"
  },
  {
    "name": "lab4",
    "url": "https://colab.research.google.com/drive/1r26Togpim59OcHDCD2UInWYQZKz6_wSO",
    "title": "Lab 4"
  }
]

`````

### scripts/csdiy/ntu-2026-notebooks.json

`````json
[
  {
    "name": "tutorial",
    "url": "https://colab.research.google.com/drive/14CEwML9XSpxSvZoHfvZTB1h8ZWC8CYyT?usp=sharing",
    "title": "x 3/6 Colab and Kaggle Tutorial N/A N/A N/A"
  },
  {
    "name": "hw1",
    "url": "https://colab.research.google.com/drive/1kgy1Nas2uu7RoWTn-pZfyF1Sj3WpuJdy?usp=sharing",
    "title": "HW 1 3/6 LLM Malicious Instruction Defense 03/26/2026 23:59 董家愷、陳思齊、許筠曼"
  },
  {
    "name": "hw2",
    "url": "https://colab.research.google.com/drive/1hAT97f4GmBQFpWKHiRymIDJiXEsPlXS1?usp=sharing",
    "title": "HW 2 3/13 AI Agent as an AI Engineer 04/02/2026 23:59 林禹融 劉建蘴 楊樂霖"
  },
  {
    "name": "hw3",
    "url": "https://colab.research.google.com/drive/1vZNo6_PlaP2fvMqr3g5KoQA0rN79m24O?usp=sharing",
    "title": "HW 3 3/20 LLM Fast Inference NTUCOOL 04/09/2026 23:59 馮柏翰, 吳岳霖, 蘇炳揚"
  },
  {
    "name": "hw4",
    "url": "https://colab.research.google.com/drive/1G9CgvnhqQ5AwHc6nbVzVGCoe-xUXdSWB?usp=sharing",
    "title": "HW 4 3/27 Training Transformer 04/16/2026 23:59 劉建蘴、馮柏翰、陳品睿"
  },
  {
    "name": "hw5",
    "url": "https://colab.research.google.com/drive/1H5FZA-l5n7QD1Q8vnBEUSlldVKlpchku#scrollTo=S3jAr39UAp8B",
    "title": "HW 5 4/10 Finetuning without Forgetting 04/30/2026 23:59 謝翔、尹廷安、蘇炳揚"
  },
  {
    "name": "hw6",
    "url": "https://colab.research.google.com/drive/1gnaowsSzOT3VSw8j_MIDnksQiaZeKikA?usp=sharing",
    "title": "HW 6 4/24 Model Editing NTUCOOL 05/14/2026 23:59 鄭安妤、楊樂霖、尹廷安、林育正"
  },
  {
    "name": "hw7",
    "url": "https://colab.research.google.com/drive/1B9692EHFAZFh5-8Q5LsVhzk9nTH1MEyD",
    "title": "HW 7 5/8 Model Merging 05/28/2026 23:59 黃郁涵、陳思齊、董家愷、吳岳霖"
  },
  {
    "name": "hw8",
    "url": "https://colab.research.google.com/drive/1_z4JryPWnITLAwtytVwu75FZMx9giT3R?usp=sharing",
    "title": "HW 8 5/15 Test-Time Scaling NTUCOOL 06/04/2026 23:59 江履方、陳品睿、尹廷安、林育正"
  },
  {
    "name": "hw9",
    "url": "https://colab.research.google.com/drive/1R1CNujj6-kVPkl53RQLt5kE7tYVS-Zmp?usp=sharing",
    "title": "HW 9 5/22 Flow Matching NTUCOOL 06/11/2026 23:59 林育正、吳岳霖、林禹融、 蘇炳揚、陳品睿、江履方"
  },
  {
    "name": "hw10",
    "url": "https://colab.research.google.com/drive/1QBtp0lQrjQbTKB1sLIxoavqhSU7EhG_g?usp=sharing",
    "title": "HW 10 5/29 Spoken Language Model NTUCOOL 06/18/2026 23:59 陳竣瑋、陳思齊、鄭安妤、尹廷安"
  }
]

`````

### scripts/csdiy/princeton-official-archives.json

`````json
[
  {
    "assignment": "hello",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/hello/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/hello/hello.zip"
    ]
  },
  {
    "assignment": "percolation",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/percolation/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/percolation/percolation.zip"
    ]
  },
  {
    "assignment": "queues",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/queues/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/queues/queues.zip"
    ]
  },
  {
    "assignment": "collinear",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/collinear/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/collinear/collinear.zip"
    ]
  },
  {
    "assignment": "8puzzle",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/8puzzle/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/8puzzle/8puzzle.zip"
    ]
  },
  {
    "assignment": "kdtree",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/kdtree/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/kdtree/kdtree.zip"
    ]
  },
  {
    "assignment": "wordnet",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/wordnet/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/wordnet/wordnet.zip"
    ]
  },
  {
    "assignment": "seam",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/seam/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/seam/seam.zip"
    ]
  },
  {
    "assignment": "baseball",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/baseball/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/baseball/baseball.zip"
    ]
  },
  {
    "assignment": "boggle",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/boggle/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/boggle/boggle.zip"
    ]
  },
  {
    "assignment": "burrows",
    "evidence": "https://coursera.cs.princeton.edu/algs4/assignments/burrows/specification.php",
    "archives": [
      "https://coursera.cs.princeton.edu/algs4/assignments/burrows/burrows.zip"
    ]
  }
]

`````

### scripts/csdiy/refresh_sources.py

`````python
"""Read the current CSDIY source documents, preserving evidence and failures."""
import base64
import concurrent.futures
import json
import re
import subprocess
from urllib.parse import unquote, urlparse
from catalog import ROOT, CATALOG, save

CACHE = ROOT / '.git/csdiy-cache'
CACHE.mkdir(exist_ok=True)


def gh_json(endpoint):
    result = subprocess.run(['gh', 'api', endpoint], capture_output=True, text=True, encoding='utf-8', timeout=60)
    if result.returncode:
        raise RuntimeError(result.stderr.strip())
    return json.loads(result.stdout)


def main():
    tree = gh_json('repos/PKUFlyingPig/cs-self-learning/git/trees/master?recursive=1')
    (CACHE / 'upstream-tree.json').write_text(json.dumps(tree, ensure_ascii=False), encoding='utf-8')
    paths = {x['path']: x for x in tree['tree'] if x['type'] == 'blob'}
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    data['csdiy_source_commit'] = tree['sha']

    def refresh(course):
        expected = 'docs/' + unquote(urlparse(course['csdiy']).path).strip('/') + '.md'
        item = paths.get(expected)
        if not item:
            course['source_error'] = 'Current CSDIY path not found: ' + expected
            return course
        try:
            blob = gh_json(f"repos/PKUFlyingPig/cs-self-learning/git/blobs/{item['sha']}")
            text = base64.b64decode(blob['content']).decode('utf-8-sig')
            (CACHE / (course['id'].replace('/', '-') + '.md')).write_text(text, encoding='utf-8')
            course['csdiy_source_path'] = expected
            course['csdiy_source_blob'] = item['sha']
            course['current_document_github_links'] = sorted(set(re.findall(r'https?://github.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(?:/[^\s)\]>\"]*)?', text)))
            course['current_document_urls'] = sorted(set(re.findall(r'https?://[^\s)\]>\"]+', text)))
            course['source_read_at'] = data['as_of']
        except Exception as exc:
            course['source_error'] = str(exc)
        return course

    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        data['courses'] = list(pool.map(refresh, data['courses']))
    save(data)
    print(json.dumps({'courses': len(data['courses']), 'read': sum('csdiy_source_blob' in c for c in data['courses']),
                      'errors': [{'id': c['id'], 'error': c['source_error']} for c in data['courses'] if 'source_error' in c]}, ensure_ascii=False))


if __name__ == '__main__':
    main()

`````

### scripts/csdiy/render_catalog.py

`````python
"""Append a generated, explicitly incomplete progress table without rewriting user notes."""
import json
from pathlib import Path
from catalog import CATALOG, ROOT

START = '<!-- csdiy-lab-catalog:start -->'
END = '<!-- csdiy-lab-catalog:end -->'


def render():
    data = json.loads(CATALOG.read_text(encoding='utf-8'))
    missing = [c for c in data['courses'] if not c['verified_repositories']]
    results = sum(len(c.get('lab_results', [])) for c in data['courses'])
    lines = [START, '', f'## 课程 Lab 源码与实验进度（{data["as_of"]} 更新）', '',
             '本表逐门对应上面的 **83 门具体课程**，保留原清单。`学习路线图` 和 `大语言模型` 是主题入口，未擅自替换成某一门课程。', '',
             '选择顺序：最新已公开的同名课程期次 → 当期官方模板 → 官方滚动仓库；GitHub 最近一次 push 不能单独证明课程期次最新。历史模板、讲义、演示实现与实验起点分别注明。没有公开 GitHub starter 的课程保留官方入口，未把社区答案冒充模板。', '',
             '**状态边界：fork/clone/建立分支只代表工作区准备完成；只有实验实现、对应测试通过并有报告，才登记为已验收。当前表仍有待核实和未实现项，不能理解成全部课程已完成。**', '',
             '[机器可读台账](../courses/csdiy-lab-catalog.json) · [完整旧索引及下载入口](../courses/csdiy-lab-repositories.md) · [尚缺源码逐门说明](../courses/lab-reports/remaining-sources.md)', '',
             f'当前有 {83-len(missing)} 门登记来源记录，另 {len(missing)} 门尚无独立公开 starter；已有 {results} 项带提交、报告和成功 Actions 的实验记录。来源记录包含注明的历史版、发行包镜像、空仓库与占位说明，不等于课程实验已完成。', '',
             '| # | 课程 | 期次 / 官方入口 | 已核实 GitHub Lab 与 edidada fork | 本地目录 / 分支 | 实验与验证 |',
             '| ---: | --- | --- | --- | --- | --- |']
    for i, course in enumerate(data['courses'], 1):
        repos = course['verified_repositories']
        urls = course.get('reviewed_course_urls') or course['course_urls'] or [course['csdiy']]
        source = '[课程入口](' + urls[0] + ')'
        if repos:
            version = '<br>'.join(dict.fromkeys(r['version'] for r in repos)) + '<br>' + source
            repositories = '<br>'.join('[' + r['repository'] + '](https://github.com/' + r['repository'] + ')' +
                                      (' → [' + ('镜像' if r.get('publication_kind') in ('official-archive-import', 'official-git-mirror', 'official-gitlab-history-mirror', 'official-notebook-import') else 'fork') + '](' + r['fork'] + ')' if r.get('fork') else '') +
                                      ('<br>基线 `' + r['source_commit'][:12] + '`' if r.get('source_commit') else '') for r in repos)
            local = '<br>'.join('`' + r.get('local_path', '尚未克隆') + '`' +
                               ('<br>`' + r['work_branch'] + '`' if r.get('work_branch') else '') for r in repos)
            status = course.get('labs_status', '未开始')
            if any('error' in r for r in repos):
                status += '；部分工作区有错误，见台账'
        else:
            version = course.get('version_note', '最新公开期次待进一步核实') + '<br>' + source
            repositories = course.get('repository_note', '当前 CSDIY 源文档已读；独立公开 GitHub starter 尚未确认')
            local = '未建立实验工作区'
            status = course.get('labs_status', '未开始')
        if course.get('lab_results'):
            status += '<br>' + '<br>'.join('[' + r['lab'] + '](' + r['report'] + ')：' + r['status'] +
                                         (' [Actions](' + r['run_url'] + ')' if r.get('run_url') else '') for r in course['lab_results'])
        fields = [str(i), course['title'], version, repositories, local, status]
        lines.append('| ' + ' | '.join(f.replace('|', '\\|').replace('\n', ' ') for f in fields) + ' |')
    if data.get('additional_projects'):
        lines += ['', '### 另行复核的既有项目', '',
                  '这些是此前单独指定的项目，不计入上面 83 门课程的新增实现统计。', '']
        for project in data['additional_projects']:
            lines.append('- [' + project['repository'] + '](https://github.com/' + project['repository'] + ')：' + project['status'] + '；[复核报告](../' + project['report'] + ')。')
    lines += ['', '### 复核与执行规则', '',
              '- 源码按主要实验语言放入 `D:\\develops\\git\\github\\rust`、`py`、`java`、`cpp`、`c`、`go`、`js`、`asm`、`verilog` 等目录；多语言实验在各 Lab 报告中说明。',
              '- 实验分支使用 `edidada/<lab>`，每个 lab 独立 GitHub Actions yml；Java 使用 JDK17，提供 Maven 与 Gradle。',
              '- 完整基线 SHA、官方来源、fork 父仓库、本地路径、错误和未完成范围记录在机器可读台账中。',
              '- 现有 checkout 的 origin 不匹配时不覆盖；已有工作区不自动切分支或重置。',
              '- GPU、FPGA、Trainium、校内服务、付费平台等条件只在真实执行后登记；不将 synthetic/smoke 测试等同于完整实验。', '', END]
    target = ROOT / '其他在线课程/csdiy.md'
    original = target.read_text(encoding='utf-8-sig')
    block = '\n'.join(lines)
    if START in original:
        before, rest = original.split(START, 1)
        _, after = rest.split(END, 1)
        output = before + block + after
    else:
        output = original.rstrip() + '\n\n' + block + '\n'
    target.write_text(output, encoding='utf-8')
    remaining = ['# 尚未取得独立公开实验源码的课程', '',
                 f'核实日期：{data["as_of"]}。83 门具体课程中，{83-len(missing)} 门有来源记录，{len(missing)} 门尚无独立公开 starter。来源记录含明确注明的历史版、发行包镜像、空仓库与占位说明；不代表已取得全部当期实验，更不代表课程已完成。', '',
                 '“未确认”表示目前证据不足，不等于课程没有实验。受身份限制的发放渠道单独说明，不使用社区答案替代官方 starter。', '',
                 '| 课程 | 发放渠道 / 当前证据 |', '| --- | --- |']
    for course in missing:
        resolution = course.get('source_resolution', {})
        urls = course.get('reviewed_course_urls') or course['course_urls'] or [course['csdiy']]
        evidence = resolution.get('evidence') or urls[0]
        note = course.get('repository_note') or course.get('version_note') or '已读 CSDIY 原文及官方入口；尚待确认具体实验发布页与独立公开 starter。'
        remaining.append('| ' + course['title'] + ' | ' + note.replace('|', '/') + ' [证据/待复核入口](' + evidence + ') |')
    remaining += ['', 'USTC 编译 warm_up 仅为准备说明占位；CS224w 归档为书面题 LaTeX 模板；Cambridge 语义学公开代码为示范模型实现。未把这些算作本人完成实验。完整哈希、来源、错误和执行状态见 [机器台账](../csdiy-lab-catalog.json)。']
    (ROOT / 'courses/lab-reports/remaining-sources.md').write_text('\n'.join(remaining)+'\n', encoding='utf-8')
    print('Rendered', len(data['courses']), 'course rows; original notes preserved')


if __name__ == '__main__':
    render()

`````

### scripts/csdiy/selected_sources.json

`````json
[
  {
    "course": "CS61B",
    "repository": "Berkeley-CS61B/skeleton-fa26",
    "fork_name": "cs61b-fa26",
    "version": "Fall 2026",
    "evidence": "https://fa26.datastructur.es/resources/assignment-workflow/",
    "language": "java"
  },
  {
    "course": "CS61C",
    "repository": "61c-teach/fa26-lab-starter",
    "fork_name": "cs61c-fa26-labs",
    "version": "Fall 2026",
    "evidence": "https://cs61c.org/fa26/labs/lab02/",
    "language": "c"
  },
  {
    "course": "CS61C",
    "repository": "61c-teach/fa26-proj1-starter",
    "fork_name": "cs61c-fa26-proj1",
    "version": "Fall 2026",
    "evidence": "https://github.com/61c-teach",
    "language": "c"
  },
  {
    "course": "CS61C",
    "repository": "61c-teach/fa26-proj2-starter",
    "fork_name": "cs61c-fa26-proj2",
    "version": "Fall 2026",
    "evidence": "https://github.com/61c-teach",
    "language": "asm"
  },
  {
    "course": "CS61C",
    "repository": "61c-teach/fa26-proj3-starter",
    "fork_name": "cs61c-fa26-proj3",
    "version": "Fall 2026",
    "evidence": "https://github.com/61c-teach",
    "language": "verilog"
  },
  {
    "course": "CS170",
    "repository": "Berkeley-CS170/cs170-fa26-coding",
    "fork_name": "cs170-fa26-coding",
    "version": "Fall 2026",
    "evidence": "https://github.com/Berkeley-CS170",
    "language": "py"
  },
  {
    "course": "CS162",
    "repository": "Berkeley-CS162/student0",
    "fork_name": "cs162-homework",
    "version": "当前官方滚动模板；按当期说明选作业目录",
    "evidence": "https://cs162.org/",
    "language": "c"
  },
  {
    "course": "CS162",
    "repository": "Berkeley-CS162/group0",
    "fork_name": "cs162-pintos",
    "version": "当前官方 Pintos 模板",
    "evidence": "https://cs162.org/policies/",
    "language": "c"
  },
  {
    "course": "CS186",
    "repository": "berkeley-cs186/fa26-rookiedb",
    "fork_name": "cs186-fa26-rookiedb",
    "version": "Fall 2026",
    "evidence": "https://cs186berkeley.net/projects/2/getting-started/",
    "language": "java"
  },
  {
    "course": "CS186",
    "repository": "berkeley-cs186/fa26-proj0",
    "fork_name": "cs186-fa26-proj0",
    "version": "Fall 2026",
    "evidence": "https://github.com/berkeley-cs186",
    "language": "java"
  },
  {
    "course": "CS186",
    "repository": "berkeley-cs186/fa26-proj1",
    "fork_name": "cs186-fa26-proj1",
    "version": "Fall 2026",
    "evidence": "https://github.com/berkeley-cs186",
    "language": "py"
  },
  {
    "course": "CS149",
    "repository": "stanford-cs149/asst1",
    "fork_name": "cs149-asst1",
    "version": "官方当前默认分支；滚动发布",
    "evidence": "https://github.com/stanford-cs149",
    "language": "cpp"
  },
  {
    "course": "CS149",
    "repository": "stanford-cs149/asst2",
    "fork_name": "cs149-asst2",
    "version": "官方当前默认分支；滚动发布",
    "evidence": "https://github.com/stanford-cs149",
    "language": "cpp"
  },
  {
    "course": "CS149",
    "repository": "stanford-cs149/asst3",
    "fork_name": "cs149-asst3",
    "version": "官方当前默认分支；滚动发布",
    "evidence": "https://github.com/stanford-cs149",
    "language": "cpp"
  },
  {
    "course": "CS149",
    "repository": "stanford-cs149/asst4-trainium2",
    "fork_name": "cs149-asst4-trainium2",
    "version": "官方当前公开 Trainium2 实验",
    "evidence": "https://github.com/stanford-cs149",
    "language": "py"
  },
  {
    "course": "CS149",
    "repository": "stanford-cs149/asst5-kernels",
    "fork_name": "cs149-asst5-kernels",
    "version": "官方当前公开 kernel 实验",
    "evidence": "https://github.com/stanford-cs149",
    "language": "py"
  },
  {
    "course": "15445",
    "repository": "cmu-db/bustub",
    "fork_name": "csdiy-bustub",
    "version": "当前官方默认分支；具体学期按课程 project 说明核对",
    "evidence": "https://github.com/cmu-db/bustub",
    "language": "cpp"
  },
  {
    "course": "MIT6.1600",
    "repository": "mit-pdos/6.1600-labs",
    "fork_name": "mit-61600-labs",
    "version": "当前官方实验仓库",
    "evidence": "https://61600-labs.csail.mit.edu/",
    "language": "py"
  },
  {
    "course": "MIT6.858",
    "repository": "mit-pdos/6.566-lab-2026",
    "fork_name": "mit-6566-lab-2026",
    "version": "2026；6.858 后续课程，待官网逐实验对齐",
    "evidence": "https://github.com/mit-pdos/6.566-lab-2026",
    "language": "py"
  },
  {
    "course": "Data100",
    "repository": "DS-100/fa26-student",
    "fork_name": "data100-fa26",
    "version": "Fall 2026",
    "evidence": "https://github.com/DS-100",
    "language": "py"
  },
  {
    "course": "CMU10-414",
    "repository": "dlsyscourse/hw0",
    "fork_name": "dlsys-hw0",
    "version": "当前官方 HW0",
    "evidence": "https://dlsyscourse.org/assignments/",
    "language": "py"
  },
  {
    "course": "CMU10-414",
    "repository": "dlsyscourse/hw1",
    "fork_name": "dlsys-hw1",
    "version": "当前官方 HW1",
    "evidence": "https://dlsyscourse.org/assignments/",
    "language": "py"
  },
  {
    "course": "CMU10-414",
    "repository": "dlsyscourse/hw2",
    "fork_name": "dlsys-hw2",
    "version": "当前官方 HW2",
    "evidence": "https://dlsyscourse.org/assignments/",
    "language": "py"
  },
  {
    "course": "CMU10-414",
    "repository": "dlsyscourse/hw3",
    "fork_name": "dlsys-hw3",
    "version": "当前官方 HW3",
    "evidence": "https://dlsyscourse.org/assignments/",
    "language": "py"
  },
  {
    "course": "CMU10-414",
    "repository": "dlsyscourse/hw4",
    "fork_name": "dlsys-hw4",
    "version": "当前官方 HW4",
    "evidence": "https://dlsyscourse.org/assignments/",
    "language": "py"
  },
  {
    "course": "CMU15-442",
    "repository": "mlsyscourse/assignment1",
    "fork_name": "mlsys-assignment1",
    "version": "当前官方 Assignment 1",
    "evidence": "https://github.com/mlsyscourse",
    "language": "py"
  },
  {
    "course": "CMU15-442",
    "repository": "mlsyscourse/assignment2",
    "fork_name": "mlsys-assignment2",
    "version": "当前官方 Assignment 2",
    "evidence": "https://github.com/mlsyscourse",
    "language": "py"
  },
  {
    "course": "CMU15-442",
    "repository": "mlsyscourse/assignment-distributed-training",
    "fork_name": "mlsys-distributed-training",
    "version": "当前官方分布式训练实验",
    "evidence": "https://github.com/mlsyscourse",
    "language": "py"
  },
  {
    "course": "CMU15-442",
    "repository": "mlsyscourse/assignment-tirx-gemm",
    "fork_name": "mlsys-tirx-gemm",
    "version": "当前官方 GEMM 实验",
    "evidence": "https://github.com/mlsyscourse",
    "language": "py"
  },
  {
    "course": "MLC",
    "repository": "mlc-ai/notebooks",
    "fork_name": "mlc-notebooks",
    "version": "当前官方 assignment 目录",
    "evidence": "https://github.com/mlc-ai/notebooks/tree/main/assignment",
    "language": "py"
  },
  {
    "course": "CS420",
    "repository": "kaist-cp/cs420",
    "fork_name": "kaist-cs420",
    "version": "当前官方课程仓库；按 README 选择年度/分支",
    "evidence": "https://github.com/kaist-cp/cs420",
    "language": "rust"
  },
  {
    "course": "NJU-SoftwareAnalysis",
    "repository": "pascal-lab/Tai-e",
    "fork_name": "csdiy-tai-e",
    "version": "当前官方框架；PA 分支须匹配课程手册",
    "evidence": "https://tai-e.pascal-lab.net/",
    "language": "java"
  },
  {
    "course": "15462",
    "repository": "CMU-Graphics/Scotty3D",
    "fork_name": "csdiy-scotty3d",
    "version": "当前官方 starter",
    "evidence": "https://cmu-graphics.github.io/Scotty3D-docs/",
    "language": "cpp"
  },
  {
    "course": "CSE365",
    "repository": "pwncollege/intro-to-cybersecurity-dojo",
    "fork_name": "cse365-dojo",
    "version": "当前官方 dojo；平台挑战与本地源码分开验收",
    "evidence": "https://github.com/pwncollege/official-dojos",
    "language": "c"
  },
  {
    "course": "CSE466",
    "repository": "pwncollege/system-security-dojo",
    "fork_name": "cse466-system-security",
    "version": "当前官方 dojo；平台挑战与本地源码分开验收",
    "evidence": "https://github.com/pwncollege/official-dojos",
    "language": "c"
  },
  {
    "course": "CSE466",
    "repository": "pwncollege/program-security-dojo",
    "fork_name": "cse466-program-security",
    "version": "当前官方 dojo；平台挑战与本地源码分开验收",
    "evidence": "https://github.com/pwncollege/official-dojos",
    "language": "c"
  },
  {
    "course": "NeuralNets-ZeroToHero",
    "repository": "karpathy/nn-zero-to-hero",
    "fork_name": "nn-zero-to-hero",
    "version": "作者当前课程代码，包含演示实现",
    "evidence": "https://github.com/karpathy/nn-zero-to-hero",
    "language": "py"
  },
  {
    "course": "CS242",
    "repository": "stanford-cs242/f19-assignments",
    "fork_name": "cs242-f19-assignments",
    "version": "Fall 2019 公开框架；不能标作 2026 当期模板",
    "evidence": "https://github.com/stanford-cs242",
    "language": "py"
  },
  {
    "course": "CS144",
    "repository": "cs144/imp",
    "fork_name": "cs144-imp",
    "version": "Fall 2026",
    "evidence": "https://cs144.github.io/assignments/check0.pdf",
    "language": "cpp"
  },
  {
    "course": "CS189",
    "repository": "BerkeleyML/fa26-student",
    "fork_name": "cs189-fa26",
    "version": "Fall 2026",
    "evidence": "https://eecs189.org/fa26/",
    "language": "py"
  },
  {
    "course": "CS168",
    "repository": "berkeley-cs168/cs168-fa26-transport-it-your-way-student",
    "fork_name": "cs168-fa26-transport",
    "version": "Fall 2026",
    "evidence": "https://github.com/berkeley-cs168",
    "language": "py"
  },
  {
    "course": "MIT6.S184",
    "repository": "eje24/iap-diffusion-labs",
    "fork_name": "mit-6s184-diffusion-labs",
    "version": "IAP 2026，官方 2026 分支",
    "evidence": "https://diffusion.csail.mit.edu/",
    "language": "py",
    "branch": "2026"
  },
  {
    "course": "CS50AI",
    "repository": "ai50/projects",
    "fork_name": "cs50ai-projects",
    "version": "最新公开 2024/x 分发分支；非 2026 新版",
    "evidence": "https://cs50.harvard.edu/ai/projects/",
    "language": "py",
    "branch": "2024/x"
  },
  {
    "course": "CS420",
    "repository": "kaist-cp/kecc-public",
    "fork_name": "kaist-kecc",
    "version": "当前官方 KECC 实验框架",
    "evidence": "https://github.com/kaist-cp/cs420#textbook",
    "language": "rust"
  },
  {
    "course": "SEEDLabs",
    "repository": "seed-labs/seed-labs",
    "fork_name": "seed-labs",
    "version": "当前官方 Labsetup 和实验手册",
    "evidence": "https://seedsecuritylabs.org/",
    "language": "py"
  },
  {
    "course": "CSE234",
    "repository": "hao-ai-lab/cse234-w25-PA",
    "fork_name": "cse234-w25-pa",
    "version": "Winter 2025 官网公开框架；更新期次待核",
    "evidence": "https://hao-ai-lab.github.io/cse234-w25/",
    "language": "py"
  },
  {
    "course": "CS161",
    "repository": "CS161-staff/project2-starter-code",
    "fork_name": "cs161-project2",
    "version": "官方公开通用模板；2026 校内发放另核",
    "evidence": "https://github.com/CS161-staff/project2-starter-code",
    "language": "go"
  },
  {
    "course": "15799",
    "repository": "cmu-db/noisepage-pilot",
    "fork_name": "csdiy-noisepage-pilot",
    "version": "官方当前 Pilot 项目源码；课程期次另核",
    "evidence": "https://github.com/cmu-db/noisepage-pilot",
    "language": "py"
  },
  {
    "course": "CS346",
    "repository": "junkumar/redbase",
    "fork_name": "cs346-redbase",
    "version": "历史 RedBase 公开课程代码备份；非 2026 新课",
    "evidence": "https://web.stanford.edu/class/cs346/2015/",
    "language": "cpp"
  },
  {
    "course": "NYU-DLSP21",
    "repository": "Atcold/NYU-DLSP21",
    "fork_name": "nyu-dlsp21",
    "version": "题名对应 Spring 2021 官方课程/演示代码",
    "evidence": "https://atcold.github.io/NYU-DLSP21/",
    "language": "py"
  },
  {
    "course": "CS224n",
    "repository": "stanfordnlp/cs224n_gpt",
    "fork_name": "cs224n_gpt",
    "version": "2025 GPT-2 项目；另需 2026 a1-a5 官方 ZIP",
    "evidence": "https://github.com/stanfordnlp/cs224n_gpt",
    "language": "py"
  },
  {
    "course": "CS285",
    "repository": "berkeleydeeprlcourse/homework_spring2026",
    "fork_name": "cs285-spring2026",
    "version": "Spring 2026 官方作业",
    "evidence": "https://github.com/berkeleydeeprlcourse",
    "language": "py"
  },
  {
    "course": "CS168",
    "repository": "berkeley-cs168/cs168-sp24-traceroute-student",
    "fork_name": "cs168-traceroute",
    "version": "2024 公开起点；2026 空仓库尚无代码",
    "evidence": "https://github.com/berkeley-cs168",
    "language": "py"
  },
  {
    "course": "CS168",
    "repository": "berkeley-cs168/cs168-sp24-routing-student",
    "fork_name": "cs168-routing",
    "version": "2024 公开起点；2026 空仓库尚无代码",
    "evidence": "https://github.com/berkeley-cs168",
    "language": "py"
  },
  {
    "course": "CS168",
    "repository": "berkeley-cs168/cs168-sp24-transport-student",
    "fork_name": "cs168-transport",
    "version": "2024 最近可用公开起点；2026 transport 仓库为空",
    "evidence": "https://github.com/berkeley-cs168",
    "language": "py"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-ruby-intro",
    "fork_name": "cs169-hw-ruby-intro",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-http-intro",
    "fork_name": "cs169-hw-http-intro",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-sinatra-saas-wordguesser",
    "fork_name": "cs169-hw-sinatra-saas-wordguesser",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-rails-intro",
    "fork_name": "cs169-hw-rails-intro",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-activerecord-practice",
    "fork_name": "cs169-hw-activerecord-practice",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-rspec-rails-intro",
    "fork_name": "cs169-hw-rspec-rails-intro",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-bdd-cucumber",
    "fork_name": "cs169-hw-bdd-cucumber",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-bdd-new-feature",
    "fork_name": "cs169-hw-bdd-new-feature",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "CS169",
    "repository": "saasbook/hw-agile-iterations",
    "fork_name": "cs169-hw-agile-iterations",
    "version": "当前教材官方练习；同名课程学期另核",
    "evidence": "https://github.com/saasbook",
    "language": "ruby"
  },
  {
    "course": "N2T",
    "repository": "nand2tetris/projects",
    "fork_name": "nand2tetris-projects",
    "language": "verilog",
    "version": "官方滚动 projects 1-12；以固定 SHA 为基线",
    "evidence": "https://www.nand2tetris.org/software"
  },
  {
    "course": "PKU-Compilers",
    "repository": "pku-minic/sysy-cargo-template",
    "fork_name": "pku-sysy-rust",
    "language": "rust",
    "version": "官方 Cargo 模板（2024 edition）；滚动文档核实于2026-11-02",
    "evidence": "https://github.com/pku-minic/sysy-cargo-template"
  },
  {
    "course": "USTC-CG",
    "repository": "USTC-CG/USTC_CG_26",
    "fork_name": "ustc-cg-2026",
    "language": "cpp",
    "version": "Spring 2026",
    "evidence": "https://github.com/USTC-CG/USTC_CG_26"
  },
  {
    "course": "mitweb",
    "repository": "weblab-workshops/catbook-react",
    "fork_name": "mit-weblab-catbook",
    "language": "js",
    "version": "2026 workshops 分支需逐项对应；主分支包含教学示例",
    "evidence": "https://site.weblab.is/schedule",
    "source_kind": "official-workshop-examples"
  },
  {
    "course": "mitweb",
    "repository": "weblab-workshops/skeleton",
    "fork_name": "mit-weblab-skeleton",
    "language": "js",
    "version": "官方 React/Express skeleton，最近发布2025；不是2026期次证明",
    "evidence": "https://github.com/weblab-workshops/skeleton"
  },
  {
    "course": "fullstackopen",
    "repository": "fullstack-hy2020/routed-anecdotes",
    "fork_name": "fullstack-routed-anecdotes",
    "language": "js",
    "version": "滚动课程2026：路由练习起点；课程已取消年度版本",
    "evidence": "https://fullstackopen.com/en/part0/general_info/"
  },
  {
    "course": "USTC-Compilers",
    "repository": "USTC-Compiler-2026/warm_up",
    "fork_name": "ustc-compiler-warmup",
    "language": "cpp",
    "version": "2026 Lab0；官方 homepage链接的预备实验仓库，主体实验另需平台",
    "evidence": "https://github.com/USTC-Compiler-2026/homepage/blob/main/docs/lab0/index.md"
  },
  {
    "course": "GAMES103",
    "repository": "games-webinar/GAMES103",
    "fork_name": "games103-official",
    "language": "csharp",
    "version": "官方2021课程HW1-HW4 Unity教学发行包；未发现更新期次",
    "evidence": "https://games103.games-cn.org/HW1/"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw0",
    "fork_name": "cs571-s26-hw0",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw0"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw1",
    "fork_name": "cs571-s26-hw1",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw1"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw2",
    "fork_name": "cs571-s26-hw2",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw2"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw3",
    "fork_name": "cs571-s26-hw3",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw3"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw4",
    "fork_name": "cs571-s26-hw4",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw4"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw5",
    "fork_name": "cs571-s26-hw5",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw5"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw6",
    "fork_name": "cs571-s26-hw6",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw6"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw7",
    "fork_name": "cs571-s26-hw7",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw7"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw8",
    "fork_name": "cs571-s26-hw8",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw8"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw9",
    "fork_name": "cs571-s26-hw9",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw9"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw10",
    "fork_name": "cs571-s26-hw10",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw10"
  },
  {
    "course": "CS571",
    "repository": "CS571-S26/hw11",
    "fork_name": "cs571-s26-hw11",
    "language": "js",
    "version": "Spring 2026官方HW；Fall2026组织当前无公开仓库，不冒充秋季",
    "evidence": "https://github.com/CS571-S26/hw11"
  },
  {
    "course": "HITOS",
    "repository": "DeathKing/hit-oslab",
    "fork_name": "hit-oslab-starter",
    "language": "c",
    "version": "历史HIT Linux0.11实验起点：2014环境脚本，2018归档；非2026新版，维护者署名HIT邮箱",
    "evidence": "https://github.com/DeathKing/hit-oslab",
    "source_kind": "archived-course-environment-not-current-official-release"
  },
  {
    "course": "CS110",
    "repository": "xuzheng465/Stanford_CS110",
    "fork_name": "cs110-legacy-starters",
    "language": "cpp",
    "version": "历史CS110 Stanford框架社区镜像，README说明提取starter；assign1/2仍为空函数，不冒充2026官方发行",
    "evidence": "https://github.com/xuzheng465/Stanford_CS110",
    "source_kind": "community-mirror-of-course-starters-not-current-official-release"
  }
]

`````

### scripts/csdiy/validate_catalog.py

`````python
"""Check the course index without network access or changing repositories."""
import ast
import json
from pathlib import Path
from catalog import CATALOG, IDS, ROOT

data = json.loads(CATALOG.read_text(encoding='utf-8'))
assert [c['id'] for c in data['courses']] == IDS
for course in data['courses']:
    for repo in course['verified_repositories']:
        assert repo.get('repository') and repo.get('version') and repo.get('evidence'), repo
        if repo.get('local_commit'):
            assert len(repo['local_commit']) == 40, repo
            assert repo.get('work_branch', '').startswith('edidada/') or repo.get('checkout_status', '').startswith('已有 checkout'), repo
    for result in course.get('lab_results', []):
        assert result.get('commit') and result.get('report') and result.get('run_url'), result
for source in Path(__file__).parent.glob('*.py'):
    ast.parse(source.read_text(encoding='utf-8'), filename=str(source))
for project in data.get('additional_projects', []):
    assert project.get('repository') and project.get('status') and (ROOT / project['report']).is_file()
    for result in project.get('results', []):
        assert len(result['commit']) == 40 and result.get('report') and result.get('run_url')
from render_catalog import render
before = (ROOT / '其他在线课程/csdiy.md').read_bytes()
render()
assert before == (ROOT / '其他在线课程/csdiy.md').read_bytes(), 'Run render_catalog.py and commit its output'
print('83 course rows, repository provenance, result links, Python syntax, and rendered index checked')

`````
