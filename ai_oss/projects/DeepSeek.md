# DeepSeek（深度求索）

https://www.deepseek.com/ · https://github.com/deepseek-ai · https://huggingface.co/deepseek-ai

一句话：**用极致的 MoE 架构与训练效率把开源模型推到前沿，并用 MIT 许可证 + 公开推理模型（R1）改变了整个开源生态**。

## 关键节点

| 时间 | 模型 | 意义 |
| --- | --- | --- |
| 2023–2024 | DeepSeek-Coder / DeepSeek-V2 | 代码模型、MLA（Multi-head Latent Attention）注意力与 DeepSeekMoE 架构 |
| 2024-12 | DeepSeek-V3 | 671B MoE（37B 激活），训练成本极低，MIT，性能对标一线闭源 |
| 2025-01 | **DeepSeek-R1** | 开源推理/思维链模型，MIT 且**明确允许蒸馏**，引爆全球推理模型与 RLVR 复现潮 |
| 2025 | V3.1 / V3.2-Exp（稀疏注意力 DSA） | 长上下文降本、Agent 能力增强 |
| 2026 | V4 系、V4-Flash 等 | 混合注意力（CSA+HCA）、百万上下文、三种推理努力档位 |

> 版本迭代极快，具体型号以 [deepseek-ai](https://github.com/deepseek-ai) / Hugging Face 为准。

## 技术创新（为什么被反复研究）

- **DeepSeekMoE**：细粒度专家 + 共享专家隔离，激活参数远小于总参数（671B 总 / 37B 激活），推理成本接近小模型。
- **MLA（Multi-head Latent Attention）**：把 KV 压缩到低秩潜向量，KV Cache 大幅缩小 → 长上下文更省显存。这也是 **SGLang 原生 MLA 优化** 让其在该架构上吞吐领先的原因。
- **GRPO / RLVR**：用可验证奖励（数学、代码）做强化学习，无需价值网络，催生 R1 的推理能力；带火 verl / OpenRLHF / OpenR1 等后训练框架。
- **FP8 训练、DualPipe / 流水线并行、PTX 级优化**：工程效率教科书级案例。
- **MIT 许可 + 允许蒸馏**：法务与生态上最「干净」的前沿模型之一，衍生模型与量化版极多。

## 部署要点

| 事项 | 说明 |
| --- | --- |
| 硬件 | 满血 671B MoE 需多机多卡（H100/H800 集群、或大内存 CPU 卸载跑 KTransformers） |
| 推理引擎 | **SGLang（MLA 原生优化）**、vLLM、TensorRT-LLM、LMDeploy、KTransformers、llama.cpp（GGUF 量化版） |
| 量化 | FP8 原生；社区提供 AWQ / GPTQ / GGUF 动态量化版 |
| 蒸馏版 | R1 蒸馏到 Qwen / Llama 的 1.5B~70B 系列，单卡可跑，是本地推理模型主流 |
| API | 官方 DeepSeek API（商业但低价）；也可完全自托管 |

```bash
# SGLang 部署（推荐）
python -m sglang.launch_server --model-path deepseek-ai/DeepSeek-V3 --tp 8

# 本地跑蒸馏版
ollama run deepseek-r1:14b
```

## 生态影响

- **R1 复现潮**：[huggingface/open-r1](https://github.com/huggingface/open-r1)、Open-Reasoner-Zero、SimpleRL、Logic-RL 等。
- **后训练框架爆发**：verl、OpenRLHF、TRL GRPO、slime、NeMo RL（见 [02](../02-训练微调与数据.md)）。
- **推理数据开放**：OpenThoughts、OpenR1-Math、NuminaMath 等。
- **推动国产模型整体升级**：Qwen3、GLM-4.5/4.6、Kimi K2、MiniMax-M2 均强化推理与 Agent。

## 与同类对比

| 家族 | 许可证 | 强项 |
| --- | --- | --- |
| **DeepSeek** | MIT | 推理（R1）、MoE 性价比、允许蒸馏、工程透明 |
| Qwen | Apache-2.0 | 全尺寸全模态、生态、中文、代码（[Qwen.md](Qwen.md)） |
| GLM / Kimi | MIT / Modified MIT | 编码 Agent / 长程 Agent |
| gpt-oss | Apache-2.0 | OpenAI 开放权重、单卡 |
| Llama | Custom | 海外生态，但有 MAU 门槛 |

## 关联

- [01-开源基座模型](../01-开源基座模型.md) · [02-训练微调与数据](../02-训练微调与数据.md)
- [03-推理引擎与服务部署](../03-推理引擎与服务部署.md)
- [projects/SGLang.md](SGLang.md) · [projects/Qwen.md](Qwen.md) · `../../ai/deepseek.md`
