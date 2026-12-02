# HW4 实施恢复点

> 当前状态（2026-12-03）：CPU原回归904通过/899 CUDA跳过、独立检查、三组完整单轮及原notebook CIFAR十轮/RNN一轮均已有成功证据；下文旧阶段状态为历史。真实GPU及私有评分仍缺。十轮最终工件见文末及notebook-attempt2-46683007036目录。


当前只实施数据与后端基础：CIFAR10读取五个训练批/测试批、归一化float32 NCHW、逐图HWC变换；PTB顺序词表与每行eos、max_lines、列式batchify与截断尾段next-token配对。DataLoader/图像变换复用已验证HW2，原生CPU/CUDA源码与解释器选择复用HW3提交8b12a34。

独立edidada/hw4与hw4.yml，当前CI只运行原数据测试，使用完整公开数据；CIFAR来自[作者页面](https://www.cs.toronto.edu/~kriz/cifar.html)，归档MD5校验；PTB固定wojzaremba/lstm提交76870253cfca069477f06b7056af87f98490b6eb，记录下载SHA256。不代表整个HW4测试或训练通过。

已继续实施Part1：按函数迁移HW2反向拓扑/梯度累加和算子梯度，保持HW4新接口；迁移HW3共享内存视图；前向调整为原生NDArray compact/permute/broadcast与逐轴归约，稳定LogSumExp、Tanh和互为反向的Stack/Split。工作流增加原test_nd_backend.py与固定CPU PyTorch对照。此部分待远端测试，不以AST检查代替验收。

Part3已实施flip/pad、dilate/undilate、im2col卷积前向与Tensor算子组成的输入/权重梯度、NCHW的nn.Conv，复用HW2基础nn模块并保留HW4 BatchNorm2d。83a8b2b/run46320513646原卷积测试92过/1失败/90 CUDA跳过/2训练项未选；唯一失败是尚未实现的ResNet9。卷积及nn.Conv数值梯度/torch对照均通过，但未独立证明二阶导。

00a3c85已补ResNet9及CIFAR训练/评估接口、优化器迁移时保留参数device。课程ResNet9.png内第二次降采样后的层标成32→128，与前层64通道不连接；按顺序使用64→128。待原431946参数/固定输出回归确认。CI在完整数据后运行原一批训练回归，不把一批回归当作完整训练。

RNN/LSTM/Embedding/LanguageModel及完整CIFAR/PTB训练仍待完成，以上实现尚待最终CI。原测试未修改。没有本地课程运行/编译，没有私有评分提交。CUDA运行依然需要GPU，跳过不算通过。

00a3c85/run46320661531的原ND/卷积步骤已success，完整数据下载中；最终c0caf8ce6160d0107018a4de86363ac5be916d60/run46320692551新增原一批训练回归后复验，整run未完成。完整训练和序列模型仍待办。

## 序列模型实施与当前证据（2026-11-30）

当前2c0eac6616da73c32c1ddd4a0d2334b5a742c0ec已实现RNN/LSTM多层模型、Embedding、LanguageModel和PTB训练/评估（隐藏状态脱图、尾批、全局范数裁剪），稳定Sigmoid通过LogSumExp表达。run46321044476原ND/卷积/序列步骤均success，完整数据下载中；API快照保留，不当作终态成功。覆盖前文“序列未实现”；完整训练和GPU运行仍未验收。旧HW1遗留apps parse_mnist/softmax_loss/nn_epoch及非本次七部分必做的EWisePow仍为模板占位，不扩大为模板所有函数已完成。下一步核验原训练回归，再补独立检查与完整数据训练。

## 2026-12-01 训练终态与下载修复

[完整一轮诊断 run46424459740](https://github.com/edidada/dlsys-hw4/actions/runs/46424459740) 已终态 failure；其中 RNN、LSTM 两个 job success，CIFAR 在数据下载失败，未进入训练。两个序列模型均覆盖929536训练目标、82368测试目标；这是诊断配置的一轮，不等于 notebook 配置或多轮收敛。

| 模型 | 训练准确率 | 训练 loss | 测试准确率 | 测试 loss |
|---|---:|---:|---:|---:|
| RNN | 0.0952529004 | 6.5077550290 | 0.1087315462 | 6.1906672643 |
| LSTM | 0.1100161801 | 6.4186846038 | 0.1294313326 | 6.0935983121 |

RNN工件JSON已读取；LSTM指标已从对应job原日志核验，整组工件下载仍在进行，不把部分下载视作完整归档。

CIFAR日志三段分别取得52416000、51728000、44488000字节，断点续传有效，但累计148632000字节仍少于170498071字节，三次900秒耗尽并curl28退出。原回归run46426259202也在数据下载失败；独立数值job成功，不代表整个run成功。

已推送a7b8adeb079e17004776792f61144b999e942856，将三份工作流的续传次数从3增至5，主回归超时60改100分钟；官方源、完整归档MD5、原测试保持。新回归[46681593804](https://github.com/edidada/dlsys-hw4/actions/runs/46681593804)及完整一轮[46681593771](https://github.com/edidada/dlsys-hw4/actions/runs/46681593771)已实时核验in_progress，尚无成功结论。官方CIFAR十轮、notebook PTB配置及真实GPU仍待验收。本地未编译或训练。

训练工件下载现已完成：full-training-46424459740/ 保存两模型全部8份原始文件（含参数NPZ）、字节哈希清单与保留原字节的属性。两份JSON均为completed；参数文件SHA256与结果JSON一致。

## 2026-12-02 完整单轮诊断与最新回归终态

[run46681593771](https://github.com/edidada/dlsys-hw4/actions/runs/46681593771)三个job均completed/success，head a7b8adeb079e17004776792f61144b999e942856。12份原工件（日志、数据SHA、结果JSON、参数NPZ）已完整取得，三组参数SHA256逐一与JSON一致；归档full-training-46681593771/。CIFAR50000训练/10000测试单轮train accuracy0.38266/loss1.7102195850372315，test accuracy0.4444/loss1.52363920211792。RNN与LSTM完整PTB目标计数、指标和参数哈希复现此前92d903b的诊断；源差异是下载/CI，不声称跨配置一致。

最新源码149c4ac3ffa03a3e1ab4d02d97e50527ed787b41的原回归[46683006370](https://github.com/edidada/dlsys-hw4/actions/runs/46683006370)已实时确认completed/success，覆盖原模型、数据及训练回归和独立检查；仍需另取最终回归工件以记录逐项计数，不能用API单独填测试数。

官方配置run46683007036 attempt1：RNN job success；CIFAR十轮历史已经写出，epoch10 train accuracy0.69974/loss0.8508585133171082，test accuracy0.4921/loss1.6103060853958129。在额外训练集评估过程中达到360分钟上限被cancel，未完成最终参数/评估输出，故整个CIFAR job未验收。确认完整数据缓存存在后，仅重跑该取消job；attempt2实时in_progress，尚无终态。这是带缓存的完整十轮重跑，不是从缺失的优化器检查点续训，不削减训练或评估。

以上单轮诊断不代替notebook配置或GPU验证；全课程仍未完成。本地无课程编译/训练。

原notebook attempt1七份原工件现已完整归档notebook-46683007036/，audit明确attempt1。RNN原配置batch16/seq1/embedding30/hidden10/两层/SGD4/无clip，929568训练目标、82400测试目标、58098步；train accuracy0.0383640573/loss7.2266296637，true test accuracy0.0462257282/loss7.0552269973；原notebook训练集评估另列0.0438031430/7.1247906510。参数NPZ哈希与结果JSON一致。CIFAR仅started状态与10轮历史，无最终参数，不视为成功；attempt2继续。

最终回归46683006370的CPU原工件现已下载读取，6份XML均0failure/0error：ND59过/59 CUDA跳过、卷积93过/90跳过、序列736过/736跳过、原数据14过/12跳过、CIFAR原训练1过/1跳过、PTB原训练1过/1跳过，合计904过/899跳过。原训练各为课程规定的小回归，不代表完整数据训练；完整训练证据另列上述独立run。工件及原字节SHA256归档final-regression-46683006370/；这些CUDA跳过不是GPU成功。
## 2026-12-03 官方配置CIFAR十轮完整成功

[run46683007036 attempt2](https://github.com/edidada/dlsys-hw4/actions/runs/46683007036/attempts/2) completed/success，源码149c4ac3ffa03a3e1ab4d02d97e50527ed787b41。仅重跑先前因六小时取消的CIFAR job；数据缓存避免重新下载，保持完整训练/测试/额外评估。RNN成功证据来自同run attempt1，不能冒称RNN重跑两次。

最终JSON status=completed，10项连续epoch历史，CIFAR50000训练/10000测试，batch128/Adam.001/weightDecay.001。每轮记录391个更新步，共3910；此数字由样本数和batch大小计算，不是额外仪器逐次计数。原epoch实现遍历完整DataLoader，未截子集。全部逐轮指标有限，参数NPZ SHA256 4a55299b6eda63ab34e71493f49b4f79bc895177e1373d37ea73e6ae5963d98c，与结果JSON一致；10轮历史与attempt1逐项完全相同。

最终在线训练accuracy0.69974/loss0.8508585133171082；未参与更新的测试accuracy0.4921/loss1.6103060853958129。原notebook训练集额外评估另为accuracy0.59212/loss1.2283620275878906，不与训练在线指标或测试混用。测试最高准确率第6轮0.5375，随后训练继续改善而测试损失升高；保留第10轮结果，不挑较优测试轮替代最终模型，不宣称优良泛化或课程评分通过。

四份原工件、JSON派生的两面板逐轮曲线及哈希归档notebook-attempt2-46683007036/；曲线已实际查看。至此CPU完整数据训练、原notebook配置及原回归已有明确证据；CUDA跳过仍需真实GPU验收，私有grader未执行。全课程目标继续。