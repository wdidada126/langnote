# RAGFlow

https://ragflow.io/ · https://github.com/infiniflow/ragflow

一句话：**以「深度文档理解」为核心的开源 RAG 引擎**（InfiniFlow 出品，与 Infinity 向量库同门），复杂 PDF / 表格 / 扫描件解析与可引用溯源是最大特色，Apache-2.0。

## 与 Dify 的区别

| | RAGFlow | Dify |
| --- | --- | --- |
| 重心 | **检索质量 / 文档理解** | 通用 LLM 应用编排 |
| 解析 | 深度版面分析、表格结构还原、OCR、图文混排 | 通用分段，够用 |
| 溯源 | 答案可点击回原文片段（带引用高亮） | 有但较弱 |
| 编排 | 有 Agent / 工作流（后来补齐） | 强项 |
| 适合 | 合同、论文、财报、手册等「文档很脏」的知识库 | 通用聊天 / Agent / 流程应用 |

> 结论：**文档复杂、要求可溯源 → RAGFlow；要各种应用形态与编排 → Dify**。两者常被同时部署。

## 核心技术

- **DeepDoc**：自研文档解析，做版面检测（OCR / 布局 / 表格结构识别 / TSRO），把 PDF 还原成带结构的语义块，而不是粗暴按字数切。
- **可解释分块**：每个 chunk 带位置与可视化，人工可在界面上干预合并/拆分。
- **混合检索**：向量相似 + 关键词（BM25 / Elasticsearch / Infinity）+ 重排（rerank），支持多路召回与权重。
- **引用溯源**：生成答案附 chunk 引用，点击跳回原文，降低幻觉风险。
- **GraphRAG / 知识图谱**（新版本）：实体关系抽取、社区摘要，支持跨文档多跳问答。
- **Agent / 工作流**：内置 Agent 编排、工具调用、MCP，可与 Dify/LangGraph 互补。

## 栈组成

```
WebUI (React) ─ API (Python) ─ 文档解析 DeepDoc / OCR
                             ─ Embedding / Rerank 模型（TEI / Xinference / Ollama / vLLM）
                             ─ 检索：Elasticsearch 或 Infinity（向量+全文）+ MySQL + Redis + MinIO
                             ─ LLM：任意 OpenAI 兼容 provider
```
官方 `docker compose -f docker/docker-compose.yml up -d`（镜像较大，注意磁盘与内存 ≥16GB）。

## 使用流程

1. 建知识库 → 选解析策略（General / Q&A / Manual / Table / Paper / Book / Laws…）与 embedding 模型。
2. 上传文档 → 解析 → 查看/修正分块 → 建索引。
3. 建聊天助手 → 挂知识库 → 调 prompt、相似度阈值、top_k、rerank、是否带引用。
4. 用 API / 嵌入 iframe 接入业务；或用 Workflow 编排更复杂流程。

## 配套开源项目（同一团队）

| 项目 | 说明 | 仓库 |
| --- | --- | --- |
| Infinity | AI 原生数据库（向量 + 全文 + 结构化融合），可作 RAGFlow 检索后端 | [infiniflow/infinity](https://github.com/infiniflow/infinity) |
| Infinity / MinerU 生态 | 文档解析与检索 | [opendatalab/MinerU](https://github.com/opendatalab/MinerU) |

## 注意

- 首次部署组件多（ES/Infinity、MySQL、Redis、MinIO），资源需求高于 AnythingLLM 等轻量方案。
- 解析大模型/表格会明显耗时，可按需切换解析策略。
- 中文与扫描件效果好，但复杂公式/手写体仍需专门 OCR（PaddleOCR / MinerU）。
- 检索质量最终取决于 embedding + 切分 + rerank 组合，用 RAGAS / DeepEval 做回归评测（见 [13](../13-LLMOps评测可观测与安全.md)）。

## 关联

- [08-RAG检索与向量数据库](../08-RAG检索与向量数据库.md) · [11-应用平台与前端](../11-应用平台与前端.md)
- [projects/Dify.md](Dify.md) · [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md)
