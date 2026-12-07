# CMU15-442 分布式训练公开范围验收

实现仓库：`edidada/mlsys-distributed-training`，分支 `edidada/cmu15-442-distributed`。官方 starter：`d83f14785b70628e494526a11892f52c7b4475d8`，2026-12-07 核实官方 HEAD 未变。

## 实现范围

完成 README 的 task01–task11：MP/DP 分组、数据分片、naive 与 Megatron 前后向通信、数据并行梯度平均、ZeRO Stage 3 参数补零分片与收集、梯度 reduce-scatter，以及只保存本地参数分片状态的 Adam。MPI 通信使用指定的 Allreduce、Allgather、Reduce_scatter、Split；兼容原 Communicator 包装器与 mpi4py communicator。

Naive 的特征拼接显式恢复 rank 与 batch 维度，反向先把待 reduce-scatter 的特征分片排列为 rank 连续内存。ZeRO 梯度按原始测试约定求和；普通 DP 梯度按进程数平均。Adam 原地更新本地一、二阶矩与参数，带偏差修正，不收集完整优化器状态。

## 已取得的远程证据

最终提交 `5e8a7084e0586ca2d3e570b09242797e104d4bfd` 的 [Actions 47850966309](https://github.com/edidada/mlsys-distributed-training/actions/runs/47850966309) completed-success，远端分支 HEAD 一致。最终日志、各 rank JUnit、四文件 handin.tar、源码完整性与 SHA256 清单位于 `CMU15-442-distributed-evidence/47850966309/`；旧目录仅为中间证据。

| 范围 | 结果 |
|---|---|
| 原八进程 get_info | 每 rank 4 项通过，共 8 个 rank |
| 原四进程通信及 ZeRO 参数/梯度 | 每 rank 24 项通过，共 4 个 rank |
| 原数据分片与实际训练 | 5 项通过；包含四进程、8000 训练样本、1200 测试样本、一轮 MNIST |
| 原训练准确率 | 0.905，大于原始门槛 0.85 |
| 独立测试 | 每 rank 7 项通过，共 4 个 rank |

按逻辑用例去重为原 33 项、独立 7 项，不能把 MPI rank 重复运行计为不同题目。独立测试使用 float32/float64、非连续输入、多步 Adam 稠密 oracle、参数少于进程数的补零、不同 rank 数据及梯度、未整除的数据保留和本地优化器状态形状断言。全部 JUnit 的失败、错误、跳过均为零。38 个原文件（含全部 11 个测试文件、训练脚本、README 和 MNIST 数据）Git blob 与 starter 一致。

## 最终交付与边界

已补齐 README 要求但 starter 缺失的 `feedback.txt`。最终提交包恰含 README 命令指定的四个文件，每个文件内容均核对为最终提交 Git blob。三种原始全量 MNIST 统一训练均执行一轮：纯 DP（MP1/DP4）准确率 91.54%、naive MP+DP（MP2/DP2）94.89%、Megatron MP（MP4/DP1）96.79%，均超过独立验收设定的 85%。原训练脚本未修改、未截断数据。未在本机编译或运行课程程序；所有测试和训练均由 GitHub Actions 执行。

原始测试只验证公开要求；未提交 Autolab、未取得私有 grader 分数。Actions 的 8 个 MPI rank 使用普通 runner oversubscribe，属于多进程正确性验证，不是八个独占物理核心的吞吐量测量。Part10 原文为不评分的组合训练探索，现覆盖上述三种完整训练配置，未宣称所有 MP/DP 排列或跨机器性能均已验证。
