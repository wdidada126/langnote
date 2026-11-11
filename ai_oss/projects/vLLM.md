# vLLM

https://vllm.ai/ · https://github.com/vllm-project/vllm

一句话：**生产环境高吞吐 LLM 推理与服务引擎的事实标准**（2026 年与 SGLang 并称双雄）。由 UC Berkeley Sky Computing Lab 发起，现为 PyTorch Foundation 项目，Apache-2.0。

## 核心概念

- **PagedAttention**：借鉴操作系统虚拟内存分页管理 KV Cache，把每个序列的 KV 切成固定大小的 block，消除连续内存约束与内部碎片，显存利用率大幅提升。这是 vLLM 最先解决、也最知名的贡献。
- **Continuous Batching（连续批处理 / in-flight batching）**：请求级动态加入/退出批次，不必等最长序列结束，吞吐提升数倍到数十倍。
- **OpenAI 兼容 API**：`/v1/chat/completions`、`/v1/completions`、`/v1/embeddings` 等，客户端几乎零改造即可把 OpenAI 换成自托管。
- **Prefix Caching / Chunked Prefill / Speculative Decoding / FP8 / 量化 / TP-PP-EP 并行 / 结构化输出**：2024–2026 陆续补齐，功能面最广。

## 关键特性

| 维度 | 说明 |
| --- | --- |
| 模型支持 | 新模型适配最快，几乎所有主流开源模型（Qwen / DeepSeek / Llama / GLM / Mistral / Gemma…）与多模态（VLM） |
| 并行 | Tensor / Pipeline / Expert（MoE） / Data 并行，多机多卡 |
| 量化 | FP8、INT8、AWQ、GPTQ、INT4、GGUF（部分）、bitsandbytes |
| 结构化输出 | JSON Schema / 正则 / grammar（XGrammar、Outlines 后端） |
| 生态 | production-stack（K8s）、AIBrix（控制面）、llm-compressor（量化）、speculators（投机解码）、vLLM-Omni（全模态）、Mooncake / LMCache（KV 缓存） |
| 硬件 | NVIDIA GPU 为主，逐步支持 AMD ROCm、TPU、CPU、Intel XPU |

## 典型用法

```bash
pip install vllm
vllm serve Qwen/Qwen3-8B --tensor-parallel-size 2 --max-model-len 32768
# 或 OpenAI 兼容客户端直接改 base_url
```

```python
from openai import OpenAI
client = OpenAI(base_url="http://localhost:8000/v1", api_key="EMPTY")
print(client.chat.completions.create(model="Qwen/Qwen3-8B", messages=[{"role":"user","content":"你好"}]))
```

## 与同类对比

| 引擎 | 强项 |
| --- | --- |
| vLLM | 通用默认、生态最广、新模型支持最快 |
| SGLang | RadixAttention、DeepSeek MLA 原生优化、Agent/结构化输出吞吐更强 |
| TensorRT-LLM | NVIDIA 卡编译级极致性能（FP8/FP4、融合 kernel） |
| TGI | Hugging Face 生态内成熟方案 |
| LMDeploy | InternLM / 国产模型、VLM 部署 |
| llama.cpp / Ollama | 本地、CPU、端侧 |

## 架构要点（面试/原理常问）

- KV Cache 为什么是瓶颈：显存占用随 batch × seq_len 线性增长，且需连续内存 → 碎片化。
- PagedAttention 如何用 block table 做逻辑→物理映射，并支持 copy-on-write 做 beam search / 并行采样共享前缀。
- Continuous Batching 与 static batching 的区别、调度器（waiting/running/swapped）与抢占策略。
- Prefill（计算密集）与 Decode（访存密集）分离（PD disaggregation，Dynamo / llm-d / Mooncake）。
- 投机解码：draft model / MTP / n-gram，用小模型提议、大模型并行验证。

## 关联

- [03-推理引擎与服务部署](../03-推理引擎与服务部署.md)
- [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md)（网关、Tracing）
- [04-本地运行与量化](../04-本地运行与量化.md)（本地方案对照）
