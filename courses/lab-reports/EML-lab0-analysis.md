# EML Fall 2026 Lab0：VGG/CIFAR-10（实现中）

官方notebook已按SOURCE.json导入；当前8ab874b实现唯一forward代码占位：原8层卷积backbone、空间均值池化、512到10分类器。原公开GPU测试未改，本地未运行课程代码。

新增独立Actions检查从原notebook抽取VGG类，在CPU核对卷积/池化层数、原参数总数、原32×32输入的特征形状及batch1/3输出，与分解参考前向比较，并检查cross-entropy梯度到达首层和分类器。CPU检查不冒充原CUDA测试，结果待终态。

仍需真实CIFAR-10完整20轮训练、>92.5%准确率、最佳性能回答和预测图。原数据增强、512 batch、SGD momentum/weight decay与piecewise学习率保持不变。无真实训练结果，不填虚构准确率，不声称完成或正式Canvas提交。

8ab874b / 48955721682独立结构与梯度检查终态success。bd9480c新增完整20轮、原5万训练/1万测试样本的Actions训练，保持原batch512、全部数据增强/SGD/scheduler。运行器从原notebook提取原代码，仅将.cuda()调用适配CPU设备，原公开测试单元原文未改；适配执行须单独注明，不冒充原CUDA测试。每轮保存模型/优化器/scheduler与Python/numpy/torch随机状态，可恢复；330分钟超时仍失败并保留checkpoint。完整训练结果、>92.5%门槛与40图预测尚待完成。


48955837566完整20轮训练run现已completed-success，正在下载模型/history/summary与预测图；尚未核对工件具体准确率与图像，不提前标完整交付完成。该run源码bd9480c，与后续Lab2分支HEAD分别记录。


原工件20轮history已核对：轮次1–20连续，最终/最佳92.83000183105469%，超过92.5%门槛，曲线已目视核对并归档。前中期有回落（第13轮72.30%），后期提升，不描述为全程稳定。ZIP总103130515字节，当前按条目CRC读取摘要与图像；完整模型文件/整个ZIP SHA256尚待下载校验，不将条目CRC冒充整个包哈希通过。预测图与完整交付仍待核验。

## 结果与预测图核对

Q1.2的实际答案：最佳测试准确率92.83000183105469%，发生在第20轮，最终值相同。原summary确认CPU、20轮及criterion_met=true。学习率图核对为原0→0.4→0的分段线性计划。原40图预测已目视核对，其中第16张（从1计数）真实ship被预测airplane，其余展示标签匹配；这是定性样本，不能用39/40替代完整1万测试集92.83%的指标。摘要、两图及工件元数据已归档并按条目CRC核验，完整ZIP/模型字节核验与最终代码包仍待完成。

完整包核验完成：artifact16620131649，103130515字节，SHA256 `8bbcb101b711c38dbed66319aba9972d39faf380378ea913c4a94215c76478c6` 与GitHub API digest一致，所有ZIP条目CRC通过。已逐文件计算哈希，包括checkpoint.pt/best-model.pt、完整训练日志、history/summary和三图，记录于 EML-lab0-evidence/48955837566/full-package-file-hashes.json；下载校验JSON归档。未在本地加载或执行模型。原完整20epoch/92.83%训练证据仍绑定bd9480c / 48955837566，不与后续Lab3/4源码SHA混同。
