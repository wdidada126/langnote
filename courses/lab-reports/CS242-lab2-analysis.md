# CS242 Fall2019 lab2：公开自学验收

独立分支 `edidada/cs242-lab2`，最终提交 `cfe415ae128c77544699dcc910d4d249666a3317`。最终 [Actions 47533945118](https://github.com/edidada/cs242-f19-assignments/actions/runs/47533945118) completed/success，headSha 一致。所有课程编译和执行均在远程 Actions。

原始6测试；3280向量、8192词集/139264查询、6密码交互；三个所有权练习正负对照。原课程测试保留，独立验证放在 validation 目录；仓库自带 solution 未修改、未用于 CI。完整源说明见该分支 `reports/lab2.md`，最终工件、日志和每文件 SHA256 位于 `CS242-lab2-evidence/47533945118/`。

这是2019年公开课程的自学实现，不是2026年模板或正式课程提交；私有 grader、TA、Gradescope 和证明助手认证未验收。

Trie 按 UTF-8 字符边界递归借用后缀，不克隆字符串，覆盖空串、前缀、重复词、中文、重音字符、emoji及NUL。Event按题目“非月末”前提推进一天；不扩展为完整日历。向量整数溢出与无限递归深度不在该Lab验收域。三个rustlings原例连同来源哈希保留，分别验证原版编译失败、修复版准确输出；不是仅口头描述借用修复。
