# AI 开源软件项目大全（截至 2026.11）

> 仿照本仓库 `db/`（数据仓库 / 数据湖 / 分布式数据库）的组织方式，把 **大模型 · AI Agent · AI Coding** 三个领域的软件项目按专题整理成多个 md 文件，重点收录**开源 / 开放权重**项目。

## 为什么单独建这个目录

仓库里已有 `ai/`（AI 编程工具、Agent 的零散笔记）、`大模型/`（模型与产品笔记），但都比较零散、按产品随手记。这里按「领域 → 专题 → 项目清单」系统性补全，力求**全**：每个专题用表格列出该方向几乎所有值得知道的项目，并给出仓库地址、许可证、技术栈与一句话定位；最重要的项目再在 `projects/` 下写单篇详解（风格对齐 `db/milvus.md`）。

已有的 `ai/`、`大模型/` 笔记仍然有效，本文在相关专题里做了交叉引用，不重复搬运。

## 数据来源与口径

- 采集时间：**2026-11**。
- 来源：各领域权威 awesome 清单（awesome-ai-engineering-stack、awesome-cli-coding-agents、modelcontextprotocol/servers 等）、GitHub Trending、以及 2026 年的开源生态盘点文章，项目名与仓库链接均经过核对。
- 口径说明：
  - **开源 / 开放权重**：优先收录 OSI 许可证（Apache-2.0 / MIT / BSD / MPL / GPL 等）项目；闭源但事实标准的项目（Claude Code、Cursor、Copilot 等）单独标注 `闭源`，仅作参照。
  - **开放权重 ≠ 开源**：Llama、Gemma、Kimi K2、MiniMax 等使用自定义/带条件的许可证，见 `01-开源基座模型.md` 的许可证说明。
  - 版本号、Star 数、活跃度变化极快，表格里不写死数字；新兴项目请以仓库 / Hugging Face 为准。
  - 部分 2025–2026 年出现的新项目（尤其 CLI Agent、Agent 编排层）生命周期短，归入「新兴 / 观察」小节，采用前请核实维护状态。

## 目录

| 文件 | 领域 | 主要内容 |
| --- | --- | --- |
| [01-开源基座模型.md](01-开源基座模型.md) | 大模型 | 开源/开放权重基座模型家族、代码模型、推理模型、许可证对照 |
| [02-训练微调与数据.md](02-训练微调与数据.md) | 大模型 | 预训练、分布式训练、微调/对齐/RL、数据集与数据处理 |
| [03-推理引擎与服务部署.md](03-推理引擎与服务部署.md) | 大模型 | vLLM/SGLang/TensorRT-LLM 等推理引擎、服务化、K8s 部署 |
| [04-本地运行与量化.md](04-本地运行与量化.md) | 大模型 | Ollama、llama.cpp、MLX、量化格式与端侧推理 |
| [05-Agent框架与编排.md](05-Agent框架与编排.md) | AI Agent | LangGraph、CrewAI、Agents SDK 等编排框架与 SDK |
| [06-多智能体与自主智能体.md](06-多智能体与自主智能体.md) | AI Agent | 多智能体协作、自主 Agent、记忆、浏览器/Computer-Use |
| [07-MCP与工具协议生态.md](07-MCP与工具协议生态.md) | AI Agent | MCP 规范/SDK/Registry、官方与社区 Server、ACP/A2A |
| [08-RAG检索与向量数据库.md](08-RAG检索与向量数据库.md) | AI Agent | 向量库、RAG 引擎、文档解析/OCR、Embedding |
| [09-AI编程-CLI-Agent.md](09-AI编程-CLI-Agent.md) | AI Coding | 终端编程 Agent（开源为主）、Harness、并行会话管理 |
| [10-AI编程-IDE与编辑器.md](10-AI编程-IDE与编辑器.md) | AI Coding | IDE 插件、AI 原生编辑器、代码补全与自托管方案 |
| [11-应用平台与前端.md](11-应用平台与前端.md) | 通用 | LLM 应用开发平台、Chat 前端、工作流编排 |
| [12-多模态语音图像视频.md](12-多模态语音图像视频.md) | 多模态 | 图像/视频生成、语音识别与合成、多模态大模型 |
| [13-LLMOps评测可观测与安全.md](13-LLMOps评测可观测与安全.md) | 通用 | 评测基准、可观测/Tracing、网关、安全护栏与红队 |
| [14-开发框架与生态库.md](14-开发框架与生态库.md) | 通用 | 通用开发框架、结构化输出、Memory、LLM 网关、实验跟踪 |

`projects/` 单篇详解（持续补充）：

[vLLM](projects/vLLM.md) · [Ollama](projects/Ollama.md) · [llama.cpp](projects/llama.cpp.md) · [SGLang](projects/SGLang.md) · [LLaMA-Factory](projects/LLaMA-Factory.md) · [Unsloth](projects/Unsloth.md) · [Qwen](projects/Qwen.md) · [DeepSeek](projects/DeepSeek.md) · [LangGraph](projects/LangGraph.md) · [CrewAI](projects/CrewAI.md) · [Dify](projects/Dify.md) · [RAGFlow](projects/RAGFlow.md) · [OpenHands](projects/OpenHands.md) · [Aider](projects/Aider.md) · [Cline](projects/Cline.md) · [Open WebUI](projects/Open-WebUI.md) · [Langfuse](projects/Langfuse.md) · [LiteLLM](projects/LiteLLM.md) · [MCP](projects/MCP.md) · [Mem0](projects/Mem0.md) · [ComfyUI](projects/ComfyUI.md)

## 快速选型（2026.11 视角）

- **本地跑模型**：Ollama（最省事）/ llama.cpp（最通用）/ LM Studio（桌面 GUI）。
- **生产高吞吐服务**：vLLM（默认）、SGLang（DeepSeek 架构 / 结构化输出更强）、TensorRT-LLM（NVIDIA 极致性能）。
- **微调**：LLaMA-Factory（一站式）、Unsloth（省显存快）、Axolotl（YAML 配置化）。
- **做 Agent**：LangGraph（生产级状态编排）、CrewAI（角色协作原型快）、Pydantic AI / OpenAI Agents SDK（轻量）、Microsoft Agent Framework / Google ADK（企业级）。
- **做 RAG**：Dify / RAGFlow（平台）、LlamaIndex（框架）、Qdrant / Milvus / pgvector（向量库）。
- **AI 编程**：Aider（终端 pair programming）、Cline / Continue / Kilo Code（IDE）、OpenHands（自主开发）、OpenCode / Gemini CLI / Qwen Code（终端 Agent）。
- **可观测与评测**：Langfuse / Phoenix（Tracing）、promptfoo / DeepEval（测试）、OpenCompass / lm-evaluation-harness（榜单评测）。

## 关联

- 本仓库 `ai/`、`大模型/`：既有零散笔记。
- 本仓库 `db/milvus.md`：向量数据库（RAG 基础设施）。
- [../self-hosted-aggregated.md](../self-hosted-aggregated.md)：自托管软件聚合清单（Awesome Selfhosted + selfhost.directory + OpenApps 去重）。

## 免责

项目收录以「知名 / 活跃 / 有代表性」为准，不保证穷尽；许可证、维护状态、版本请以各项目官方仓库为准。表格中 `—` 表示信息以仓库为准或暂未核实。
