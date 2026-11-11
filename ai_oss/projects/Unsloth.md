# Unsloth

https://unsloth.ai/ · https://github.com/unslothai/unsloth

一句话：**用手写 Triton kernel 把大模型微调做到 2x 速度、显存减半**，让消费级显卡也能微调大模型。核心 Apache-2.0，Studio（WebUI / 多节点）部分为 AGPL-3.0。

## 核心思路

- 不依赖通用框架，而是**重写反向传播中的关键算子**（RMSNorm、RoPE、SwiGLU、交叉熵、LoRA 矩阵乘等）为融合的 Triton kernel，减少显存读写与 kernel launch。
- 手动推导并优化梯度计算，避免 PyTorch 自动微分产生的中间激活缓存。
- 智能梯度检查点（unsloth gradient checkpointing），只重算必要部分。
- 结果：同样硬件可开更大 batch / 更长上下文，或在 8–16GB 卡上微调 7B/14B。

## 典型用法

```python
from unsloth import FastLanguageModel
from trl import SFTTrainer
from transformers import TrainingArguments

model, tokenizer = FastLanguageModel.from_pretrained(
    model_name="unsloth/Qwen3-8B",
    max_seq_length=2048,
    load_in_4bit=True,          # QLoRA
)
model = FastLanguageModel.get_peft_model(
    model, r=16,
    target_modules=["q_proj","k_proj","v_proj","o_proj","gate_proj","up_proj","down_proj"],
    lora_alpha=16, lora_dropout=0, bias="none", use_gradient_checkpointing="unsloth",
)
trainer = SFTTrainer(
    model=model, tokenizer=tokenizer, train_dataset=dataset,
    args=TrainingArguments(per_device_train_batch_size=2, max_steps=60, ...),
)
trainer.train()
model.save_pretrained_merged("out", tokenizer, save_method="merged_16bit")
# 也可直接导出 GGUF 供 Ollama / llama.cpp 使用
```

## 能力范围（2026）

| 维度 | 说明 |
| --- | --- |
| 模型 | Llama / Qwen / Gemma / Mistral / DeepSeek / GLM / Phi / Cohere 等，含 VLM |
| 方法 | SFT / DPO / GRPO / RL（配合 TRL）、继续预训练、全量微调 |
| 量化 | 4bit QLoRA、8bit、16bit、GGUF 导出、动态 4bit 量化（精度损失更小） |
| 上下文 | 支持长上下文训练（配合 RoPE 缩放） |
| 导出 | merged HF / GGUF / LoRA adapter，直接接 vLLM / Ollama |
| 生态 | 提供大量预量化模型（Hugging Face `unsloth/`）与 Colab/Kaggle notebook |

## 与同类对比

| 工具 | 定位 |
| --- | --- |
| **Unsloth** | 单卡极致效率、kernel 级优化、上手 notebook |
| LLaMA-Factory | 功能最全、模型最多、WebUI、方法论覆盖（[LLaMA-Factory.md](LLaMA-Factory.md)） |
| Axolotl | 配置驱动、可复现、多节点 |
| ms-swift | 国产模型 + 部署链路 |
| TRL / PEFT | HF 官方底层，Unsloth 常与 TRL 的 SFTTrainer/GRPOTrainer 配合 |

> 常见组合：**Unsloth（加速）+ TRL（训练器）+ LLaMA-Factory（管理）三选二**。

## 注意

- 开源核心为 Apache-2.0，但 **Unsloth Studio / 部分组件是 AGPL-3.0**，商用前确认。
- 4bit 微调会引入精度损失；对效果敏感的任务用 16bit LoRA 或全量微调复核。
- 自定义算子对 PyTorch / CUDA 版本较敏感，注意环境匹配。

## 关联

- [02-训练微调与数据](../02-训练微调与数据.md) · [04-本地运行与量化](../04-本地运行与量化.md)
- [projects/LLaMA-Factory.md](LLaMA-Factory.md) · [projects/Ollama.md](Ollama.md)
