# EML Fall2026 Lab5：x86 内核、六种完整聊天比较与公开交付通过

最新结论：c04dbaa / 49012373804 原六项评价及六种实现的完整聊天比较均成功，九页PDF和41文件ZIP已更新校验。原题所选x86公开自学范围已完成；无正式身份提交或官方评分。以下早期“待做”记录按末尾终态更新。

[官方课程页面](https://hanlab.mit.edu/courses/2026-fall-65940)的Lab5链接指向[lab5_release文件夹](https://drive.google.com/drive/folders/1ZA9ZpLFHnEXr8sJ-e4lkJyMGvtoQ55A0)。公开文件夹HTML已实际读取，列出实验说明 `MIT_Efficient_AI_Lab_5_Optimize_LLM_on_Edge.docx`（file ID 1yquttSVqB-h_v1nL3AlRkc7QuPdcnavs）和报告模板（1t04rVyodmLKp53rZpq8mmZjdG12sjjGF）。文档预览页面也可读取；文件夹清单归档EML-lab5-evidence/public-folder-inventory.json。

远程获取工作流 [48995399897](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48995399897) 在源码 `b0833acf0e3ecb00d4413908b879556b8872efc1` 上成功。完整 artifact 16624414896（2,361,388 bytes）已下载，SHA256 `965f51dccc5709b396bdb0d6528cc05aac2a8955ba5de93fdb17db124e0699b8` 与 GitHub API digest 一致，全部 ZIP entry CRC 通过。两份原 DOCX 自身也通过 ZIP CRC 校验；正文、下载 URL、文件哈希及外链保存在 [证据目录](EML-lab5-evidence/48995399897/manifest.json)。这仅证明官方要求已获取，不代表实验通过。

官方指定 starter 为 [mit-han-lab/tinychat-tutorial](https://github.com/mit-han-lab/tinychat-tutorial)，W4A8 线性核量化组大小 32。只须实现本机 ISA，后续采用 GitHub Actions x86 CPU，并保留原始评价尺寸、次数和判定条件。ARM 路径不以 x86 结果代验。

| 必需实现 | 原始验收命令 | 当前状态 |
| --- | --- | --- |
| `kernels/starter_code/loop_unrolling.cc` | `./evaluate.sh loop_unrolling` | 四输出通道展开，低/高 nibble 分组缩放；待远程验收 |
| `kernels/starter_code/multithreading.cc` | `./evaluate.sh multithreading` | 原四线程按输出列无重叠划分；待远程验收 |
| `kernels/starter_code/simd_programming.cc` | `./evaluate.sh simd_programming` | AVX2 解包、零点减 8、符号转移和 maddubs 点积；待远程验收 |
| `kernels/starter_code/multithreading_loop_unrolling.cc` | `./evaluate.sh multithreading_loop_unrolling` | 四线程按四列组划分，合并通道展开；待远程验收 |
| `kernels/starter_code/all_techniques.cc` | `./evaluate.sh all_techniques` | 原八线程、AVX2、四量化块展开；待远程验收 |

先运行 `./evaluate.sh reference` 建立同一 runner 基线，再执行五项及无参数完整评价，记录 sanity check、GOPs、时延、CPU/线程和编译配置。每项报告需包含代码、相对于 reference 的性能及原因；虚拟 runner 的测量仅代表该 runner，不冒充个人电脑结果。

官方还要求下载原始 `LLaMA_7B_2_chat` 的 `QM_x86` 模型，并以 `./chat` 部署聊天机器人；端到端结果尚未取得。不能只通过内核检查便宣称完成模型部署。交付包括填写报告后导出的 PDF，以及相对 starter 的 `{studentID}-x86.patch`；当前没有学生身份，不虚构 ID，也不提交 Canvas。最终公开自学包须保留未替换身份字段，并明确无正式评分。

实现位于独立仓库 [edidada/tinychat-tutorial](https://github.com/edidada/tinychat-tutorial/tree/edidada/eml-lab5)，分支 `edidada/eml-lab5`，基于官方 `f24121529bbbb34582bbc78f0f7c36bd3488fc26`。代码提交 `47f8f42bf06b7499b11de8d234927fb8a9ca642f`；首次 run 48996292657 在构建前生成 patch 时失败，原因是 checkout 默认浅克隆没有 starter 对象，未执行内核测试。工作流改用完整历史后，`84844236126167fa157c3d16171ba3594ce6b001` 的 [48996382323](https://github.com/edidada/tinychat-tutorial/actions/runs/48996382323) 正在运行，尚无性能或通过结果。

工作流保留原 `evaluate.sh`、Makefile、reference 与 `test_linear.cc`。当前源码中的原测试为 m=1、n=32000、k=4096，warmup 一次、计时十次；不把手册例图的 Count=100 当成当前源码参数。`MAKEFLAGS=-l2` 仅限制构建负载，未替换原 `-O0` 编译配置。原脚本不保证每个 `test_linear` 的失败都会成为最终退出码，因此额外要求六项均输出 Passed、无 Fail、各自十次计时及正 GOPs，才可通过工作流。模型下载沿用官方脚本与 QM_x86 的原 MD5，未替换模型。starter 遗留的无 URL whisper.cpp gitlink 不属于本实验构建依赖，仅初始化固定 JSON 子模块。

完整要求和报告模板的提取正文见证据目录。旧“未公开”仅为历史快照，不再用于排除 Lab5；当前无性能数据、模型部署结果或提交 PDF。

## 原始 x86 内核验收终态

`84844236126167fa157c3d16171ba3594ce6b001` / [48996382323](https://github.com/edidada/tinychat-tutorial/actions/runs/48996382323) 已 completed-success：原六项 sanity check 全部 Passed，无 Fail，每项原计时 Count=10。官方 QM_x86 模型下载通过原 MD5 校验。runner 为 Intel Xeon 6975P-C、4逻辑CPU（2核×2线程），原 `-O0 -mavx2 -mfma` 等编译标志保留。

| 实现 | 平均时延 ms | GOPs | 相对 reference 加速 |
| --- | --- | --- | --- |
| reference | 251.509003 | 1.042282 | 1.00× |
| loop_unrolling | 128.953003 | 2.032863 | 1.95× |
| multithreading | 97.971001 | 2.675711 | 2.57× |
| simd_programming | 102.300003 | 2.562502 | 2.46× |
| multithreading_loop_unrolling | 66.980003 | 3.913742 | 3.75× |
| all_techniques | 35.172001 | 7.453180 | 7.15× |

展开在同一激活块上累积四个输出通道，减少重复读取和循环控制；线程划分无重叠输出列，在4逻辑CPU上并行，收益受核数、调度和带宽限制；SIMD一次解包64个4bit权重，并以AVX2点积代替逐元素标量计算；组合版本同时展开量化块并分配8线程。加速不相乘，8线程也不代表8倍硬件并行。这些是该虚拟runner和原O0配置下的实测，不推广为优化发布构建或个人设备性能。

完整 artifact 16625689893 为10187 bytes，SHA256 `126f3417d2a4357da4076fad3eaf13b6a3800ab66335fe8a890d467182a98b15` 与 API digest 一致，全部 ZIP CRC 通过。原日志、模型下载校验、完整环境、相对starter patch、summary及下载字节哈希均已[归档](EML-lab5-evidence/48996382323/summary.json)。尚无报告PDF，patch尚未填学生ID，无Canvas提交。

后续 `d913da83f085c18b949b068ab0a342ae10eba4b4` / [48996840002](https://github.com/edidada/tinychat-tutorial/actions/runs/48996840002) 正在重跑原六项评价，并直接驱动未改动的 `./chat` 完成一轮对话。保留原512生成上限和采样配置，识别第二个 USER 提示后终止原交互循环并记录停止原因；尚未取得部署结果，不把内核通过当作聊天通过。

## 最终源码单轮聊天与报告交付

最终远端分支 `d913da83f085c18b949b068ab0a342ae10eba4b4` / [48996840002](https://github.com/edidada/tinychat-tutorial/actions/runs/48996840002) 已 completed-success。同一源码原六项评价均 Passed；实际 AMD EPYC 7763 runner（4逻辑CPU）的 reference 平均335.128998 ms、all_techniques 53.793999 ms，组合内核加速 **6.229858倍**。其余平均时延依次为 loop194.272995、thread142.087997、SIMD200.013、thread+loop90.517998 ms。最终PDF采用本次AMD数据；前一次Intel的7.15倍保留为独立历史记录，不拼接不同runner基线。

原始 `./chat` 实际回答 **The answer to 2 plus 2 is 4.** 并返回下一个 USER 提示。启动至下一提示共153.071317秒；原decode profiler为13步、平均3163.947021 ms、合计41131.320312 ms，后者不含初始prompt处理。保留原512生成上限和原采样配置。因原程序无限交互，harness仅在确认完整对话结束后SIGTERM，记录returncode=-15及停止原因；不把它解释成模型崩溃。内核summary在chat前生成，其chat_deployment_verified=false只反映该阶段；单独chat-summary.json的completed_turn=true证明后续结果，原下载文件未改写。

完整 artifact 16626432788 为12168 bytes，SHA256 `d38143e95c893a4e82f27aa5cf8343aaf28b2676ceabea25dd4b125962b06190` 与API digest一致，全部ZIP CRC通过。原日志、配置、两个summary及完整下载验证已[归档](EML-lab5-evidence/48996840002/chat-summary.json)。远端分支SHA另经git ls-remote核对；无本地课程构建或推理。

公开自学交付如下，均已生成并验证：

- [8页PDF报告](EML-lab5-delivery/output/pdf/EML-lab5-report.pdf)：每项代码diff、GOPs、性能解释、环境与聊天结果；八页已渲染并逐页检查。SHA256 `8a7c7360a7e749a41b93fdffef2d20409ced2f120aee6dcefbf60b3152d9b430`。
- [x86补丁](EML-lab5-delivery/self-study-x86.patch)：在独立干净官方f241215 worktree中git apply --check和实际apply均通过，五个结果Git blob与最终验收源码逐字节相同；完整源文件也附带。
- [公开自学ZIP](EML-lab5-delivery/output/EML-lab5-public-self-study.zip)：46282 bytes、26文件，SHA256 `f6692c5847b3a697a9c8ed6853e1ed62a20fb9342ea8e24f368115483f3ae75d`，全部CRC及每文件SHA复核通过；[清单](EML-lab5-delivery/package-verification.json)记录原始字节。

未提供学生ID，补丁命名self-study-x86.patch，不冒充课程身份文件，不提交Canvas，不声称正式得分。五项内核正确性、GOPs性能报告及一次原聊天部署已有证据；概述中提及的“每种技术端到端时延改善”还需要独立完整比较，单次chat不提供该结论。ARM路径和个人物理电脑性能不在本次x86远程验收范围。

## 六种实现的端到端比较已启动

`c04dbaa300b316d991f508776894de70f2b7bf9d` / [49012373804](https://github.com/edidada/tinychat-tutorial/actions/runs/49012373804) 正在同一runner上按reference、loop、thread、SIMD、thread+loop、all顺序，分别执行原evaluate.sh单项检查并运行一轮原chat。模型只下载一次，保留原prompt、512生成上限和采样参数；归档每次完整响应、原decode profiler与进程启动至下一USER提示的整轮耗时。summary将检查六轮均完成并披露响应/步数是否一致，单次顺序观测不提供置信区间或普遍加速结论。尚未取得比较终态；原d913da8的报告和单轮结果仍保留原源码绑定。

同一c04dbaa的原六项完整评价和单轮聊天回归49012373684现已completed-success；只改harness参数化及新增比较工作流，五个内核未改动。以上任务不取消或替换正在运行的Lab4量化比较。

## 六种完整聊天终态与最终公开交付

`c04dbaa300b316d991f508776894de70f2b7bf9d` / [49012373804](https://github.com/edidada/tinychat-tutorial/actions/runs/49012373804) 已completed-success。同一AMD EPYC7763、4逻辑CPU runner顺序执行原reference与五种优化，每种先通过原m1/n32000/k4096、10次计时的内核正确性检查，再使用原QM_x86模型完成一整轮聊天。原模型MD5、O0/AVX2/FMA编译选项、512生成上限和采样配置保留；六种都返回下一个USER提示后才由harness停止交互循环。

| 实现 | 内核均值ms | 内核GOPs | 完整轮次秒 | decode均值ms / 步数 | 观察到的整轮时间比 |
|---|---:|---:|---:|---:|---:|
| reference | 335.207001 | 0.782034 | 879.730 | 16866.980 / 12 | 1.000 |
| loop unrolling | 193.897995 | 1.351963 | 525.222 | 10054.620 / 12 | 1.675 |
| multithreading | 142.330994 | 1.841785 | 401.899 | 7938.631 / 12 | 2.189 |
| SIMD | 200.576996 | 1.306949 | 542.769 | 10192.583 / 13 | 1.621 |
| thread+loop | 90.688004 | 2.890592 | 254.438 | 5023.132 / 12 | 3.458 |
| all techniques | 53.324001 | 4.915996 | 152.785 | 3139.867 / 13 | 5.758 |

本次同runner组合**线性内核**加速约6.286倍，不能混用旧Intel7.15或旧AMD6.23基线。整轮包括进程/模型初始化、prompt处理、采样、decode及返回下一提示，原decode profiler不含初始prompt处理，二者计时范围不同。

全部使用同一问题，但输出略有不同：reference/loop/thread/thread+loop为“The answer to 2+2 is 4.”，SIMD/all为“The answer to 2 plus 2 is 4.”，对应12/13个profile步骤。因此5.758等整轮比值是不同实际生成工作的观察值，**不是等token工作量的受控加速比**。每种仅一次顺序观察，无随机顺序控制或置信区间；不声称普遍性能。原summary的responses_identical=false和decode_counts_identical=false原样保留。

完整artifact16635226907为18743字节，SHA256 `12f40474f59a7d59a9c010c29c832244ca278513c763e63e1068beb146e4635c` 与API digest一致，全部ZIP CRC通过。[六次原summary](EML-lab5-evidence/49012373804/chat-comparison-summary.json)、每次原评价日志/聊天记录、环境、模型校验和完整下载验证均归档。`derived-kernel-summary.json`明确标为从同run原日志解析；没有改写下载结果。

最新[九页PDF](EML-lab5-delivery/output/pdf/EML-lab5-report.pdf)已补齐六次聊天表和上述限制，九页全部渲染检查，SHA256 `a57acc714f70de04174e960bfc88d10d3b8d75f8f2246385a87247d47a1e29da`。最新[41文件ZIP](EML-lab5-delivery/output/EML-lab5-public-self-study.zip)为56476字节，SHA256 `17ba1634b32828cbcbbd4a1d24a5ddb7dffc333a8fad5e4af089f72dd5d49772`，全部CRC及逐文件SHA通过，[清单](EML-lab5-delivery/package-verification.json)记录实际字节。此版本替代当前交付路径的旧八页版本，旧哈希仅为上文历史快照。补丁仍逐字节相同，另经git diff确认d913da8→c04dbaa五个内核没有变化；已实际应用的官方starter审计继续有效。

逐项核对官方公开要求：所选x86五项优化实现、原正确性与GOPs、每项机制解释、原模型聊天部署、各技术端到端观察、含代码PDF和可应用patch均具备证据。故所选x86公开自学范围完成；不虚构学生ID、Canvas提交、官方分数、ARM结果或个人物理设备性能。

当前提交回归工件16633202309已完整核验：10701 bytes，SHA256 `bc699aa4013748e3467548f1a947871c717130282a891c4548ff7fdbbdca9ce0` 与API digest一致，全部ZIP CRC通过。六项Count=10、原单轮chat completed_turn=true，两个summary均指向c04dbaa；当前内核patch与已交付d913da8补丁逐字节相同。[原始日志与summary](EML-lab5-evidence/49012373684/chat-summary.json)已归档，不改写先前PDF或混合不同runner的性能值。六种完整聊天比较49012373804仍在运行，未以本次单轮回归代验。
