# MCP（Model Context Protocol）

https://modelcontextprotocol.io/ · https://github.com/modelcontextprotocol

一句话：**Anthropic 2024-11 开源的「AI 的 USB-C」**——用统一协议让模型连接工具、数据与系统。2025 年起被 OpenAI、Google、微软、Cursor、Zed、各家 Agent 框架采纳，2026 年注册表已有 1000+ 社区 Server，生态几乎全开源。

## 一句话类比

```
没有 MCP：  Claude ←自定义→ GitHub；Claude ←自定义→ Slack；Claude ←自定义→ Postgres …（N×M 集成）
有了 MCP：  Client ←MCP 协议→ Server(GitHub) / Server(Slack) / Server(Postgres) …（一次实现，处处可用）
```

## 三个核心原语

| 原语 | 方向 | 说明 |
| --- | --- | --- |
| **Tools** | 模型 → 动作 | 可执行的函数（带 JSON Schema 入参）：`create_pr`、`query`、`read_file` |
| **Resources** | 数据 → 模型 | 可读取的上下文：文件、数据库行、API 响应、日志，用 URI 标识 |
| **Prompts** | 预置模板 | 可复用的提示词 / 工作流模板（slash command 常基于它） |

辅助能力：**Sampling**（Server 反向请求 Client 的 LLM 补全）、**Roots**（Client 声明 Server 可访问的文件范围）、**Elicitation**（Server 向用户索取补充信息）、**Logging / Progress / Cancellation**。

## 角色

- **Server**：暴露能力，本地进程或远程服务（自己写：Python `FastMCP` / TS SDK）。
- **Client**：在 Host 内与 Server 建立 1:1 连接，发现工具、转发调用。
- **Host**：Claude Desktop / Claude Code / Cursor / Zed / VS Code / Cline / Continue / Open WebUI / LangGraph / Dify 等。

## Transport 演进（重要）

| 传输 | 状态 | 说明 |
| --- | --- | --- |
| **stdio** | 主流（本地） | Client 启动 Server 子进程，通过 stdin/stdout 通信，天然本地、无网络暴露 |
| **Streamable HTTP** | 主流（远程，2025-03 起） | 单端点 + 可选 SSE 流式，支持无状态与会话，取代旧 HTTP+SSE |
| HTTP + SSE | 已弃用 | 旧版远程方案，新项目别用 |
| 鉴权 | 2025–2026 补齐 | OAuth 2.1 / Resource Indicators / PKCE（远程 Server 必备） |

## 最小 Server（Python / FastMCP）

```python
from mcp.server.fastmcp import FastMCP
mcp = FastMCP("demo")

@mcp.tool()
def add(a: int, b: int) -> int:
    """两数相加"""
    return a + b

@mcp.resource("config://app")
def config() -> str:
    return open("config.json").read()

mcp.run(transport="stdio")
```

```bash
pip install mcp && mcp dev server.py    # 用 Inspector 调试
```

## 官方仓库地图

| 仓库 | 用途 |
| --- | --- |
| [modelcontextprotocol](https://github.com/modelcontextprotocol/modelcontextprotocol) | 规范与文档 |
| [typescript-sdk](https://github.com/modelcontextprotocol/typescript-sdk) / [python-sdk](https://github.com/modelcontextprotocol/python-sdk) | 官方 SDK（含 FastMCP） |
| [csharp-sdk](https://github.com/modelcontextprotocol/csharp-sdk) / [go-sdk](https://github.com/modelcontextprotocol/go-sdk) / [java-sdk](https://github.com/modelcontextprotocol/java-sdk) / [kotlin-sdk](https://github.com/modelcontextprotocol/kotlin-sdk) / [rust-sdk](https://github.com/modelcontextprotocol/rust-sdk) | 多语言 SDK |
| [inspector](https://github.com/modelcontextprotocol/inspector) | 调试工具 |
| [registry](https://github.com/modelcontextprotocol/registry) | 官方 Server 注册表 |
| [servers](https://github.com/modelcontextprotocol/servers) | 参考 Server（Filesystem / Fetch / Memory / Sequential Thinking…，部分已迁独立仓库） |

找 Server：[punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers)、[mcp.so](https://mcp.so)、Smithery、Glama、PulseMCP、官方 Registry。详见 [07-MCP与工具协议生态](../07-MCP与工具协议生态.md)。

## 相邻协议（别混淆）

| 协议 | 解决什么 |
| --- | --- |
| **MCP** | 模型/Agent → 工具与数据（纵向） |
| **A2A**（Google → LF） | Agent ↔ Agent 发现与协作（横向） |
| **ACP**（IBM/BeeAI → LF） | Agent 间通信与编排 |
| **AG-UI**（CopilotKit） | Agent ↔ 前端 UI 事件流 |
| **AGENTS.md / Skills** | 给编码 Agent 的仓库约定与技能包 |
| Function Calling / OpenAPI | 底层工具 schema，MCP 常复用 |

## 安全（必须重视）

- Server 尽量本地运行、最小权限、显式 allowlist 工具；远程 Server 强制 OAuth + TLS。
- 防 **prompt injection**（工具返回内容可能挟带指令）、防「rug pull」（工具描述被篡改）、防过度授权。
- 记录审计日志、对写操作加人工审批、限制文件系统 Roots 与出站网络。
- 见 [13](../13-LLMOps评测可观测与安全.md) 的护栏与红队清单。

## 关联

- [07-MCP与工具协议生态](../07-MCP与工具协议生态.md) · [05-Agent框架与编排](../05-Agent框架与编排.md)
- [09-AI编程-CLI-Agent](../09-AI编程-CLI-Agent.md) · [projects/Cline.md](Cline.md) · `../../ai/mcp.md`
