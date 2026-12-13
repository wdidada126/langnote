# EML Fall2026 Lab4：量化与AWQ公开编号题通过

最新结论：八项数值检查、原40窗口OPT基线、八组完整量化比较、五张原题图及完整书面答案均已逐项核对，公开编号题范围通过。181MB完整量化工件和实际校准特征哈希已验；auto-scale PPL=17.922625。最终答案源码5f901d5检查成功，原公开测试AST未改；无正式提交或官方评分。以下历史状态以末尾记录为准。

原题为notebooks仓库SOURCE.json导入的官方Lab4；分支 `edidada/mit-65940-f26-notebooks-labs`。源码 `6ed80e382adac971a77b6b669c143c5c9b297399` 已补齐所有YOUR CODE实现区：线性scale/round/zero-point/clamp、非对称scale与zero-point、对称权重scale、逐输出通道权重量化、整数全连接的输入zero-point补偿和重缩放、1%显著通道/随机通道原精度保护、显著通道scale-up和scale-back，以及20点自动缩放网格搜索。

保留原公开test_linear_quantize和test_quantized_fc定义；新增独立远程检查调用原测试，并检验数值边界/饱和/逐通道形状、常量与零权重有限结果、标量整数FC参考、显著和随机通道恢复、显式scale-up参考、LayerNorm/Linear等价变换及自动搜索结果。对于不足100通道的小夹具，1%保护数至少取1；原OPT矩阵维度使用floor(1%)。自动搜索原CPU state_dict快照v.cpu()可能别名到原参数，已改detach().cpu().clone()，防止候选原地修改污染后续搜索；检查会逐值验证候选搜索后原权重恢复。

[48994382406](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48994382406)检查当前in_progress，尚不计通过。本地仅编辑和AST检查，未执行torch模型。原OPT-1.3B、WikiText评估、Pile校准、不同bitwidth和通道保护/缩放的真实PPL/大小/图表、完整书面答案及正式提交均未完成。理论bit计数和FP32伪量化不代表真实低比特部署内存或加速；不以独立小夹具替代整份Lab。

首次48994382406终态failure：七项通过（含两项原公开测试调用），自动搜索检查因独立提取嵌套函数后丢失外层原@torch.no_grad上下文而报leaf原地修改错误；原日志归档。7edbf02修正夹具调用上下文，48994626203正在验收，不能把旧失败称为通过。

最终7edbf02 / [48994626203](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48994626203)已completed-success，原工件日志明确Ran8tests/OK且无Traceback，包含原两项公开测试。日志和run元数据已归档。同SHA的Lab0/Lab2检查48994626117、Lab3检查48994626106亦success，远端分支SHA对齐。以上仍只验收代码数值和夹具，未执行真实OPT模型PPL。

真实基线已启动：`17ca67332aed363d38863bd64a7f2055e62b3e8c` / [48994892910](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48994892910)当前in_progress。runner直接提取原evaluate/get_model_size，加载原facebook/opt-1.3b FP32并执行WikiText-2完整40×2048窗口（40×2047个causal预测），设备明确CPU；未复制整模型保留无关baseline副本，不改变模型、窗口数或PPL计算。分别报告原group128理论bit估算和实际parameter storage bytes，不以理论低比特容量冒充真实内存。尚无模型加载/PPL成功结论，最新SHA数值检查亦待终态。

## 原始 OPT 基线终态及完整量化比较

`17ca67332aed363d38863bd64a7f2055e62b3e8c` / [48994892910](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48994892910) 已 completed-success。实际加载 `facebook/opt-1.3b` revision `3f5c25d0bc631cb57ac65913f76e22c2dfb61d62`，FP32 CPU，1,315,758,080 个参数，原 WikiText-2 的40×2048窗口全部完成，81880个causal预测，**dense PPL=14.4689283371**。原 group128 理论估算 42309845760 bits；实际参数存储 5263032320 bytes，二者定义不同。

完整 artifact 16625955923 为2179 bytes，SHA256 `bf9bfadbde41c9d976f9eba4c29cd15434d93c513336fa80a9b8770cead380ae` 与 API digest 一致，全部 ZIP CRC 通过。[summary](EML-lab4-evidence/48994892910/lab4-baseline-results/summary.json)、完整评价日志、run 元数据及下载校验已归档。这是完整原基线成功，尚非量化实验成功。

已继续推送 `fa0ce6d1bf79d25e2a606ebe2077a5b654787710` / [48997087713](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48997087713)，运行原 Pile 校准默认256个有效文本、512-token切块，以及八组原40窗口评价：普通3bit/group128、显著1%保护、随机1%保护、scale=1/2/3/4、原20点自动缩放。每组重新加载同revision原模型，导出实际校准特征、token哈希、逐组PPL和summary；不降低窗口或校准预算。首次该 run 已 failure：原 Pile 数据使用 zstd 压缩，环境缺少可选解压依赖，报 Compression type zstd not supported，尚未执行量化PPL。失败日志已归档；`c3a56f4` 只增加 `zstandard==0.25.0` 依赖后重跑，保留原数据与预算。对应可选依赖机制见 [fsspec 官方源码](https://github.com/fsspec/filesystem_spec/blob/master/fsspec/compression.py)。

这些仍是 FP32 伪量化实验；函数名中的 fp16 指保护策略，CPU执行时实际保护原FP32权重。原 get_model_size 的统一3bit估计不含混合精度保护额外开销，亦非真实压缩文件大小。真实低比特部署、GPU时延、全部图表与书面答案仍未完成。

## 八组原预算量化比较终态

源码 `c3a56f4fe1947630b53cab2221a67eb987cc8425` / [48997286033](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48997286033) 已completed-success。每组重新加载原facebook/opt-1.3b revision `3f5c25d0bc631cb57ac65913f76e22c2dfb61d62`，CPU FP32执行，原WikiText 40×2048窗口、81880个因果预测位置；没有缩减预算。

| 方法 | PPL |
|---|---:|
| 原dense基线（独立run48994892910） | 14.468928 |
| 普通3bit/group128 | 123.276085 |
| 保护1%显著通道原精度 | 17.143986 |
| 随机保护1%通道 | 120.051231 |
| scale1 | 123.276085 |
| scale2 | 18.933119 |
| scale3 | 19.228577 |
| scale4 | 21.254631 |
| 原20点auto-scale | 17.922625 |

显著通道保护接近原17.15参考值（实测四舍五入为17.14，未改写成17.15）；随机保护超过100，scale2和auto分别四舍五入为18.93、17.92。scale先降低后升高，书面答案解释显著激活放大权重误差、适度缩放减少其有效误差，以及过大组极值/量化步长伤害其他通道的权衡。原默认校准采集256个合格短文本，拼接形成127个512-token块、65024 tokens，不能误写成256个完整块；145个线性模块特征已导出。token SHA256 `a1138c29fee975ee33e12b86d54e94243b137fead56e5c48fc78c30cfea65fe3`，特征文件SHA256 `3c1aa94209a5b283b8af94fdb5ea61bf0fe06c14671c4938536c9c44ba2c6197`。

每组原统一3bit估计4152861440 bits，实际参数仍5263032320字节FP32；不能由伪量化得出实际压缩文件或加速结论。公开编号题不要求实际GPU时延或packed低bit部署，不把这些额外工程目标虚构为必交项。当前已提取原summary并验证该ZIP条目CRC；181279263字节完整工件16635841406仍在下载，待全包SHA256/CRC核对后归档。

## 原题图表和答案

源码 `c477b3ccabfd1344414419263ccfca492e779f1f` / [49066598633](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/49066598633) 已completed-success：原线性量化夹具图、原整数FC夹具图，以及实际OPT第10层六个矩阵全部50331648个权重的FP32/4bit/2bit直方图，共五张。调用原函数，sample_ratio=1.0，没有对子图权重抽样；仅缓存本次确实会改动的六个矩阵，原peek每次恢复后检查逐值一致。五图已渲染目视检查，[原summary与PNG](EML-lab4-evidence/49066598633/lab4-plot-results/summary.json)归档。完整artifact16656395974为585231字节，SHA256 `f4beba62ce7e7a82eb51fd98daa9dabac49c05dadff081c8b6faa4878c3adb3c` 与API一致、全部CRC通过。

该源码补全Q2.1/Q2.2唯一正确选项、Q5.3/Q6.2解释及Q6.3实测结果。独立检查49066598530（Lab4八项）、49066598512（Lab3七项）和49066598648（Lab0/Lab2）均completed-success；模型实测继续分别绑定c3a56f4/c477b3c，不伪称答案后续SHA重新跑过全部模型。

## 完整工件与公开范围终审

完整artifact16635841406实际181279263字节，SHA256 `23e21cfa3c5bdf31d3cbe2a29a638d89a3c7d8e121e774ee7da358b60c5b21ca` 与GitHub API digest一致，所有ZIP entry CRC通过。[原summary/日志/下载核验](EML-lab4-evidence/48997286033/lab4-quantization-results/summary.json)已归档。完整原校准特征保存在本地已核验工件中，并重新逐字节计算SHA256匹配原summary的3c1aa942…；未向报告仓库加入大权重/特征文件，逐文件清单保留实际字节哈希。

![原预算量化及缩放PPL比较](EML-lab4-evidence/48997286033/perplexity-comparisons.png)

上图只从已归档原JSON作图，已目视检查；没有本地模型推理。可重跑的plot-comparisons.py也已保存。

[逐项验收表](EML-lab4-evidence/public-requirement-audit.json)覆盖Q1、Q2.1–2.3、Q3.1–3.2、Q4、dense/普通3bit评价、Q5.1–5.3、Q6.1–6.3；分别核对代码、原测试、图表、校准预算、八组全40窗口PPL及书面答案。当前全部代码cell与原量化实验c3a56f4逐项相同；两个原公开测试的AST与最初导入6cc7178相同。当前5f901d5的49067075161八项检查completed-success，答案修改没有冒充新一轮模型实测。

公开编号题范围完成，保留CPU适配、FP32伪量化及理论bit计数边界；不声称物理低bit压缩、GPU加速、正式评分或身份提交。原参考17.15对应实测17.143986的差异明确保留，未修改结果。
