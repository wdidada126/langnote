# CS242 Fall2019 assign2：公开自学验收

独立分支 `edidada/cs242-assign2`，最终提交 `afa88a1618b73e717a5ce16b5512a638964ea52a`。最终 [Actions 47547900579](https://github.com/edidada/cs242-f19-assignments/actions/runs/47547900579) completed/success，headSha 一致。所有课程编译和执行均在远程 Actions。

课程原解释器18原案例、121乘法/33奇偶/13求和；动态调用及let各4步；三页证明PDF逐页检查。原课程测试保留，独立验证放在 validation 目录；仓库自带 solution 未修改、未用于 CI。完整源说明见该分支 `reports/assign2.md`，最终工件、日志和每文件 SHA256 位于 `CS242-assign2-evidence/47547900579/`。

这是2019年公开课程的自学实现，不是2026年模板或正式课程提交；私有 grader、TA、Gradescope 和证明助手认证未验收。

[三页PDF](CS242-assign2-evidence/47547900579/artifacts/assign2-results/assign2.pdf) 包含动态作用域完整推导、两个动态let规则、未检查初始化式的typed-let反例及自然数recursor的progress/preservation归纳证明。明确指出负整数域需要补充规则，且不把有限程序测试当作一般证明。原解释器SHA256为 `77e54b30fa0e0d28b53d85bab3b0c145d31390ad644406d5ea49a8ad102918af`。
