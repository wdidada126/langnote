# CS285 Spring 2026 HW1：Push-T 模仿学习

公开自学范围已验收；正式Gradescope提交与人工评分未做。分支 `edidada/hw1`、最终源码 `09f29181d43bc58bf93a36d62a86731717969d40` 与远端一致，[Actions 48926679487](https://github.com/edidada/cs285-spring2026/actions/runs/48926679487) 三个job全部成功。

两种策略各400 epochs、75600训练步、8次原100回合评估（固定seeds0–99，非独立留出测试）。MSE最佳70000步0.6636244673、最终0.6484843985；flow最佳/最终75600步0.8776520739，分别超过0.5/0.7门槛。

三层256单元ReLU网络、8×2动作块；MSE直接预测，flow条件输入为状态、插值动作和时间，学习目标减噪声速度并用10步Euler采样。动作块平方误差求和后按batch均值；Adam学习率3e-4、batch128。每100步记录loss，每10000步及末尾调用原evaluate_policy，结尾调用原dump_for_grading保存完整离线W&B。7项新增独立检查覆盖数值/梯度、采样、数据边界和mock训练控制流；不是官方grader，mock不作为真实成绩。

原data.py、evaluation.py、pyproject.toml、uv.lock与starter59e40fc字节相同。CPU torch2.9.1+cpu的实际解析环境见dependencies.txt，不冒充原lock冻结环境。

[两页PDF报告](CS285-hw1-evidence/48926679487/CS285-hw1-report.pdf)包含两组自行绘制的loss/reward曲线、架构、数值和定性比较，已逐页渲染目视核对。最佳检查点各前5个视频按0/25/50/75/98%抽帧审查：MSE部分回合后段停滞，flow对应场景对齐更充分，但flow也会在中途接近后偏离。只声称稀疏帧审查，不声称逐动作或全部100回合审查。指标为回合最大重叠。

[完整交付ZIP](CS285-hw1-evidence/48926679487/CS285-hw1-submit.zip)约13.05MB，包含准确源码、README/pyproject/uv.lock和完整exp/mse、exp/flow。每组40视频、8检查点及原W&B二进制日志全部保留；最佳MSE检查点step70000、flow step75600。已校验服务端工件SHA256、ZIP CRC，逐文件核对源码与指定Git blob一致、完整实验目录与下载原工件一致。Windows git archive换行转换已发现并修正，最终ZIP保存原Git字节。delivery-manifest.json记录PDF/ZIP摘要；audit.json按Git blob审计。历史in-progress快照保留，当前终态见run.json。

依据[官方HW1要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw1.pdf)核对实现、训练门槛、日志视频、曲线、架构、比较报告及交付目录；正式提交单独未做。安全及TS/JS Lab继续跳过，全课程目标继续。
