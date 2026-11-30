# HW4 训练证据与官方示例范围

直接读取当前原版hw4.ipynb，保存第70/77/78/88/92/93格及整文件SHA256到evidence/notebook-training-scope/scope.json。未修改notebook或课程测试。

当前run46424459740在完整CIFAR50000训练/10000测试、完整PTB上各跑一轮，CIFAR为batch128/Adam0.001/weight_decay0.001；PTB的RNN/LSTM均embedding32、hidden32、一层、batch32、seq_len40、SGD4、clip0.25。这个运行能验证全数据训练路径，不等同于以下官方示例。

官方CIFAR示例为10epochs；PTB示例为embedding30、hidden10、两层RNN、batch16、seq_len1、一轮，评估seq_len40。官方示例评估复用训练数据；复现时必须明确标为训练集评估，另保留未参与更新的test split指标，不能将前者称测试准确率。

下一步先读取当前三个job的终态、数据哈希、指标和参数快照；失败时按原日志修复，运行中不重启。随后补官方示例配置训练，并记录逐轮训练/评估指标、更新步数、完整样本数、数据和参数哈希；保持同一优化器跨epoch状态。没有证明10轮已完成，也没有证明CUDA/GPU性能，不能据CPU跳过项验收GPU。

独立数值检查已在281f00a对应job通过，范围为三组非方形卷积随机VJP/混合二阶、Sigmoid、序列续接、PTB尾批与梯度裁剪。它不能替代全量训练或官方测试。所有课程执行仅Actions，本地仅静态读取。
