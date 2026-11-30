# CMU 10-414/714 HW0：公开自学实验

官网2026课表仍使用[官方HW0仓库](https://dlsyscourse.org/assignments/)；原始源码实际HEAD为2025-08-25的64862053e2d82ca465307a76b25ef0bd30dd08fb。保留期次与源码日期区别。edidada/dlsys-hw0是原有fork，本轮在D:/develops/git/github/py/dlsys-hw0新建edidada/hw0及独立.github/workflows/hw0.yml。

六项实现：add、MNIST IDX解析、稳定softmax平均交叉熵、顺序小批softmax SGD、两层无bias ReLU反传、原生C++ softmax SGD。C++手工矩阵乘法，不使用Eigen；原pybind11包装、Makefile、notebook、数据及六项官方测试均未修改。包装仍假设有效维数/dtype/正batch，不宣称非法输入内存安全。

中央脚本新增于D:/develops/git/github/ai_agent_scripts/py/verify_dlsys_hw0.py，提交d89bd6e2c898c0b0e57924f60256604df346aea3，已推送main并更新py/README.md。脚本库为private，首轮1ddd291/run46271617409跨仓库checkout失败；bbe30ff改用明确来源和SHA256的ci/verification.tar.gz快照，避免跨仓库凭据。源码只在中央目录维护，Actions解包运行。

## 执行证据

实现提交bbe30ff的[运行46271794684](https://github.com/edidada/dlsys-hw0/actions/runs/46271794684)成功，下载工件并读取原始日志和完整训练JSON：6/6官方测试通过，包含数值梯度及60000样本网络一轮；独立float64逐样本outer-product对照覆盖1/4、7/3、9/1、12/4样本数/批大小，极大正负logits稳定loss为0.907606。

| 完整MNIST实验（60000训练/10000测试） | 轮数 | 最终训练loss/error | 最终测试loss/error |
| --- | --- | --- | --- |
| NumPy softmax，lr0.2/batch100 | 10 | 0.27887 / 0.07847 | 0.28442 / 0.07970 |
| C++ softmax，同配置 | 10 | 0.27887 / 0.07847 | 0.28442 / 0.07970 |
| 400隐藏单元ReLU，lr0.2/batch100 | 20 | 0.00920 / 0.00107 | 0.06526 / 0.01930 |

两softmax每轮打印指标近似一致，不宣称逐bit相同。原notebook的完整训练配置已执行，不只用小型fixture或一轮测试代替。阈值softmax错误率<10%/网络<5%为补充工程检查，不是课程成绩。本地仅AST、差异和哈希，未编译或训练；未连接私有mugrade提交。

最终报告提交 `d02518f42f8281e4b59cd36c8b652d4a0b278396` 已推送并与远端分支HEAD一致；[最终Actions 46271961333](https://github.com/edidada/dlsys-hw0/actions/runs/46271961333) completed/success/head_sha匹配，watch退出0。最终工件已下载并核对原测试6/6、三组完整训练与上表相同，保存于 [final-46271961333](CMU10414-hw0-evidence/final-46271961333/)，含原日志/XML、完整每轮JSON、数据哈希、run API及工件文件SHA256。HW0公开自学范围验收完成；HW1～4及其他课程仍未完成。
