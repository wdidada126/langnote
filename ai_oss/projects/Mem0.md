# Mem0

https://mem0.ai/ · https://github.com/mem0ai/mem0

一句话：**给 AI 应用/Agent 加一层「通用记忆」**，跨会话持久化用户偏好、事实与上下文，让助手「记得你」，Apache-2.0。2026 年 Agent 记忆层最热门项目。

## 问题背景

LLM 本身无状态：上下文窗口有限且每次会话重置。RAG 解决「检索文档」，但**长期、个性化、可更新的记忆**需要另一套机制：

```
用户说了什么 → 抽取/去重/冲突消解 → 存成记忆（向量 + 图谱 + KV）
下次对话    → 按相关性检索记忆 → 注入系统提示 → 个性化回答
```

## 核心机制

| 环节 | 说明 |
| --- | --- |
| **Add** | 从对话里用 LLM 抽取候选事实（"我喜欢 Rust"、"我是后端工程师"） |
| **Update** | 与已有记忆比对：新增 / 合并 / 覆盖 / 删除，处理矛盾与时效（不是无脑追加） |
| **Search** | 语义检索 + 过滤（user_id / agent_id / run_id / 时间 / 元数据）返回相关记忆 |
| **History** | 每条记忆的变更历史，可审计可回滚 |
| **Graph Memory** | 实体关系图谱版本（Mem0g），支持多跳关系推理 |

作用域通常用 `user_id`、`agent_id`、`run_id`、`app_id` 组合隔离多租户/多会话。

## 最小示例

```python
from mem0 import Memory
m = Memory()   # 默认本地：Qdrant + 本地 embedding；也可配云端/自托管

m.add("我偏好用 Vim，项目主要用 Go", user_id="alice")
m.add("上周我们决定数据库用 PostgreSQL", user_id="alice")

related = m.search("我们用什么数据库？", user_id="alice")
# → 注入到 LLM 的 system prompt
all_mem = m.get_all(user_id="alice")
m.delete(memory_id="...")
```

配置可换：向量库（Qdrant / Chroma / pgvector / Milvus / Redis / OpenSearch）、LLM（OpenAI / Ollama / 任意 OpenAI 兼容）、Embedder（Ollama / HF / OpenAI）、图数据库（Neo4j / Memgraph）。

## 与相邻概念区分

| 项目 | 层次 |
| --- | --- |
| **Mem0** | 轻量「记忆层」SDK/服务，即插即用，跨应用共享 |
| Letta / MemGPT | 完整**有状态 Agent**，自管理上下文与记忆（更重） |
| Graphiti / Zep | **时序知识图谱**记忆，擅长关系随时间变化 |
| Cognee | 知识图谱 + 向量记忆引擎 |
| RAG / 向量库 | 检索静态文档；Mem0 管动态、个性化、可写入的事实 |
| LangGraph Store / Checkpointer | 框架内状态与跨 thread 存储，偏编排 |

## 典型应用

- 个人助理 / 客服：记住用户偏好、历史工单、禁忌。
- 编码 Agent：记住项目约定、上次决策、常用命令（配合 `AGENTS.md`）。
- 多 Agent：共享组织级记忆，避免每个 Agent 重复问。
- OpenMemory：本地可自托管的共享记忆服务（同组织）。

## 实践要点

- **抽取质量决定一切**：给抽取 LLM 明确「什么该记」，避免把闲聊、密钥、一次性信息写进记忆。
- 一定要设 `user_id` 等作用域，否则串味（多用户互相污染）是最常见事故。
- 记忆会过时，配 TTL / 定期清理 / 冲突消解策略；保留 history 便于审计。
- 隐私合规：记忆含个人信息，需加密、可删除（被遗忘权）、访问控制。
- 别把记忆当 RAG 用：文档检索仍交给 [08](../08-RAG检索与向量数据库.md) 的向量库。

## 关联

- [05-Agent框架与编排](../05-Agent框架与编排.md)（Agent 记忆表）· [06-多智能体与自主智能体](../06-多智能体与自主智能体.md)
- [08-RAG检索与向量数据库](../08-RAG检索与向量数据库.md) · [14-开发框架与生态库](../14-开发框架与生态库.md)
- [projects/LangGraph.md](LangGraph.md) · [projects/MCP.md](MCP.md)
