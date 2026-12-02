# CS50AI Crossword 公开自学验证

最终6af43f2b525545e77be072148228c6da05209d85，独立分支edidada/crossword，[run46988152105](https://github.com/edidada/cs50ai-projects/actions/runs/46988152105) completed/success。源码D:/develops/git/github/py/cs50ai-crossword；所有求解、原测试和渲染在Actions，本地仅AST/工件/核图。

[官方项目](https://cs50.harvard.edu/ai/projects/3/crossword/)所链2023/x发行ZIP完整SHA256 8f63d0a2b6fcd6b00f27cec4c06be3253ab810d8e91b1937d6f6947c28558dd5。导入generate.py与字体，原六份示例文本以examples/单独保存，字节与发行包一致，不覆盖原检查器data/。crossword.py保持原仓库不改，AST与发行版相同；generate.py排除八个必做方法后AST完全一致。

节点一致性移除错误长度；revise按交叉字符支持集删域，AC-3传播反向弧并检测空域。consistent分别核长度、单词全异及交叉字母；MRV选最小域，平手选最大总邻居度；LCV只计算未赋值邻居的排除数。回溯复制部分赋值并仅接受一致分支，不修改输入赋值，不额外改变域，未实现可选的每层MAC。

原check50共25项全部passed。三组官方structure/words通过原CLI打印并保存PNG，crossword0/1/2.png均实际打开：单词与交叉格对齐，黑格布局正常。独立参考直接枚举ABC字母的2×2共81种格子图，在100个固定seed词库中判断四词互异/词库成员资格；有解44组、无解56组，与求解器全部一致。对返回赋值还直接检查所有变量、长度、词库、全异与逐格交叉字符，未调用实现的consistent替代独立判断。

八份原工件及SHA256归档CS50AI-crossword-evidence/run-46988152105。独立穷举仅覆盖上述小结构，不声称枚举任意大小CSP；未submit50或取得课程评分，其他项目及全目标继续。