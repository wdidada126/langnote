# CrewAI

https://www.crewai.com/ · https://github.com/crewAIInc/crewAI

一句话：**用「角色扮演的团队（Crew）」快速搭多智能体系统**，原型速度最快的开源 Agent 框架之一，MIT（另有企业平台 CrewAI AMP/Enterprise）。

## 核心隐喻：像组建一个团队

| 概念 | 含义 |
| --- | --- |
| **Agent** | 有 `role`（角色）、`goal`（目标）、`backstory`（背景）的成员，可配 tools、LLM、memory |
| **Task** | 具体任务，含 `description`、`expected_output`、可指定 agent、可设上下文依赖 |
| **Crew** | 一组 Agent + 一组 Task + 一个 `Process`（执行流程） |
| **Process.sequential** | 顺序执行（默认） |
| **Process.hierarchical** | 由 manager agent 自动分派与审核（需 manager_llm） |
| **Flows** | 后续引入的事件驱动 / 状态化编排（更接近 LangGraph，补长期运行能力） |

## 最小示例

```python
from crewai import Agent, Task, Crew, Process

researcher = Agent(
    role="行业研究员",
    goal="找到该领域 2026 年关键趋势",
    backstory="擅长快速检索与归纳",
    tools=[search_tool], verbose=True,
)
writer = Agent(role="技术写作者", goal="写成一篇中文综述", backstory="文风清晰")

t1 = Task(description="调研开源 AI Agent 框架趋势", expected_output="要点清单", agent=researcher)
t2 = Task(description="根据要点写 800 字综述", expected_output="Markdown 文章", agent=writer, context=[t1])

Crew(agents=[researcher, writer], tasks=[t1, t2], process=Process.sequential).kickoff()
```

## 与 LangGraph 的取舍（最常被问）

| | CrewAI | LangGraph |
| --- | --- | --- |
| 心智模型 | 组织团队 / 角色分工 | 图 / 状态机 |
| 上手 | 极快，声明式 | 需显式设计节点与边 |
| 控制力 | 模型自主度高、较难精确控制 | 强，可预测、可测 |
| 长时运行 / 恢复 | Flows 才补齐 | 原生 checkpointer / interrupt |
| 适合 | 原型、内容生产、调研、角色协作 | 生产系统、有审批/合规/恢复要求 |

> 结论：**做 Demo / 内部小工具用 CrewAI，上生产且要可控可恢复用 LangGraph**（[LangGraph.md](LangGraph.md)）。

## 生态与注意

- 工具生态：CrewAI Tools 包、MCP 适配、与 LlamaIndex / LangChain 工具互通。
- 企业版 AMP 提供部署、监控、GUI；默认 telemetry / 追踪需留意数据外发。
- 许可证 MIT（框架），但对「多租户 SaaS 化封装」等商业用法需看官方条款。
- 维护活跃度、版本 API 变化较快，锁定版本并写回归测试。
- 中文场景注意角色/目标描述用中文写清楚，否则角色分工容易失效。

## 相邻项目

| 项目 | 定位 |
| --- | --- |
| AutoGen / AG2 / Microsoft Agent Framework | 会话式多 Agent / 企业级（AutoGen 已归档） |
| MetaGPT | 模拟软件公司角色生成代码与文档 |
| CAMEL-AI | 角色扮演与多智能体社会研究 |
| Swarms / Agency Swarm / LangGraph Swarm | 集群 / 动态移交 |
| AgentScope / AgentVerse | 国产多 Agent 平台 |

详见 [06-多智能体与自主智能体](../06-多智能体与自主智能体.md) 与 [05-Agent框架与编排](../05-Agent框架与编排.md)。

## 关联

- [projects/LangGraph.md](LangGraph.md) · [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md)（评测与 Tracing）
