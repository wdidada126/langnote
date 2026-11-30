# CMU 10-414 HW2：模块、优化器与残差网络

最终提交 `c01d0d77dd4afd5e9ce3da551db0a8438ce5bd40` 位于 edidada/dlsys-hw2 的 edidada/hw2 分支，独立工作流 `.github/workflows/hw2.yml`。[最终运行 46318820609](https://github.com/edidada/dlsys-hw2/actions/runs/46318820609) 已 completed/success，API headSha 与提交一致。原始测试 93/93 通过，包括 memory checks；原测试与 notebook 未为通过验收而改动。

实现包括 Xavier/Kaiming 初始化、Linear/Flatten/ReLU/Sequential/Residual、稳定 LogSoftmax/LogSumExp 及梯度、SoftmaxLoss、BatchNorm/LayerNorm/Dropout、SGD/Adam、图像变换与 MNIST/DataLoader，以及三残差块 MLPResNet 训练/评估。首轮运行 46318396302 暴露 float64 梯度更新 float32 参数的断言；修复在优化器中复制并转换梯度到参数 dtype，保留原 grad，未放宽测试。

独立检查通过稳定算子前向/反向、LogSumExp 二阶导、四步优化器数值对照与梯度不变性、BatchNorm 运行统计脱图及 eval、递归模式切换、DataLoader 尾批/空集/重置/洗牌、尾批按样本数加权评估。

完整 MNIST 60000 训练、10000 测试，batch100、Adam lr0.001/weight_decay0.001、hidden100、三块残差/dropout0.1，十轮完成。最终运行 train error/loss=0.0151/0.0485674339，test error/loss=0.0354/0.1154625419，测试准确率96.46%。配置、十轮日志、数据哈希、原日志/XML和 API 保存在 [最终工件](CMU10414-hw2-evidence/final-46318820609/)。

前一次实现提交 9f6c142 的运行 46318501858 同样通过原93项与独立检查，完整训练 test error/loss=0.0277/0.0893004936。两次训练有明显差异，不能当作浮点容差内一致；本报告采用最终 HEAD 的3.54%错误率，没有挑选较优结果替代最终证据。种子设置与参数遍历已静态检查，差异原因尚未定位，训练复现性仍待调查。两次原始工件均保留。

中央验证源为 ai_agent_scripts/py/verify_dlsys_hw2.py，中央提交844e8385902183f2f3ddbbb79b4e4312b6930802；固定归档 SHA256=239e50ff5802775a433ad92249ec85cf268807f594f65d0fe158db18153cc021。课程内 ci/verification-source.json 记录来源，工作流校验归档再运行。没有在本地训练或编译，没有提交私有 grader；公开功能与完整训练检查通过，不代表校内评分、确定性复现或整课完成。HW3/4仍待完成。

## 2026-11-30 复现调查

工作流提交 db223eb86c3bc06daef5012a6b4157d9d06534ca 未修改课程训练源码。运行 [46427290861](https://github.com/edidada/dlsys-hw2/actions/runs/46427290861) completed/success：同一 Intel Xeon 6975P-C runner 上两个独立 Python 进程各完成默认 MNIST 十轮，配置、样本、所有逐轮指标、最终指标和数据哈希完全相同。环境、NumPy BLAS 配置、包版本和两份原始训练记录均已归档。

另一个回归运行 [46427290543](https://github.com/edidada/dlsys-hw2/actions/runs/46427290543) completed/success，原93项测试通过，其完整十轮训练结果也逐项相同；三份新结果与历史实现运行46318501858的结果JSON完全相同，测试错误率2.77%、loss 0.08930049362182617。证据位于 reproducibility-46427290861 与 regression-46427290543。

这证明本次同机双进程可复现，且另一次回归重现历史2.77%；仍未解释46318820609为何为3.54%。不能用新结果抹去该历史差异，也不能据此宣称跨硬件确定性。
