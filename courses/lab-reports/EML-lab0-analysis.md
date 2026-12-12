# EML Fall 2026 Lab0：VGG/CIFAR-10（实现中）

官方notebook已按SOURCE.json导入；当前8ab874b实现唯一forward代码占位：原8层卷积backbone、空间均值池化、512到10分类器。原公开GPU测试未改，本地未运行课程代码。

新增独立Actions检查从原notebook抽取VGG类，在CPU核对卷积/池化层数、原参数总数、原32×32输入的特征形状及batch1/3输出，与分解参考前向比较，并检查cross-entropy梯度到达首层和分类器。CPU检查不冒充原CUDA测试，结果待终态。

仍需真实CIFAR-10完整20轮训练、>92.5%准确率、最佳性能回答和预测图。原数据增强、512 batch、SGD momentum/weight decay与piecewise学习率保持不变。无真实训练结果，不填虚构准确率，不声称完成或正式Canvas提交。
