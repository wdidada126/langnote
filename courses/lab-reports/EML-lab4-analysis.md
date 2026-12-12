# EML Fall2026 Lab4：量化与AWQ（部分完成）

原题为notebooks仓库SOURCE.json导入的官方Lab4；分支 `edidada/mit-65940-f26-notebooks-labs`。源码 `6ed80e382adac971a77b6b669c143c5c9b297399` 已补齐所有YOUR CODE实现区：线性scale/round/zero-point/clamp、非对称scale与zero-point、对称权重scale、逐输出通道权重量化、整数全连接的输入zero-point补偿和重缩放、1%显著通道/随机通道原精度保护、显著通道scale-up和scale-back，以及20点自动缩放网格搜索。

保留原公开test_linear_quantize和test_quantized_fc定义；新增独立远程检查调用原测试，并检验数值边界/饱和/逐通道形状、常量与零权重有限结果、标量整数FC参考、显著和随机通道恢复、显式scale-up参考、LayerNorm/Linear等价变换及自动搜索结果。对于不足100通道的小夹具，1%保护数至少取1；原OPT矩阵维度使用floor(1%)。自动搜索原CPU state_dict快照v.cpu()可能别名到原参数，已改detach().cpu().clone()，防止候选原地修改污染后续搜索；检查会逐值验证候选搜索后原权重恢复。

[48994382406](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48994382406)检查当前in_progress，尚不计通过。本地仅编辑和AST检查，未执行torch模型。原OPT-1.3B、WikiText评估、Pile校准、不同bitwidth和通道保护/缩放的真实PPL/大小/图表、完整书面答案及正式提交均未完成。理论bit计数和FP32伪量化不代表真实低比特部署内存或加速；不以独立小夹具替代整份Lab。

首次48994382406终态failure：七项通过（含两项原公开测试调用），自动搜索检查因独立提取嵌套函数后丢失外层原@torch.no_grad上下文而报leaf原地修改错误；原日志归档。7edbf02修正夹具调用上下文，48994626203正在验收，不能把旧失败称为通过。

最终7edbf02 / [48994626203](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48994626203)已completed-success，原工件日志明确Ran8tests/OK且无Traceback，包含原两项公开测试。日志和run元数据已归档。同SHA的Lab0/Lab2检查48994626117、Lab3检查48994626106亦success，远端分支SHA对齐。以上仍只验收代码数值和夹具，未执行真实OPT模型PPL。

真实基线已启动：`17ca67332aed363d38863bd64a7f2055e62b3e8c` / [48994892910](https://github.com/edidada/mit-65940-f26-notebooks/actions/runs/48994892910)当前in_progress。runner直接提取原evaluate/get_model_size，加载原facebook/opt-1.3b FP32并执行WikiText-2完整40×2048窗口（40×2047个causal预测），设备明确CPU；未复制整模型保留无关baseline副本，不改变模型、窗口数或PPL计算。分别报告原group128理论bit估算和实际parameter storage bytes，不以理论低比特容量冒充真实内存。尚无模型加载/PPL成功结论，最新SHA数值检查亦待终态。
