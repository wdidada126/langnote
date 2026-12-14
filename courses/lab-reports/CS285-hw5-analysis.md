# CS285 Spring 2026 HW5：离线RL（远程验收中）

SAC+BC 与 IQL 在两项 OGBench 任务均达到各自要求，FQL cube 的 α=100 在百万步达到 96%。FQL soccer 调参继续运行，完整报告和作业 ZIP 待交付。

独立分支 `edidada/hw5`，源码 `8f97417c418e0fbef627717613caf13422deb9f1` 与远端一致；[Actions 48953116730](https://github.com/edidada/cs285-spring2026/actions/runs/48953116730) 8项新增独立数值检查已completed-success，完整日志Ran 8 tests / OK且无traceback；不代表真实OGBench训练或整份作业完成。

已实现SAC+BC的双Q均值无熵Bellman备份、终止掩码、重参数策略/Q/按动作维度均值BC/熵项，以及Polyak同步；IQL实现人口expectile回归、V备份、按优势加权log-prob并把权重上限设100；FQL实现BC流匹配、10步Euler、共享噪声蒸馏、one-step策略评估与备份。蒸馏不裁剪学生动作且教师无梯度，送入critic才裁剪；双Q损失按每个critic的batch均值求和。保留原网络、任务配置、数据加载、pyproject及lock，只移除新版W&B不支持的start_method并允许离线日志。

8项新增独立检查验证精确expectile、三种终止Bellman目标/目标无梯度、Polyak、Euler时间网格、精确流匹配、IQL权重裁剪、FQL蒸馏裁剪及教师隔离、三种完整更新的有限指标和评估动作边界。合成夹具不证明真实OGBench成功率。CPU检查显式TORCH_COMPILE_DISABLE=1是调试模式，未改原compile装饰器；ogbench1.2.0和MuJoCo3.4.0与原lock对应，未声称整个联合解析环境完全冻结。

[官方要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)的真实数据百万步调参、各任务成功率、曲线/比较报告、指定目录小于100MB交付包和正式提交均待完成。后续须保留原真实任务、数据与步数，不以小网络或合成数据替代。安全及TS/JS继续跳过，全目标active。

首轮真实OGBench训练已配置独立hw5-training.yml：SAC+BC/IQL/FQL各cube与soccer，共六组，原256×4网络、batch256、百万步、25回合评估，IQL expectile=.9。CPU Actions每组保留checkpoint和完整日志，330分钟超时退出仍属未完成，可从同名工件恢复；额外cube alpha扫描与奖励验收仍待完成。源码分支新增CI提交18b920b，旧数值检查证据8f97417不冒充新HEAD验收。首次dispatch因工作流不在默认分支返回404，已改分支路径限定push触发。


最新48954437862：SAC+BC cube/soccer两job终态failure，IQL两组运行、FQL两组排队。失败原因及checkpoint需核对，不计百万步完成，也不因观察超时重启整组。


2026-12-12 工件复核：原训练 SHA `18b920b1a9271b82b39dc4dbc3148243b2d7bc82` 的 SAC+BC cube 工件 `16619383860` 中，原始 eval.csv 已到 1,000,000 步，最后成功率 1.0（25 回合），100k–900k 为 0.88–0.96；flags.json 确认 alpha=100、原 256×4 网络及 batch256。所选条目已通过 ZIP CRC 并归档到 `CS285-hw5-evidence/48954437862/sacbc-cube/`。这证明评估记录存在，尚不证明 checkpoint 完成状态，也不把失败 job 改记成功。新增仅审计既有工件的工作流，源码 `94af8979c9a5ea2bcb193bae701c7bee2a5bca68`，run [48988905148](https://github.com/edidada/cs285-spring2026/actions/runs/48988905148) 当前 queued，未作为通过证据；相同 SHA 的数值检查 48988905056 亦待完成。未重启训练。

补充终态：审计 run 48988905148 的 cube job completed-success；远程 torch.load 确认 checkpoint_status=completed、next_step=1000001，checkpoint SHA256 `652dd405224da75fcb170d072aa2fc36ab02b86ba84658a8970985a3c97208ad`，原始 audit.json/log 已归档。因此 cube alpha100 这一组已验证百万步及最终 100% 成功率；原训练 job failure 仍保留，原因尚待日志确认，不冒称原工作流成功。soccer 审计因缺少仅训练结束时生成的 flags.json 而失败，不能据此判定 checkpoint 状态；修正审计输出顺序的提交 f347fa1 已推送，将先保存部分状态再检查完成条件。94af897 的独立数值检查 48988905056 completed-success；最新 f347fa1 尚待检查，不混用 SHA。

Soccer 部分进度已由修正审计 48989137277 / f347fa1 远程确认：checkpoint_status=running，next_step=600001，SHA256 `d2ce389eaebb3dfec5bbb90e4a08bf8d42ea8eedc212f3fbdda54d1d012177f1`，600k 评估成功率 0.28；audit.json/log 已归档。该审计整体 failure 符合尚未完成百万步的状态；f347fa1 独立数值检查 48989137258 success。新增专用续训工作流，源码 `05eeac4a6f0d6ab8ad15dad00fe2d124fe3d77d8`，[48989377163](https://github.com/edidada/cs285-spring2026/actions/runs/48989377163) 已 in_progress：下载原工件并严格校验上述哈希与600001，再保留原网络/数据/配置/优化器/RNG继续至1000000。末尾 checkpoint 验收也使用同一 uv 依赖环境，避免训练环境与系统 python 不一致。最新数值检查尚待终态；续训启动不等于完成。

05eeac4 的独立数值检查 48989377130 已 completed-success，续训 48989377163 已下载工件成功且训练步骤 in_progress；未以检查成功替代训练终态。

已取得原 job 日志最后24,000字节并归档（仅尾部节选，非完整日志）：150568985228 cube 在训练结束后由系统 python 验收时报 ModuleNotFoundError: torch、exit1；150568985310 soccer 达330分钟限制，KeyboardInterrupt、exit124。与 cube completed checkpoint / soccer running checkpoint 一致。专用 soccer 续训工作流已用 uv 环境进行最终验收，原六组训练工作流的系统 python 校验缺陷尚未直接修改，以免路径 push 触发六组重复训练；待原队列终态后修复并复用原工件。

## Soccer alpha10 百万步续训终态

`05eeac4a6f0d6ab8ad15dad00fe2d124fe3d77d8` / [48989377163](https://github.com/edidada/cs285-spring2026/actions/runs/48989377163) 已 completed-success。工作流先校验原48954437862的checkpoint SHA和next_step=600001，训练后在同一uv依赖环境重新加载最终checkpoint，断言status=completed、next_step=1000001，实际控制台输出 `HW5_FULL_MILLION_STEP_TRAINING_COMPLETED`。不是仅凭eval.csv推断完成；[终态证据](CS285-hw5-evidence/48989377163/completion-summary.json)及控制台记录已归档。本地只计算文件字节哈希，未加载或执行模型。

原网络256×4、batch256、alpha10、seed0、25回合评估与原百万步预算保留。完整eval.csv包含0至1000000每100000步的11条记录。700k/800k/900k/1000k的成功率分别8%/16%/8%/16%；最终16%（4/25），全过程最好28%（7/25，发生在续训前600k）。本次补齐预算，没有提高历史最好值；单seed、每点25回合不证明稳定泛化。最终及最好成功率均超过题目SAC+BC soccer的5%目标，但额外cube alpha扫描、IQL/FQL、全部比较与整份交付仍未完成。

![Soccer 原百万步成功率](CS285-hw5-evidence/48989377163/soccer-success.png)

图按原CSV绘制并已目视检查，虚线标记原600001 checkpoint的续训位置。完整Actions artifact16628053337为13035291 bytes，SHA256 `0c40fc1f85a53ab9eebbbc152dbe9a6b806428ab70f6506cd6c88ea9bdcc7fe0` 与API digest一致，所有ZIP entry CRC通过。最终checkpoint9346489 bytes、SHA256 `a637bf1b28679ac6c7d8d2cee79b72e93b3c32fc6329b23ff0e8da787ddc8c41`。完整包已下载至本地Temp，报告仓库保留checkpoint哈希、原CSV/flags/命令/续训来源，以及无损gzip压缩的完整5003631-byte训练日志；解压后的日志SHA256 `1ec694083d276dd6dbf0143d883c9f0a0f12477372c9933f5a10debf10b4899f`。

原六组工作流48954437862中，IQL cube/soccer仍in_progress、FQL cube/soccer仍queued；未重启现有队列，也未把原失败的SAC+BC jobs改记为成功。cube已完成的独立审计证据与本次soccer成功续训分别保留。

## IQL/FQL 原队列终态复查（2026-12-13）

原48954437862现已completed-failure，六个job全部结束；不再沿用上文IQL运行/FQL排队的历史状态。四组IQL/FQL各有12MB左右原工件，尚需区分实际训练步数、checkpoint状态及是否只是末尾系统python缺torch导致失败；job failure本身不证明百万步未运行，也不证明已完成。

`763c996`新增专用四组只读工件审计，不重新训练：下载原48954437862各工件，在uv的torch环境重载原checkpoint，记录status/next_step/SHA256、optimizer/RNG、模型tensor形状、完整原eval.csv与命令。原六组训练workflow的末尾验收改用同一uv环境，修复已知系统python缺torch问题，并改为手动触发，避免修复本身自动重复六组训练。源码中的模型/损失/数据/预算没有改变；等待审计结果后仅恢复实际未完成项。正式全比较及额外alpha扫描仍待完成。

审计 [49067559281](https://github.com/edidada/cs285-spring2026/actions/runs/49067559281) 已completed-success，四组均实际重载确认status=running，未达到原百万步。原命令、网络tensor形状、optimizer/RNG和完整评估行均[归档](CS285-hw5-evidence/49067559281/derived-partial-results.json)，四个完整审计工件的SHA256与API一致、全部CRC通过；审计成功仅表示状态读取/核对成功。

| 原组 | checkpoint next_step | 最后评估步 | 最后部分成功率 | 部分最好 |
|---|---:|---:|---:|---:|
| IQL cube α3 | 600001 | 600000 | 80% | 80% |
| IQL soccer α3 | 500001 | 500000 | 8% | 20% |
| FQL cube α1 | 700001 | 700000 | 0% | 0% |
| FQL soccer α1 | 700001 | 700000 | 0% | 0% |

FQL两组到700k仍零成功率，不能用完成训练或低损失替代成功率达标。重新核对[官方HW5](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)：cube需要最终>80%、soccer需要百万步以内最好>30%，还需实际调参。现有公式/均值Bellman/10步Euler/共享噪声蒸馏按原题保留；没有仅凭零成功率便改算法或评估任务。后续SAC+BC/IQL的cube各至少三种alpha曲线、FQL调参及最终交付仍未满足。

源码 `a148c7e218b0f3275fd57fc43f66392b957bae39` / [49067882061](https://github.com/edidada/cs285-spring2026/actions/runs/49067882061) 已开始仅这四组续训。先严格检查原checkpoint哈希及上述next_step，再从原optimizer/RNG恢复，保持256×4网络、batch256、seed0、25回合评估、原alpha及IQL expectile0.9，并继续到原1000000，不增加预算。当前IQL两job运行，FQL两job排队；原run及其训练日志保留，结束后仍须重载证明completed/1000001并检查实际成功率。a148c7e的49067881933八项独立检查success；763c996的49067559171检查亦success。

四个原训练完整ZIP现均下载完成并逐包核对API SHA256/全部CRC，原checkpoint字节SHA与远程审计逐一一致。[原CSV、命令及无损gzip完整训练日志](CS285-hw5-evidence/48954437862/)已归档，权重留在已验证完整工件，逐文件原始哈希另存。四份原日志均以KeyboardInterrupt结束；实际最后训练日志步为IQL620k/530k、FQL730k/780k，但可恢复checkpoint仍分别600001/500001/700001/700001，不把CSV更后步数当成已保存状态。

这也暴露后续恢复的日志一致性问题：旧Logger直接追加原train.csv，可能保留checkpoint之后已经回滚的记录。`6af92b150220d1fd867e4ff8298d1715dea10c57`已修复未来运行：开始恢复时按checkpoint next_step保留有效前缀、按步数去重，原CSV先另存备份，再原子更新日志；优化器、数据和学习步数未改。新增恢复/重新追加真实CSV的独立测试，连同原八项检查在 [49069072760](https://github.com/edidada/cs285-spring2026/actions/runs/49069072760) 全部success（九项）。完整884字节检查工件SHA256 `5f567df57e277907236bf4d0307e25048beb43930b810c567c2313ae4a53c6c5` 与API一致、CRC通过。

正在运行的49067882061仍明确绑定a148c7e，没有被这次日志修正取消或重启；其未来train.csv需要按实际恢复来源审阅，不能称已经使用6af92b1新逻辑。原eval.csv各点与已保存checkpoint一致，最终成功率和完整预算仍以终态重新加载验证为准。

## 原百万步 alpha 对照已启动

源码 `5f4ac7997ddc75d9324cc6915a75952fc9afe8ab` / [49070186263](https://github.com/edidada/cs285-spring2026/actions/runs/49070186263)新增八组原预算实验：SAC+BC cube α30/300，与已完成α100组成三值比较；IQL cube α1/10，与正在续训的α3组成三值比较；FQL cube α30/100、soccer α3/10，针对原α1尚为零成功率补实测调参。每组保持原256×4网络、batch256、seed0、25回合评价及百万步预算，IQL expectile0.9、FQL原10步Euler；没有以小网络或少量步数替代对照。

新增可选segment_steps/max_runtime_seconds只控制何时保存running状态并交接远程job，不修改training_steps=1000000或全局步数。每段最多350000次更新/270分钟，最多四段依次恢复原agent/optimizer/NumPy/Torch状态；完成时仍须证明completed/next_step=1000001及最终百万步评价。数据/源码/依赖哈希、实际运行库版本、参数和每段真实状态均记录；恢复前验证身份一致。日志按checkpoint有效前缀恢复，最终审计要求训练步数唯一有序且不超出保存状态。

新十项独立检查在49070186202及该sweep的checks gate均success：除原九项外，实际离线FQL训练循环17次更新的连续运行与7次+恢复逐值比较agent、target、Adam、全局RNG和两个CSV完全一致。这是小夹具的恢复机制证据，不是百万步训练或OGBench环境状态逐位等价证明。正式分段使用原离线checkpoint语义，不声称重新构造的OGBench评价环境状态逐位一致。

当前sweep仅SAC+BC α30/300第一段在运行，其余组合等待；没有完整alpha比较终态，不预写敏感性或FQL改进结论。原49067882061四组续训和HW3 Pacman运行没有被该新实验取消或替换。最终达标、三值完整曲线、PDF和小于100MB交付包仍待实际结果。

十项检查的完整工件16657796458为1116字节，SHA256 `043bb6fbd31e523210dfb6611ffc45fad627849c873af0f8490490a217106d0c` 与API一致，所有ZIP CRC通过。[原日志](CS285-hw5-evidence/49070186202/hw5-checks.log)实际输出Ran10/OK，原run JSON绑定5f4ac79；不以较早九项检查代替新分段代码验收。

## IQL 两组原百万步续训完成（2026-12-13）

原续训源码仍为 `a148c7e218b0f3275fd57fc43f66392b957bae39` / [49067882061](https://github.com/edidada/cs285-spring2026/actions/runs/49067882061)。其中 IQL cube job `150934374996` 和 soccer job `150934375270` 已 completed-success；FQL 两 job 仍运行，因此整个 workflow 尚未终态，不能把两个成功 job 写成整个 run 成功。

两组分别从已审计的原 `600001`、`500001` checkpoint 恢复，保持原数据、256×4 网络、batch256、seed0、alpha3、expectile0.9、25 回合评价及总百万步预算。实际工作流在训练前严格匹配原 checkpoint SHA 和状态，结束后在同一 uv/torch 环境重新加载 checkpoint，确认 `status=completed`、`next_step=1000001`，并核对最后评价步/原预算均为 1000000。完成摘要、job 元数据及原命令已归档；本地仅计算字节哈希和读取 CSV/JSON，未执行 torch 或模型。

| IQL α3 | 原保存步 | 最终 / 全程最好成功率 | 官方 IQL 最终目标 | 实际判定 |
|---|---:|---:|---:|---|
| cube | 600001 | 84%（21/25）/ 96%（24/25） | >60% | 本组原预算及门槛达到 |
| soccer | 500001 | 8%（2/25）/ 20%（5/25） | >5% | 本组原预算及门槛达到 |

目标来自[官方 HW5 第3.2节](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)，不能混用后面 FQL 的 >80% / 最好 >30% 目标。两组原 eval.csv 均严格保留 0–1000000、每100000步的11条记录。cube 700k/800k/900k/1000k 为 96%/84%/76%/84%；soccer 600k–1000k 为 12%/16%/12%/16%/8%，未超过恢复前400k的20%。单 seed 及每点25回合结果不证明稳定泛化或显著优于其他算法。

![原始百万步 IQL 成功率](CS285-hw5-evidence/49067882061/iql-success.png)

原始 flags 中 `log_name` 沿用配置创建时的 a10 字面标签，实际命令、`agent_kwargs.alpha`、`exp_name` 均明确为 alpha3；未按展示标签误报为 alpha10。当前续训确实使用旧 a148c7e 日志逻辑：cube 原 train.csv 有103行、610k/620k各出现两次；soccer 有104行、510k/520k/530k各出现两次。旧 checkpoint 之后的初次记录属于随后被回滚的更新。原文件以 `train-raw.csv` 保留；另存按每步最后一次记录生成的 `train-valid-last-per-step.csv`，两组均为101个唯一、有序的0–1000000步。删除的原行索引和步数写入审计，不改写或冒称原始日志已自动修复。未来 alpha 对照继续使用已验证的前缀恢复逻辑。

完整 cube artifact `16663560171` 为17520620 bytes，SHA256 `2b57fdb602d6e18e4919cb24fd8916f12b04a05bb02ecf4b536fc7bc283b0332`；soccer artifact `16664206691` 为18103478 bytes，SHA256 `af1d2e3f25e63943f832ebaf08a14eeba4bbdecb0eac6fe150995b1c500aeb76`。两包均匹配 API digest，全部 ZIP CRC 通过；下载后的实际 checkpoint SHA 与远程重载摘要逐一一致：cube `896f5c0f48993d9b08d2d572c9c48533225e82c3b5ec1cae62ca37be63e3264c`，soccer `f872f21f94d8edb2de2fd198a0138c4bad60a19c9558acc26beb4212e3270154`。

[两组终态审计](CS285-hw5-evidence/49067882061/iql-completion-audit.json)、每组原完成摘要/命令/flags/eval.csv、原始与派生 train.csv、训练日志无损 gzip 及逐文件哈希均归档。当前选定 alpha 下 SAC+BC 的 cube/soccer 最终成功率100%/16%，IQL 为84%/8%；这只是当前两对实际实验，至少三种 alpha 的完整敏感性曲线仍在训练，暂不能形成完整敏感性结论。IQL 第2题尚缺完整三值对照，FQL、全部比较、PDF与正式小于100MB交付包也未完成；不将两组预算达标冒充整份 HW5 完成。

## FQL α=1 两组完成原百万步预算

`a148c7e218b0f3275fd57fc43f66392b957bae39` 的 [49067882061](https://github.com/edidada/cs285-spring2026/actions/runs/49067882061) 四个 job 均已成功结束。两个 FQL job 分别为 cube `150934375258` 和 soccer `150934375187`。两组从各自审计过的 700001 步状态继续，使用同一配置的 256×4 网络、batch 256、seed 0、10 步 Euler 与每次 25 回合评估。远程工作流重新加载最终 checkpoint，确认 `completed`、`next_step=1000001`，以及最后评估步为 1000000。

| FQL α=1 | 最终成功率 | 最好成功率 | 作业标准 | 判定 |
| --- | ---: | ---: | --- | --- |
| cube | 0% | 0% | 百万步最终 >80% | 未达到 |
| soccer | 4%（1/25） | 4%（1/25） | 百万步内最好 >30% | 未达到 |

原始 CSV 每组都有 11 个评估点。cube 全程为零，soccer 在最后一次评估才记录到一次成功。α 对照仍在同一百万步预算下运行，cube 为 30/100，soccer 为 3/10。[官方 HW5 4.4 节](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)

cube 工件 `16672659393` 共 18061661 字节，SHA256 为 `64d8ece8b445e3c105b2893301d338132d9eaaddab9b6a856b4dfd4b8463cc1f`。soccer 工件 `16670060027` 共 17842711 字节，SHA256 为 `827d06e7537a0cfce22aa4ee988cd46d90b9c41a811ed102b5f198e2e36a6e5a`。两包整包 SHA256 与 API 一致、所有 ZIP 条目 CRC 通过，最终 checkpoint 的字节哈希与远程实际重载摘要一致。

原 train.csv 保留 104/109 行，回滚前的重复点分别为 710k–730k 和 710k–780k。另存每步保留最后一条的 101 行派生视图。归档含原 CSV、配置、命令、完整训练日志的无损压缩、job 日志尾部与逐文件哈希。FQL 目标、三值对照、PDF 与提交 ZIP 仍待完成。[FQL 终态审计](CS285-hw5-evidence/49067882061/fql-completion-audit.json)

## SAC+BC cube 三组 α 对照

α=30 和 α=300 的四个分段 job 均成功结束，实际更新在第三段达到百万步。第四段重载已有终态并再次核对哈希，两个 checkpoint 均保持 `completed/1000001`。与此前通过独立实载审计的 α=100 合并，三组均为 seed 0、同一 cube 任务、25 回合评估。两代提交之间，SAC+BC agent、配置和 `uv.lock` 内容一致，训练入口增加了分段和恢复功能。[分段 Actions](https://github.com/edidada/cs285-spring2026/actions/runs/49070186263) · [三组审计](CS285-hw5-evidence/49070186263/sacbc-cube-three-alpha-audit.json)

| α | 最终成功率 | 最好成功率 | 末 100k 训练记录的平均 actor MSE |
| ---: | ---: | ---: | ---: |
| 30 | 4%（1/25） | 72%（18/25） | 0.049236 |
| 100 | 100%（25/25） | 100%（25/25） | 0.040952 |
| 300 | 92%（23/25） | 100%（25/25） | 0.038234 |

α=100 和 300 达到百万步最终 >75% 的要求，α=30 在 500k 达到其最高点后回落。随 α 增加，末段记录的 actor MSE 下降。α=300 在 100k 时已达到 100%，α=100 的最终成功率最高。三条曲线来自一次 seed 0 对照。[官方 HW5 SAC+BC 要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)

![cube 三组 α 的成功率和 actor MSE](CS285-hw5-evidence/49070186263/sacbc-cube-alpha-comparison.png)

两个新工件 `16675336697` 和 `16675502309` 的整包 SHA256 均与 API 一致，全部 ZIP 条目 CRC 通过，checkpoint 实际字节哈希匹配远程终态摘要。原 eval/train CSV、四段命令、摘要和训练日志归档。IQL 与 FQL 的后续组合仍在同一工作流执行，完整 HW5 PDF 和提交 ZIP 待完成。

## IQL cube 三组 α 对照

α=1 和 α=10 的分段训练均在第三段完成百万步，第四段重载相同的终态 checkpoint。和此前的 α=3 续训一起，三组均用 seed 0、expectile 0.9、同一 256×4 网络和每点 25 回合。两份训练源码之间，IQL agent、配置及 `uv.lock` 一致，训练入口的恢复与日志实现不同。[分段 Actions](https://github.com/edidada/cs285-spring2026/actions/runs/49070186263) · [三组审计](CS285-hw5-evidence/49070186263/iql-cube-three-alpha-audit.json)

| α | 百万步最终成功率 | 全程最好 |
| ---: | ---: | ---: |
| 1 | 72%（18/25） | 100% |
| 3 | 84%（21/25） | 96% |
| 10 | 92%（23/25） | 100% |

三组均达到官方最终 >60% 的 cube 要求。α=1 在 600k 和 700k 达到 100% 后回落，α=10 在本次对照中最终最高。已有 soccer α=3 的最终成功率为 8%，满足该任务 >5% 的终点要求。FQL 对照、最终 PDF 和提交 ZIP 仍待完成。[官方 HW5 IQL 要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)

![IQL cube 三组 α 的真实评估曲线](CS285-hw5-evidence/49070186263/iql-cube-alpha-comparison.png)

## FQL cube 百万步 α 对照

同一 `5f4ac79` 分段运行中，FQL cube 的 α=30 和 α=100 各有四个 job 终态成功，均于第四段达到 `completed/1000001`。两份终态 checkpoint 的实际字节数和 SHA256 与远程摘要一致，两份原 Actions 工件的 API SHA256 和全部 ZIP 条目 CRC 通过。训练使用原 256×4 网络、batch 256、seed 0、10 步 Euler 与每次 25 回合评估。[分段 Actions](https://github.com/edidada/cs285-spring2026/actions/runs/49070186263) · [完整对照审计](CS285-hw5-evidence/49070186263/fql-cube-three-alpha-audit.json)

| FQL cube α | 百万步最终成功率 | 最高成功率 |
| --- | ---: | ---: |
| 1 | 0% | 0% |
| 30 | 40% | 56% |
| 100 | 96% | 100% |

α=100 在 400k 达到 100%，百万步为 24/25，满足官方最终 >80% 的要求。α=30 在 400k 达到 56% 后波动，百万步为 10/25。数据来自同一 seed 的三组对照。soccer 的 α=3/10 仍在原分段任务中运行，最终报告和交付 ZIP 待整理。[官方 HW5 §4.4](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)

![FQL cube 三组 α 的评估成功率](CS285-hw5-evidence/49070186263/fql-cube-alpha-comparison.png)

两个新增工件 `16698970050` 和 `16692308240` 的整包 SHA256 均匹配 API，全部 ZIP 条目 CRC 通过。终态 checkpoint 的实际字节 SHA256 与远程重载摘要一致。归档保存原 CSV、逐段命令和审计、训练日志的无损压缩，α=1 依实际参数记录，配置默认的 `log_name` 仍带 a10 字样。
