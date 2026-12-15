## codex
当前 Codex CLI 里，“完全访问”对应 `danger-full-access` + `never`：文件系统不受 workspace 沙盒限制，并且执行时不再逐次请求批准。OpenAI 官方文档也是这样定义 Full access 的。[OpenAI Developers](https://developers.openai.com/zh-Hans/docs/config-file/config-basic?utm_source=chatgpt.com)

### 临时开启：当前这次 Codex

最直接可以用：

```bash
codex --sandbox danger-full-access --ask-for-approval never
```

另外，当前 Codex CLI 里可以输入：

```text
/permissions
```

然后选择 Full access。[OpenAI Developers](https://developers.openai.com/pt-BR/docs/sandboxing?utm_source=chatgpt.com)

### 永久设置：推荐

编辑：

```bash
~/.codex/config.toml
```

加入：

```toml
sandbox_mode = "danger-full-access"
approval_policy = "never"
```

以后直接：

```bash
codex
```

就是完全访问模式。Codex 的用户级默认配置文件就是 `~/.codex/config.toml`；项目也可以使用 `.codex/config.toml` 覆盖。[OpenAI Developers](https://developers.openai.com/zh-Hans/docs/config-file/config-basic?utm_source=chatgpt.com)

新版 Codex 还提供权限 profile，内置包括：

```text
:read-only
:workspace
:danger-full-access
```

因此新版配置体系也可以围绕 `default_permissions = ":danger-full-access"` 使用；不要同时混用它和旧的 `sandbox_mode` 配置。[OpenAI Developers](https://developers.openai.com/ja-JP/docs/config-file/config-reference?utm_source=chatgpt.com)

### `--yolo`

如果你的 Codex CLI 版本支持，也可以使用：

```bash
codex --yolo
```

它相当于非常激进的完全访问方式；官方文档明确把 `--yolo` 与完全访问权限沙盒设置放在同一类高权限场景中。[OpenAI Developers](https://developers.openai.com/zh-Hans/docs/config-file/config-basic?utm_source=chatgpt.com)

注意区别：

```text
workspace-write + never
```

只是“不询问”，不是完全访问。

真正的完全访问是：

```text
danger-full-access + never
```

这意味着 Codex 生成的命令可以接触 workspace 外的文件、凭据和网络资源，所以不建议在含 SSH 私钥、云凭据、生产数据库凭据的机器上长期全局开启。[OpenAI Developers](https://developers.openai.com/api/docs/guides/agents-api/environments/security?utm_source=chatgpt.com)

[OpenAI Codex 官方配置文档](https://developers.openai.com/zh-Hans/docs/config-file/config-basic?utm_source=chatgpt.com)

纯命令行环境，复制auth.json到合适的文件夹下，就可以codex，不用codex login

npm install -g @openai/codex
npm install -g @openai/codex@latest --registry=https://registry.npmmirror.com

codex进入之后，输入
/resume

• 在终端运行：
  codex resume
  会打开历史会话列表；用方向键选择目标会话，按 Enter 即可进入。

  也可以：
  codex resume --last
  直接恢复最近一次会话；或指定会话 ID：
  codex resume <session-id>

当前的 Codex 版本是 0.114.0 ，而最新版本是 0.145.0 （2026年7月21日发布）。版本差距太大，自我更新可能卡住了。

  Update available! 0.145.0 -> 0.146.0


 npm install -g @openai/codex@0.146.0 --registry=https://registry.npmmirror.com 2>&1

ibqo@ibqodeMacBook-Pro test_java_jraft % codex --version
codex-cli 0.146.0
ibqo@ibqodeMacBook-Pro test_java_jraft % 

关于 Codex 模型的 GPT-5.6 系列，你提到的 "medi hith xhigh" 应该是指模型的 "推理强度" (Reasoning Effort) 设置，而不是模型名称。Codex 5.6 系列的三个核心模型是 Sol、Terra 和 Luna，它们和不同的推理强度（如 `medium`, `high`, `xhigh`）是相互独立、可以组合使用的两个概念。

下面是模型与推理强度的详细区别：

### 三大核心模型：Sol、Terra 与 Luna

GPT-5.6 系列采用了新的命名体系，分为三个能力档位。可以按任务需求从这三者中选择：

| 模型 | 定位与特点 | 适用场景 | 价格（每百万Token） |
| :--- | :--- | :--- | :--- |
| Sol | 旗舰型号：能力最强，擅长处理最复杂的任务，但消耗资源也最多。Codex 的 Power 模式默认使用此模型并搭配 `medium` 推理强度。 | 复杂编程、架构设计、大型项目重构、深度研究等对结果质量要求极高的任务。 | 输入 $5 / 输出 $30 |
| Terra | 均衡主力：在能力、速度和成本之间取得了良好平衡，是日常开发的首选。 | 常规代码编写、Bug 修复、代码审查、自动化任务等大多数日常工作。 | 输入 $2.5 / 输出 $15 |
| Luna | 轻量高速：速度最快、成本最低，适合处理大量简单、重复性的任务。 | 文本提取与分类、格式转换、批量生成结构化内容、简单代码修改等。 | 输入 $1 / 输出 $6 |

### 推理强度 (Reasoning Effort)

除了选择模型，你还可以调整一个名为"推理强度"的参数，来控制模型在回答问题前"思考"的深度。这就是你提到的 `medium`、`high`、`xhigh` 这些选项。

*   作用：更高的推理强度会让模型花更多时间进行内部推演，从而提升处理复杂问题的能力，但响应速度会变慢，消耗的token也会更多。
*   建议：官方建议日常交互使用 `medium` 作为不错的平衡点。对于最难的任务，可以使用 `high` 或 `xhigh`。GPT-5.6 系列在 `xhigh` 之上还有一个最高的 `max` 级别。

简单来说，它们的组合逻辑是：
*   追求极致质量：Sol + High / xhigh / Max
*   日常主力使用：Terra + Medium / High
*   追求速度和低成本：Luna + Low / Medium

你在使用 Codex 时主要是处理什么类型的任务？如果告诉我你的具体使用场景，我可以给你更具体的模型和参数搭配建议。

## 模型列表里看不到新模型（6.2 / 6.3）怎么排查

### 先分清三个层次的版本

| 层次 | 指什么 | 查看方式 |
| :--- | :--- | :--- |
| CLI 程序版本 | npm 安装的 `@openai/codex` | `codex --version` |
| 后台 daemon 版本 | 真正拉模型目录、承载会话的常驻进程 | `codex app-server daemon version` |
| 模型目录缓存 | 服务端按"客户端身份版本"下发的清单 | `~/.codex/models_cache.json` |

三者互相独立。只核对第一个，容易得出"版本已达标却看不到模型"的错误结论。

### 版本硬门槛

| 目标模型 | Codex CLI 最低版本 |
| :--- | :--- |
| 6.2 Astra / Sol | ≥ 0.166.0 |
| 6.3 Astra | ≥ 0.177.1 |

CLI 不会自己升级：`npm install -g @openai/codex@latest` 装完就固定，之后不会自动往上跑；固定版本、企业策略锁定都会导致收不到新模型。

### 最容易踩的坑：daemon 是独立版本

```
{"managedCodexPath":"...\\packages/app-server-daemon\\current\\bin\\codex.exe",
 "managedCodexVersion":"0.163.0",
 "appServerVersion":"0.163.0",
 "cliVersion":"0.177.4"}
```

`cliVersion` 只是"执行这条命令的那个 CLI"，`managedCodexVersion` 和 `appServerVersion` 才是 daemon 本体。后者偏旧时，服务端按旧的 `client_version` 下发目录，新模型进不来，表现就是 CLI 已经是最新版、选择器里却没有 6.2/6.3。

验证办法：看 `models_cache.json` 里的 `client_version`。它记录的是拉取目录时的身份版本，不等于 `codex --version` 的输出。若 CLI 是 0.177 而 `client_version` 是 0.163，问题就定位了。

### daemon 不会自己跟上 CLI

- `codex app-server daemon start` 只是把 `packages/app-server-daemon/current` 这个 junction 指向的既有包拉起来，本身不含升级逻辑；
- 用哪个版本取决于 `releases` 目录里已存在哪些包；
- `packages/app-server-daemon/auto-update-version` 记录上次自动升级到的版本号。长期不变、且 `app-server-daemon/daemon-updater.pid` 里的 PID 在系统里已不存在，就说明自动更新循环早就停了。

手动把它对齐到 CLI：

```powershell
codex app-server daemon stop
codex app-server daemon update --from-cli -y
Remove-Item "$env:USERPROFILE\.codex\models_cache.json" -Force
codex app-server daemon start
codex app-server daemon version
```

`--from-cli` 是把当前 CLI 包复制过去并固定，纯本地操作、不联网，所以升级这一步不需要代理。真正需要代理的是**启动 daemon 的那个 shell**。

### daemon 拉目录必须继承代理环境变量

daemon 继承启动它的进程的环境。启动它的 shell 没有代理时，`app-server-daemon/daemon.stderr.log` 会周期性地刷：

```
failed to refresh available models: request timed out
```

所以要在同一个终端会话里先设好代理再启动：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:7899"
$env:HTTPS_PROXY="http://127.0.0.1:7899"
$env:NO_PROXY="127.0.0.1,localhost"
codex app-server daemon start
```

`codex doctor` 的 `Network` 段若显示 `respect system proxy: disabled`，就说明它只认 `HTTP_PROXY` / `HTTPS_PROXY` 这类环境变量，不读 Windows 系统代理设置。改系统代理没用，必须落到环境变量。

### 一次性自检

```
codex doctor
```

看这几处：

- `Updates` 段的 `startup update check` 应为 true；若为 false，说明 `check_for_update_on_startup = false` 关掉了更新检查；
- `Configuration` 段的模型应为 `<default> · openai`；
- `Auth` 段 `stored API key false` + `stored ChatGPT tokens true`，表示走的是纯 ChatGPT 订阅登录，没有 API Key 与登录并存造成的认证冲突；
- `Reachability` 若报 CDN 不可达（`persistent.oaistatic.com`），只影响桌面 App 的更新与运行时，不影响 CLI 的模型目录；
- `runtime` 段的 `install method` 能确认当前 CLI 是 npm 托管还是别的来源。

### 已被排除的配置类原因

以下几条在本机实测均为否，可作为对照清单：

- `config.toml` 里没有 `check_for_update_on_startup = false`；
- 没有 `model_catalog_json`，目录不是写死的本地清单；
- `auth_mode = "chatgpt"` 且未存 API Key，不存在认证冲突；
- `version.json` 的 `latest_version` 与 npm 已装版本一致，CLI 不落后；
- `chatgpt.com` 后端可达（websocket 返回 101）。

### 配置片段备忘

```toml
# 完全访问（旧式写法）
sandbox_mode = "danger-full-access"
approval_policy = "never"
```

```toml
# 新版权限 profile 写法，二者不要混用
default_permissions = ":danger-full-access"
```

### 常见误区

- 看到 `cliVersion` 是最新就以为 daemon 也新，实际是两个独立版本号；
- 重启 daemon 只刷新状态，不会改变版本，重启后 `models_cache.json` 仍是旧身份拉回来的；
- "程序更新"和"模型列表出现 6.2/6.3"是两件事：后者 = 模型准入（套餐/灰度/地区） + 客户端最低版本 + 目录同步，三者任一不满足都不会出现；
- 旧会话可能继续沿用创建时的模型，验证新模型要新开一个会话再看选择器。
