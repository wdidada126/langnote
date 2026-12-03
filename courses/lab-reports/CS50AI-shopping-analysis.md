# CS50AI Shopping 实现与验证

最终提交 `c19821448c73456de787fa95e6f17441e6400e69`，分支 `edidada/shopping`，[Actions 47122243471](https://github.com/edidada/cs50ai-projects/actions/runs/47122243471) completed/success。

依据[官方要求](https://cs50.harvard.edu/ai/projects/4/shopping/)，从[官方发行 ZIP](https://cdn.cs50.net/ai/2023/x/projects/4/shopping.zip) 导入 starter。ZIP SHA256 为 `0bb0953ac6361651711b8f4525e2918d4896206583e1b56de4d71a03a0150c26`。检查器来自 ai50/projects 的 2024/x；这是现有官方发行材料，不称为 2026 新版。

实现 load_data 的 17 列类型与分类转换、未缩放特征的 1 近邻分类器，以及按真实类别分别计算的 sensitivity/specificity。AST 去除三必做函数后与官方 starter 相同，原 CSV 字节相同，未修改原检查器。

远程原检查器 11/11 通过，原 CLI 完整执行。独立验证逐项核对全部 12,330 行及 12 个月转换；固定划分 7,398 训练、4,932 测试，64 个查询另用 NumPy 距离直接核对最近邻标签，完整测试集另算混淆矩阵。TN=3775、FP=405、FN=455、TP=297；准确率 82.5629%，购买用户识别率 39.4947%，未购买用户识别率 90.3110%。CLI 正确 4072、错误 860 与独立统计一致。

该结果满足本项目公开要求，但正类召回率偏低，不能凭总体准确率声称购买预测效果优异。没有私有评分或课程提交；不代表 CS50AI 全课程完成。本地仅源码/AST/数据字节审计，课程执行在 Actions。

原始工件、全部测试预测和 SHA256 清单见 [evidence](CS50AI-shopping-evidence/run-47122243471/audit.json)。
