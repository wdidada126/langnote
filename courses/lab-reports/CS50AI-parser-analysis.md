# CS50AI Parser 实现与验证

最终分支 edidada/parser，提交 `d1d77b0e3c36f647b9ce1f3dbcc3573d377f17a4`，[Actions 47123428142](https://github.com/edidada/cs50ai-projects/actions/runs/47123428142) completed/success。

依据[官方要求](https://cs50.harvard.edu/ai/projects/6/parser/)，使用[官方 2023/x ZIP](https://cdn.cs50.net/ai/2023/x/projects/6/parser.zip)，SHA256 `b7e1d1580dfd94c7bd089e3ace4bfd2ce10b09b5825051cc0dd20ab930b1758b`，检查器来自 2024/x，不称为2026新版。

实现通用递归语法：名词短语、连续形容词、介词附着、副词及句子/动词短语并列；preprocess 使用 NLTK 分词、小写及至少一个字母过滤；np_chunk 返回没有其他 NP 后代的 NP 子树。AST 核对只改变 NONTERMINALS 和两个必做函数，TERMINALS 与主流程保持；十个原句文件字节保持，包含原有尾空格。

原检查器 10/10 通过；十个官方文件分别执行原 CLI 并保存完整语法树输出。独立检查全部解析树的叶子与原 token 一致，并使用树位置前缀关系另算最小 NP；36 个组合生成的有效句、5 个无效句、3 个嵌套/无 NP 固定树通过。官方检查器两个 parse2 同名，后一函数覆盖前一泛化句检查；保持检查器原样，在独立检查补上该句。

这是有限词汇上下文无关语法，允许自然语言歧义及部分语义无意义句；额外样本通过不能证明所有英语语法正确。无私有验收或课程提交，不代表全课程完成。课程执行全部位于 Actions，本地仅源码/AST/字节检查。

[原始工件与哈希](CS50AI-parser-evidence/run-47123428142/audit.json)。
