# CS50AI Attention 实现及真实模型证据

当前代码与必做分析提交 `b5564d0d10e9e0f483e7e4128cfb9004b403a1c5`，分支 edidada/attention。最终[Actions 47127322931](https://github.com/edidada/cs50ai-projects/actions/runs/47127322931)completed/success，最终HEAD复验及完整工件核验通过。

首轮实现 `9acc96ffcf9215551f58d000216427c7a6ab8b32` 的[Actions 47124995633](https://github.com/edidada/cs50ai-projects/actions/runs/47124995633) completed/success：原检查器10/10，四个自选句真实BERT推理、每句144张图共576张，原CLI额外144张图，共720张。原CLI预测book/bottle/plate。所有自选句注意力张量为12层×12头×token×token，有限且行和近似1；1001个灰度值和无MASK情况验证通过。

依据[官方要求](https://cs50.harvard.edu/ai/projects/6/attention/)，导入[2023/x ZIP](https://cdn.cs50.net/ai/2023/x/projects/6/attention.zip)，SHA256 `b92944773df86aa0a19f51b8de85e82e6f3c0d66fdcafd6a36ea855c37cd3735`。AST审计只改三个必做函数；原主流程和绘图函数保持。原字体资源已在检查器仓库，未新增替代资源。

真实模型bert-base-uncased，revision `86b5e0934494bd15c9632b12f734a8a67f723594`。实际环境Python3.12、Transformers4.44.2、TensorFlow2.16.2、legacy Keras，依赖清单保留。不是随机权重或mock推理。

人工核看四张图并用矩阵量化：Layer8/Head5中cat→the=0.635071、dog→the=0.724551；Layer9/Head11中she→alice=0.813702、he→john=0.685652，均为对应行最大值。各头两个例句及限制已写入仓库attention/analysis.md，与官方示例的下一词/副词关系不同。这仅是样本相关性，不能证明注意力的因果作用或普遍指代消解能力。

本地仅分析下载工件；四自选句的576张图共55152个网格中心像素与矩阵灰度逐一相符，见[observations.json](CS50AI-attention-evidence/observations.json)。只人工查看四张，不声称全部720张都人工核看。模型执行全部位于Actions。

[首轮728份原工件及SHA256](CS50AI-attention-evidence/run-47124995633/audit.json)。最终728份原工件已归档于final-47127322931：720张图齐全，十原检查通过，四句矩阵与首轮在1e-6容差内一致，55152单元格灰度再核通过；运行状态及完整Actions日志亦保留。无私有评分或课程提交，整体课程未完成。
