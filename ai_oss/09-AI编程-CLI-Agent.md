# 09 AI 编程 · 终端 CLI Agent（截至 2026.11）

> 运行在终端、能读写仓库、执行命令、跑测试、提交的「AI 结对程序员」。2026 年该品类爆发（80+ 项目），下表按「主力开源 → 厂商官方 → 国产/特色 → 新兴观察」组织，尽量收全。参考清单：[awesome-cli-coding-agents](https://github.com/yunwei37/awesome-cli-coding-agents) · [bradAGI/awesome-cli-coding-agents](https://github.com/bradAGI/awesome-cli-coding-agents) · [awesome-coding-agent-tech](https://github.com/zjsxply/awesome-coding-agent-tech)。

## 主流开源 CLI Agent（建议优先了解）

| 项目 | 组织 | 许可证 / 技术栈 | 定位 | 仓库 |
| --- | --- | --- | --- | --- |
| Aider | Aider-AI | Apache-2.0 · Python | 终端结对编程标杆，git diff/patch 编辑、repo map、强 git 工作流、BYOK | [Aider-AI/aider](https://github.com/Aider-AI/aider) |
| OpenHands（原 OpenDevin） | All Hands AI | MIT（核心） · Python/TS | 自主软件开发 Agent 平台，CLI + Web + SDK，SWE-bench 主流基线 | [All-Hands-AI/OpenHands](https://github.com/All-Hands-AI/OpenHands) |
| Cline | Cline | Apache-2.0 · TS | 模型无关自主 Agent：规划、改文件、终端、浏览器；有 CLI 版 | [cline/cline](https://github.com/cline/cline) |
| Continue | Continue | Apache-2.0 · TS/Rust | 开源 IDE 扩展 + CLI，YAML 配置可移植，本地/隐私优先 | [continuedev/continue](https://github.com/continuedev/continue) |
| OpenCode | anomalyco / opencode.ai | MIT · Go/TS | 终端原生 Agent，75+ provider、LSP、隐私优先，2026 热门 | [anomalyco/opencode](https://github.com/anomalyco/opencode) |
| Goose | Block（原 Square） | Apache-2.0 · Rust | 本地可扩展 Agent，执行/编辑/测试，MCP 扩展，桌面 + CLI | [block/goose](https://github.com/block/goose) |
| Gemini CLI | Google | Apache-2.0 · TS | Google 官方终端 Agent，Gemini 驱动，仓库操作与研究 | [google-gemini/gemini-cli](https://github.com/google-gemini/gemini-cli) |
| Codex CLI | OpenAI | Apache-2.0 · Rust | OpenAI 本地编码 Agent，TUI + 工具执行 + 云任务 | [openai/codex](https://github.com/openai/codex) |
| Qwen Code | 阿里 | Apache-2.0 · TS | Qwen Coder 官方 CLI Agent | [QwenLM/qwen-code](https://github.com/QwenLM/qwen-code) |
| Crush | Charmbracelet | MIT · Go | 高颜值终端 TUI，多 provider、LSP 感知 | [charmbracelet/crush](https://github.com/charmbracelet/crush) |
| Roo Code | Roo Code Inc | Apache-2.0 · TS | 多模式（architect/code/debug/orchestrator）+ skills + checkpoint，含 CLI | [RooCodeInc/Roo-Code](https://github.com/RooCodeInc/Roo-Code) |
| Kilo Code | Kilo Org | Apache-2.0（插件）/ MIT（CLI） | 全平台 Agent（VS Code / JetBrains / CLI），500+ 模型、编排模式 | [Kilo-Org/kilocode](https://github.com/Kilo-Org/kilocode) |
| Open Interpreter | OpenInterpreter | AGPL-3.0 · Python | 让 LLM 在本机执行代码 / 操作 | [OpenInterpreter/open-interpreter](https://github.com/OpenInterpreter/open-interpreter) |
| Kimi CLI / Kimi Code | 月之暗面 | 开源 · Python | Kimi K2 官方终端编程 Agent | [MoonshotAI/kimi-cli](https://github.com/MoonshotAI/kimi-cli) |
| Mistral Vibe | Mistral AI | Apache-2.0 · Python/TS | Mistral 官方终端 Agent | [mistralai/mistral-vibe](https://github.com/mistralai/mistral-vibe) |
| SWE-agent | SWE-bench / 普林斯顿 | MIT · Python | 解决真实 GitHub issue / PR 的 Agent（研究基线） | [SWE-agent/SWE-agent](https://github.com/SWE-agent/SWE-agent) |
| Pi / pi-mono | badlogic | MIT · TS/Rust | 极简可改造终端 harness，统一 LLM API + TUI + skills + MCP | [badlogic/pi-mono](https://github.com/badlogic/pi-mono) |
| gptme | gptme | MIT · Python | 终端个人 Agent，代码/文件/shell 执行 | [gptme/gptme](https://github.com/gptme/gptme) |
| Plandex | Plandex AI | MIT · Go | 面向大型任务 / 长上下文的终端 Agent，带 plan/diff 审批 | [plandex-ai/plandex](https://github.com/plandex-ai/plandex) |
| Amazon Q Developer CLI | AWS | Apache-2.0 · Rust | AWS 官方终端 Agent | [aws/amazon-q-developer-cli](https://github.com/aws/amazon-q-developer-cli) |
| Trae Agent | 字节 | Apache-2.0 · Python | 字节开源的 SWE Agent | [bytedance/trae-agent](https://github.com/bytedance/trae-agent) |
| AutoCodeRover | 新国立 | 开源 · Python | 基于代码搜索/结构定位的自动修 bug | [AutoCodeRoverSG/auto-code-rover](https://github.com/AutoCodeRoverSG/auto-code-rover) |
| Agentless | OpenAutoCoder | MIT · Python | 无 Agent 的分层自动修 bug（极简 SWE 方案） | [OpenAutoCoder/Agentless](https://github.com/OpenAutoCoder/Agentless) |
| SWE-smith / SWE-Gym | 社区 | MIT | 代码 Agent 训练数据/环境 | [SWE-bench/SWE-smith](https://github.com/SWE-bench/SWE-smith) |
| OpenHands CLI / OpenHands-CLI | All Hands AI | MIT | 轻量纯 CLI 包 | [OpenHands/OpenHands-CLI](https://github.com/OpenHands/OpenHands-CLI) |
| Letta Code | Letta | Apache-2.0 · TS/Python | 记忆优先的长生命周期编码 Agent | [letta-ai/letta-code](https://github.com/letta-ai/letta-code) |
| ForgeCode / forge | antinomyhq | 开源 · Rust | 终端 Agent | [antinomyhq/forge](https://github.com/antinomyhq/forge) |
| Codebuff | CodebuffAI | 开源 · TS |  codebase-aware 终端 Agent | [CodebuffAI/codebuff](https://github.com/CodebuffAI/codebuff) |
| Kode CLI | shareAI-lab | 开源 · TS | 国产终端 Agent CLI | [shareAI-lab/Kode-cli](https://github.com/shareAI-lab/Kode-cli) |
| Mux | Coder | Apache-2.0 · Go/TS | 并行编码 Agent + 隔离 worktree | [coder/mux](https://github.com/coder/mux) |
| Grok Build / Grok CLI | xAI / 社区 | Apache-2.0 | xAI 编码 harness / 社区 CLI | [superagent-ai/grok-cli](https://github.com/superagent-ai/grok-cli) |
| Deep Agents Code | LangChain | MIT · Python | 基于 Deep Agents SDK 的官方终端编码 Agent（子 Agent / HITL） | [langchain-ai/deepagents](https://github.com/langchain-ai/deepagents) |
| Smol Developer | smol-ai | MIT · Python | 从零生成整个代码库的早期实验 | [smol-ai/developer](https://github.com/smol-ai/developer) |
| Devon | entropy-research | 开源 | 早期开源自主开发 Agent | [entropy-research/Devon](https://github.com/entropy-research/Devon) |
| RA.Aid | ai-christianson | Apache-2.0 · Python | 单命令自主开发/研究 Agent | [ai-christianson/RA.Aid](https://github.com/ai-christianson/RA.Aid) |
| Open Codex / claude-code 克隆 | 社区 | MIT | 轻量 Codex / Claude Code 复刻 | [ymichael/open-codex](https://github.com/ymichael/open-codex) |
| Codel | semanser | MIT · Go/TS | 容器化自主开发 Agent | [semanser/codel](https://github.com/semanser/codel) |
| Neovate Code | neovateai | 开源 | 国产终端编码 Agent | [neovateai/neovate-code](https://github.com/neovateai/neovate-code) |
| Dexto | truffle-ai | 开源 | 可组合 Agent 运行时 | [truffle-ai/dexto](https://github.com/truffle-ai/dexto) |
| g3 | dhanji | 开源 · Rust | 极简终端 Agent | [dhanji/g3](https://github.com/dhanji/g3) |
| Every Code | just-every | 开源 | 多模型编排终端 Agent | [just-every/code](https://github.com/just-every/code) |
| Free Code | paoloanzn | 开源 | 开源 Claude Code 替代 | [paoloanzn/free-code](https://github.com/paoloanzn/free-code) |
| OH-MY-PI / oh-my-pi | can1357 | 开源 | Pi 生态增强 harness | [can1357/oh-my-pi](https://github.com/can1357/oh-my-pi) |
| Claude Engineer / CLAII / Claurst | 社区 | 开源 | Claude Code 风格自主 Agent 实验 | [Doriandarko/claude-engineer](https://github.com/Doriandarko/claude-engineer) · [agencyswarm/CLAII](https://github.com/agencyswarm/CLAII) |
| openHarness / claw-code-agent | 社区 | 开源 | Agent harness 复刻 / 实验 | [zhijiewong/openharness](https://github.com/zhijiewong/openharness) · [HarnessLab/claw-code-agent](https://github.com/HarnessLab/claw-code-agent) |
| CodeMachine-CLI / Codewhale / jcode / Reasonix / Crush | 社区 | MIT | Rust/Go 单二进制、低占用、长跑型终端 Agent（2026 新品类） | [moazbuilds/CodeMachine-CLI](https://github.com/moazbuilds/CodeMachine-CLI) |
| Groq Code CLI / Prime Agent / OH-MY-PI | 社区 | MIT | 特定 provider / 自改进型 Agent | [build-with-groq/groq-code-cli](https://github.com/build-with-groq/groq-code-cli) |

## 厂商官方 / 闭源 CLI（作参照）

| 项目 | 厂商 | 开源情况 | 仓库 / 链接 |
| --- | --- | --- | --- |
| Claude Code | Anthropic | 闭源（仅文档/issue 仓库） | [anthropics/claude-code](https://github.com/anthropics/claude-code) |
| GitHub Copilot CLI | GitHub | 闭源 | [github/copilot-cli](https://github.com/github/copilot-cli) |
| Droid | Factory AI | 闭源 | [Factory-AI/factory](https://github.com/Factory-AI/factory) |
| Amp | Amp Inc | 闭源 | [ampcode.com](https://ampcode.com) |
| Junie | JetBrains | 闭源 | [jetbrains.com/junie](https://www.jetbrains.com/junie/) |
| Kiro CLI | AWS | 文档开源 | [kirodotdev/Kiro](https://github.com/kirodotdev/Kiro) |
| Warp / Agentic terminal | Warp | 闭源 | [warpdotdev/Warp](https://github.com/warpdotdev/Warp) |
| Augment / Auggie | Augment Code | 文档开源 | [augmentcode/auggie](https://github.com/augmentcode/auggie) |
| Antigravity | Google | 闭源 | — |
| CodeBuddy（腾讯云） | 腾讯 | 闭源 | `../ai/codebuddy.md` |
| Trae（字节） | 字节 | 闭源 IDE，Agent 开源 | `../ai/trae.md` |
| 通义灵码 / Lingma | 阿里 | 闭源 IDE 插件，Qwen Code 开源 | — |
| MarsCode / 豆包 | 字节 | 闭源 | `../大模型/豆包MarsCode.md` |

## OpenClaw / Claw 生态（2026 新兴，观察）

| 项目 | 说明 | 仓库 |
| --- | --- | --- |
| OpenClaw | 开源个人 AI 助理 / Agent 运行时 | [openclaw/openclaw](https://github.com/openclaw/openclaw) |
| Claw Code | 基于 Claude Code 架构的 Python/Rust 重写（2026 热度极高，核实后再用） | [ultraworkers/claw-code](https://github.com/ultraworkers/claw-code) |
| nanobot / NanoClaw / PicoClaw / ZeroClaw | 轻量 / 端侧 / 嵌入式 Claw 变体 | [HKUDS/nanobot](https://github.com/HKUDS/nanobot) · [gavrielc/nanoclaw](https://github.com/gavrielc/nanoclaw) · [sipeed/picoclaw](https://github.com/sipeed/picoclaw) · [zeroclaw-labs/zeroclaw](https://github.com/zeroclaw-labs/zeroclaw) |
| IronClaw / NullClaw / Clawith / Moltis / claw0 | 安全沙箱 / 多平台 / 轻量衍生 | [nearai/ironclaw](https://github.com/nearai/ironclaw) · [dataelement/Clawith](https://github.com/dataelement/Clawith) |
| GitClaw / LionClaw / Coro Code / Crab Code / QQCode | 社区衍生 | [open-gitagent/gitclaw](https://github.com/open-gitagent/gitclaw) |

## Harness / 会话管理 / 并行运行

| 项目 | 定位 | 仓库 |
| --- | --- | --- |
| vibe-kanban | 看板式管理多个编码 Agent | [BloopAI/vibe-kanban](https://github.com/BloopAI/vibe-kanban) |
| Claude Squad | 多 Claude Code 会话终端管理 | [smtg-ai/claude-squad](https://github.com/smtg-ai/claude-squad) |
| cmux / Superset / Emdash / Crystal / agent-deck | 并行 Agent 会话 / worktree GUI | [manaflow-ai/cmux](https://github.com/manaflow-ai/cmux) · [superset-sh/superset](https://github.com/superset-sh/superset) · [generalaction/emdash](https://github.com/generalaction/emdash) · [stravu/crystal](https://github.com/stravu/crystal) |
| mux | 并行 Agent + 隔离 worktree | [coder/mux](https://github.com/coder/mux) |
| CLI Agent Orchestrator (CAO) | AWS Labs CLI Agent 编排 | [awslabs/cli-agent-orchestrator](https://github.com/awslabs/cli-agent-orchestrator) |
| Catnip / ntm / vibe-tree / amux / AgentPipe | 会话/终端编排工具 | [wandb/catnip](https://github.com/wandb/catnip) · [Dicklesworthstone/ntm](https://github.com/Dicklesworthstone/ntm) |
| claude-code-router | Claude Code 多模型路由代理 | [musistudio/claude-code-router](https://github.com/musistudio/claude-code-router) |
| agent-browser / NemoClaw / brood-box | Agent 浏览器 / 安全沙箱运行时 | [vercel-labs/agent-browser](https://github.com/vercel-labs/agent-browser) · [NVIDIA/NemoClaw](https://github.com/NVIDIA/NemoClaw) · [stacklok/brood-box](https://github.com/stacklok/brood-box) |
| claude-flow / ruflo | 多 Agent swarm + 记忆 | [ruvnet/claude-flow](https://github.com/ruvnet/claude-flow) |
| gastown / ralph-orchestrator / ralph-tui / loom / AgentsMesh | 自主循环 / 长跑编排 | [steveyegge/gastown](https://github.com/steveyegge/gastown) · [mikeyobrien/ralph-orchestrator](https://github.com/mikeyobrien/ralph-orchestrator) · [ghuntley/loom](https://github.com/ghuntley/loom) |
| Toad / CodexMonitor / Parallel Code / supacode / jean | 监控 / 并行任务面板 | [batrachianai/toad](https://github.com/batrachianai/toad) |
| AGENTS.md / Skills | 给 Agent 的仓库约定与技能包（事实标准） | [agents.md](https://agents.md) · [anthropics/skills](https://github.com/anthropics/skills) |

## 评测基准（衡量编码 Agent）

| 项目 | 说明 | 仓库 |
| --- | --- | --- |
| SWE-bench / SWE-bench Verified / Pro | 真实 GitHub issue 修复 | [SWE-bench/SWE-bench](https://github.com/SWE-bench/SWE-bench) |
| SWE-bench Multilingual / Multimodal | 多语言 / 多模态扩展 | [SWE-bench](https://github.com/SWE-bench) |
| Terminal-Bench / Terminal-Bench 2.x | 终端长程任务 | [laude-institute/terminal-bench](https://github.com/laude-institute/terminal-bench) |
| SWE-smith / SWE-Gym / SWE-Rebench | 训练环境与数据 | [SWE-bench/SWE-smith](https://github.com/SWE-bench/SWE-smith) |
| LiveCodeBench / CodeContests / Aider Polyglot | 代码生成 / 多语言编辑 | [LiveCodeBench/LiveCodeBench](https://github.com/LiveCodeBench/LiveCodeBench) |
| Harbor / Inspect AI | 容器化 Agent 评测 harness | [harbor-framework/harbor](https://github.com/harbor-framework/harbor) · [UKGovernmentBEIS/inspect_ai](https://github.com/UKGovernmentBEIS/inspect_ai) |

## 选型速查

| 需求 | 推荐 |
| --- | --- |
| 终端结对编程 / 强 git 工作流 | Aider |
| 完全自主开发 / 研究 | OpenHands、SWE-agent |
| 多模型 BYOK + 不锁定厂商 | OpenCode、Continue、Kilo Code、Cline |
| 终端 TUI 体验 | Crush、Codex CLI、Gemini CLI |
| 国产模型专属 | Qwen Code、Kimi CLI、Trae Agent |
| 本地离线零费用 | Ollama / llama.cpp + Aider / Continue / Cline |
| 并行多个 Agent 干活 | vibe-kanban、Claude Squad、mux、Superset |

> 注意：CLI Agent 生态 2026 年项目淘汰极快，Star 数与「最快破 10 万 star」等宣传多为短期现象；落地前核实最近提交、许可证（尤其 SUL / PolyForm / 自定义）与活跃度。

关联：[10-AI编程-IDE与编辑器](10-AI编程-IDE与编辑器.md) · [06-多智能体与自主智能体](06-多智能体与自主智能体.md) · [14-开发框架与生态库](14-开发框架与生态库.md) · [projects/Aider.md](projects/Aider.md) · [projects/OpenHands.md](projects/OpenHands.md) · [projects/Cline.md](projects/Cline.md) · `../ai/codex.md` · `../ai/continue.md` · `../ai/OpenCode.md`
