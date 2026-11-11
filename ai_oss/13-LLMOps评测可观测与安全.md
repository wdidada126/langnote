# 13 LLMOps：评测、可观测、安全与护栏（截至 2026.11）

> 模型上线后「看得见、测得准、管得住」。2026 年这层已高度成熟：Tracing 走 OpenTelemetry，评测从榜单转向应用级 CI，安全护栏与红队成为标配。

## 评测框架 / 基准（应用级）

| 项目 | 定位 / 简介 | 许可证 / 技术栈 | 仓库 |
| --- | --- | --- | --- |
| promptfoo | 声明式测试、红队、CI，对 Prompt / Agent / RAG 做回归评测 | MIT · TS | [promptfoo/promptfoo](https://github.com/promptfoo/promptfoo) |
| DeepEval | 「LLM 单元测试」框架，丰富指标（幻觉/相关性/忠实度），pytest 风格 | Apache-2.0 · Python | [confident-ai/deepeval](https://github.com/confident-ai/deepeval) |
| RAGAS | RAG 专用评测（上下文精度/召回、忠实度、答案相关性） | Apache-2.0 · Python | [explodinggradients/ragas](https://github.com/explodinggradients/ragas) |
| Inspect AI | 英国 AISI 出品，模型 / Agent 评测框架（含 solvers / scorers） | MIT · Python | [UKGovernmentBEIS/inspect_ai](https://github.com/UKGovernmentBEIS/inspect_ai) |
| Inspect Evals | Inspect AI 的社区评测集目录 | MIT | [UKGovernmentBEIS/inspect_evals](https://github.com/UKGovernmentBEIS/inspect_evals) |
| Harbor | 容器化 Agent 评测 / RL 环境 harness（含 Terminal-Bench 工作流） | Apache-2.0 · Python | [harbor-framework/harbor](https://github.com/harbor-framework/harbor) |
| OpenAI Evals | 早期开源评测框架 / 注册表 | MIT · Python | [openai/evals](https://github.com/openai/evals) |
| Giskard | 开源 LLM / Agent 测试、扫描与红队 | Apache-2.0 · Python | [Giskard-AI/giskard](https://github.com/Giskard-AI/giskard) |
| TruLens | RAG / Agent 应用追踪与反馈函数评测 | MIT · Python | [truera/trulens](https://github.com/truera/trulens) |
| UpTrain | 数据 / 模型漂移与质量评测 | Apache-2.0 · Python | [uptrain-ai/uptrain](https://github.com/uptrain-ai/uptrain) |
| MLflow LLM Evaluate | MLflow 内置 LLM 评测 | Apache-2.0 | [mlflow/mlflow](https://github.com/mlflow/mlflow) |
| Evidently | 数据 / ML / LLM 质量监控与报告 | Apache-2.0 · Python | [evidentlyai/evidently](https://github.com/evidentlyai/evidently) |
| Arize Phoenix Evals | Phoenix 配套评测库 | Apache-2.0 · Python | [Arize-ai/phoenix](https://github.com/Arize-ai/phoenix) |
| W&B Weave | LLM 应用追踪、评测与 Playground（SDK 开源） | Apache-2.0 · Python | [wandb/weave](https://github.com/wandb/weave) |
| Langfuse Scores / Datasets | 见可观测表，支持在线/离线评测 | MIT | [langfuse/langfuse](https://github.com/langfuse/langfuse) |
| Pytest / Vitest + 自定义 | 把 LLM 输出断言纳入常规 CI | — | — |

## 模型 / 能力榜单评测（研究向）

| 项目 | 定位 | 仓库 |
| --- | --- | --- |
| lm-evaluation-harness | EleutherAI，标准化少样本评测事实标准 | [EleutherAI/lm-evaluation-harness](https://github.com/EleutherAI/lm-evaluation-harness) |
| Lighteval | HF 轻量评测工具 | [huggingface/lighteval](https://github.com/huggingface/lighteval) |
| HELM | 斯坦福，透明可复现的整体评测 | [stanford-crfm/helm](https://github.com/stanford-crfm/helm) |
| OpenCompass | 上海 AI Lab，中文生态最全（100+ 数据集 / 模型） | [open-compass/opencompass](https://github.com/open-compass/opencompass) |
| VLMEvalKit | 多模态大模型评测 | [open-compass/VLMEvalKit](https://github.com/open-compass/VLMEvalKit) |
| MTEB / C-MTEB | Embedding 评测 | [embeddings-benchmark/mteb](https://github.com/embeddings-benchmark/mteb) |
| SWE-bench / Terminal-Bench | 代码 / 终端 Agent 评测（见 [09](09-AI编程-CLI-Agent.md)） | [SWE-bench/SWE-bench](https://github.com/SWE-bench/SWE-bench) |
| LiveCodeBench / Aider Polyglot / BigCodeBench | 代码生成与编辑 | [LiveCodeBench/LiveCodeBench](https://github.com/LiveCodeBench/LiveCodeBench) |
| Chatbot Arena / LMSYS | 人类偏好众包对战平台（数据与框架开源） | [lm-sys/arena](https://github.com/lm-sys) · [lm-sys/FastChat](https://github.com/lm-sys/FastChat) |
| EvalPlus / HumanEval+ / MBPP+ | 代码评测增强集 | [evalplus/evalplus](https://github.com/evalplus/evalplus) |
| GPQA / MMLU-Pro / AIME / FrontierMath | 推理与学科难题基准 | — |
| TAU-bench / BFCL / Berkeley Function Calling | 工具调用 / Agent 评测 | [sierra-research/tau-bench](https://github.com/sierra-research/tau-bench) · [ShishirPatil/gorilla](https://github.com/ShishirPatil/gorilla) |
| Open LLM Leaderboard | HF 开放模型榜单 | [huggingface/open-llm-leaderboard](https://github.com/huggingface/open-llm-leaderboard) |

## 可观测 / Tracing / LLMOps 平台

| 项目 | 定位 | 许可证 / 技术栈 | 仓库 |
| --- | --- | --- | --- |
| Langfuse | 最流行的开源 LLM 可观测平台：Tracing / Prompt 管理 / 评测 / 成本 / 数据集 | MIT（核心） · TS/Python | [langfuse/langfuse](https://github.com/langfuse/langfuse) |
| Phoenix (Arize) | OpenTelemetry 原生 AI 可观测，Span 分析 / 数据集 / 评测 | Apache-2.0 · Python | [Arize-ai/phoenix](https://github.com/Arize-ai/phoenix) |
| Opik | Comet 出品，端到端 LLM 追踪 / 评测 / 生产监控 | Apache-2.0 · Python/TS | [comet-ml/opik](https://github.com/comet-ml/opik) |
| OpenLLMetry | Traceloop 出品的 OpenTelemetry for LLM（SDK） | Apache-2.0 · Python/TS | [traceloop/openllmetry](https://github.com/traceloop/openllmetry) |
| OpenLIT | 一键 OTel 插桩 + GPU/成本监控 | Apache-2.0 · Python | [openlit/openlit](https://github.com/openlit/openlit) |
| Helicone | LLM 网关 + 日志 / 成本 / 缓存（核心开源） | Apache-2.0 · TS | [Helicone/helicone](https://github.com/Helicone/helicone) |
| W&B Weave | 见上 | Apache-2.0 | [wandb/weave](https://github.com/wandb/weave) |
| MLflow Tracing | MLflow 内置 LLM Tracing | Apache-2.0 | [mlflow/mlflow](https://github.com/mlflow/mlflow) |
| Laminar / Laminar Index | 开源 LLM 可观测 + Agent 追踪 | Apache-2.0 · Rust/TS | [lmnr-ai/lmnr](https://github.com/lmnr-ai/lmnr) |
| AgentOps | Agent 专用可观测 / 会话回放 | MIT · Python | [AgentOps-AI/agentops](https://github.com/AgentOps-AI/agentops) |
| LangSmith (LangChain) | 商业托管（闭源），LangGraph 默认指向 | 闭源 | [smith.langchain.com](https://smith.langchain.com) |
| Braintrust / Traceloop / Humanloop | 评测 + Prompt 管理（部分开源 / 商业） | 各异 | [braintrustdata/braintrust-sdk](https://github.com/braintrustdata/braintrust-sdk) |
| OpenTelemetry / OTel GenAI 语义约定 | 可观测事实标准（跨厂商） | Apache-2.0 | [open-telemetry/opentelemetry-python](https://github.com/open-telemetry/opentelemetry-python) |
| Prometheus / Grafana / Jaeger | 基础设施监控底座 | Apache-2.0 | — |

## AI 网关 / 路由 / 成本控制

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| LiteLLM | OpenAI 兼容网关 + SDK，统一 100+ provider，fallback / 限流 / 预算（MIT 核心 + 企业版） | MIT（核心） · Python | [BerriAI/litellm](https://github.com/BerriAI/litellm) |
| One API / New API | 国产最流行的 OpenAI 接口管理与分发（多 key 池、计费） | MIT / 自定义 | [songquanpeng/one-api](https://github.com/songquanpeng/one-api) · [Calcium-Ion/new-api](https://github.com/Calcium-Ion/new-api) |
| Envoy AI Gateway | Envoy 生态的 AI 网关（路由 / 鉴权 / 限流） | Apache-2.0 · Go | [envoyproxy/ai-gateway](https://github.com/envoyproxy/ai-gateway) |
| Bifrost | 高性能多 provider AI 网关（故障转移 / 负载均衡 / 缓存） | Apache-2.0 · Go | [maximhq/bifrost](https://github.com/maximhq/bifrost) |
| Portkey Gateway | 开源 AI 网关（策略 / 护栏 / 可观测集成） | MIT · TS | [Portkey-AI/gateway](https://github.com/Portkey-AI/gateway) |
| Higress AI Gateway | 阿里基于 Higress/Envoy 的 AI 网关 | Apache-2.0 · Go | [alibaba/higress](https://github.com/alibaba/higress) |
| APISIX AI 网关 | Apache APISIX 的 AI 代理插件 | Apache-2.0 | [apache/apisix](https://github.com/apache/apisix) |
| Kong AI Gateway | Kong 的 AI 插件（开源核心） | Apache-2.0 | [Kong/kong](https://github.com/Kong/kong) |
| Helicone / Martian / OpenRouter | 日志 / 路由 / 模型市场（部分商业） | 各异 | [Helicone/helicone](https://github.com/Helicone/helicone) |
| Token 计费 / 预算工具 | 成本控制、配额、按团队分摊 | — | LiteLLM / One API 内置 |

## 安全 / 护栏 / 红队

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| NeMo Guardrails | NVIDIA，可编程安全 / 对话 / 检索 / 工具调用护栏 | Apache-2.0 · Python | [NVIDIA-NeMo/Guardrails](https://github.com/NVIDIA-NeMo/Guardrails) |
| Guardrails AI | 输出校验与结构化护栏（Hub + validators） | Apache-2.0 · Python | [guardrails-ai/guardrails](https://github.com/guardrails-ai/guardrails) |
| garak | NVIDIA，LLM 漏洞扫描 / 红队探针（幻觉、越狱、泄露、毒性） | Apache-2.0 · Python | [NVIDIA/garak](https://github.com/NVIDIA/garak) |
| PyRIT | 微软 AI 红队框架（编排式对抗测试） | MIT · Python | [microsoft/pyrit](https://github.com/microsoft/pyrit) |
| promptfoo 红队 | 见上，内置越狱 / PII / 有害内容测试 | MIT | [promptfoo/promptfoo](https://github.com/promptfoo/promptfoo) |
| Agent Governance Toolkit | 微软，Agent 运行时策略 / 治理 / 可审计 | MIT | [microsoft/agent-governance-toolkit](https://github.com/microsoft/agent-governance-toolkit) |
| Llama Guard / Prompt Guard / CodeShield | Meta 开源安全分类器与防护 | Llama Community / 自定义 | [meta-llama/PurpleLlama](https://github.com/meta-llama/PurpleLlama) |
| ShieldGemma / Azure AI Content Safety | Google / 微软内容安全（部分开源） | 各异 | — |
| Rebuff / Lakera / protectai | Prompt Injection 检测 | MIT / 各异 | [protectai/rebuff](https://github.com/protectai/rebuff) |
| Vigil / LLM Guard | Prompt 注入与输出过滤 | MIT | [protectai/llm-guard](https://github.com/protectai/llm-guard) |
| ModelScan / Fickling / Picklescan | 模型文件（pickle/safetensors）供应链安全 | Apache-2.0 / MIT | [protectai/modelscan](https://github.com/protectai/modelscan) |
| Semgrep / Bandit / Trivy | 代码与依赖安全扫描 | LGPL / Apache-2.0 | [semgrep/semgrep](https://github.com/semgrep/semgrep) · [aquasecurity/trivy](https://github.com/aquasecurity/trivy) |
| OWASP Top 10 for LLM / GenAI | 风险清单与治理框架（必读） | CC | [OWASP/www-project-top-10-for-large-language-model-applications](https://github.com/OWASP/www-project-top-10-for-large-language-model-applications) |
| NIST AI RMF / MITRE ATLAS | 治理与对抗威胁框架 | 公开 | — |

## 落地清单

1. **先埋点**：OpenLLMetry / OpenTelemetry GenAI 语义约定 → Langfuse / Phoenix / Jaeger。
2. **建评测集**：真实用例 + RAGAS / DeepEval 指标 + promptfoo 回归 CI。
3. **网关统一**：LiteLLM / One API 统一 key、限流、fallback、成本核算。
4. **加护栏**：输入注入检测 + 输出校验（Guardrails / NeMo）+ 工具权限最小化 + HITL。
5. **定期红队**：garak / PyRIT / promptfoo 扫描，对照 OWASP LLM Top 10。
6. **管供应链**：ModelScan / safetensors，锁定模型与数据集版本。

关联：[14-开发框架与生态库](14-开发框架与生态库.md) · [08-RAG检索与向量数据库](08-RAG检索与向量数据库.md) · [03-推理引擎与服务部署](03-推理引擎与服务部署.md) · [projects/Langfuse.md](projects/Langfuse.md) · [projects/LiteLLM.md](projects/LiteLLM.md)
