# CS242 Fall2019 assign5：公开自学验收

独立分支 `edidada/cs242-assign5`，最终提交 `e8d49c933ecc96a89281545a37f36177704dd532`。[Actions 47551020581](https://github.com/edidada/cs242-f19-assignments/actions/runs/47551020581) completed/success，headSha一致；所有课程编译与执行均在远程Actions。

非安全部分：原始5案例；原汇编对照10000输入；if/for/try语义；最终两页PDF逐页检查；安全第3部分按要求跳过。官方测试正文保持原样；独立验证放validation目录。源说明在分支reports/assign5.md，完整日志/工件及逐文件SHA256位于CS242-assign5-evidence/47551020581/audit.json。

此结果为2019年公开自学范围，不代表正式提交、私有grader或TA验收。

仅第1–2部分在范围内，第3部分控制流完整性/攻击模型按用户指令跳过，不以原作业100%完成或实得80分表述。有限正整数对照不证明所有输入终止；零和负数可能不终止。书面语义经过人工核对，未进行证明助手认证。历史两次版面版本保留且final_head=false，以最终两页PDF为准。

最终工作流显式采用bash pipefail，测试管道失败会传递退出码；最终提交重新通过。
