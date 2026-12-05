# CS242 Fall2019 Assignment1：JSafe书面作业

独立分支 `edidada/cs242-assign1`，最终提交 `f577c5f4486b8592e93bc1528c1788060dc5e2b5`，最终 [Actions 47548404154](https://github.com/edidada/cs242-f19-assignments/actions/runs/47548404154) completed/success，headSha一致。所有课程执行和LaTeX构建均在Actions。

完成数值/字符串谓词、schema语法和规则，精确对象键匹配、四条小步规则、accessor有效性判定、map lifting引理和安全性归纳证明。内部map配置保存各元素不同的剩余accessor，并明确源pipe配置的表示约定，避免用多步关系充当单步前提。

独立模型核对15个原schema示例、1725个生成成功求值、728个越界拒绝，并与另写的直接求值器比较。索引安全明确依赖题目允许的“不越界”假设，给出空数组反例；有限模型测试不冒充一般数学证明或证明助手认证。

[最终四页PDF](CS242-assign1-evidence/47548404154/artifacts/assign1-results/assign1.pdf) 已逐页检查，最终LaTeX日志无Overfull。首次缺少mathpartir依赖已补texlive-science；前版规则横向溢出及一处正文越界已修复，前版工件作为历史快照保留，audit的final_head仅最终目录为true。最终原工件、日志与每文件SHA256同目录归档。

限2019公开自学范围；私有grader、TA、Gradescope、正式课程学分未验收。