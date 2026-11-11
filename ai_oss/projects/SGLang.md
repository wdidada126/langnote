# SGLang

https://docs.sglang.ai/ · https://github.com/sgl-project/sglang

一句话：**与 vLLM 并列的高性能 LLM / VLM 服务框架**，2026 年在 DeepSeek（MLA）架构、Agent 多轮工具调用、结构化输出场景上吞吐领先，Apache-2.0。由 LMSYS / UC Berkeley 团队发起。

## 核心概念

- **RadixAttention**：用 Radix Tree（基数树）自动复用多轮对话、少样本示例、Agent 轨迹之间的**共享前缀 KV Cache**，无需手工管理，命中即免重算。这是 SGLang 相对 PagedAttention 的标志性创新。
- **Frontend Language（SGLang DSL）**：用 Python 原生控制流（fork / join / gen / select / `+=`）编排「多次生成 + 分支 + 并行」的复杂 LLM 程序，编译器再优化成高效执行计划。适合 Agent、自一致性、多跳推理。
- **零开销 CPU 调度器 + 连续批处理 + Chunked Prefill + 投机解码 + TP/PP/EP 并行**。
- **原生 MLA 优化 / FP8 / DeepSeek 系列深度适配**：2025–2026 因 DeepSeek 走红而成为部署首选之一。
- **结构化输出**：内置压缩 FSM / JSON Schema 约束解码（xgrammar 后端），Agent 工具调用大量生成 JSON 时优势明显。

## 与 vLLM 的关系（2026 视角）

| 维度 | vLLM | SGLang |
| --- | --- | --- |
| 生态/新模型支持 | 更广、更快 | 紧追，DeepSeek/VLM 更专 |
| KV 复用 | Prefix Caching | **RadixAttention 自动前缀复用**（多轮/Agent 更强） |
| DeepSeek MLA | 支持 | 原生优化，吞吐差距可达数倍 |
| 结构化输出 | 支持 | 更快（约束解码优化深） |
| 编程模型 | OpenAI 兼容 API 为主 | 额外的 SGLang DSL（复杂 LLM 程序） |
| 定位 | 通用默认 | 高吞吐 + Agent/推理/结构化场景 |

结论：**不是替代关系而是共leader**；跑 DeepSeek、做大量工具调用/JSON、多轮共享前缀时优先压测 SGLang。

## 快速使用

```bash
pip install "sglang[all]"
python -m sglang.launch_server --model-path deepseek-ai/DeepSeek-V3 --tp 8 --port 30000
```

```python
import sglang as sgl

@sgl.function
def multi_turn(s, question):
    s += sgl.system("你是一个严谨的助手")
    s += sgl.user(question)
    s += sgl.assistant(sgl.gen("answer", max_tokens=512))
    s += sgl.user("请再给出三个要点")
    s += sgl.assistant(sgl.gen("points", max_tokens=256))

state = multi_turn.run(question="解释 PagedAttention")
```

也可用 OpenAI 兼容客户端直接连 `http://localhost:30000/v1`。

## 关键技术清单

- RadixAttention / Radix Tree 前缀缓存与 LRU 淘汰
- 连续批处理、Chunked Prefill、PD 分离（与 Mooncake / Dynamo 生态）
- 投机解码（EAGLE / MTP / n-gram）
- 量化：FP8 / AWQ / GPTQ / INT4 / FP4（Blackwell）
- 并行：TP / PP / EP（MoE）/ DP attention
- 约束解码：xgrammar / Outlines 集成
- 多模态：LLaVA / Qwen-VL / InternVL 等 VLM 服务

## 关联

- [03-推理引擎与服务部署](../03-推理引擎与服务部署.md)
- [projects/vLLM.md](vLLM.md) · [projects/DeepSeek.md](DeepSeek.md)
- [05-Agent框架与编排](../05-Agent框架与编排.md)（结构化输出 / 工具调用）
