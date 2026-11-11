# Dify

https://dify.ai/ · https://github.com/langgenius/dify

一句话：**最流行的开源 LLM 应用开发平台**：可视化编排 Agent / 工作流 / 知识库 / API，让「不懂代码也能做 AI 应用」，2026 年 GitHub Star 十余万级。

## 五类应用

| 类型 | 说明 |
| --- | --- |
| 聊天助手 / Agent | 对话型应用，可挂工具、知识库、变量、开场白 |
| 文本生成应用 | 单轮生成（文案、翻译、摘要） |
| **Chatflow / Workflow** | 拖拽式有向图编排（LLM、条件分支、迭代、代码、HTTP、工具、知识检索、变量聚合） |
| 知识库（Dataset） | 上传文档 → 分段 → Embedding → 检索，支持混合检索与 rerank |
| 后端即服务（API） | 每个应用自动生成 API，可嵌入业务系统 |

## 架构组件

```
[前端 WebUI (Next.js)]  ←→  [API 服务 (Python/Flask)]
                                 ├─ 工作流引擎 / Agent 运行时
                                 ├─ 模型运行时（对接 100+ provider / OpenAI 兼容 / Ollama / vLLM）
                                 ├─ 向量库（Weaviate / Qdrant / Milvus / pgvector / Chroma…）
                                 ├─ 知识库 / 文档解析 / RAG 管线
                                 ├─ 工具 / 插件 / MCP
                                 └─ Postgres + Redis + 对象存储
```
`docker compose up -d` 一键自托管（官方 `dify/docker`）。

## 为什么 ubiquitous

- **模型无关**：一套界面切 OpenAI / Claude / Qwen / DeepSeek / Ollama / vLLM / Xinference / LiteLLM。
- **RAG 开箱即用**：上传 PDF/Notion/网页 → 索引 → 问答，无需自己拼 embedding 与切分。
- **可视化 Agent**：把 [05](../05-Agent框架与编排.md) 里的框架概念变成拖拽节点。
- **生态**：Dify Marketplace 插件、MCP Server/Client、工具模板、企业版。
- **中文社区最活跃**：文档、教程、私有化案例丰富（FastGPT / MaxKB / Bisheng / Coze Studio 等国产平台多受其影响）。

## 部署与运维

```bash
git clone https://github.com/langgenius/dify && cd dify/docker
cp .env.example .env
docker compose up -d
# 默认 http://localhost:80 ，首次访问初始化管理员
```

- 组件较多（api / worker / web / db / redis / weaviate / nginx / sandbox / plugin_daemon），注意资源与版本升级。
- 生产要配持久化、备份、SSO、限流、审计；`sandbox` 隔离执行用户代码。
- 对接本地模型：在「模型供应商」里填 Ollama / vLLM / Xinference 的 OpenAI 兼容地址。

## ⚠️ 许可证注意（重要）

Dify 源码为 Apache-2.0 **但附加限制**：未经授权不得用于多租户 SaaS 运营、不得移除/隐藏 logo 与版权信息。商用/对外提供服务前务必阅读 [LICENSE](https://github.com/langgenius/dify/blob/main/LICENSE)。同类里 n8n（Sustainable Use License）、Coze Studio（Apache-2.0）、RAGFlow（Apache-2.0）条款各不相同。

## 与同类对比

| 项目 | 定位 |
| --- | --- |
| **Dify** | 通用 LLM 应用平台，生态最大 |
| RAGFlow | 深度文档理解 RAG（PDF/表格/引用溯源）见 [RAGFlow.md](RAGFlow.md) |
| Langflow / Flowise | 可视化 LangChain 流程（Flowise 2026 已归档） |
| FastGPT / MaxKB / QAnything / Bisheng | 国产知识库问答 / 客服 |
| Coze Studio / n8n | 字节 Agent 平台 / 通用自动化 |
| LangGraph / LlamaIndex | 代码优先框架（更可控，需自己搭 UI） |

## 关联

- [11-应用平台与前端](../11-应用平台与前端.md) · [08-RAG检索与向量数据库](../08-RAG检索与向量数据库.md)
- [07-MCP与工具协议生态](../07-MCP与工具协议生态.md) · [projects/RAGFlow.md](RAGFlow.md) · `../../ai/dify.md`
