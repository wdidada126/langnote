# Langfuse

https://langfuse.com/ · https://github.com/langfuse/langfuse

一句话：**最流行的开源 LLM 可观测平台**（MIT 核心）：Tracing、Prompt 管理、评测、成本与数据集一站式，可完全自托管，是 LangSmith 的开源替代。

## 核心概念

| 概念 | 说明 |
| --- | --- |
| **Trace / Span / Generation** | 一次请求 → 若干步骤（检索、工具、LLM 调用），层层嵌套，记录输入输出、延迟、token、成本、模型、错误 |
| **Session** | 把多轮对话 / 多轮 Agent 运行串成一条会话 |
| **Prompt 管理** | 版本化、标签（production/staging）、变量模板、从服务端拉取，支持 A/B |
| **Scores / Evaluation** | 人工打分、LLM-as-a-judge、外部评测（RAGAS / DeepEval）回写 |
| **Datasets** | 从生产 trace 沉淀评测集，跑回归实验 |
| **Usage / Cost** | 按模型 / 用户 / 标签统计 token 与费用，配预算告警 |

## 接入方式（几种层级）

```python
# 1) 原生 SDK（推荐）
from langfuse import observe
from langfuse.openai import openai   # 直接替换 import，自动埋点

@observe()
def my_agent(q: str):
    ...
```

```python
# 2) OpenTelemetry（OTel GenAI 语义约定）
from langfuse import get_client
Langfuse = get_client()
# 配 OTEL_EXPORTER_OTLP_ENDPOINT 指向 Langfuse
```

- **集成**：LangChain / LangGraph（callback）、LlamaIndex、OpenAI SDK、LiteLLM、Vercel AI SDK、Haystack、Dify、Flowise、Open WebUI、CrewAI…
- **MCP Server**：[langfuse/mcp-server-langfuse](https://github.com/langfuse/mcp-server-langfuse) 让编码 Agent 直接查 trace（见 [07](../07-MCP与工具协议生态.md)）。
- **部署**：`docker compose up -d`（含 Postgres、ClickHouse、Redis、MinIO、Web、Worker）；也有云版。

## 为什么用它（对比）

| | Langfuse | LangSmith | Phoenix | OpenLLMetry |
| --- | --- | --- | --- | --- |
| 开源自托管 | ✅ MIT 核心 | ❌ 闭源托管 | ✅ Apache-2.0 | ✅ OTel SDK |
| Prompt 管理 | ✅ | ✅ | 部分 | ❌ |
| 评测 / 数据集 | ✅ | ✅ | ✅ | 需外接 |
| 定位 | 全家桶 LLMOps | LangChain 官方 | OTel 原生可观测 | 纯插桩 SDK |

> 常见组合：**OpenLLMetry / OTel 插桩 → Langfuse 或 Phoenix 后端**；评测再叠 promptfoo / DeepEval / RAGAS。

## 典型落地流程

1. 接入 SDK / OTel，给每次调用打 `user_id`、`session_id`、`tags`、`metadata`。
2. 在界面看慢调用、报错、昂贵模型、重试风暴。
3. 把失败样本加入 Dataset，交给 promptfoo / DeepEval 做回归 CI。
4. Prompt 走版本管理，改 prompt 前后用同一数据集对比分数。
5. 配成本看板与预算告警（见 [13](../13-LLMOps评测可观测与安全.md)）。

## 注意

- 自托管组件较多（Postgres + ClickHouse + Redis + S3/MinIO），生产按官方 Helm / compose 与备份策略部署。
- 追踪会记录完整输入输出，**含敏感数据必须做脱敏 / PII 掩码与访问控制**。
- 核心 MIT，云版与部分企业功能（SSO、审计、RBAC 高阶）有商业条款。

## 关联

- [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md) · [14-开发框架与生态库](../14-开发框架与生态库.md)
- [07-MCP与工具协议生态](../07-MCP与工具协议生态.md) · [projects/LangGraph.md](LangGraph.md) · [projects/LiteLLM.md](LiteLLM.md)
