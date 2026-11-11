# 10 AI 编程 · IDE 插件与 AI 原生编辑器（截至 2026.11）

> 与 [09](09-AI编程-CLI-Agent.md)（终端 Agent）互补：驻留在编辑器里的补全 / Chat / Agent 模式。重点收录开源与可自托管方案。

## AI 原生编辑器（开源 / 部分开源）

| 项目 | 定位 / 简介 | 许可证 / 技术栈 | 仓库 |
| --- | --- | --- | --- |
| Zed | Rust 写的高性能编辑器，内置 Agent Panel / Edit Prediction / MCP / 协作 | GPL-3.0（编辑器）/ AGPL 部分 · Rust | [zed-industries/zed](https://github.com/zed-industries/zed) |
| Cursor | AI -first VS Code fork，事实标杆（闭源） | 闭源 · Electron/TS | [cursor.com](https://cursor.com) |
| Windsurf | Cognition 的 Agentic IDE（闭源） | 闭源 | [windsurf.com](https://windsurf.com) |
| PearAI | 开源 AI 编辑器（VS Code fork，集成 Continue/Roo） | MIT / Apache-2.0（声称） | [trypear/pearai-app](https://github.com/trypear/pearai-app) |
| Void | 开源 Cursor 替代（VS Code fork） | Apache-2.0 · TS | [voideditor/void](https://github.com/voideditor/void) |
| Trae | 字节 AI IDE（闭源，Trae Agent 开源） | 闭源 | `../ai/trae.md` |
| Kiro | AWS spec-driven IDE（文档开源） | 闭源 | [kiro.dev](https://kiro.dev) |
| Antigravity | Google agent-first IDE | 闭源 | — |
| Code - OSS / VSCodium | VS Code 开源底座（无 MS 遥测/商店） | MIT / GPL | [microsoft/vscode](https://github.com/microsoft/vscode) · [VSCodium/vscodium](https://github.com/VSCodium/vscodium) |
| Lapce / Helix | Rust 编写的轻量现代编辑器（可扩展 AI） | Apache-2.0 / MPL | [lapce/lapce](https://github.com/lapce/lapce) · [helix-editor/helix](https://github.com/helix-editor/helix) |
| Neovim + AI 插件 | 终端党：avante.nvim / codecompanion.nvim / copilot.lua / olimorris 等 | 各异 | [yetone/avante.nvim](https://github.com/yetone/avante.nvim) · [olimorris/codecompanion.nvim](https://github.com/olimorris/codecompanion.nvim) |
| Emacs + gptel / ellama | Emacs 侧 LLM 集成 | GPL | [karthink/gptel](https://github.com/karthink/gptel) · [s-kostyaev/ellama](https://github.com/s-kostyaev/ellama) |
| JetBrains AI / Junie | JetBrains 全家桶 AI（闭源） | 闭源 | — |

## 开源 IDE 扩展 / 插件

| 项目 | 定位 | 许可证 / 技术栈 | 仓库 |
| --- | --- | --- | --- |
| Continue | 最流行的开源 AI 助手，VS Code / JetBrains / CLI，YAML 配置、MCP、BYOK、本地模型 | Apache-2.0 · TS/Rust | [continuedev/continue](https://github.com/continuedev/continue) |
| Cline | VS Code 自主 Agent（改文件/终端/浏览器），带审批与 checkpoint | Apache-2.0 · TS | [cline/cline](https://github.com/cline/cline) |
| Roo Code | Cline 分支，多模式 + skills + 自定义角色 | Apache-2.0 · TS | [RooCodeInc/Roo-Code](https://github.com/RooCodeInc/Roo-Code) |
| Kilo Code | Cline/Roo 生态衍生，VS Code + JetBrains + CLI，500+ 模型 | Apache-2.0 / MIT | [Kilo-Org/kilocode](https://github.com/Kilo-Org/kilocode) |
| GitHub Copilot | 补全 / Chat / Agent 事实标杆（闭源，付费） | 闭源 | [github/copilot-docs](https://github.com/github/copilot-docs) |
| Tabby | 自托管代码补全引擎（OSS 核心 + 企业版），可完全离线 | Apache-2.0（核心） · Rust | [TabbyML/tabby](https://github.com/TabbyML/tabby) |
| Pochi | Tabby 生态的开源编码 Agent（MCP / 并行 Agent） | 开源 | [TabbyML/pochi](https://github.com/TabbyML/pochi) |
| Codetify / llm-vscode / twinny | 轻量 VS Code LLM 插件（Ollama / 本地模型） | MIT · TS | [twinnydotdev/twinny](https://github.com/twinnydotdev/twinny) |
| CodeGPT | VS Code / JetBrains 多模型助手（部分开源） | 自定义 | [WellCodeGood/codegpt](https://github.com/WellCodeGood/codegpt) |
| Sourcegraph Cody / Amp | 代码搜索 + AI（源码可见，部分闭源） | 自定义 | [sourcegraph/cody](https://github.com/sourcegraph/cody) |
| Supermaven / Cursor Tab | 低延迟补全（闭源/免费层） | 闭源 | — |
| Codeium / Windsurf Plugin | 免费补全（闭源） | 闭源 | — |
| 通义灵码 / Lingma | 阿里 IDE 插件（闭源，Qwen 驱动） | 闭源 | — |
| CodeBuddy（腾讯云） | 腾讯 IDE 插件（闭源） | 闭源 | `../ai/codebuddy.md` |
| 豆包 MarsCode / Trae 插件 | 字节（闭源） | 闭源 | `../大模型/豆包MarsCode.md` |
| CodeGeeX | 智谱 / 清华开源代码模型 + IDE 插件 | 自定义开源 | [THUDM/CodeGeeX](https://github.com/THUDM/CodeGeeX) |
| Copilot.vim / copilot.lua | Neovim 侧 Copilot / LLM 客户端 | MIT | [github/copilot.vim](https://github.com/github/copilot.vim) |
| fitten code / CodeFuse | 国产 IDE 插件（部分开源） | 各异 | [FittenTech](https://github.com/FittenTech) · [codefuse-ai](https://github.com/codefuse-ai) |

## 代码补全模型 / FIM 后端（自托管）

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| Qwen2.5-Coder / Qwen3-Coder | 开源代码模型（含 FIM / base） | Apache-2.0 | [QwenLM](https://github.com/QwenLM) |
| DeepSeek-Coder / V3 | 代码与通用基座 | MIT | [deepseek-ai](https://github.com/deepseek-ai) |
| StarCoder2 / StarCoder | BigCode 开源代码模型 | 自定义 / Apache-2.0 | [bigcode-project/starcoder2](https://github.com/bigcode-project/starcoder2) |
| CodeLlama | Meta 代码特化 | Llama Community | [meta-llama/codellama](https://github.com/meta-llama/codellama) |
| Codestral / Devstral | Mistral 代码模型（FIM / Agent） | 自定义 / Apache-2.0 | [mistralai](https://github.com/mistralai) |
| CodeGeeX4 | 智谱代码模型 | 自定义开源 | [THUDM/CodeGeeX4](https://github.com/THUDM/CodeGeeX4) |
| OpenCoder | 全开放代码 LLM | Apache-2.0 | [INF-AI/OpenCoder](https://github.com/INF-AI/OpenCoder) |
| Tabby 模型 / StarCoder FIM | 补全专用微调模型 | Apache-2.0 | [TabbyML/tabby](https://github.com/TabbyML/tabby) |
| Continue / Ollama 组合 | 本地零成本补全 + Chat | — | — |

## 辅助工具：代码理解 / 索引 / 上下文

| 项目 | 定位 | 许可证 | 仓库 |
| --- | --- | --- | --- |
| Aider repo map（tree-sitter） | 用 tree-sitter 构建代码库地图 | Apache-2.0 | [Aider-AI/aider](https://github.com/Aider-AI/aider) |
| tree-sitter | 增量解析 / 语法树（上下文抽取底座） | MIT | [tree-sitter/tree-sitter](https://github.com/tree-sitter/tree-sitter) |
| Sourcegraph / SCIP | 代码搜索与索引（跨仓库上下文） | Apache-2.0 / 自定义 | [sourcegraph/sourcegraph](https://github.com/sourcegraph/sourcegraph) · [sourcegraph/scip](https://github.com/sourcegraph/scip) |
| Serena / MCP 代码工具 | 基于 LSP 的语义代码检索与编辑（MCP Server） | MIT | [oraios/serena](https://github.com/oraios/serena) |
| ast-grep / Semgrep | 结构化代码搜索与改写 | MIT / LGPL | [ast-grep/ast-grep](https://github.com/ast-grep/ast-grep) · [semgrep/semgrep](https://github.com/semgrep/semgrep) |
| RepoPrompt / code2prompt / files-to-prompt | 把仓库打包成 LLM 上下文 | MIT | [mrfearless/RepoPrompt](https://github.com/musistudio) · [simonw/files-to-prompt](https://github.com/simonw/files-to-prompt) |
| gitingest | 把 Git 仓库转成 LLM 友好文本 | MIT | [coderamp-labs/gitingest](https://github.com/coderamp-labs/gitingest) |
| Context7 / llms.txt | 依赖库最新文档注入 LLM 上下文 | — | [upstash/context7](https://github.com/upstash/context7) |
| GitMCP / DeepWiki / Understand-Anything | 仓库 → 知识图谱 / 可问答文档 | 开源 | [idiomatic-co/git-mcp](https://github.com/idiomatic-co/git-mcp) |

## 开源 vs 闭源对照（选型要点）

| 维度 | 开源方案 | 闭源参照 |
| --- | --- | --- |
| 数据 / 隐私 | Continue + Ollama / vLLM 全本地 | Copilot / Cursor 需信任厂商 |
| 模型自由（BYOK） | Continue、Cline、Kilo Code、OpenCode、Zed | Copilot、Cursor、Junie |
| 自托管补全 | Tabby（+ 企业版 ee/） | Supermaven / Copilot |
| MCP 扩展 | Continue、Cline、Roo Code、Kilo Code、Zed（均有文档化支持） | Cursor / Windsurf（部分支持） |
| 许可成本 | 免费 + 自备模型/API | 订阅制（$10–20/月起） |

> 许可证注意：Zed 编辑器为 GPL-3.0；Tabby 核心开源、企业功能在 `ee/`；Dify / n8n / AutoGPT 平台版有附加条款（见各专题）。

关联：[09-AI编程-CLI-Agent](09-AI编程-CLI-Agent.md) · [04-本地运行与量化](04-本地运行与量化.md) · [07-MCP与工具协议生态](07-MCP与工具协议生态.md) · [projects/Cline.md](projects/Cline.md) · `../ai/continue.md` · `../大模型/copilot.md` · `../大模型/通义灵码.md`
