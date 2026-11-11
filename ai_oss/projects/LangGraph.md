# LangGraph

https://langchain-ai.github.io/langgraph/ · https://github.com/langchain-ai/langgraph

一句话：**2026 年生产级 Agent 编排的首选框架**（LangChain 团队出品），用「图 + 状态机」把 Agent 流程做成可控、可持久化、可恢复、可人工介入的系统，MIT。

## 为什么是「图」

普通 Agent 循环（while + tool call）一旦要长时间运行、要暂停等审批、要崩溃恢复、要分支回退，就难以维护。LangGraph 把系统显式建模为：

- **State**：一个随流程传递、可持久化的共享状态（TypedDict / Pydantic），每步由 reducer 合并更新。
- **Node**：一个函数（可调用 LLM、可跑工具、可做纯逻辑）。
- **Edge**：普通边 / **条件边**（由函数决定下一跳），支持循环（这是 Agent 的关键）。
- **Checkpointer**：每一步把 state 落盘（SQLite / Postgres / Redis），支持 `thread_id` 续跑、时间旅行、状态回滚。
- **interrupt / human-in-the-loop**：在指定节点前暂停，等人工批准后再 `Command(resume=...)` 继续。

## 最小示例

```python
from typing import Annotated
from typing_extensions import TypedDict
from langgraph.graph import StateGraph, START, END
from langgraph.graph.message import add_messages
from langgraph.checkpoint.memory import InMemorySaver
from langgraph.prebuilt import ToolNode, tools_condition

class State(TypedDict):
    messages: Annotated[list, add_messages]

builder = StateGraph(State)
builder.add_node("chatbot", lambda s: {"messages": [llm_with_tools.invoke(s["messages"])]})
builder.add_node("tools", ToolNode(tools))
builder.add_edge(START, "chatbot")
builder.add_conditional_edges("chatbot", tools_condition)
builder.add_edge("tools", "chatbot")
graph = builder.compile(checkpointer=InMemorySaver())

cfg = {"configurable": {"thread_id": "t1"}}
graph.invoke({"messages": [("user", "查一下今天天气")]}, cfg)
```

## 核心能力

| 能力 | 说明 |
| --- | --- |
| 持久化执行 | checkpoint、断点续跑、崩溃恢复、长时（小时/天）Agent |
| Human-in-the-loop | interrupt、审批、编辑状态后再继续 |
| 时间旅行 | 回到历史 checkpoint 分叉重跑 |
| 多 Agent | supervisor / swarm / hierarchical，子图（subgraph）复用 |
| 流式 | token / 节点 / 状态多粒度 stream |
| 记忆 | 短期（thread state）+ 长期（Store，跨 thread 检索） |
| 可观测 | 与 LangSmith / Langfuse / OTel 集成 |
| 部署 | LangGraph Platform / 自托管 Server、FastAPI 化 |

## 生态位（2026 三层格局）

| 层级 | 代表 |
| --- | --- |
| 生产级编排 | **LangGraph**、Microsoft Agent Framework、Google ADK、Strands Agents |
| 轻量 SDK | OpenAI Agents SDK、Pydantic AI、Agno、smolagents |
| 角色协作原型 | CrewAI、MetaGPT、CAMEL |

> 取舍：LangGraph 要你**显式画出步骤**，前期工作多但行为可预测、可测试；CrewAI / Agents SDK 让模型自己规划，起得快但难测。

## 常见配套

- **LangChain**：集成与工具生态（LangGraph 可独立使用，不必强绑）。
- **LangSmith**（闭源托管）/ **Langfuse**（开源自托管）：Tracing 与评测。
- **Temporal / DBOS**：更重的 durable execution（LangGraph 自带 checkpointer 已够多数场景）。
- **MCP**：通过 langchain-mcp-adapters 接 MCP Server（见 [07](../07-MCP与工具协议生态.md)）。
- **Deep Agents / deepagents-code**：LangChain 官方基于 LangGraph 的长程 Agent 与终端编码 Agent。

## 注意

- 别把 LangGraph 当「更花的 chain」：它的价值在**状态与恢复**，简单一问一答直接用 SDK 更轻。
- checkpointer 在生产要用 Postgres/Redis，别用 InMemorySaver。
- 默认 Tracing 指向 LangSmith（闭源），合规场景换 Langfuse / Phoenix（见 [13](../13-LLMOps评测可观测与安全.md)）。

## 关联

- [05-Agent框架与编排](../05-Agent框架与编排.md) · [06-多智能体与自主智能体](../06-多智能体与自主智能体.md)
- [07-MCP与工具协议生态](../07-MCP与工具协议生态.md) · [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md)
- [projects/CrewAI.md](CrewAI.md) · `../../大模型/LangChain.md`
