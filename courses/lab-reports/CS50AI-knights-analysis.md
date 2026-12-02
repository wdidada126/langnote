# CS50AI Knights：四题知识库公开验证

最终02cb15e9b4510e4a120811b691336ddc5a142083，独立分支edidada/knights，[run46903956494](https://github.com/edidada/cs50ai-projects/actions/runs/46903956494) completed/success。工作树D:/develops/git/github/py/cs50ai-knights；本地无课程执行，全部模型检查在Actions。

[官方项目](https://cs50.harvard.edu/ai/projects/1/knights/)发行ZIP为2023/x，完整下载SHA256 df0cd420505b2c379231cfa23f5f339218965b6e4c4e337de359bba6c4aa0280。导入puzzle.py填四知识库；原check50检查器及仓库logic.py不变。仓库检查器附带logic.py与发行版仅缺失模型变量异常类型不同，正常全赋值逻辑一致，未将其冒称逐字同源文件。

每个人以Or(knight,knave)且不能同真表达互斥完备身份；以身份与每条发言内容双向蕴含表达真话/谎话，不直接填最终答案。第三题引入A实际说了“我是恶棍”的事件符号，条件选择A的发言；B的两句话分别受其身份约束，不能仅将两句话合并后取假。

原check50七项全部passed。独立Python布尔语义对7个符号全部128赋值、四知识库共512次求值逐一对照；满足赋值数分别32/8/8/1，前几题保留无关角色/未使用发言变量的自由度，全部非空，避免不一致知识库的空蕴含。真实CLI得：0 A恶棍；1与2 A恶棍/B骑士；3 A骑士/B恶棍/C骑士。工件check50.json、truth-tables.json、cli.txt及哈希归档CS50AI-knights-evidence/run-46903956494。

没有提交课程评分或执行submit50。仅本项目公开自学范围通过，其他项目及全课程目标继续。