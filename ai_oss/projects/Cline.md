# Cline

https://cline.bot/ · https://github.com/cline/cline

一句话：**VS Code 里最流行的开源自主编码 Agent**（Apache-2.0），把「规划 → 改文件 → 跑命令 → 用浏览器」做成逐步可审批的循环，模型无关（BYOK / 本地模型）。

## 工作方式

```
用户给任务
  → Cline 规划并要求确认 Plan
  → 逐步执行：读文件 / 编辑（diff 形式，需批准）/ 终端命令（需批准）/ 浏览器（截图、点击、看控制台）
  → 观察结果（报错、测试输出）→ 自我修正
  → 每步一个 Checkpoint，可随时回退/恢复
```

- **Human-in-the-loop 是默认**：每个文件改动和 shell 命令都要点「Approve」，也可开 Auto-approve（按风险项细分）。
- **Checkpoint**：基于 git 影子仓库做快照，可对比/回滚到任意一步，避免 Agent 改崩项目。
- **MCP 原生支持**：可自己「造工具」——让 Cline 编写并接入 MCP Server 扩展能力（见 [07](../07-MCP与工具协议生态.md)）。
- **上下文与成本可见**：实时显示 token 用量、上下文占用、API 花费。
- **BYOK / 本地**：OpenAI、Anthropic、Gemini、OpenRouter、Ollama、LM Studio、vLLM、LiteLLM 等；不锁定厂商。

## 生态分支（重要）

| 项目 | 关系 |
| --- | --- |
| **Roo Code** | Cline 的分支，加多模式（architect/code/debug/orchestrator）、自定义角色、skills、checkpoint |
| **Kilo Code** | Cline/Roo 生态衍生，VS Code + JetBrains + CLI + Desktop，500+ 模型 |
| **Cline CLI** | 把同一 Agent 搬到终端（见 [09](../09-AI编程-CLI-Agent.md)） |
| Continue | 另一个独立流派：配置驱动、IDE + CLI 双形态 |

## 与其他方案取舍

| 需求 | 推荐 |
| --- | --- |
| IDE 内、要逐步审批、要浏览器验证 | **Cline / Roo Code / Kilo Code** |
| 终端、强 git、人主导 | Aider（[Aider.md](Aider.md)） |
| 完全自主、沙箱、跑榜单 | OpenHands（[OpenHands.md](OpenHands.md)） |
| 多模型自由 + 终端 TUI | OpenCode / Crush / Codex CLI / Gemini CLI |
| 配置可移植 / 团队标准化 | Continue |
| 并行多个 Agent | vibe-kanban / Claude Squad / mux |

## 实践要点

- 用 `AGENTS.md`（或 `.clinerules` / `.roo/rules`）写清项目约定、构建/测试命令、禁用目录。
- 开 Auto-approve 前先限制只读命令白名单，别让 Agent 直接 `rm` / `git push`。
- 本地模型（Qwen3-Coder + Ollama/vLLM）可零费用运行，但自主多步对模型能力要求高于 Aider 的单步 edit。
- 大任务拆小：每轮给明确验收条件（跑哪个测试），避免长循环烧 token。
- 企业版提供 SSO / 审计 / 分析；核心扩展 Apache-2.0 可自托管。

## 关联

- [10-AI编程-IDE与编辑器](../10-AI编程-IDE与编辑器.md) · [09-AI编程-CLI-Agent](../09-AI编程-CLI-Agent.md)
- [07-MCP与工具协议生态](../07-MCP与工具协议生态.md) · [04-本地运行与量化](../04-本地运行与量化.md)
- [projects/Aider.md](Aider.md) · [projects/OpenHands.md](OpenHands.md) · `../../ai/continue.md`
