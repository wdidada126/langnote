# LiteLLM

https://docs.litellm.com/ · https://github.com/BerriAI/litellm

一句话：**用一套 OpenAI 格式调用 100+ 模型供应商**的 SDK + 网关（Proxy），是 LLM 应用里最常出现的「统一接入层」，核心 MIT（企业功能单独许可）。

## 解决什么问题

每家模型 API 的鉴权、参数名、流式格式、错误码、token 计数都不一样。LiteLLM 把它们统一成 OpenAI 的 `chat.completions` 格式：

```python
from litellm import completion
# 只改 model 字符串
completion(model="gpt-4o", messages=msgs)
completion(model="claude-sonnet-4-5", messages=msgs)
completion(model="gemini/gemini-2.5-pro", messages=msgs)
completion(model="ollama/qwen3:8b", messages=msgs, api_base="http://localhost:11434")
completion(model="hosted_vllm/Qwen/Qwen3-8B", messages=msgs, api_base="http://localhost:8000/v1")
completion(model="deepseek/deepseek-chat", messages=msgs)
```

`model` 命名约定：`provider/model`，支持 OpenAI、Anthropic、Gemini、Bedrock、Vertex、Azure、Mistral、Cohere、Groq、Together、Ollama、vLLM、SGLang、Xinference、DeepSeek、Qwen（DashScope）、百炼等。

## 两种形态

| 形态 | 用途 |
| --- | --- |
| **SDK（Python）** | 应用内直接 import，统一调用、统一异常、统一 cost 计算 |
| **Proxy / Gateway（Server）** | 独立服务，给团队/多应用提供统一 OpenAI 端点 |

Proxy 能力：`virtual key`（按团队/项目/人发 key）、限流（RPM/TPM）、预算与花费追踪、模型 fallback / 重试 / 负载均衡（多 key 轮询）、路由别名、日志（写 Langfuse / Prometheus / S3）、鉴权与审计、LLM Guardrails 钩子。

```bash
pip install 'litellm[proxy]'
litellm --model ollama/qwen3:8b --api_base http://localhost:11434   # 快速起
# 生产用 config.yaml
litellm --config config.yaml --port 4000
```

```python
import openai
c = openai.OpenAI(base_url="http://localhost:4000", api_key="sk-xxxx")
c.chat.completions.create(model="my-qwen", messages=[{"role":"user","content":"hi"}])
```

## 在整体架构里的位置

```
应用 / Open WebUI / Dify / Aider / Continue
        ↓ OpenAI 协议
   [LiteLLM / One API 网关]  ← 统一 key、限流、fallback、成本
        ↓
  vLLM · SGLang · Ollama · OpenAI · Claude · Gemini · 本地模型
```

与 [Langfuse](Langfuse.md) / [promptfoo](https://github.com/promptfoo/promptfoo) 天然集成：网关负责流量，Langfuse 负责追踪。

## 与同类对比

| 项目 | 定位 |
| --- | --- |
| **LiteLLM** | 最通用、provider 最多、SDK+网关双形态 |
| One API / New API | 国产 OpenAI key 池管理与分发，界面友好、计费强 |
| Envoy AI Gateway / Higress / APISIX / Kong | 基础设施级网关（Envoy / 云原生） |
| Bifrost / Portkey Gateway / Helicone | 高性能 / 策略护栏 / 日志成本 |
| OpenRouter / Martian | 商业模型路由市场 |

## 注意

- 核心 MIT，**企业版（SSO / 审计 / 高级管控）单独许可**；商用前核对。
- Proxy 是流量与密钥的集中点，必须配鉴权、TLS、审计与网络隔离。
- 成本计算依赖内置价格表，新模型/自托管模型需自定义 `cost_per_token`。
- 跨 provider 时「参数自动映射」偶尔不等价（如 reasoning_effort、tool_choice、logprobs），关键路径要做兼容测试。

## 关联

- [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md) · [14-开发框架与生态库](../14-开发框架与生态库.md)
- [03-推理引擎与服务部署](../03-推理引擎与服务部署.md) · [11-应用平台与前端](../11-应用平台与前端.md)
- [projects/Langfuse.md](Langfuse.md) · [projects/Open-WebUI.md](Open-WebUI.md)
