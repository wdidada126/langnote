# CS285 Spring 2026 HW4：LLM RL（实现检查通过，正式训练未验收）

独立分支 `edidada/hw4`，最终源码 `2f8bd2b1f0b8a94d0ce05390eafda81a39c48741` 与远端一致；[Actions 48951044847](https://github.com/edidada/cs285-spring2026/actions/runs/48951044847) completed-success，完整日志含Ran 10 tests / OK且无traceback。只有独立算法检查通过，不能标为整份HW4完成。

已实现8处TODO：next-token交叉熵对齐及梯度开关、completion attention mask、稳定采样KL、所有字段一致的可复现minibatch、按prompt分组人口标准差优势归一化、可选全batch归一化、单次REINFORCE更新、GRPO有符号裁剪目标与指标。保留原梯度累积/空mask/非有限值处理。mask依赖attention以兼容EOS与PAD同ID。原模型/采样器/任务奖励/训练配置/打包脚本及pyproject/uv.lock未改，完整性摘要归档。

10项新增独立检查覆盖精确logprob与梯度开关、mask边界、KL值/梯度及极值、全字段打乱对应、分组/整体归一化、REINFORCE更新方向与梯度累积等价、GRPO正负优势裁剪及epoch次数、空mask/非有限跳过、原format奖励，以及真实HF随机初始化微型GPT2+LoRA的原HFSampler生成/参考概率/两种更新。后者使用固定夹具tokenizer，不下载预训练模型，不是Qwen或数学任务验收；基础模型参数逐字节保持冻结。

CI在Python3.12、CPU torch2.6.0+cpu执行，transformers4.56.2与peft0.18.1采用原lock对应版本；不宣称整个解析环境等于原lock。所有课程代码执行均在Actions，本地仅AST/JSON/Git及工件核对。

按[官方HW4要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw4.pdf)，剩余四个规定训练及至少五个format-copy GRPO对照、真实生成样例分析、PDF、完整打包与正式提交均未做。required-runs-plan.json保存原README四组精确命令及五组明确标注未执行的对照方案。原训练默认1.5B模型、Modal H100；当前仅用标准CPU Actions检查，未启用付费GPU，也未用小模型替代正式训练。安全及TS/JS继续跳过，全课程目标active。
