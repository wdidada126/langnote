# EML Fall 2026 Lab3：Q1–Q10 公开自学范围通过

原题来自 notebooks 仓库 SOURCE.json 中的[官方 Lab3 Colab](https://colab.research.google.com/drive/1g_o6v2EErRJKZx5pmX3r8dCsInVkVC7h)，官方导入笔记本和已提供测试均保留。独立分支为 `edidada/mit-65940-f26-notebooks-labs`。

已补齐 Q2–Q7 的代码空缺：效率预测器用原 count_net_flops / count_peak_activation_size API 和 batch1、3通道、指定分辨率，依题面转换 millionMACs / KB；准确率预测器使用3层400宽 Linear+ReLU及无bias输出层和固定base_acc；原10epoch训练循环使用L1/Adam并在验证期关闭梯度；随机搜索从可行候选中选最大预测准确率；搜索测量函数传递约束及参数，再执行原BN校准/验证；进化搜索实现标量和列表基因交叉、按预测准确率降序选择父代。另修正原循环遗漏最后一批已评分子代的问题，返回全程已评分候选中的最好者。

`4ef49a6` / [48991162071](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48991162071) 的7项独立远程检查已success，原日志归档 EML-lab3-evidence/48991162071/：API形状/单位与约束边界、MLP手算输出和固定base_acc、执行原10epoch训练单元且40个训练batch有梯度/40个验证batch无梯度、不可行候选拒绝及随机最优选择、交叉不修改父代、精英保留/最后子代选择、测量前原BN校准及参数转发。日志中92.5来自测量接口夹具，**不是VWW真实准确率**。

真实训练使用原Dropbox MCUNet代码/准确率数据包，下载后记录完整ZIP SHA256并做CRC校验；未用合成数据替代课程准确率数据。`9fd080c` / 48991339724原10epoch训练success。为确保产物一定对应刚训练模型，`80b29c4` 改为直接导出当前state_dict，并远程重新加载、比较相同输入的预测逐值一致；[48991553956](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48991553956) 已completed-success。模型设备仅在runner中从原cuda:0适配为CPU，保留原数据划分/loader/400宽MLP/L1/Adam/10epochs，不声称原CUDA执行。最新同SHA独立检查48991553974也success；完整产物和误差指标已核验，见下文。

最新结论：原Q1–Q10的代码、完整原预算实验和书面答案均已逐项核对，公开自学范围通过。四约束随机300候选补验49067075208成功且完整工件已核验；最终答案源码5f901d5的七项独立检查也成功。CPU适配、单seed和解析内存约定明确记录，不声称正式提交或官方分数。以下早期“待完成”记录按末尾终态更新。

## 原始准确率数据训练结果

最终远端分支SHA `80b29c406e488109089463d0ea0441590858d434` 与三个completed-success run对齐：48991553956原数据训练、48991553974七项Lab3检查、48991553910原Lab0/Lab2检查；run JSON已归档。训练/验证为原AccuracyDataset划分的40000/10000条，batch256、128维架构编码、seed0、10epochs，base_acc=0.902550975。

留出集MAE=0.0017497875034809113，RMSE=0.0022322652353871397，即约0.175/0.223个百分点。已独立读取10000对原始true/predicted数据重新计算两个误差，均与summary一致。这是对课程所给子网准确率标签的预测误差，不是本次VWW图像分类准确率；不由此判定Q9实测92%达标。

![最终SHA留出集预测散点图](EML-lab3-evidence/48991553956/lab3-predictor-results/heldout-predictor.png)

图已目视核对。新模型checkpoint远程重载预测逐值一致，下载后字节SHA256为 `d26242ada162635410aeb9e4462f77849596dea7362d6c696aae03a6fb2a77fd`，与summary一致。原Actions完整ZIP大小1631339字节，SHA256 `5cac527ae321bf8a9d277918e7bab55c6de933a418631ef0e888866206a0eac2` 与GitHub API digest一致，全部ZIP条目CRC通过。课程MCUNet ZIP为31675052字节，远程SHA256 `8946f8093a9073f513a58b36a108209b3d49e0b391e71a73506bd1de897463ec`；两次训练所得该源包哈希一致，包内无pretrained目录，旧9fd080c训练并未读取现成预测器作为训练结果。最终版本仍保留显式导出/重载检查，使交付与实际模型的对应关系可验证。

summary、源包inventory、heldout-predictions、PNG、预测器checkpoint、完整训练日志和下载校验证据均归档 `EML-lab3-evidence/48991553956/`。CPU适配不支持任何GPU时延结论；torch/torchvision版本固定，但未声称整个联合依赖环境完全冻结。NAS各约束的真实VWW验证和其余书面题仍未完成。

真实VWW后续：`d639c31abeae9fc3ae16419f396d1139d64863bf` 新增专用NAS runner，[48993964834](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48993964834)已in_progress。复用48991553956已核验predictor并检查checkpoint哈希；下载原data.zip，CRC及完整源包哈希留证；对60M MACs/250KB分别运行随机100样本、进化population100/50代（parent .25、mutation .5、架构变异.1、分辨率变异.5），再执行原BN校准和VWW验证。原helpers直接.cuda调用仅运行时映射到CPU，记录次数；架构JSON替代图形渲染，不改变搜索或准确率测量。该预算是明确记录的一次调参候选，尚不代表最优或92%达标。最新SHA检查及NAS终态待确认，旧80b29c4训练证据仍明确绑定原训练源码。

最新d639c31检查终态：48993964754（Lab0/Lab2）及48993964821（Lab3七项）均completed-success，与当前远端SHA一致；48993964834已下载预测器和原代码包，实际VWW步骤仍in_progress，尚无NAS成功或精度结论。

## 原始 VWW 搜索终态

`d639c31abeae9fc3ae16419f396d1139d64863bf` / [48993964834](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48993964834) 已 completed-success。原 VWW 数据 ZIP 375960448 bytes，SHA256 `623782584192360042be870381a4ab5a161c4b96a8005e1af8f75eae6507d5dc`，CRC 通过。两种搜索均在完整 4030 张原验证图像上执行原 BN 校准及 validate，非预测器估计或合成夹具。

| 方法 | 预测准确率 | 实测 VWW 准确率 | million MACs | KB 峰值激活内存 | Q9 三条件 |
| --- | --- | --- | --- | --- | --- |
| 随机，100 个可行候选 | 91.8789% | 92.133995% | 53.769104 | 250.0 | 通过 |
| 进化，population100 / 50代 | 92.9387% | 92.878412% | 59.801952 | 250.0 | 通过 |

均使用 image_size=160、wid=0，约束为 ≤60M MACs、≤250KB、实测 ≥92%。进化结果比随机结果高约 0.7444 个百分点；这仅是 seed1 的一次明确预算比较，不证明全局最优或多种超参数已比较。完整结构 ks/e/d、搜索参数、4030 样本数、两份实际子网权重及日志保存在 [证据目录](EML-lab3-evidence/48993964834/lab3-nas-results/summary.json)。CPU helper 适配调用128次，不支持 MCU 实测内存/时延或 GPU 性能结论；250KB 是原解析器的峰值激活估算。

完整 artifact 16625866408 为 5820632 bytes，SHA256 `75849586442285852eee064f426c041543957d737eda38d3aa7b6c3454c69c8e` 与 API digest 一致，全部 ZIP CRC 通过。下载字节哈希与训练源码 SHA 分别留证。后续源码只新增其他 Lab runner 时，不把本次训练/搜索归为新源码重新执行；其余设计空间探索与书面题仍待完成。

Q9笔记本参数与书面实测已同步到 `7601c949f98f36169284d79cf45d2c7742ac0e4b`，不再保留Q9故意弱的10/10配置；Q8仍单独待多配置比较。该SHA的49011543240（Lab3七项）、49011543135（Lab0/Lab2）、49011543155（Lab4八项）均completed-success。训练和NAS实测继续绑定原80b29c4/d639c31源码，不伪称新SHA重新训练。

## Q10 可行性与 Q1 设计探索推进

`90f37de274266e6a3b659a55d44a66e731c2ee49` / [49012479826](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49012479826) 已 completed-success，调用原解析效率API，保留原五种分辨率96/112/128/144/160和三种width multiplier，对最小ks/e/d作15组profile。Q10 A已找到明确见证：image_size96、wid0、ks全3、e全3、d全0，**8.302128M MACs / 72.0KB峰值激活**，同时满足≤15M及≤256KB。完整结构和逐卷积输入/输出形状已[归档](EML-lab3-evidence/49012479826/lab3-feasibility-results/summary.json)。本次不做分类准确率，也不把解析内存等同物理MCU实测。

完整artifact16633107510为6533 bytes，SHA256 `9b3b3c2cc25e18ce5a3467be90f0d37faa3cd1dff7d014bb9b7fc8df3bf6e46e` 与API digest一致、全部CRC通过。原内存counter源码也归档，其SHA256为 `5d9e680e5543f33b15fb841ac43304a10195b997d432f2ceb8b0e8a096afcb83`。目前15组最小基因候选均未达到64KB，不单凭该网格宣称Q10 B不可能。最小子网的首个可变块扩展卷积同时持有8×48×48输入和24×48×48输出，合计73728元素，即72KB；要用它证明全设计空间下界，还需核对该块不可跳过及所有宽度/扩展选择。

上述结构证据已继续配置 `c97ecf356d19c4459670dae73cce7e701597c6d0` / [49012705990](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49012705990)：导出原OFAMCUNets构造/子网选择源码，并核对三宽度×三kernel×三expansion的27组必经扩展卷积buffer。尚待终态与源码审阅，不预先记作不可能性证明。

Q1另由 `67c31ad8a27b81193a7c299e2b53a079ebb71489` / [49012598948](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49012598948) 运行11组原图像评价：固定ks/e/d，交叉比较三分辨率96/128/160与三宽度，再补原最小/最大96子网。每组原BN校准、原4030张验证图像和batch128，记录真实准确率、MACs、内存及结构；尚无结果，不用预测器代替分类实测或预写维度重要性结论。

Q10最终结构复核：`c97ecf356d19c4459670dae73cce7e701597c6d0` / [49012705990](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49012705990) 已completed-success。完整artifact16632724019为10995 bytes，SHA256 `6f9e35f56a71e722f4b1282d6af35db752c56a9dac9645765235d0e40fb0bea3` 与API digest一致，全部CRC通过。原构造函数、set_active_subnet和get_active_subnet源码已逐段审阅：首个可变stage的runtime_depth为min(group_length,d[0])+base_depth[0]，base_depth[0]=1且d[0]≥0，因此block1必经；get_active_subnet按stage前缀选块，不能跳过它。

该块的1×1扩展卷积在stride2 depthwise之前。合法分辨率最小96，经固定stride2 stem、stride1固定块后，空间至少48×48；三宽度×三kernel×三expansion的27组原模型形状核对给出最小输入8通道、输出24通道。原counter明确计该卷积的input+output，所以任何合法结构的峰值下界为 **(8+24)×48×48/1024=72KB>64KB**。其他ks/e/d基因不能在这之前减少必经buffer，分辨率增加也不能降低它；A见证恰好达到72KB，因此下界可达。结论：**Q10 A可行，B在原设计空间与原计数约定下不可行**，不依赖随机搜索未命中。原FP32执行的物理内存不等于此一字节激活计数。

[独立结构推导](EML-lab3-evidence/49012705990/source-reviewed-q10-proof.json)与原数值summary分开保存，原B_impossibility_proven=false字段没有改写。笔记本Q10答案已同步提交da59c44，训练/NAS证据仍绑定原源码。Q1完整图像探索和Q8多参数比较尚未完成，不将Q10通过等同整份Lab3完成。

最新答案源码 da59c44ed974cefc889086b76b8149fef05ee14a 的49012861195（Lab3七项）、49012861094（Lab0/Lab2）、49012861082（Lab4八项）均completed-success；Q10原计数执行仍明确绑定c97ecf3，未伪称新SHA重做profile。

## Q8 四约束双配置比较已启动

`743b2e06a92ba267f0bbd4017e08a3a002663ab6` / [49013185415](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49013185415) 正在运行原Q8的四种约束：50M、100M MACs及256KB、512KB峰值激活内存。每种分别使用笔记本cell62原弱参数（population10、10代）与cell64已验证Q9候选（population100、50代），共八次搜索，并对每个结果执行原BN校准和完整4030图像分类验证。参数直接从对应原cell的evo_params赋值提取，逐次保存结构、预测准确率、真实准确率、效率、预算及子网权重。尚无比较终态，不预先宣称调参普遍提高真实准确率；多项参数及预算同时改变，不能归因于单个超参数。

同SHA的49013185348（Lab3七项）、49013185343（Lab0/Lab2）和49013185326（Lab4八项）均completed-success。源码仅新增Q8专用runner和分支workflow，没有重启原Q1、Lab4或Lab5任务；已下载原预测器和课程代码，实际图像搜索/验证步骤在运行。

## Q1 与 Q8 完整实测终态（2026-12-13）

Q1原run [49012598948](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49012598948) 已completed-success，源码仍绑定67c31ad。十一组均执行原BN校准和全部4030张验证图像；九组控制ks/e/d不变，仅改变分辨率和宽度，另两组为原最小/最大96分辨率子网。

| 分辨率 | width0.5 准确率 | width0.75 准确率 | width1.0 准确率 |
|---|---:|---:|---:|
| 96 | 87.3697% | 88.1141% | 88.5856% |
| 128 | 91.0422% | 91.8362% | 91.8610% |
| 160 | 92.6055% | 93.3002% | 93.4491% |

本次固定结构中，96→160带来4.86–5.24个百分点收益，width0.5→1.0带来0.82–1.22个百分点；分辨率影响更强，但计算量和激活内存也上升，不推广为所有网络的普遍排序。原最小96子网为83.3995% / 8.302128M / 72KB，最大96子网88.5856% / 79.416432M / 270KB；继承共享权重的更大结构不保证单调提高准确率。[原图和结构](EML-lab3-evidence/49012598948/lab3-design-results/summary.json)已归档，图已目视检查。完整artifact16633454369为109096字节，SHA256 `e13a2d600359e55ed1ee10ea587276f417401dc99eb2623387caa61afbf2f45e` 与API一致，全部CRC通过。Q1答案先同步c12f87e，后续仅整理排版。

Q8原run [49013185415](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49013185415) 已completed-success，源码743b2e0，每个选中子网均执行原BN校准及4030图像验证。

| 原约束 | 弱配置准确率 | 调优配置准确率 | 提升（百分点） | 调优MACs / 激活内存 |
|---|---:|---:|---:|---|
| ≤50M MACs | 92.1340% | 92.2829% | 0.1489 | 49.644416M / 250KB |
| ≤100M MACs | 92.8288% | 93.1266% | 0.2978 | 99.810592M / 750KB |
| ≤256KB | 92.3077% | 92.4814% | 0.1737 | 78.750112M / 250KB |
| ≤512KB | 92.4566% | 93.4739% | 1.0174 | 130.502016M / 500KB |

弱配置population10、10代、parent/mutation/resolution mutation均0.1；调优population100、50代、parent0.25、mutation0.5、resolution mutation0.5，architecture mutation仍0.1。搜索耗时由约10–13秒增至605–661秒。该单seed、联合配置/预算对比不能隔离单个参数的因果作用，也不证明全局最优；真实分类结果与预测值分别保存。[原summary](EML-lab3-evidence/49013185415/lab3-q8-results/summary.json)、日志、完整结构及子网权重哈希已归档，大权重保存在已核验的本地完整工件。artifact16634484479为31237268字节，SHA256 `dca15bc3db0bdd0c668c420fdef308bdc847b2b4f4a52de4ae241910f1ec0fff` 与API一致，全部CRC通过。

答案及cell62调优参数同步源码 `5f901d52020fab32db450af1ed3d747b808e3ceb`。Q8比较runner保留明确的历史弱配置及其来源SHA，避免答案更新后误把调优配置当成旧基线。已完成的长Q8比较改为手动触发，后续答案编辑不自动重复八次模型评价。

完整性复查还识别到原cell57的四种独立随机约束未被Q9的联合约束运行覆盖，已启动 [49067075208](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49067075208)：每组原300个可行候选、原BN校准和4030图像验证。当前运行中；不将Q8成功替代这四组原题要求。

## 四约束随机补验与 Q1–Q10 终审

`5f901d52020fab32db450af1ed3d747b808e3ceb` / [49067075208](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49067075208) 已completed-success，每组原300个可行候选，所有选中子网原BN校准后在4030张图像测量。

| 独立约束 | 真实准确率 | MACs | 峰值激活 |
|---|---:|---:|---:|
| ≤50M MACs | 92.3573% | 49.650304M | 250KB |
| ≤100M MACs | 92.8536% | 97.747168M | 500KB |
| ≤256KB | 92.1340% | 53.769104M | 250KB |
| ≤512KB | 93.3002% | 121.450560M | 500KB |

这里每个约束分别检查，不能给MACs≤100M那组强加250KB联合限制。50M随机结果略高于Q8调优进化结果92.2829%，故不宣称进化普遍优于随机；其余三约束进化观察值较高，仍受单seed及搜索预算不同的限制。[原summary及结构](EML-lab3-evidence/49067075208/lab3-random-results/summary.json)已归档。完整artifact16657150674为16242726字节，SHA256 `828d2a782345839adde7112a563ad1e3637f9df99f4b153fc38039bd306a30e7` 与API一致，全部CRC通过；四份子网权重保存在本地完整工件，报告仓库保留逐文件哈希。

[逐题验收表](EML-lab3-evidence/public-requirement-audit.json)将Q1设计探索、Q2效率API、Q3预测器、Q4原10epoch训练、Q5随机搜索、Q6实际测量、Q7进化实现、Q8调参、Q9三条件、Q10可行性分别映射到原run/源码与具体工件。终审实际检查每个原资源约束、所有4030图像计数、40k/10k训练划分/10epoch、Q9三阈值及Q10源码下界。当前八个函数/类AST均与80b29c4原训练版本一致；所有代码cell仅62/64的调优参数相对该训练版本改变，其参数与已完成原实测相符。

最终源码5f901d5的49067075152七项Lab3检查completed-success；同SHA49067075161的Lab4及49067075207的Lab0/Lab2检查也success。公开自学Q1–Q10完成；原正式身份提交/官方评分未做，不把CPU推理称为MCU部署。
