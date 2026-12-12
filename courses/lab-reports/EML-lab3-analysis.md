# EML Fall 2026 Lab3：预测器与神经架构搜索（部分完成）

原题来自 notebooks 仓库 SOURCE.json 中的[官方 Lab3 Colab](https://colab.research.google.com/drive/1g_o6v2EErRJKZx5pmX3r8dCsInVkVC7h)，官方导入笔记本和已提供测试均保留。独立分支为 `edidada/mit-65940-f26-notebooks-labs`。

已补齐 Q2–Q7 的代码空缺：效率预测器用原 count_net_flops / count_peak_activation_size API 和 batch1、3通道、指定分辨率，依题面转换 millionMACs / KB；准确率预测器使用3层400宽 Linear+ReLU及无bias输出层和固定base_acc；原10epoch训练循环使用L1/Adam并在验证期关闭梯度；随机搜索从可行候选中选最大预测准确率；搜索测量函数传递约束及参数，再执行原BN校准/验证；进化搜索实现标量和列表基因交叉、按预测准确率降序选择父代。另修正原循环遗漏最后一批已评分子代的问题，返回全程已评分候选中的最好者。

`4ef49a6` / [48991162071](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48991162071) 的7项独立远程检查已success，原日志归档 EML-lab3-evidence/48991162071/：API形状/单位与约束边界、MLP手算输出和固定base_acc、执行原10epoch训练单元且40个训练batch有梯度/40个验证batch无梯度、不可行候选拒绝及随机最优选择、交叉不修改父代、精英保留/最后子代选择、测量前原BN校准及参数转发。日志中92.5来自测量接口夹具，**不是VWW真实准确率**。

真实训练使用原Dropbox MCUNet代码/准确率数据包，下载后记录完整ZIP SHA256并做CRC校验；未用合成数据替代课程准确率数据。`9fd080c` / 48991339724原10epoch训练success。为确保产物一定对应刚训练模型，`80b29c4` 改为直接导出当前state_dict，并远程重新加载、比较相同输入的预测逐值一致；[48991553956](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48991553956) 已completed-success。模型设备仅在runner中从原cuda:0适配为CPU，保留原数据划分/loader/400宽MLP/L1/Adam/10epochs，不声称原CUDA执行。最新同SHA独立检查48991553974也success；完整产物和误差指标已核验，见下文。

Q1真实VWW设计空间采样、Q8进化超参数比较、Q9 250KB/60M MACs/实测92%条件、Q10可行性判断，以及随机/进化NAS实测、完整书面答案和正式提交仍待完成。原故意弱的evo_params暂不冒称已调优；独立检查、预测器训练成功不能替代完整NAS验收。本地只编辑源码和做AST/JSON检查，未训练或执行课程模型。

## 原始准确率数据训练结果

最终远端分支SHA `80b29c406e488109089463d0ea0441590858d434` 与三个completed-success run对齐：48991553956原数据训练、48991553974七项Lab3检查、48991553910原Lab0/Lab2检查；run JSON已归档。训练/验证为原AccuracyDataset划分的40000/10000条，batch256、128维架构编码、seed0、10epochs，base_acc=0.902550975。

留出集MAE=0.0017497875034809113，RMSE=0.0022322652353871397，即约0.175/0.223个百分点。已独立读取10000对原始true/predicted数据重新计算两个误差，均与summary一致。这是对课程所给子网准确率标签的预测误差，不是本次VWW图像分类准确率；不由此判定Q9实测92%达标。

![最终SHA留出集预测散点图](EML-lab3-evidence/48991553956/lab3-predictor-results/heldout-predictor.png)

图已目视核对。新模型checkpoint远程重载预测逐值一致，下载后字节SHA256为 `d26242ada162635410aeb9e4462f77849596dea7362d6c696aae03a6fb2a77fd`，与summary一致。原Actions完整ZIP大小1631339字节，SHA256 `5cac527ae321bf8a9d277918e7bab55c6de933a418631ef0e888866206a0eac2` 与GitHub API digest一致，全部ZIP条目CRC通过。课程MCUNet ZIP为31675052字节，远程SHA256 `8946f8093a9073f513a58b36a108209b3d49e0b391e71a73506bd1de897463ec`；两次训练所得该源包哈希一致，包内无pretrained目录，旧9fd080c训练并未读取现成预测器作为训练结果。最终版本仍保留显式导出/重载检查，使交付与实际模型的对应关系可验证。

summary、源包inventory、heldout-predictions、PNG、预测器checkpoint、完整训练日志和下载校验证据均归档 `EML-lab3-evidence/48991553956/`。CPU适配不支持任何GPU时延结论；torch/torchvision版本固定，但未声称整个联合依赖环境完全冻结。NAS各约束的真实VWW验证和其余书面题仍未完成。

真实VWW后续：`d639c31abeae9fc3ae16419f396d1139d64863bf` 新增专用NAS runner，[48993964834](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48993964834)已in_progress。复用48991553956已核验predictor并检查checkpoint哈希；下载原data.zip，CRC及完整源包哈希留证；对60M MACs/250KB分别运行随机100样本、进化population100/50代（parent .25、mutation .5、架构变异.1、分辨率变异.5），再执行原BN校准和VWW验证。原helpers直接.cuda调用仅运行时映射到CPU，记录次数；架构JSON替代图形渲染，不改变搜索或准确率测量。该预算是明确记录的一次调参候选，尚不代表最优或92%达标。最新SHA检查及NAS终态待确认，旧80b29c4训练证据仍明确绑定原训练源码。

最新d639c31检查终态：48993964754（Lab0/Lab2）及48993964821（Lab3七项）均completed-success，与当前远端SHA一致；48993964834已下载预测器和原代码包，实际VWW步骤仍in_progress，尚无NAS成功或精度结论。
