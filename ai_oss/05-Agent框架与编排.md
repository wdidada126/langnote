# 05 AI Agent 框架与编排（截至 2026.11）

> 2026 年格局：框架「战国时代」结束，形成三层：**生产级编排（LangGraph / Microsoft Agent Framework / Google ADK）**、**轻量 SDK（OpenAI Agents SDK / Pydantic AI / Agno / smolagents）**、**角色协作原型（CrewAI / MetaGPT）**。可视化平台见 [11-应用平台与前端](11-应用平台与前端.md)。

## 通用 / 生产级编排框架

| 项目 | 定位 / 简介 | 许可证 / 语言 | 仓库 |
| --- | --- | --- | --- |
| LangGraph | 图/状态机式编排，持久化、长时运行、人在回路、可观测性最好；生产首选 | MIT · Python/TS | [langchain-ai/langgraph](https://github.com/langchain-ai/langgraph) |
| LangChain | LLM 应用开发生态基座，工具/集成最全；配合 LangGraph 使用 | MIT · Python/TS | [langchain-ai/langchain](https://github.com/langchain-ai/langchain) |
| Microsoft Agent Framework | 微软 2025 年后统一 AutoGen + Semantic Kernel 的新一代框架，企业级 | MIT · Python/.NET | [microsoft/agent-framework](https://github.com/microsoft/agent-framework) |
| Semantic Kernel | 微软企业级编排（插件/规划/记忆），.NET/Java/Python | MIT · 多语言 | [microsoft/semantic-kernel](https://github.com/microsoft/semantic-kernel) |
| Google ADK | Google Agent Development Kit，单/多 Agent，内置评测与部署，多语言 | Apache-2.0 · Python/TS/Java/Go | [google/adk-python](https://github.com/google/adk-python) |
| Strands Agents | AWS 开源，模型驱动、生产级 Agent，支持 swarm/graph/agents-as-tools | Apache-2.0 · Python | [strands-agents/sdk-python](https://github.com/strands-agents/sdk-python) |
| OpenAI Agents SDK | 轻量：Agent / Handoff / Guardrail / Tracing，OpenAI Swarm 的生产替代 | MIT · Python/TS | [openai/openai-agents-python](https://github.com/openai/openai-agents-python) |
| Claude Agent SDK | 用 Claude Code 同款 harness 造 Agent，带子 Agent；包装 MIT 但依赖 Claude Code 商业条款 | MIT（wrapper） · Python/TS | [anthropics/claude-agent-sdk-python](https://github.com/anthropics/claude-agent-sdk-python) |
| Pydantic AI | 类型安全、Pydantic 约束输出，工程化友好 | MIT · Python | [pydantic/pydantic-ai](https://github.com/pydantic/pydantic-ai) |
| Agno（原 Phidata） | Agent + Knowledge + Tools + Memory，性能与多模态见长 | MPL-2.0 · Python | [agno-agi/agno](https://github.com/agno-agi/agno) |
| smolagents | Hugging Face 轻量代码 Agent（CodeAgent），几行代码起步 | Apache-2.0 · Python | [huggingface/smolagents](https://github.com/huggingface/smolagents) |
| LlamaIndex | 数据 / RAG / Agent Workflows 框架，私域知识首选 | MIT · Python/TS | [run-llama/llama_index](https://github.com/run-llama/llama_index) |
| Haystack | deepset 出品，RAG 流水线 / 搜索 / Agent，生产级评测完善 | Apache-2.0 · Python | [deepset-ai/haystack](https://github.com/deepset-ai/haystack) |
| DSPy | 声明式编程 + 自动优化 Prompt / 权重，把 Prompt 工程变成可编译 | MIT · Python | [stanfordnlp/dspy](https://github.com/stanfordnlp/dspy) |
| Mastra | 现代全栈 TS Agent 框架：Workflow / Memory / 部署 / 可观测 | Apache-2.0 · TypeScript | [mastra-ai/mastra](https://github.com/mastra-ai/mastra) |
| VoltAgent | TypeScript Agent 框架，带可观测与可视化 | MIT · TypeScript | [VoltAgent/voltagent](https://github.com/VoltAgent/voltagent) |
| Langroid | 多 Agent 显式消息传递抽象，研究友好 | MIT · Python | [langroid/langroid](https://github.com/langroid/langroid) |
| Atomic Agents | 模块化、可组合、可测试的 Agent 构件 | MIT · Python | [BrainBlend-AI/atomic-agents](https://github.com/BrainBlend-AI/atomic-agents) |
| Vercel AI SDK | TS 全栈 LLM/Agent 工具链（流式、工具调用、UI） | Apache-2.0 · TypeScript | [vercel/ai](https://github.com/vercel/ai) |
| Spring AI | Java / Spring 生态 AI 与 Agent 框架 | Apache-2.0 · Java | [spring-projects/spring-ai](https://github.com/spring-projects/spring-ai) |
| LangChain4j | Java 版 LangChain | Apache-2.0 · Java | [langchain4j/langchain4j](https://github.com/langchain4j/langchain4j) |
| Koog | JetBrains 的 Kotlin Agent 框架 | Apache-2.0 · Kotlin | [JetBrains/koog](https://github.com/JetBrains/koog) |
| Embabel | Java/Spring 的 Agent 框架（Rod Johnson） | Apache-2.0 · Java | [embabel/embabel-agent](https://github.com/embabel/embabel-agent) |
| AgentScope | 阿里，多 Agent 开发/运行/可观测，内置追踪与部署（2026 活跃） | Apache-2.0 · Python | [agentscope-ai/agentscope](https://github.com/agentscope-ai/agentscope) |
| Qwen-Agent | 阿里基于 Qwen 的 Agent 框架（工具调用 / 记忆 / 代码解释器） | Apache-2.0 · Python | [QwenLM/Qwen-Agent](https://github.com/QwenLM/Qwen-Agent) |

## 角色协作 / 多智能体专用

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| CrewAI | 角色扮演「Crew」协作，原型最快，带企业平台 | MIT · Python | [crewAIInc/crewAI](https://github.com/crewAIInc/crewAI) |
| AutoGen | 微软多 Agent 会话框架（2026 已归档，转 Microsoft Agent Framework） | CC-BY-4.0 / MIT · Python/.NET | [microsoft/autogen](https://github.com/microsoft/autogen) |
| AG2 | AutoGen 的社区延续分支，持续维护 | Apache-2.0 · Python | [ag2ai/ag2](https://github.com/ag2ai/ag2) |
| MetaGPT | 「软件公司」多角色（产品/架构/开发/测试）生成代码与文档 | MIT · Python | [geekan/MetaGPT](https://github.com/geekan/MetaGPT) |
| CAMEL-AI | 角色扮演多智能体社会 / scaling law 研究 | Apache-2.0 · Python | [camel-ai/camel](https://github.com/camel-ai/camel) |
| Swarms | 大规模 Agent 集群编排（sequential/concurrent/hierarchical/MoA） | MIT · Python | [kyegomez/swarms](https://github.com/kyegomez/swarms) |
| LangGraph Swarm | LangGraph 版 swarm，Agent 间动态移交控制 | MIT · Python | [langchain-ai/langgraph-swarm-py](https://github.com/langchain-ai/langgraph-swarm-py) |
| Agency Swarm | 基于 Agents SDK 的「机构化」Agent 协作 | MIT · Python | [VRSEN/agency-swarm](https://github.com/VRSEN/agency-swarm) |
| Magentic-One | 微软研究院通用多 Agent 系统（Orchestrator + 专家） | MIT · Python | [microsoft/autogen](https://github.com/microsoft/autogen) |
| AgentVerse | 多 Agent 协作与仿真平台 | Apache-2.0 · Python | [OpenBMB/AgentVerse](https://github.com/OpenBMB/AgentVerse) |
| OASIS | 百万级 Agent 社交仿真 | Apache-2.0 · Python | [camel-ai/oasis](https://github.com/camel-ai/oasis) |
| ChatDev | 虚拟软件公司（「水可载舟」团队），多角色协作 | Apache-2.0 · Python | [OpenBMB/ChatDev](https://github.com/OpenBMB/ChatDev) |
| OpenAgents | 开放 Agent 平台（数据/插件/网页 Agent） | Apache-2.0 · Python | [xlang-ai/OpenAgents](https://github.com/xlang-ai/OpenAgents) |

## 结构化输出 / 约束解码 / 工具调用

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| Instructor | 用 Pydantic 让 LLM 输出结构化对象，最流行 | MIT · Python | [jxnl/instructor](https://github.com/jxnl/instructor) · [567-labs/instructor](https://github.com/567-labs/instructor) |
| Outlines | 正则 / CFG / JSON Schema 约束解码 | Apache-2.0 · Python | [dottxt-ai/outlines](https://github.com/dottxt-ai/outlines) |
| Guidance | 微软声明式 Prompt + 约束生成 | MIT · Python | [guidance-ai/guidance](https://github.com/guidance-ai/guidance) |
| XGrammar | 高效约束解码引擎（vLLM/SGLang/MLC 在用） | Apache-2.0 · C++/Python | [mlc-ai/xgrammar](https://github.com/mlc-ai/xgrammar) |
| BAML | 类型安全的 LLM 函数 / Prompt DSL | Apache-2.0 · Rust/多语言 | [BoundaryML/baml](https://github.com/BoundaryML/baml) |
| Pydantic | 数据校验与结构化输出事实标准 | MIT · Python | [pydantic/pydantic](https://github.com/pydantic/pydantic) |

## Agent 记忆

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| Mem0 | 通用「记忆层」，跨会话持久化上下文 | Apache-2.0 · Python | [mem0ai/mem0](https://github.com/mem0ai/mem0) |
| Letta / MemGPT | 有状态 Agent，自管理记忆 / 上下文（含 Letta Code） | Apache-2.0 · Python | [letta-ai/letta](https://github.com/letta-ai/letta) |
| Graphiti / Zep | 时序知识图谱驱动的 Agent 记忆 | Apache-2.0 · Python | [getzep/graphiti](https://github.com/getzep/graphiti) |
| Cognee | 用知识图谱 + 向量做 AI 记忆引擎 | Apache-2.0 · Python | [topoteretes/cognee](https://github.com/topoteretes/cognee) |
| mem0 / OpenMemory | 本地可自托管的共享记忆层 | Apache-2.0 | [mem0ai/mem0](https://github.com/mem0ai/mem0) |
| Hindsight / Supermemory | 新兴记忆基础设施（观察） | — | — |

## 2026 年维护状态提醒（选型避坑）

| 项目 | 状态 |
| --- | --- |
| AutoGen | 微软已归档，改用 Microsoft Agent Framework / AG2 |
| Flowise | 2026-07 停止开发、08 归档 |
| MetaGPT | 2025-03 后无正式 release，站点转向托管 app builder |
| SuperAGI | 2025-01 后无提交 |
| OpenAI Swarm | 实验性，已被 Agents SDK 取代 |
| TaskWeaver | 微软已归档 |
| Rasa Open Source | 维护模式，CALM 在付费 Pro |
| Julep | 重写为 3.x，多为 RC |
| Dify / n8n | 许可证有附加限制（多租户 / logo / Sustainable Use License），商用前读条款 |

## 选型速查

| 需求 | 推荐 |
| --- | --- |
| 生产级、长时运行、要状态与恢复 | LangGraph / Microsoft Agent Framework / Google ADK |
| 快速原型、角色分工 | CrewAI |
| Python 类型安全 | Pydantic AI |
| TypeScript 全栈 | Mastra / Vercel AI SDK / VoltAgent |
| Java / .NET 企业栈 | Spring AI / LangChain4j / Semantic Kernel / Microsoft Agent Framework |
| 私域知识 / RAG | LlamaIndex / Haystack |
| 研究 / 优化 Prompt | DSPy / CAMEL |
| 代码 Agent 底层 | smolagents / Claude Agent SDK |

关联：[06-多智能体与自主智能体](06-多智能体与自主智能体.md) · [07-MCP与工具协议生态](07-MCP与工具协议生态.md) · [13-LLMOps评测可观测与安全](13-LLMOps评测可观测与安全.md) · [projects/LangGraph.md](projects/LangGraph.md) · [projects/CrewAI.md](projects/CrewAI.md) · `../ai/mcp.md` · `../大模型/LangChain.md`
