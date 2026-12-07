# CMU 15-442 Assignment1：自动微分与逻辑回归

公开自学范围完成。独立分支 `edidada/cmu15-442-assignment1`，starter为官方 `27a402e6cd6218a3c5272c78f32ad97a693d2171`，本轮git ls-remote确认官方HEAD未变。最终提交 `64e9b9f573e3cd39e058d07983ffc154084f6ca0`，[Actions47847133672](https://github.com/edidada/mlsys-assignment1/actions/runs/47847133672) completed/success，本地HEAD、远程分支和run一致。全部课程运行位于远程Ubuntu24.04/Python3.11；本地只编辑、AST和Git静态检查。

## 要求与实现

要求来自官方starter的[作业notebook](https://github.com/mlsyscourse/assignment1/blob/27a402e6cd6218a3c5272c78f32ad97a693d2171/mlsys_hw1.ipynb)。作业无需GPU，分为自动微分和digits逻辑回归训练，共七项必做任务。

| 任务 | 实现与验证 |
|---|---|
| 1：各算子compute | 乘/除、常量乘/除、二维矩阵乘与四种转置组合；原节点forward测试 |
| 2：图求值 | 迭代拓扑序、共享节点缓存、多输出、缺失输入ValueError；原图forward及2000层链/环检测 |
| 3：各算子gradient | 乘除链式法则、转置矩阵乘的原布局梯度；原节点backward、加权有限差分 |
| 4：反向图gradients | 从ones-like种子反向累积共享路径、断开节点zero-like、支持梯度的梯度；原高阶导数及独立二阶检查 |
| 5：逻辑回归 | XW加显式broadcast-like偏置，反向按原形状归约；NumPy解析梯度对照 |
| 6：softmax交叉熵 | 增加exp/log/sum及可微归约/广播，构造平均损失；NumPy概率公式及有限差分 |
| 7：SGD epoch | mini-batch one-hot标签、参数更新和按样本数汇总损失；尾批次解析对照及原始100轮训练 |

任务规定基础逐元素算子的输入同形，matmul为二维；实现保留这一口径，偏置广播通过显式新算子完成。exp/log/sum/broadcast及相应反向算子仍构造符号图，未通过数值差分代替自动微分。有限差分仅出现在独立验证文件。

SGD处理全部1437个训练样本，batch_size=50时最后37个不丢弃。课程损失图按配置batch_size固定归一化，因此尾批次将损失/梯度还原为实际样本均值后更新；该约定对应原train_model的f_run_model回调，不宣称兼容任意采用另一种归一化的外部回调。原train_model函数完全保留，包含原数据划分、随机种子、100轮、学习率及评估过程。

## 远程验收

原tests目录28项全部通过，0跳过、0失败；validation目录13项全部通过。独立检查包括四种matmul转置组合的非均匀加权有限差分、乘除/exp/log组合、不同轴与keepdims的二阶导数、多维广播共享路径、逻辑回归损失/参数梯度的NumPy解析对照、SGD尾批次、深图/缺失输入/断开节点/环。

直接调用未修改的train_model，使用sklearn内置完整digits数据集、原80/20划分，100轮日志编号0至99。最终测试准确率 `0.9611111111111111`（96.1111%，346/360），远程门槛为至少94%，与作业约95%的目标一致。第0轮损失8.812589948247407，第99轮0.0033982406913991036。不是小数据替代训练，也未修改轮数或模型函数。

依赖固定numpy2.2.3、scipy1.15.2、scikit-learn1.6.1、pytest8.3.5、joblib1.4.2、threadpoolctl3.6.0，BLAS/OMP线程为1；完整pip freeze保留。原notebook的Colab挂载/下载单元不执行，验收直接运行相同课程模块和原训练入口。

## 完整性、提交包与边界

原tests五个文件、README、notebook和feedback共8个文件与starter Git对象逐字一致；train_model AST一致。新增验证放在validation目录，不修改课程测试。source-integrity.json保存原文件SHA256、原训练函数AST指纹及提交成员。按notebook实际tar命令生成handin.tar，成员恰为auto_diff.py、logistic_regression.py、tests/test_customized_cases.py、feedback.txt，逐个内容与最终Git源码核对一致；可选feedback和原customized模板保留，未编造个人反馈。

证据目录 `CMU15-442-assignment1-evidence/47847133672` 保存JUnit、测试/训练日志、真实训练指标、环境清单、提交包、完整Actions日志及run元数据。audit.json记录11个文件的SHA256，提交前对暂存Git blob再校验。

本结果完成该固定公开版本的七项必做代码任务与公开测试/原训练验证，不代表私有grader、Autolab提交、正式评分或任意NumPy广播/高维matmul框架。按作业说明没有要求数值稳定softmax，极端logits的泛化稳定性不由本验收证明。CMU15-442的Assignment2、TIRx GEMM和分布式训练仍未完成，总清单继续。
