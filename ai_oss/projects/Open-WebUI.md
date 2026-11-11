# Open WebUI

https://openwebui.com/ · https://github.com/open-webui/open-webui

一句话：**自托管 ChatGPT 界面的事实标准**：接 Ollama / 任意 OpenAI 兼容后端，带多用户、RAG、Web 搜索、工具与 Pipelines 插件，BSD-3-Clause。

## 定位

```
[浏览器] ←→ Open WebUI (Svelte 前端 + Python/FastAPI 后端)
                ├─ Ollama（本地模型，默认）
                ├─ OpenAI 兼容 API：vLLM / SGLang / LM Studio / LiteLLM / One API / 商业 API
                ├─ 知识库（RAG）：上传文档 → embedding → 检索
                ├─ Web 搜索（SearXNG / Brave / Tavily / Google PSE…）
                ├─ 工具 / 函数 / MCP（经 mcpo / Pipelines）
                └─ SQLite / Postgres + 向量库（Chroma / pgvector / Milvus / Qdrant…）
```
它解决的是「模型服务有了，但没有好用的团队界面」这一层。

## 核心特性

| 特性 | 说明 |
| --- | --- |
| 多模型 / 多用户 | 一个界面切换所有后端模型；用户/组/权限、LDAP/OAuth/SSO |
| 对话与 Prompt | 多会话、模型参数面板、系统提示词、自定义 Preset / Model（含头像与能力标签） |
| RAG | 上传 PDF/DOC/TXT/网页 → 切分 + embedding + 检索；可配 rerank、混合检索 |
| Web 搜索 | 联网检索并把结果注入上下文 |
| 工具与函数 | 用 Python 写「Tools / Functions」扩展；社区大量插件 |
| **Pipelines** | 独立中间件框架，做预处理/后处理、过滤、路由、接任意 provider |
| MCP 支持 | 经 `mcpo`（MCP-to-OpenAPI 代理）接入 MCP Server |
| 语音 / 图像 | 语音输入（Whisper / Web API）、图像生成（ComfyUI / AUTOMATIC1111 / DALL·E） |
| 可观测 | 可接 Langfuse / OTel 记录用量 |
| 部署 | Docker / pip / K8s Helm，`docker run -p 3000:8080 -v open-webui:/app/backend/data ...` |

## 一键部署

```bash
docker run -d -p 3000:8080 \
  -e OLLAMA_BASE_URL=http://host.docker.internal:11434 \
  -v open-webui:/app/backend/data --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
# 浏览器 http://localhost:3000，首个注册用户为管理员
```

与 Ollama 一起：`docker compose`（官方 compose 文件把 ollama + open-webui 一起拉起）。

## 常见组合

| 组合 | 用途 |
| --- | --- |
| **Ollama + Open WebUI** | 最流行的自托管聊天栈 |
| vLLM / SGLang + LiteLLM + Open WebUI | 单机多卡「小生产」 |
| Open WebUI + RAG 文档 | 团队私有知识库问答 |
| Open WebUI + Pipelines + Langfuse | 加过滤/审计/可观测 |
| Open WebUI + ComfyUI | 界面里直接出图 |

## 与同类对比

| 前端 | 特点 |
| --- | --- |
| **Open WebUI** | 功能最全、自托管生态最成熟、多用户/权限 |
| LibreChat | 多 provider / Agent / MCP / 代码解释器，界面更像 ChatGPT |
| Lobe Chat | 现代 UI、插件生态、部署轻 |
| Cherry Studio | 桌面客户端，多模型 + 知识库 + MCP |
| AnythingLLM | 桌面/Docker 知识库一体 |
| LM Studio / Jan / GPT4All | 个人桌面本地模型 |
| text-generation-webui / SillyTavern | 老牌 / 角色扮演 |

## 注意

- 默认第一个注册用户是管理员，公网部署务必先设好鉴权、反代、HTTPS 与 `WEBUI_SECRET_KEY`。
- 上传文档会进 embedding 服务，敏感数据注意模型/向量库都在内网。
- 版本更新快，升级前备份 `data/`（含 webui.db 与向量数据）。

## 关联

- [11-应用平台与前端](../11-应用平台与前端.md) · [04-本地运行与量化](../04-本地运行与量化.md)
- [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md)
- [projects/Ollama.md](Ollama.md) · [projects/ComfyUI.md](ComfyUI.md)
