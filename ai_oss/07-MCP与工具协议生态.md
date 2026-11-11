# 07 MCP 与工具协议生态（截至 2026.11）

> **MCP（Model Context Protocol）**：Anthropic 2024-11 开源的「AI 的 USB-C」，让模型以统一协议连接工具/数据。2025 年被 OpenAI、Google、微软、Cursor、Zed 等广泛采纳，2026 年注册表已有 1000+ 社区 Server，几乎全开源。同期还有 **ACP / A2A / AG-UI** 等相邻协议。

## 规范、SDK 与官方工具

| 项目 | 定位 | 许可证 / 语言 | 仓库 |
| --- | --- | --- | --- |
| MCP 规范 | 协议规范与文档（canonical） | 开源 · 规范 | [modelcontextprotocol/modelcontextprotocol](https://github.com/modelcontextprotocol/modelcontextprotocol) |
| MCP TypeScript SDK | 官方 TS SDK（client / server） | MIT · TypeScript | [modelcontextprotocol/typescript-sdk](https://github.com/modelcontextprotocol/typescript-sdk) |
| MCP Python SDK | 官方 Python SDK，含 FastMCP | MIT · Python | [modelcontextprotocol/python-sdk](https://github.com/modelcontextprotocol/python-sdk) |
| MCP C# SDK | .NET 官方 SDK | MIT · C# | [modelcontextprotocol/csharp-sdk](https://github.com/modelcontextprotocol/csharp-sdk) |
| MCP Go SDK | Go 官方 SDK | MIT · Go | [modelcontextprotocol/go-sdk](https://github.com/modelcontextprotocol/go-sdk) |
| MCP Java SDK | Java / Spring AI 生态 SDK | MIT · Java | [modelcontextprotocol/java-sdk](https://github.com/modelcontextprotocol/java-sdk) |
| MCP Kotlin SDK | JetBrains / Kotlin SDK | MIT · Kotlin | [modelcontextprotocol/kotlin-sdk](https://github.com/modelcontextprotocol/kotlin-sdk) |
| MCP Rust SDK | 社区/官方 Rust SDK | MIT · Rust | [modelcontextprotocol/rust-sdk](https://github.com/modelcontextprotocol/rust-sdk) |
| MCP Inspector | 官方调试工具（浏览器 + CLI），查看 tools/resources/协议流量 | MIT · TS | [modelcontextprotocol/inspector](https://github.com/modelcontextprotocol/inspector) |
| MCP Registry | 官方 Server 注册与发现服务 | MIT · Go | [modelcontextprotocol/registry](https://github.com/modelcontextprotocol/registry) |
| servers（官方参考实现） | 官方参考 Server 集合（部分已归档，迁至独立仓库） | MIT · 多语言 | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |
| FastMCP | Python 快速构建 MCP Server（已并入官方 Python SDK 生态 / 独立 v2） | Apache-2.0 · Python | [jlowin/fastmcp](https://github.com/jlowin/fastmcp) |
| FastMCP (Go/TS) | 多语言 FastMCP 实现 | 各异 | — |
| mcp-proxy / supergateway | stdio ↔ SSE/Streamable HTTP 桥接 | MIT · TS/Go | [sparfenyuk/mcp-proxy](https://github.com/sparfenyuk/mcp-proxy) · [supercorp-ai/supergateway](https://github.com/supercorp-ai/supergateway) |
| MCP CLI / mcpx / mcp-cli | 命令行连接 / 测试 MCP Server | MIT · 各异 | [wong2/mcp-cli](https://github.com/wong2/mcp-cli) |
| MCP TypeScript 模板 / create-mcp | 脚手架 | MIT | — |

## 官方 / 参考 MCP Server（常见）

| Server | 能力 | 仓库 |
| --- | --- | --- |
| Filesystem | 受控读写本地文件 | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |
| GitHub | 仓库 / issue / PR / 代码搜索 / create_pr | [github/github-mcp-server](https://github.com/github/github-mcp-server) |
| Git / GitLab | Git 仓库操作 / GitLab API | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |
| PostgreSQL / SQLite / MySQL | 数据库查询与 schema 检查 | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) · [designcomputer/mysql_mcp_server](https://github.com/designcomputer/mysql_mcp_server) |
| Puppeteer / Playwright | 浏览器自动化（截图/点击/填表） | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) · [microsoft/playwright-mcp](https://github.com/microsoft/playwright-mcp) |
| Brave Search / Tavily / Exa / SearXNG | 实时联网搜索 | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |
| Slack / Notion / Linear / Jira / Stripe / Sentry | 协作与业务系统 | 各官方 / 社区仓库 |
| Google Drive / Gmail / Calendar | Google Workspace | 社区实现 |
| Memory / Knowledge Graph | 基于知识图谱的持久记忆 | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |
| Fetch / Web | 抓取 URL 转 Markdown | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |
| Docker / Kubernetes | 容器与集群操作 | [ckreiling/mcp-server-docker](https://github.com/ckreiling/mcp-server-docker) · [Flux159/mcp-server-kubernetes](https://github.com/Flux159/mcp-server-kubernetes) |
| AWS / Azure / GCP | 云资源 MCP | [awslabs/mcp](https://github.com/awslabs/mcp) · [Azure/mcp](https://github.com/Azure/mcp) |
| Redis / Elasticsearch / Qdrant / Chroma / Milvus | 数据与向量库 | [redis/mcp-redis](https://github.com/redis/mcp-redis) · [qdrant/mcp-server-qdrant](https://github.com/qdrant/mcp-server-qdrant) · [chroma-core/chroma-mcp](https://github.com/chroma-core/chroma-mcp) |
| Hugging Face | Hub 模型/数据集/Spaces 检索 | [huggingface/hf-mcp-server](https://github.com/huggingface/hf-mcp-server) |
| Langfuse / Sentry / Grafana | 可观测与监控 | [langfuse/mcp-server-langfuse](https://github.com/langfuse/mcp-server-langfuse) |
| E2B | 沙箱代码执行 | [e2b-dev/e2b](https://github.com/e2b-dev/e2b) |
| Time / Everything / Sequential Thinking | 参考/示例 Server | [modelcontextprotocol/servers](https://github.com/modelcontextprotocol/servers) |

## Server 聚合目录 / 市场（找 Server 用）

| 项目 | 说明 | 链接 |
| --- | --- | --- |
| MCP Registry（官方） | 官方注册表 | [registry.modelcontextprotocol.io](https://registry.modelcontextprotocol.io) |
| awesome-mcp-servers | 最权威社区清单 | [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) |
| mcp.so / Smithery / Glama / PulseMCP | Server 目录 / 托管市场 | [mcp.so](https://mcp.so) · [smithery.ai](https://smithery.ai) · [glama.ai/mcp](https://glama.ai/mcp) · [pulsemcp.com](https://www.pulsemcp.com) |
| mcpservers.org / MCP Directory | 目录站 | [mcpservers.org](https://mcpservers.org) |
| Composio / Rube / Pipedream MCP | 托管式 1000+ 工具集成 | [composio](https://github.com/ComposioHQ/composio) |
| MCP 中文社区 / MCP 广场 | 国内目录 | — |

## 客户端（支持 MCP 的 Host）

| 客户端 | 说明 | 链接 |
| --- | --- | --- |
| Claude Desktop / Claude Code | MCP 发源地 | [anthropics/claude-code](https://github.com/anthropics/claude-code) |
| Cursor / Windsurf / Zed / VS Code | 编辑器侧 MCP Client | [zed-industries/zed](https://github.com/zed-industries/zed) |
| Continue / Cline / Roo Code / Kilo Code | 开源 IDE Agent，均支持 MCP | 见 [10](10-AI编程-IDE与编辑器.md) |
| Open WebUI / LibreChat / Lobe Chat / Cherry Studio | 聊天前端 MCP 支持 | 见 [11](11-应用平台与前端.md) |
| OpenAI Agents SDK / Google ADK / LangGraph / Agno | 框架侧 MCP Client 适配 | 见 [05](05-Agent框架与编排.md) |
| 5ire / ChatWise / MCPHost / mcp-cli | 轻量 MCP 客户端 | — |

## 相邻协议（2025–2026）

| 协议 | 发起方 | 解决什么 | 仓库 / 链接 |
| --- | --- | --- | --- |
| A2A (Agent2Agent) | Google → Linux Foundation | Agent 与 Agent 之间发现 / 协作 / 任务委派 | [a2aproject/A2A](https://github.com/a2aproject/A2A) |
| ACP (Agent Communication Protocol) | IBM / BeeAI → Linux Foundation | Agent 间通信与编排（REST 优先） | [i-am-bee/acp](https://github.com/i-am-bee/acp) |
| AG-UI | CopilotKit | Agent ↔ 前端 UI 的事件协议（流式/状态/人工介入） | [ag-ui-protocol/ag-ui](https://github.com/ag-ui-protocol/ag-ui) |
| AGENTS.md | 社区 / OpenAI 等 | 给编码 Agent 的仓库约定文件（事实标准） | [agents.md](https://agents.md) |
| OpenAPI / Function Calling | 行业既有 | 工具调用基础，MCP 常复用其 schema | — |
| UTCP / Universal Tool Calling | 社区 | 直接调用 HTTP 端点，减少 server 包装 | [universal-tool-calling-protocol](https://github.com/universal-tool-calling-protocol) |
| Skills / Agent Skills | Anthropic 等 | 可复用技能包（SKILL.md），2026 爆发 | [anthropics/skills](https://github.com/anthropics/skills) |

## 核心概念速记

- **Server**：暴露能力（Tools / Resources / Prompts / Sampling / Roots）。
- **Client / Host**：发现并调用工具（Claude Desktop、IDE、框架）。
- **Transport**：`stdio`（本地进程）、`Streamable HTTP`（远程，2025 起取代 HTTP+SSE）、已弃用 SSE。
- **安全**：Server 本地运行、权限最小化、工具调用审批、prompt injection 防护、审计日志（见 [13](13-LLMOps评测可观测与安全.md)）。

关联：[05-Agent框架与编排](05-Agent框架与编排.md) · [06-多智能体与自主智能体](06-多智能体与自主智能体.md) · [09-AI编程-CLI-Agent](09-AI编程-CLI-Agent.md) · [projects/MCP.md](projects/MCP.md) · `../ai/mcp.md`
