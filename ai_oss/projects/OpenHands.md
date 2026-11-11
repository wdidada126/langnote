# OpenHands（原 OpenDevin）

https://openhands.dev/ · https://github.com/All-Hands-AI/OpenHands

一句话：**开源的自主软件开发 Agent 平台**（All Hands AI），让 Agent 像工程师一样读仓库、改代码、跑命令、开浏览器、提 PR；SWE-bench 生态的核心基线之一，核心 MIT。

## 架构（Agent 系统的典型分层）

| 层 | 组件 | 说明 |
| --- | --- | --- |
| Agent | CodeActAgent 等 | 决策循环：观察 → 思考 → 产出动作（可执行代码 / 命令 / 浏览） |
| Action / Observation | `CmdRunAction`、`FileEditAction`、`BrowseAction`… | 统一的动作与观察抽象，便于回放与评测 |
| Runtime | **Docker / K8s 沙箱** | 每个会话一个隔离容器，Agent 在里面的 shell 工作，不碰宿主机 |
| LLM | 任意 provider | Claude / GPT / Qwen / DeepSeek / 本地 vLLM / Ollama（BYOK） |
| 前端 | WebUI（React） / CLI / SDK | 可视化看 Agent 每一步、可随时接管 |
| 记忆 / 状态 | microagent、conversation、skill | 长期上下文与仓库约定（AGENTS.md） |

> **CodeAct** 是其代表性思路：把动作统一成「可执行 Python 代码」，比 JSON 工具调用更灵活，可组合多步操作。

## 能做什么

- 给一句需求，自动 clone/读仓库、定位文件、改代码、装依赖、跑测试、迭代修错。
- 修 GitHub issue / 复现 bug / 写测试 / 重构 / 补文档 / 提 PR。
- 浏览器交互（查文档、看报错）、调用 API、执行长时任务。
- 作为**研究平台**：换 agent、换 LLM、加工具，跑 SWE-bench / Terminal-Bench 做对比实验。

## 快速使用

```bash
docker pull docker.all-hands.dev/all-hands-ai/runtime:0.XX-nikolaik
docker run -it --rm --pull=always \
  -e SANDBOX_RUNTIME_CONTAINER_IMAGE=docker.all-hands.dev/all-hands-ai/runtime:0.XX-nikolaik \
  -e LOG_ALL_EVENTS=true \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v ~/.openhands:/.openhands \
  -p 3000:3000 --add-host host.docker.internal:host-gateway \
  docker.all-hands.dev/all-hands-ai/openhands:0.XX
# 浏览器打开 http://localhost:3000 ，在设置里填模型 API Key
```

也有纯 CLI 包 [OpenHands/OpenHands-CLI](https://github.com/OpenHands/OpenHands-CLI)、Python SDK、以及 `openhands-aci` 等子项目。

## 评测与生态位

| 项目 | 说明 |
| --- | --- |
| SWE-bench / Verified | OpenHands 常作为开源 Agent 的默认 scaffold（[SWE-bench](https://github.com/SWE-bench/SWE-bench)） |
| OpenHands Software Agent SDK | 可复用的 agent 抽象，便于自研 |
| 对比 | Aider（人主导结对）、Cline（IDE 内）、SWE-agent（研究基线）、Devin（闭源商业） |

## 与其他编码 Agent 的取舍

| 需求 | 推荐 |
| --- | --- |
| 完全自主、可复现实验、跑榜单 | **OpenHands** |
| 终端里人主导、强 git 工作流 | Aider（[Aider.md](Aider.md)） |
| IDE 内逐步审批改动 | Cline（[Cline.md](Cline.md)） / Continue / Roo Code |
| 多 provider / 终端 TUI | OpenCode / Crush / Codex CLI / Gemini CLI |
| 并行多个 Agent | vibe-kanban / Claude Squad / mux（见 [09](../09-AI编程-CLI-Agent.md)） |

## 注意

- 必须跑在**沙箱**里：Agent 有 shell 权限，令牌/密钥要隔离，网络按需限制。
- 长任务成本与超时显著，配预算上限、checkpoint 与人工接管点。
- 核心 MIT，企业版 / 云功能有单独条款；商用看清楚。

## 关联

- [09-AI编程-CLI-Agent](../09-AI编程-CLI-Agent.md) · [06-多智能体与自主智能体](../06-多智能体与自主智能体.md)
- [13-LLMOps评测可观测与安全](../13-LLMOps评测可观测与安全.md)（沙箱与评测）
- [projects/Aider.md](Aider.md) · [projects/Cline.md](Cline.md)
