# CMU 10-414/714 HW1：自动微分公开自学验收

2026-11-29核对[官方作业表](https://dlsyscourse.org/assignments/)，2026课表链接dlsyscourse/hw1。实际最新源码aef53fc0a64652fb280a392d9194ee70d14d093a为2025-09-25，不把课表日期当作源码更新。现有fork edidada/dlsys-hw1，本机D:/develops/git/github/py/dlsys-hw1，新增独立分支edidada/hw1与.github/workflows/hw1.yml。

## 六题实现

算子前向与反向覆盖PowerScalar/EWisePow、EWiseDiv/DivScalar、Transpose、Reshape、BroadcastTo、Summation、MatMul、Negate、Log、Exp及ReLU。梯度使用Tensor操作以保留高阶求导，ReLU按手册许可读取常量mask；0次幂在底数0处不计算负次幂。广播反传还原新增批维/单例维，summation还原归约维。

后序DFS使用迭代栈和visited去重；reverse-mode在逆拓扑序累加共享路径的全部梯度贡献。softmax平均交叉熵由Tensor运算组成。网络使用本框架backward，NumPy更新权重后建立新叶Tensor，不保留跨批训练图；尾批按实际大小平均。原测试、notebook、数据保持上游原样，差异核查为空；原测试SHA256为3e656424401c9229ce31569d9ff7851f413d5681b6c5afe43c63560ad86abd69，notebook为ced345adca25da85e151af65dc99dba6f237348510924ed87f0901dbdf9b5922。

## 验证结果

实现4ab2cb0a18aa6b126c56b31bae2fe1c36feff522的[运行46272660567](https://github.com/edidada/dlsys-hw1/actions/runs/46272660567)成功，watch15588退出0；工件已下载并实际读取日志/JSON。原29/29测试通过，含数值梯度、广播矩阵、高阶导及完整60000样本一轮网络数值对照。

中央脚本仅新增于D:/develops/git/github/ai_agent_scripts/py/verify_dlsys_hw1.py，已阅读AGENTS并更新py/README，中央main提交98b500d1804be4785c45269c0c81823c106c4ef2。私有中央库的固定快照ci/verification.tar.gz SHA256=9a3755ed9ab9e1be114438dc2c0f0127464208d780aa643099f2bb07c5c0baac，来源与文件哈希见ci/verification-source.json；Actions核对哈希后执行，不需跨仓库凭据。

独立检查通过：非均匀VJP、共享图二阶导、重复backward、1501节点DAG与重复root去重、单例批维矩阵乘、标量广播/负axis、0底数0次幂；1/4、7/3、9/1、12/4样本数/批大小的SGD与独立NumPy解析反传对照。

额外完整MNIST60000训练/10000测试，100隐藏单元、10轮、lr0.2/batch100：最终训练loss0.04820295/error0.01386667，测试loss0.09112717/error0.02740。每轮记录、样本数与数据哈希可复核。十轮训练是额外工程实验，并非捏造的官方交付要求。

## 边界与恢复

softmax按手册直接exp/log，没有极大logits稳定性保证；显式广播和矩阵输入范围不扩称为任意NumPy隐式广播/一维matmul均已覆盖。正底数张量幂梯度使用log；ReLU在0取零子梯度。Tensor计数1788→2148只是观测，不证明无内存泄漏。没有私有mugrade提交或校内成绩，不替代HW2～4或整课完成。本地仅源码/AST/哈希/工件检查，没有课程执行或训练。

## 最终HEAD证据

最终报告提交 `76995e6c15289637be1071a6661b7efbe26b0bd1` 已推送且远端HEAD一致；[运行46272787906](https://github.com/edidada/dlsys-hw1/actions/runs/46272787906) completed/success/head_sha匹配，watch确认终态success退出0。最终工件已下载并读取，原29/29通过、独立检查通过。额外60000训练/10000测试十轮，最终训练loss/error=0.0482029505/0.0138666667，测试=0.0911271572/0.0274（测试准确率97.26%）。

两次运行所有轮次错误率一致，loss存在不到1e-6的浮点差异，见repeat-audit.json；最初逐字符串比较触发差异提示后改以明确数值容差核验，没有重跑或调整课程测试。工件见 [final-46272787906](CMU10414-hw1-evidence/final-46272787906/)，包含原日志/XML、独立每轮JSON、run API及哈希。公开自学范围验收完成；HW2～4与整课未完成。
