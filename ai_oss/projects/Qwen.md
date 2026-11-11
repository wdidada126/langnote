# Qwen / 通义千问（开源模型家族）

https://qwen.ai/ · https://github.com/QwenLM · https://huggingface.co/Qwen

一句话：**2026 年综合最强、生态最全的开源（开放权重）模型家族**，阿里出品，主力版本 Apache-2.0，可自由商用与微调。

## 家族全景（截至 2026.11）

| 系列 | 定位 | 说明 |
| --- | --- | --- |
| Qwen3 / Qwen3.5 系 | 通用基座 | Dense + MoE 全尺寸（0.6B ~ 数百 B），混合「思考 / 非思考」模式，多语种 |
| **Qwen3-Coder** | 代码 / Agent | 开源代码模型标杆（如 480B-A35B MoE、256K 原生上下文外推 1M），SWE-bench 开源领先 |
| Qwen3-VL | 视觉语言 | 图像/视频理解、OCR、GUI 定位、长文档 |
| Qwen3-Omni | 全模态 | 文本 / 图像 / 音频 / 视频统一，实时语音交互 |
| Qwen3-Embedding / Reranker | 检索 | 多语种 embedding 与重排，MTEB 领先（RAG 常用） |
| Qwen3-Guard / Safety | 安全 | 内容安全分类 |
| Qwen-Image / Qwen2.5-Omni 等 | 生成 / 多模态 | 图像生成、端到端语音 |
| QwQ / Qwen 推理系 | 推理 | 长思维链推理模型 |

> 版本迭代极快（Qwen3 → 3.5 → 3.8 系），**具体型号以 Hugging Face `Qwen/` 组织为准**；本页按家族组织。

## 为什么重要

- **许可证干净**：主力 Apache-2.0，无 MAU / 营收门槛，商用友好（对比 Llama Community / Gemma Terms）。
- **尺寸齐全**：从 0.6B 端侧到数百 B MoE，同一套 tokenizer / chat template / 工具链，迁移成本低。
- **生态最全**：vLLM / SGLang / Ollama / llama.cpp / LLaMA-Factory / Unsloth / ms-swift / Dify 全部第一时间适配；Qwen-Agent、Qwen Code、Qwen CLI 等官方 Agent 与编程工具齐备。
- **中文与多语种强**：中文场景事实首选之一。

## 使用方式

```bash
# 本地（Ollama）
ollama run qwen3:8b

# 生产服务（vLLM）
vllm serve Qwen/Qwen3-8B --tensor-parallel-size 2

# SGLang / LMDeploy / TGI / llama.cpp(GGUF) 均可
```

```python
from transformers import AutoModelForCausalLM, AutoTokenizer
tok = AutoTokenizer.from_pretrained("Qwen/Qwen3-8B")
m = AutoModelForCausalLM.from_pretrained("Qwen/Qwen3-8B", device_map="auto")
```

编程场景可接 **Qwen Code**（[qwen-code](https://github.com/QwenLM/qwen-code)）或 Aider / Continue / Cline（BYOK）。

## 配套官方项目

| 项目 | 用途 | 仓库 |
| --- | --- | --- |
| Qwen-Agent | Agent 框架（工具调用 / 记忆 / 代码解释器） | [QwenLM/Qwen-Agent](https://github.com/QwenLM/Qwen-Agent) |
| Qwen Code | 终端编程 Agent CLI | [QwenLM/qwen-code](https://github.com/QwenLM/qwen-code) |
| Qwen3-Coder | 代码模型 + 配套工具 | [QwenLM/Qwen3-Coder](https://github.com/QwenLM/Qwen3-Coder) |
| Qwen-VL / Qwen2-VL / Qwen3-VL | 视觉语言 | [QwenLM](https://github.com/QwenLM) |
| ms-swift / ModelScope | 微调与模型社区（魔搭） | [modelscope/ms-swift](https://github.com/modelscope/ms-swift) |
| DashScope / 百炼 | 商业 API（闭源托管，作参照） | [help.aliyun.com](https://help.aliyun.com/product/2400256.html) |

## 与同类对比

| 家族 | 许可证 | 强项 |
| --- | --- | --- |
| **Qwen** | Apache-2.0 | 全尺寸 / 全模态 / 生态 / 中文 / 代码 |
| DeepSeek | MIT | 推理（R1）、性价比、允许蒸馏 |
| GLM / 智谱 | MIT | 编码与 Agent、国内生态 |
| Kimi | Modified MIT | 长程 Agent、万亿 MoE |
| Llama | Llama Community | 海外生态最广，但有 MAU 门槛 |
| gpt-oss | Apache-2.0 | OpenAI 开放权重、单卡友好 |

## 关联

- [01-开源基座模型](../01-开源基座模型.md)（许可证对照、全部模型家族）
- [03-推理引擎与服务部署](../03-推理引擎与服务部署.md) · [04-本地运行与量化](../04-本地运行与量化.md)
- [projects/DeepSeek.md](DeepSeek.md) · [projects/vLLM.md](vLLM.md) · `../../大模型/通义千问.md`
