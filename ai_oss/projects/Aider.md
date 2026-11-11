# Aider

https://aider.chat/ · https://github.com/Aider-AI/aider

一句话：**终端里最好用的开源 AI 结对编程工具**（Paul Gauthier 发起），以 git 为中心、人始终主导，Apache-2.0。是 BYOK + 本地模型编程的常青选择。

## 设计哲学

- **Git 是一等公民**：每次修改自动生成语义化 commit，随时 `git diff` / `git revert` / `/undo`，改动可审计可回滚。
- **Repo Map**：用 tree-sitter 解析整个仓库生成「代码地图」（类/函数签名），只把相关上下文喂给模型，让大模型理解大项目而不爆上下文。
- **Edit Format 差异化**：针对不同模型用不同编辑格式（diff / whole-file / architect / patch），并维护 **Aider Polyglot Benchmark** 评测各模型的多语言编辑能力。
- **纯终端、极简**：`cd 项目 && aider`，没有 IDE 插件负担，天然适合 SSH / 远程开发 / 脚本化。

## 常用命令与会话指令

```bash
pip install aider-install && aider-install
export OPENAI_API_KEY=...          # 或 ANTHROPIC_API_KEY / 任意 OpenAI 兼容
aider --model sonnet --files src/foo.py src/bar.py

# 本地模型（零费用）
aider --model ollama_chat/qwen3-coder:latest
aider --model openai/qwen3-coder --openai-api-base http://localhost:8000/v1
```

会话内常用斜杠命令：`/add`、`/drop`、`/run`（跑测试并把输出喂回）、`/test`、`/lint`、`/diff`、`/undo`、`/commit`、`/architect`、`/model`、`/web`、`/voice`、`/help`。

## 两种工作模式

| 模式 | 说明 |
| --- | --- |
| 普通编辑 | 直接按指令改文件（默认） |
| **Architect 模式** | 一个「架构师模型」先出方案，另一个「编辑模型」执行改动；复杂重构效果更好（`/architect`） |

## 与同类对比

| 工具 | 主导方 | 交互位置 | 强项 |
| --- | --- | --- | --- |
| **Aider** | 人 | 终端 | git 工作流、repo map、轻量、本地模型友好 |
| Cline / Roo Code / Kilo Code | Agent（可审批） | IDE | 自主多步、终端 + 浏览器 |
| OpenCode / Crush / Codex CLI | Agent | 终端 TUI | 多 provider、TUI 体验 |
| OpenHands / SWE-agent | 全自主 | 沙箱 | 自动修 issue、跑榜单 |
| Claude Code / Copilot | 混合 | 终端/IDE | 闭源商业 |

## 实践要点

- 用 `.aider.conf.yml` 固化模型、edit-format、自动 test/lint 命令。
- 把 `AGENTS.md` / `CONVENTIONS.md` 放进仓库，Aider 会读入作为约定。
- 接本地模型：Ollama / vLLM / SGLang / LM Studio 的 OpenAI 兼容端点；建议用 **coder 特化模型**（Qwen3-Coder、Devstral、DeepSeek-Coder）。
- 编辑格式不匹配是本地模型最常见的失败原因，可用 `--edit-format diff` 显式指定。
- 大改动先 `/architect`，再小步提交，避免一次性生成巨量 patch。

## 关联

- [09-AI编程-CLI-Agent](../09-AI编程-CLI-Agent.md) · [10-AI编程-IDE与编辑器](../10-AI编程-IDE与编辑器.md)
- [04-本地运行与量化](../04-本地运行与量化.md)（本地模型后端）
- [projects/OpenHands.md](OpenHands.md) · [projects/Cline.md](Cline.md) · `../../ai/continue.md`
