# 08 RAG、检索与向量数据库（截至 2026.11）

> 「不满足于聊天，要让模型读懂自己的文档」。2026 年 RAG 已是落地主力：Dify / RAGFlow / FastGPT / AnythingLLM 等平台 + Qdrant / Milvus / pgvector 等向量库 + Docling / Unstructured 等文档解析。

## 向量数据库 / 检索引擎

| 项目 | 定位 / 简介 | 许可证 / 技术栈 | 仓库 |
| --- | --- | --- | --- |
| Milvus | 云原生向量数据库，企业级最成熟，十亿级规模 | Apache-2.0 · Go/C++ | [milvus-io/milvus](https://github.com/milvus-io/milvus) |
| Zilliz Cloud | Milvus 商业托管（参照） | 商业 | [zilliz.com](https://zilliz.com) |
| Qdrant | Rust 实现，性能强、payload 过滤 / 混合检索 / 快照，生产 RAG 热门 | Apache-2.0 · Rust | [qdrant/qdrant](https://github.com/qdrant/qdrant) |
| Chroma | 开发最友好、嵌入式优先，原型首选 | Apache-2.0 · Rust/Python | [chroma-core/chroma](https://github.com/chroma-core/chroma) |
| Weaviate | GraphQL 优先、模块化向量化、多模态与混合检索 | BSD-3-Clause · Go | [weaviate/weaviate](https://github.com/weaviate/weaviate) |
| pgvector | PostgreSQL 向量扩展，已有 PG 栈最低成本方案 | PostgreSQL · C | [pgvector/pgvector](https://github.com/pgvector/pgvector) |
| pgvectorscale / VectorChord / pgvecto.rs | PG 高性能向量索引扩展 | Apache-2.0 / AGPL · Rust/C | [timescale/pgvectorscale](https://github.com/timescale/pgvectorscale) · [tensorchord/VectorChord](https://github.com/tensorchord/VectorChord) |
| LanceDB | 嵌入式多模态向量库（Lance 列式格式），无服务 | Apache-2.0 · Rust | [lancedb/lancedb](https://github.com/lancedb/lancedb) |
| FAISS | Meta 向量相似度检索库（基石，非 DB） | MIT · C++/Python | [facebookresearch/faiss](https://github.com/facebookresearch/faiss) |
| Annoy / HNSWlib / ScaNN | 经典 ANN 索引库 | Apache-2.0 / MIT | [spotify/annoy](https://github.com/spotify/annoy) · [nmslib/hnswlib](https://github.com/nmslib/hnswlib) · [google-research/google-research/scann](https://github.com/google-research/google-research) |
| Vespa | Yahoo/Verizon 大数据检索 + 向量 + 排序一体 | Apache-2.0 · Java/C++ | [vespa-engine/vespa](https://github.com/vespa-engine/vespa) |
| Elasticsearch / OpenSearch | 全文 + 向量混合检索（kNN） | Elastic License / Apache-2.0 | [elastic/elasticsearch](https://github.com/elastic/elasticsearch) · [opensearch-project/OpenSearch](https://github.com/opensearch-project/OpenSearch) |
| Typesense / Meilisearch | 轻量搜索，带向量能力 | GPL-3.0 / MIT | [typesense/typesense](https://github.com/typesense/typesense) · [meilisearch/meilisearch](https://github.com/meilisearch/meilisearch) |
| Infinity | 国产 AI 原生数据库（向量/全文/结构化融合） | Apache-2.0 · C++ | [infiniflow/infinity](https://github.com/infiniflow/infinity) |
| Marqo | 端到端向量搜索引擎（内置 embedding） | Apache-2.0 · Python | [marqo-ai/marqo](https://github.com/marqo-ai/marqo) |
| Vald | 分布式高可用 ANN（K8s 原生） | Apache-2.0 · Go | [vdaas/vald](https://github.com/vdaas/vald) |
| Redis / RedisVL / RediSearch | 向量 + 缓存 + 会话一体 | 各异 | [redis/redis-vl-python](https://github.com/redis/redis-vl-python) |
| Turbopuffer / Pinecone / Zilliz | 商业/托管参照 | 闭源 | — |
| DuckDB VSS / sqlite-vec / usearch | 嵌入式轻量向量检索 | MIT / Apache-2.0 | [duckdb/duckdb-vss](https://github.com/duckdb/duckdb-vss) · [asg017/sqlite-vec](https://github.com/asg017/sqlite-vec) · [unum-cloud/usearch](https://github.com/unum-cloud/usearch) |
| txtai | 语义搜索 + embeddings 数据库 + 工作流 | Apache-2.0 · Python | [neuml/txtai](https://github.com/neuml/txtai) |

## RAG 引擎 / 平台

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| RAGFlow | 深度文档理解 RAG 引擎，复杂 PDF/表格解析 + 可引用溯源 + Agent | Apache-2.0 · Python | [infiniflow/ragflow](https://github.com/infiniflow/ragflow) |
| Dify | LLM 应用开发平台，可视化编排 Agent / 工作流 / 知识库 / API | Apache-2.0（有多租户与 logo 限制） · TS/Python | [langgenius/dify](https://github.com/langgenius/dify) |
| FastGPT | 中文知识库问答平台，可视化工作流，开箱即用 | 自定义开源 · TS | [labring/FastGPT](https://github.com/labring/FastGPT) |
| AnythingLLM | 一站式私有知识库（桌面 + Docker），多文档对话 | MIT · JS | [Mintplex-Labs/anything-llm](https://github.com/Mintplex-Labs/anything-llm) |
| QAnything | 网易有道，本地知识库问答 | 自定义开源 · Python | [netease-youdao/QAnything](https://github.com/netease-youdao/QAnything) |
| MaxKB | 1Panel 出品，基于 LLM 的知识库问答 / 客服 | GPL-3.0 · Python/TS | [1Panel-dev/MaxKB](https://github.com/1Panel-dev/MaxKB) |
| Bisheng / 毕昇 | 国产企业级 LLM 应用平台（文档 / 知识库 / 流程） | Apache-2.0 · Python/TS | [dataelement/Bisheng](https://github.com/dataelement/Bisheng) |
| LlamaIndex | RAG / 数据连接 / Agent Workflows 框架 | MIT · Python/TS | [run-llama/llama_index](https://github.com/run-llama/llama_index) |
| Haystack | 生产级 RAG 流水线 / 搜索 / Agent | Apache-2.0 · Python | [deepset-ai/haystack](https://github.com/deepset-ai/haystack) |
| RAGAS | RAG 专用评测框架 | Apache-2.0 · Python | [explodinggradients/ragas](https://github.com/explodinggradients/ragas) |
| Verba | Weaviate 出品的 RAG 聊天演示/应用 | BSD-3-Clause · Python | [weaviate/Verba](https://github.com/weaviate/Verba) |
| Cognita / RAG_Techniques | 模块化 RAG 平台 / 技巧教程合集 | Apache-2.0 / MIT | [truefoundry/cognita](https://github.com/truefoundry/cognita) · [NirDiamant/RAG_Techniques](https://github.com/NirDiamant/RAG_Techniques) |
| GraphRAG | 微软图谱增强 RAG（实体/社区摘要） | MIT · Python | [microsoft/graphrag](https://github.com/microsoft/graphrag) |
| LightRAG / nano-graphrag / Graphiti | 轻量 GraphRAG / 时序知识图谱 | MIT/Apache-2.0 · Python | [HKUDS/LightRAG](https://github.com/HKUDS/LightRAG) · [getzep/graphiti](https://github.com/getzep/graphiti) |
| R2R / SciPhi | 生产级 RAG 引擎（含知识图谱、Agentic 检索） | MIT · Python | [SciPhi-AI/R2R](https://github.com/SciPhi-AI/R2R) |
| Onyx / Danswer | 企业内联网搜索 + 问答（多连接器） | MIT · Python | [onyx-dot-app/onyx](https://github.com/onyx-dot-app/onyx) |
| Khoj | 个人 AI 知识助手（本地/自托管） | AGPL-3.0 · Python | [khoj-ai/khoj](https://github.com/khoj-ai/khoj) |
| Open WebUI（RAG 部分） | 上传文档 + 检索 + Web 搜索 | BSD-3-Clause | [open-webui/open-webui](https://github.com/open-webui/open-webui) |
| Coze Studio / Coze Loop | 字节开源 Agent 开发平台与评测（2025 开源） | Apache-2.0 · Go/TS | [coze-dev/coze-studio](https://github.com/coze-dev/coze-studio) |

## Embedding / Rerank 模型与服务

| 项目 | 定位 | 链接 |
| --- | --- | --- |
| Sentence Transformers | Embedding 训练/推理事实标准 | [huggingface/sentence-transformers](https://github.com/huggingface/sentence-transformers) |
| BGE / BGE-M3 / BGE-Reranker | 智源，中英混合检索与重排标杆 | [FlagOpen/FlagEmbedding](https://github.com/FlagOpen/FlagEmbedding) |
| Qwen3-Embedding / Reranker | 阿里，多语种 SOTA | [QwenLM](https://github.com/QwenLM) |
| Jina Embeddings / jina-reranker | 长上下文多语种 | [jina-ai](https://github.com/jina-ai) |
| Nomic Embed / nomic-embed-text | 开源可复现 | [nomic-ai/nomic](https://github.com/nomic-ai/nomic) |
| GTE / GTE-Qwen | 阿里达摩 | [Alibaba-NLP/gte](https://github.com/Alibaba-NLP/gte) |
| FastEmbed | Qdrant 轻量 ONNX embedding | [qdrant/fastembed](https://github.com/qdrant/fastembed) |
| Text Embeddings Inference (TEI) | HF 高性能 embedding/rerank 服务 | [huggingface/text-embeddings-inference](https://github.com/huggingface/text-embeddings-inference) |
| Infinity | 高吞吐 embedding / rerank 服务 | [michaelfeil/infinity](https://github.com/michaelfeil/infinity) |
| MTEB / C-MTEB | Embedding 评测榜单 | [embeddings-benchmark/mteb](https://github.com/embeddings-benchmark/mteb) |

## 文档解析 / OCR / 切分

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| Docling | IBM，PDF/DOCX/PPTX → 结构化（表格/阅读顺序），RAG 首选 | MIT | [docling-project/docling](https://github.com/docling-project/docling) |
| Unstructured | 非结构化文档抽取（多格式 → 元素） | Apache-2.0 | [Unstructured-IO/unstructured](https://github.com/Unstructured-IO/unstructured) |
| PyMuPDF | PDF 解析基础库 | AGPL / 商业双许可 | [pymupdf/PyMuPDF](https://github.com/pymupdf/PyMuPDF) |
| MarkItDown | 微软，各类文件 → Markdown（喂 LLM） | MIT | [microsoft/markitdown](https://github.com/microsoft/markitdown) |
| MinerU / Magic-PDF | 上海 AI Lab，高质量 PDF → Markdown/JSON（中文/公式/表格强） | AGPL-3.0 | [opendatalab/MinerU](https://github.com/opendatalab/MinerU) |
| PaddleOCR | 百度，多语种 OCR 与文档版面 | Apache-2.0 | [PaddlePaddle/PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR) |
| Tesseract | 经典 OCR 引擎 | Apache-2.0 | [tesseract-ocr/tesseract](https://github.com/tesseract-ocr/tesseract) |
| OCRmyPDF | 给扫描 PDF 加 OCR 文本层 | MPL-2.0 | [ocrmypdf/OCRmyPDF](https://github.com/ocrmypdf/OCRmyPDF) |
| GROBID | 学术文献结构化抽取 | Apache-2.0 | [grobidOrg/grobid](https://github.com/grobidOrg/grobid) |
| Apache Tika | 通用文档内容与元数据抽取 | Apache-2.0 | [apache/tika](https://github.com/apache/tika) |
| Chonkie / semantic-chunkers | 轻量 / 语义切分库 | MIT / Apache-2.0 | [chonkie-inc/chonkie](https://github.com/chonkie-inc/chonkie) |
| Crawl4AI | 面向 LLM 的爬虫，直接输出 Markdown / JSON | Apache-2.0 | [unclecode/crawl4ai](https://github.com/unclecode/crawl4ai) |
| Firecrawl | 网页 → LLM-ready Markdown（有开源核心） | AGPL-3.0（核心） | [mendableai/firecrawl](https://github.com/mendableai/firecrawl) |
| Jina Reader | URL → 干净文本（r.jina.ai） | 服务 / 部分开源 | [jina-ai/reader](https://github.com/jina-ai/reader) |
| trafilatura | 网页正文抽取 | GPLv3+ | [adbar/trafilatura](https://github.com/adbar/trafilatura) |

## RAG 演进关键词（2026）

- **Naive RAG → Advanced RAG → Modular RAG**：查询改写、HyDE、多路召回、混合检索（BM25 + 向量）、重排（Rerank）、上下文压缩、Self-RAG / Corrective RAG。
- **GraphRAG / 知识图谱**：实体关系、社区摘要、时序图谱（Graphiti）。
- **Agentic RAG**：把检索当工具，Agent 自主决定何时/检索什么（LangGraph / LlamaIndex Workflows）。
- **长上下文 vs RAG**：百万 token 上下文不替代 RAG（成本、可溯源、权限）。
- **评测**：RAGAS / DeepEval / TruLens / Arize Phoenix（见 [13](13-LLMOps评测可观测与安全.md)）。

关联：[11-应用平台与前端](11-应用平台与前端.md) · [13-LLMOps评测可观测与安全](13-LLMOps评测可观测与安全.md) · [projects/RAGFlow.md](projects/RAGFlow.md) · [projects/Dify.md](projects/Dify.md) · `../db/milvus.md` · `../大模型/LlamaIndex.md`
