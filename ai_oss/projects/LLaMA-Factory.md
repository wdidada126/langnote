# LLaMA-Factory

https://github.com/hiyouga/LlamaFactory

一句话：**最流行的一站式大模型微调工具箱**（北航 / hiyouga 维护），100+ 模型、LoRA/QLoRA/全量/DPO/PPO 全覆盖，带 WebUI，Apache-2.0。中文社区事实标准。

## 为什么流行

- **统一接口**：把不同模型、不同训练方法、不同数据集封装成一致的配置（YAML / CLI / WebUI），避免为每个模型写一套脚本。
- **覆盖全链路**：预训练（PT）→ 监督微调（SFT）→ 奖励模型（RM）→ PPO / DPO / KTO / ORPO / SimPO → GRPO。
- **低门槛**：`llamafactory-cli webui` 起图形界面，选模型、传数据集、点开始就能微调。
- **国产模型适配好**：Qwen、GLM、DeepSeek、InternLM、Baichuan、Yi、MiniCPM 等开箱支持，兼容昇腾 NPU。

## 支持的训练方法

| 方法 | 说明 |
| --- | --- |
| Full / Freeze | 全参数微调 / 冻结部分层 |
| LoRA / QLoRA | 低秩适配 + 4bit 量化，消费卡可跑 |
| DoRA / LoRA+ / rsLoRA / PiSSA | LoRA 改进变体 |
| GaLore / BAdam / Adam-mini | 显存优化优化器 |
| SFT / DPO / KTO / ORPO / SimPO | 偏好对齐（无需奖励模型） |
| RM / PPO | 经典 RLHF |
| GRPO | 推理模型 / RLVR 后训练（配合 vLLM 采样） |
| 多模态 | VLM（Qwen-VL / LLaVA / InternVL）微调 |

## 典型流程

```bash
git clone https://github.com/hiyouga/LlamaFactory && cd LLaMA-Factory
pip install -e ".[torch,metrics]"

# 图形界面
llamafactory-cli webui

# 命令行 LoRA SFT
llamafactory-cli train examples/train_lora/qwen3_lora_sft.yaml

# 合并 LoRA 权重导出
llamafactory-cli export examples/merge_lora/qwen3_lora_sft.yaml

# 起 OpenAI 兼容推理服务验证
llamafactory-cli api examples/inference/qwen3.yaml
```

自带 `data/` 数据集注册机制（`dataset_info.json`），支持 alpaca / sharegpt / OpenAI 格式，也可直接读 Hugging Face 数据集。

## 与同类对比

| 工具 | 强项 |
| --- | --- |
| **LLaMA-Factory** | 功能最全、模型最多、WebUI、中文生态 |
| Unsloth | 速度 2x+、显存减半，单卡极致效率（[Unsloth.md](Unsloth.md)） |
| Axolotl | YAML 配置驱动，工程化 / 可复现 |
| ms-swift (SWIFT) | 阿里魔搭，国产模型 + 部署全链路 + 昇腾 |
| TRL / PEFT / Accelerate | HF 官方底层库，需自己拼 |
| XTuner | InternLM 生态配套 |
| torchtune | PyTorch 原生微调 |

> 实践中常见组合：**LLaMA-Factory 管流程 + Unsloth 加速 kernel + vLLM 做 GRPO 采样**。

## 关键技术点

- QLoRA：4bit NF4 基座 + 双重量化 + Paged Optimizer，让 7B/14B 在 16–24GB 卡上微调。
- 梯度检查点 / 梯度累积 / FlashAttention / ZeRO-3 / FSDP 控制显存。
- 模板（template）必须与基座模型的对话格式一致，否则微调后效果异常——这是最常见的坑。
- 数据集质量 > 训练方法；做领域模型先清洗数据（见 [02](../02-训练微调与数据.md)）。

## 关联

- [02-训练微调与数据](../02-训练微调与数据.md)
- [01-开源基座模型](../01-开源基座模型.md) · [04-本地运行与量化](../04-本地运行与量化.md)
- [projects/Unsloth.md](Unsloth.md) · [projects/Qwen.md](Qwen.md)
