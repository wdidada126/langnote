# CS50AI Traffic 实现与实验

当前提交 `44dd45d9ca625e5bf5fc5abfe7b1c05356274257`，分支 edidada/traffic，[最终Actions 47130108862](https://github.com/edidada/cs50ai-projects/actions/runs/47130108862)completed/success，原检查器、两组完整十轮训练及重载、原CLI十轮与保存模型重载均通过；完整最终工件已归档并核验模型哈希、两组十轮历史、预测复算及重载通过状态。

依据[官方要求](https://cs50.harvard.edu/ai/projects/5/traffic/)，使用[2023/x starter ZIP](https://cdn.cs50.net/ai/2023/x/projects/5/traffic.zip)，SHA256 `c8ce00dc2573d92062640247b8aaf783ac5e977f56516d9ede2aa110c3b6fe67`。AST确认仅改load_data/get_model，原训练/评估/保存主流程保持。加载全部43类别、OpenCV读取与30x30缩放；模型内归一化，32/64双卷积池化、128隐藏单元、0.5 Dropout、43类softmax，Adam/交叉熵。

首轮 `81e4f8d1abd4a25cfa9468db40c463c15fe04dd3`，[Actions 47128846757](https://github.com/edidada/cs50ai-projects/actions/runs/47128846757) completed/success。完整原日志见initial-run.log，原始模型/预测/JSON工件已归档于run-47128846757，共26640图，15984训练/10656测试。原检查器7/7通过；本地从原始概率复算准确率与记录一致，未本地执行模型。数据ZIP SHA256为59deaf7c330f5f229bc8f530c14e20f35bc5396eafcc6da230cc350daab22325。十轮单卷积无Dropout基线：训练准确率99.25%、测试97.62%、测试loss0.1234；双卷积加Dropout：训练95.48%、测试98.59%、loss0.0551。均为同一固定seed分层60/40划分，测试预测准确率在远程与Keras评估独立核对。原CLI另做完整十轮，测试98.32%、loss0.0736并保存模型；划分与实验不同，不视为同一测试结果。

必做README已按真实实验记录两组结构、观察、训练时间和限制。深度与Dropout同时改变，不能隔离各自贡献；在线训练启用Dropout、评估关闭，指标不能直接当作过拟合证明。单seed随机图像划分不能证明跨设备或独立路标轨迹泛化；看过的测试集也不能视为未触碰最终基准。不宣称生产安全、私有验收或课程提交。

最终工作流另增加实验模型完整测试预测保存/重载一致性，以及原CLI模型重载128图推理。最终终态已成功，状态及完整日志为final-run.json/log；最终工件在final-47130108862，原7/7通过；实验模型哈希与原记录一致，完整测试预测复算一致，原CLI保存模型哈希与128图重载记录一致。课程训练/推理均在Actions，本地仅源码、日志与工件审计。
