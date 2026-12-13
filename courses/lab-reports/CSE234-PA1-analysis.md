# CSE234 Winter 2025 PA1：本地实现，验证未完成

版本固定为[官方Winter 2025仓库](https://github.com/hao-ai-lab/cse234-w25-PA/tree/f2637b92c8e87f2b58cdf7cff97324429c4395cd/pa1)，不是当前学期替代作业。工作区为 `D:\develops\git\github\py\cse234-w25-pa`，分支 `edidada/cse234-labs`。

## 公开范围与验证渠道

[官方作业页](https://haoailab.com/cse234-w25/assignments/)明确写明“Remember do not use a public repo for your solution!”。本次在复查官网前曾将新实现分支推至公开starter fork；发现限制后已撤回此次新分支及失败的Actions运行，原始日志和完整工件保存在本地Temp。公开fork的main仍为原f2637b9，解答继续保留本地，不在本报告附解答、补丁或失败堆栈。此操作撤回公开引用，不声称完成GitHub历史对象或缓存清除。

后续验证需要私有仓库。当前凭证读取私有Actions账单/额度接口被拒绝，未扩大授权范围，也未启动可能计费的私有运行；正在等待用户确认免费额度。工作流已改为手动触发，且只有私有仓库才能通过检查gate。本地仍仅做AST、YAML和原测试文件差异检查，未运行课程测试、训练或benchmark。该限制只影响此课程的执行渠道，不暂停其他仓库。

## 已实现与实际检查结果

已在本地补齐Q1的除法、转置、矩阵乘法、Softmax、LayerNorm、ReLU、平方根、幂、均值、拓扑排序、Evaluator和反向图；补充通用广播梯度归约及任意归约轴恢复。高阶导数仍由符号图构造，模型实现未使用PyTorch autograd。Q2为单头、无残差的Transformer，包含线性映射、注意力、归一化、前馈和序列池化，保留原MNIST60000/10000、20epoch、batch50、hidden128、float64和学习率0.02；SGD按实际有效梯度更新并覆盖短尾batch。Q3两个融合图算子及两段part3.txt说明已补齐，但不把一个图节点称为单个GPU内核。

首轮远程检查实际为 **53项中51通过、2失败**：原40项中38通过，新增13项数值oracle全部通过。新增覆盖广播批量矩阵乘法/共享权重/偏置、非末尾归约、多阶导、非均匀上游融合梯度、全部八个Transformer参数与PyTorch参考梯度、短尾SGD、断开梯度/缺输入/环检测。完整3719字节工件SHA256 `0a4dc742e6b51334e518528bd3113152eb94e7569fb8cb53b0714681cad7a776` 与API digest一致、全部CRC通过；原内容仅保留本地，公开运行已撤回，不能引用为当前可访问的绿色CI。

两个失败均为原 `test_fused_ops.py` 的LayerNorm用例：矩阵乘积形状为3×4，却传入normalized_shape=[3]。按照[PyTorch2.9 LayerNorm定义](https://docs.pytorch.org/docs/2.9/generated/torch.nn.LayerNorm.html)，该单维形状应与输入最后一维大小相同；当前实现保留这一检查，没有改原测试或放宽形状语义来换取通过。需要在私有验证中分别记录原夹具错误与正确形状的参考结果，不能称所有公开测试通过。

原20epoch完整MNIST训练与六组原shape/原计时次数融合benchmark因检查gate失败均未启动；尚无最终准确率、50%门槛或真实性能结果。PA1不计完成；PA2/PA3未实现，正式提交和私有grader未做。

[不含解答的状态JSON](CSE234-PA1-public-status.json)由本地保存的原JUnit逐项统计，区分原40项和独立13项，且不包含实现链接、解答代码或失败堆栈。
