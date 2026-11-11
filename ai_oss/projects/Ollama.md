# Ollama

https://ollama.com/ · https://github.com/ollama/ollama

一句话：**把开源大模型变成一条命令就能跑起来的本地运行时**。2026 年最普及的本地 LLM 入口，底层基于 llama.cpp（Go 封装 + 自研调度），MIT 许可。

## 核心概念

- **模型即镜像**：`ollama run qwen3` 自动从 registry 拉取量化权重（GGUF）、缓存到本地、加载进显存，体验类似 `docker run`。
- **Modelfile**：声明式定义模型（FROM 基座、PARAMETER 温度/上下文、SYSTEM 提示词、ADAPTER LoRA、TEMPLATE 对话模板），可 `ollama create` 定制并分享。
- **OpenAI 兼容 API**：默认 `http://localhost:11434/v1`，可直接被 Continue / Cline / Open WebUI / LangChain / LiteLLM 接入。
- **本地优先**：权重与推理全在本机，无数据外发；适合隐私、离线、零 API 费用场景。

## 常用命令

```bash
ollama pull qwen3:8b            # 拉模型
ollama run qwen3:8b             # 交互式对话
ollama list                     # 已下载模型
ollama ps                       # 正在运行的模型 / 显存占用
ollama serve                    # 只起服务（后台常驻）
ollama create mybot -f Modelfile
ollama push user/mybot          # 分享到 ollama.com
curl http://localhost:11434/api/chat -d '{"model":"qwen3:8b","messages":[{"role":"user","content":"hi"}]}'
```

## 技术要点

| 维度 | 说明 |
| --- | --- |
| 权重格式 | GGUF 量化（Q4_K_M、Q8_0、IQ 系列等），按需混合 CPU/GPU 卸载 |
| 底层引擎 | llama.cpp / ggml；新版本引入自研 Go 推理引擎以更好支持多模态与新架构 |
| 多模态 | 支持 Qwen3-VL、Gemma 3、Llama 4、InternVL 等 VLM（`ollama run qwen3-vl`） |
| Embedding | `ollama pull nomic-embed-text` / `bge-m3`，配合 RAG |
| 工具调用 | 支持 function calling，可被 Agent 框架当本地后端 |
| 平台 | macOS / Windows / Linux / Docker；Apple Silicon 统一内存友好 |

## 生态组合

| 组合 | 用途 |
| --- | --- |
| Ollama + Open WebUI | 最流行的自托管 ChatGPT 栈 |
| Ollama + Continue / Cline / Aider | 零成本本地 AI 编程 |
| Ollama + LiteLLM / One API | 纳入统一网关 |
| Ollama + Dify / RAGFlow / AnythingLLM | 本地知识库问答 |
| Ollama + LangChain / LlamaIndex | 应用开发调试 |

## 与同类对比

| 工具 | 定位 |
| --- | --- |
| Ollama | 最省事的本地运行时（服务化、模型库） |
| llama.cpp | 底层引擎，控制最细（线程/上下文/量化） |
| LM Studio / Jan / GPT4All | 桌面 GUI，非开发者友好（LM Studio 闭源） |
| LocalAI | 本地 OpenAI API 替代，多模态一体 |
| vLLM / SGLang | 生产高吞吐 GPU 服务，不是本地玩具 |
| MLX-LM | Apple Silicon 原生推理/微调 |

## 注意

- 量化会损失精度；生产评测请用未量化或高精度版本复核。
- 默认只监听 localhost，暴露到公网需自行加鉴权与反向代理。
- 首次加载大模型显存不足时会自动 CPU 卸载，速度骤降——按显存选量化等级（见 [04](../04-本地运行与量化.md)）。

## 关联

- [04-本地运行与量化](../04-本地运行与量化.md)
- [projects/llama.cpp.md](llama.cpp.md) · [projects/Open-WebUI.md](Open-WebUI.md)
- `../../ai/ollama.md` · `../../大模型/Ollama.md`
