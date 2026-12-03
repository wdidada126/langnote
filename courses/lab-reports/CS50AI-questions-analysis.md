# CS50AI Questions 旧版补充验证

最终提交 `96e82d8db0124cf5a036ee42d956107356c4b0cf`，分支 edidada/questions，[Actions 47124161660](https://github.com/edidada/cs50ai-projects/actions/runs/47124161660) completed/success。

[官方说明](https://cs50.harvard.edu/ai/2020/projects/6/questions/)明确本项目2023年已被Attention替代，提交窗口关闭。本项仅为历史补充，不替代Attention或课程完成资格。使用[官方2020/x ZIP](https://cdn.cs50.net/ai/2020/x/projects/6/questions.zip)，SHA256 `8cb6f09b09085b15d4fea64439ff8268ad49fa5cefeb3dd5237ea888f185d5ed`，检查器来自2024/x保留包。

实现五必做函数：txt文件加载、NLTK小写分词/停用词与标点过滤、自然对数IDF、TF-IDF文件排序、匹配词IDF之和与查询词密度句子排序。AST审计只改五函数和添加标准库导入，六个官方语料字节保持，原检查器未修改。

原检查器 19/19 通过；三个原CLI完整读取官方语料并断言监督学习类型、Python3发布日期及神经元连接答案。250组随机语料用Counter和独立文档频率公式核对IDF及文件/句子排序，另验密度平局优先、重复词保留和文件扩展名/目录过滤。

check50原始输出含NLTK下载警告前缀，解析从JSON对象起点开始，原日志完整保留。它是词项检索，有限测试不能证明任意语义问答正确。原版本建议Python3.10，此次远程实际Python3.12/NLTK3.9.2；环境清单已保留。无私有验收或课程提交，本地只静态审计。

[工件与哈希](CS50AI-questions-evidence/run-47124161660/audit.json)。
