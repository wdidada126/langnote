# agy
当前账号 `edidada555@gmail.com`，只加载了 **Gemini 4 Hydrogen** 这一组模型配额，没有出现 Carbon、Neon、Claude 的配额分组。

核心两点：

1. 套餐 tier 判定为仅开放 Hydrogen 所在模型组，其余模型归属更高付费 tier，所以置灰不可选。面板文字也说明：同组模型共享周限额，配额消耗和 token 成本挂钩，上限绑定你的账号等级。
2. 不是额度用完（这里显示 100% 剩余），是权限层面没有开通这些模型组。

plus pro ultra
Hydrogen Neon Carbo

agy login --no-browser
需要美国手机号发送短信去验证verify

ios genimi app可以用
$env:HTTP_PROXY="http://127.0.0.1:20800"
$env:HTTPS_PROXY="http://127.0.0.1:20800"
agy login --no-browser
agy acp --login

agy login --no-browser成功，为什么下面报错
PS C:\Users\wdidada> agy acp --login
unified Google session is active; run 'agy login' to sign in again
PS C:\Users\wdidada>

在 `agy` 交互提示符输入：`/usage`（别名 `/quota`）回车，弹出面板，按模型分组（Gemini 一组、Claude+GPT 一组）展示 **Five Hour Limit（5 小时限额）、剩余比例、重置时间 + 周限额**。
一次性输出：`agy -p "/usage"`，终端直接打印；加 `--json` 拿到结构化数据。

网络代理是日本，google one账号是美国
FAILED_PRECONDITION (code 400): User location is not supported for the API use.

## Antigravity (agy)

Google Antigravity 是 Google 推出的 AI Agent 开发平台，包含 Antigravity App（桌面端）、Antigravity CLI (`agy`)、Antigravity IDE / IDE 扩展 与 Python SDK。

在 Antigravity CLI (`agy`) 中，与 Codex 的“完全访问（`danger-full-access` + `never`）”最接近的语义是：跳过所有工具确认提示 + 关闭沙盒限制 + 允许访问工作区外文件。[Antigravity 权限文档](https://antigravity.google/docs/permissions) · [Antigravity 设置文档](https://antigravity.google/docs/settings)

### 临时开启：当前这次 `agy`

最直接可以用：

```bash
agy --dangerously-skip-permissions
```

它会跳过工具调用（文件读写、Shell 命令、网页读取、MCP 工具等）的交互式确认提示。

另外，在 `agy` 会话内还可以：

- 输入 `/permissions` 打开权限规则管理面板（配置 `allow` / `ask` / `deny`）；
- 输入 `/config`（或 `/settings`）实时调整 `Agent Mode`、`Tool Permission`、`Sandbox Mode` 与 `Non-Workspace Access`；
- 按 `Shift + Tab` 快速切换执行模式：`default` > `accept-edits` > `auto` > `plan`。[执行模式文档](https://antigravity.google/docs/cli/modes)

单次启动指定模式或开启沙盒：

```bash
agy --mode=auto
agy --mode=accept-edits
agy --sandbox
```

### 永久设置：推荐配置

编辑用户级配置文件：

```text
~/.gemini/antigravity-cli/settings.json
```

（Windows 下为 `%USERPROFILE%\.gemini\antigravity-cli\settings.json`，Antigravity CLI 采用稀疏持久化，只保存与默认值不同的字段。）

#### 1）完全访问（等效高权限 / Turbo 风格）

```json
{
  "$schema": "https://antigravity.google/schemas/v1/settings.json",
  "agentMode": "accept-edits",
  "toolPermission": "always-proceed",
  "allowNonWorkspaceAccess": true,
  "enableTerminalSandbox": false,
  "artifactReviewPolicy": "always-proceed"
}
```

#### 2）日常推荐：沙盒自动模式（`auto`）

个人账号在支持 OS 沙盒的机器上（`v1.5.7+` 起支持时默认即 `auto`），推荐直接在沙盒内自动放行安全操作：

```json
{
  "$schema": "https://antigravity.google/schemas/v1/settings.json",
  "agentMode": "auto"
}
```

或手动开启沙盒并在沙盒内自动放行：

```json
{
  "$schema": "https://antigravity.google/schemas/v1/settings.json",
  "enableTerminalSandbox": true,
  "toolPermission": "proceed-in-sandbox"
}
```

> 对应到桌面端 Antigravity App 的全局权限预设（Settings > General > Global Permissions > Permission Preset）有三档：Request Review（默认，沙盒内免问、沙盒外询问）、Auto（自动评估沙盒外可逆安全命令）、Turbo（关闭沙盒，文件/命令/网络全放行）。[终端沙盒文档](https://antigravity.google/docs/sandbox)

### 注意区别

```text
agentMode = "accept-edits" / toolPermission = "proceed-in-sandbox"
```

只是“工作区内文件自动同意”或“沙盒内命令不询问”，不是完全访问。

真正的完全访问是：

```text
--dangerously-skip-permissions
或 toolPermission = "always-proceed" + allowNonWorkspaceAccess = true + enableTerminalSandbox = false
```

这意味着 `agy` 执行的命令可以接触 workspace 外的文件、本地凭据和网络资源，因此不建议在包含 SSH 私钥、云凭据、生产配置（如 `.env`）的机器上长期全局开启。即使在 `always-proceed` 模式下，也可以在 `permissions.deny` 中加硬性规则兜底（优先级始终为 `Deny > Ask > Allow`）：

```json
{
  "permissions": {
    "deny": [
      "write_file(.env)",
      "command(rm -rf)",
      "command(sudo)"
    ]
  }
}
```

[Antigravity CLI 参考文档](https://antigravity.google/docs/cli/reference) · [Antigravity 官方配置文档](https://antigravity.google/docs/settings?tab=cli)

---

### 登录与纯命令行 / 无头环境认证

Antigravity App、Antigravity CLI、IDE 扩展共用本地安全 Keyring 认证层（Windows Credential Manager / macOS Keychain / Linux Secret Service），本地一端登录后其他端可静默复用。[认证文档](https://antigravity.google/docs/install?tab=cli)

#### 1）SSH / 无浏览器环境登录

```bash
agy login --no-browser
```

会打印授权 URL，在本地浏览器完成 Google 账号登录后，把返回的授权码粘贴回终端即可。查看登录状态与登出：

```bash
agy login --status
agy logout
```

（会话内也可执行 `/logout` 清除本地凭据。）

#### 2）纯命令行 / CI 免登录（使用 Gemini API Key）

不走账号 OAuth，直接走 Gemini Developer API：

1. 在 `~/.gemini/antigravity-cli/settings.json` 中配置：

```json
{
  "modelProvider": "gemini"
}
```

2. 设置环境变量并启动（仅设环境变量不配 `modelProvider` 不会生效）：

```powershell
$env:GEMINI_API_KEY="your-api-key"
# 可选：指向自定义 Gemini 兼容端点
$env:GOOGLE_GEMINI_BASE_URL="https://your-endpoint.example.com"
agy
```

> 注意：使用 API Key 时无法调用 Claude 等第三方合作模型，且 `/logout` 无效。

#### 3）Google Cloud ADC（企业 / 自动化环境）

```bash
gcloud auth application-default login --project <GCP_PROJECT>
export AGY_ADC_AUTH=true
```

---

### 安装与升级

#### 安装命令

- Windows (PowerShell)（默认安装到 `%LOCALAPPDATA%\agy\bin`）：

```powershell
irm https://antigravity.google/cli/install.ps1 | iex
```

- macOS / Linux（默认安装到 `~/.local/bin/agy`）：

```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash
```

- Windows (CMD)：

```cmd
curl -fsSL https://antigravity.google/cli/install.cmd -o install.cmd && install.cmd && del install.cmd
```

#### 检查版本与更新

```bash
agy --version
agy update
agy changelog
```

若 `agy` 找不到，运行安装器自带的 PATH 配置或手动添加目录：`agy install`。

---

### 恢复历史会话（`/resume`）

#### TUI 内恢复

进入 `agy` 之后，输入：

```text
/resume
```

（别名 `/switch`、`/conversation`），会打开历史会话列表，支持：
- 直接输入关键词过滤标题、首条 prompt 或 ID；
- `Ctrl + F` 切换时间排序与按工作区分组（也可在 `settings.json` 设置 `"pickerGrouping": "grouped"`）；
- `F2` 重命名会话、`F4` 删除会话；
- 按 `Tab` 切换到 Other 标签页，可把 Antigravity App 发起的会话导入到 CLI 继续。

也可以在 TUI 内直接按 ID 前缀跳转：

```text
/resume a1b2c3d4
```

#### 终端直接恢复

```bash
# 恢复当前工作区最近一次会话（依赖 ~/.gemini/antigravity-cli/cache/last_conversations.json）
agy -c
agy --continue

# 恢复指定会话 ID（-r / --conversation / --resume 等价）
agy --conversation <conversation-id>
agy -r <conversation-id>
```

批量查看、清理或压缩历史会话：

```bash
agy conversations list
agy conversations clean
agy conversations compact
```

[Resume 命令文档](https://antigravity.google/docs/cli/commands/resume)

---

### 模型体系与推理强度（Models & Reasoning Effort）

Antigravity 接入了 Google DeepMind 的 Gemini 4 系列与合作模型，模型能力与推理强度（Effort）可以组合使用。[模型文档](https://antigravity.google/docs/models) · [Effort 文档](https://antigravity.google/docs/cli/commands/effort)

#### 核心模型对比

| 模型 | 定位与特点 | 可用套餐 | 适用场景 |
| :--- | :--- | :--- | :--- |
| Gemini 4 Carbon | 旗舰深度推理：擅长长周期复杂任务 | Pro（非试用或特定设备试用）/ Ultra / Enterprise | 复杂架构设计、大规模重构、跨仓迁移、深度研究 |
| Gemini 4 Neon | 均衡主力甜点：512K 上下文，Pro/Ultra 默认首选 | Pro / Ultra / Enterprise | 日常编码、多文件修复、代码审查、常规 Agent 循环 |
| Gemini 4 Hydrogen | 轻量高速：响应最快，全套餐可用（Free/Plus 默认） | Free / Plus / Pro / Ultra / Enterprise | 快速改动、包升级、单测补全、脚本生成、文档整理 |
| Orchestrator | 双模型协同：Planner（规划/复核）+ Executor（执行） | Pro / Ultra / Enterprise（企业版固定 Carbon + Hydrogen） | 日常主力开发，兼顾旗舰规划质量与更快执行速度 |
| Claude Sonnet 5.5 / Opus 5.5 (thinking) | 合作模型 | Pro（正式付费）/ Ultra / Enterprise | 需要 Claude 推理风格的开发任务 |

> 注：企业版（Gemini Enterprise）还额外提供 Gemini 4 Argon 及 Gemini 3.x 系列模型。

#### 推理强度（Reasoning Effort）

多数可调模型支持 `low`、`medium`（默认）、`high`，其中 Gemini 4 Neon 和 Gemini 4 Hydrogen 额外支持 `xhigh`（界面显示为 `Extra`）；部分模型支持最高档 `max`（CLI `--help` 可选值：`none|low|medium|high|xhigh|max`）。

- 交互切换（持久化保存）：
  - `/model`：切换模型（对 `Orchestrator` 可用 `← / →` 选 Planner，按 `Tab` 选 Executor 与对应 effort）
  - `/effort`：打开交互滑块；或直接 `/effort high`、`/effort xhigh`
- 命令行单次覆盖（不改默认配置）：

```bash
agy --model gemini-4-neon-xhigh
agy --model "Orchestrator (Carbon)"
agy --effort high
agy -p "总结最近一次提交的变更" --effort low
```

查看当前账号可用模型与剩余额度：

```bash
agy models
agy usage
```

（TUI 内可用 `/usage`、`/quota`、`/credits`。）

---

## 常见问题排查（模型不可见 / 更新卡死 / 代理 / 权限）

### 1. 模型列表看不到新模型或 `auto` 模式不可用

先核对三个维度：

| 检查项 | 说明 | 查看方式 |
| :--- | :--- | :--- |
| CLI 程序版本 | 本地安装的 `agy` 版本 | `agy --version` |
| 账号类型与套餐 | Free/Plus 仅含 Hydrogen；Workspace 账号本身不含 Antigravity 个人套餐 | `agy usage` / `agy models` |
| OS 沙盒可用性 | Windows 需 Win11 24H2 + 2026年8月更新以上；Linux 需开启非特权 user namespaces | `/config` 中是否出现 `Sandbox Mode` 与 `auto` |

常见原因：

- Free / Google AI Plus / 标准试用账号：看不到 `Gemini 4 Neon`、`Carbon`、`Orchestrator` 和 Claude 模型（灰显或仅显示 Hydrogen）。
- Google Workspace 账号：Workspace 计划不自带个人 Antigravity 额度，需使用 Gemini Enterprise 许可证或 Google Cloud Pay As You Go。
- 沙盒不可用：当系统不支持沙盒时，`v1.4.4+` 会自动隐藏 `auto` 模式和 `proceed-in-sandbox`，即使设置了 `"agentMode": "auto"` 也会回退到 `default` 模式；企业版账号目前同样不提供 `auto` 模式。
- 开启了 `modelProvider: "gemini"`（BYOK）：仅连接 Gemini Developer API，不会显示 Claude 等合作模型；若忘了设置 `GEMINI_API_KEY` 环境变量，启动时会直接报错退出。

### 2. 自动更新卡住 / 锁冲突

`agy` 内置后台静态自更新器，使用 `~/.gemini/antigravity-cli/updater/` 下的 `last_check.timestamp`（15 分钟防抖）与 `update.lock` 文件锁。若后台更新异常中断，可能卡死或报 `update.lock` 警告。

手动解锁并更新（Windows PowerShell）：

```powershell
Remove-Item "$env:USERPROFILE\.gemini\antigravity-cli\updater\update.lock" -Force -ErrorAction SilentlyContinue
agy update
```

macOS / Linux：

```bash
rm -f ~/.gemini/antigravity-cli/updater/update.lock
agy update
```

如需关闭后台自动更新，可设置环境变量：

```bash
export AGY_CLI_DISABLE_AUTO_UPDATE=true
```

[CLI 故障排查文档](https://antigravity.google/docs/cli/troubleshooting)

### 3. 代理环境变量与沙盒代理（`sandboxProxy`）

#### 命令行会话代理

在启动 `agy` 的同一个终端会话中先设置代理环境变量：

```powershell
$env:HTTP_PROXY="http://127.0.0.1:7899"
$env:HTTPS_PROXY="http://127.0.0.1:7899"
$env:NO_PROXY="127.0.0.1,localhost"
agy
```

#### 沙盒内命令代理（`sandboxProxy`）

开启终端沙盒后，沙盒内命令默认断网（除非域名在 `permissions.allow` 的 `read_url(...)` 白名单中）。若需要将沙盒内终端的 HTTP 流量走自定义代理而非内置代理，可在 `settings.json` 配置 `sandboxProxy`（`address` 与 `certFile` 必须成对配置，`username` 与 `password` 需认证时也必须成对配置，否则配置会被忽略）：

```json
{
  "sandboxProxy": {
    "http": {
      "address": "127.0.0.1:7899",
      "certFile": "/etc/ssl/certs/proxy-ca.pem"
    }
  }
}
```

### 4. 无头 SSH / Keyring 报错

- Linux 无头环境报 `secret keyring is locked`：先初始化 D-Bus 会话 `export $(dbus-launch)` 并解锁 keyring；或改用 `GEMINI_API_KEY` / `AGY_ADC_AUTH=true`。
- macOS SSH 下 Keychain 锁定：`security unlock-keychain ~/Library/Keychains/login.keychain-db`。
- `settings.json` 写错格式或非法值：启动时会弹出 Settings Error 交互界面，可选择手动修复、本次用默认值继续、或备份为 `settings.json.corrupted.<timestamp>` 后重置。

### 5. 其他配置文件位置速查

| 用途 | 全局路径 | 项目级路径 |
| :--- | :--- | :--- |
| CLI 主配置 | `~/.gemini/antigravity-cli/settings.json` | — |
| 快捷键映射 | `~/.gemini/antigravity-cli/keybindings.json` | — |
| Hooks | `~/.gemini/config/hooks.json` | `<workspace>/.agents/hooks.json` |
| MCP Servers | `~/.gemini/config/mcp_config.json` | `<workspace>/.agents/mcp_config.json` |
| Plugins | `~/.gemini/config/plugins/<plugin>/` | `<workspace>/.agents/plugins/<plugin>/` |

### 6. 常见误区

- 把 `--mode` 写成 `--permission-mode`：`agy` 使用的是 `--mode=accept-edits` / `--mode=auto` / `--mode=plan`。
- 选中 `Orchestrator` 时执行 `/effort`：Orchestrator 由 Planner 与 Executor 各自决定强度（在 `/model` 内用 `← / →` 和 `Tab` 调整），不支持独立 `/effort` 或 `--effort`。
- 只设置 `GEMINI_API_KEY` 却不配 `modelProvider`：CLI 不会自动切到 API Key 模式，必须在 `settings.json` 设置 `"modelProvider": "gemini"`。
- 在 Windows PowerShell / CMD 下写命令前缀规则：Windows Shell 因引号和语句链规则与 POSIX 不同，命令权限要求精确匹配，需改用 `regex:` 规则（例如 `command(regex:git( .*)?)`），否则仍会每次弹窗确认。
- 在 `settings.json` 里写了 `hooks` 键：`agy` 不会从 `settings.json` 加载 hooks，hooks 必须放在 `~/.gemini/config/hooks.json` 或 `<workspace>/.agents/hooks.json`。

## Windows 安装 Antigravity 桌面客户端并配置独立代理

2026-12-14 在 Windows x64 上安装的是 [Google Antigravity 独立桌面客户端](https://www.antigravity.google/blog/introducing-google-antigravity-2) 2.40.0。WinGet 中三个包分别是桌面客户端 `Google.Antigravity`、编辑器 `Google.AntigravityIDE` 和命令行工具 `Google.AntigravityCLI`。下面的步骤只安装桌面客户端，沿用本机 Shadowsocks 的 HTTP 代理端口 20800。

### 1. 查找、安装和核验

在 PowerShell 中执行以下命令。先核对包 ID、版本、下载地址和 SHA-256，再执行安装。未指定版本时，WinGet 会选择软件源当前提供的适用版本。

```powershell
winget search Antigravity --source winget --accept-source-agreements
winget show --id Google.Antigravity -e --source winget
winget install --id Google.Antigravity -e --source winget --silent --disable-interactivity --accept-package-agreements
winget list --id Google.Antigravity -e
```

本次使用 [Google 托管的 2.40.0 Windows x64 安装包](https://storage.googleapis.com/antigravity-public/antigravity-hub/2.40.0-5902526466359296/windows-x64/Antigravity-x64.exe)。WinGet 已校验安装包 SHA-256 为 `303a0ba884ff7d4ca9b286f792e52b1a0a31cbf2da6389f5d50301f6ef24cd40`。此值仅适用于该安装包。安装后另查主程序的版本和签名。

```powershell
$exe = Join-Path $env:LOCALAPPDATA 'Programs\antigravity\Antigravity.exe'
(Get-Item -LiteralPath $exe).VersionInfo.ProductVersion
$sig = Get-AuthenticodeSignature -FilePath $exe
$sig.Status
$sig.SignerCertificate.Subject
```

本机输出为 `2.40.0.0`、`Valid`，签名者为 Google LLC。若程序路径不同，先从原桌面快捷方式的“属性 → 目标”确认路径，再调整下方脚本里的 `$exe`。

### 2. 创建带官方图标的 Antigravity_proxy.lnk

先启动 Shadowsocks，确认 HTTP 代理可用。端口测试只检查 TCP 监听，第二条命令通过代理请求 Google 网站。

```powershell
Test-NetConnection 127.0.0.1 -Port 20800
curl.exe -I --max-time 15 -x http://127.0.0.1:20800 https://antigravity.google/
```

复制以下整段到 PowerShell 执行。脚本保留安装器创建的 `Antigravity.lnk`，重复执行会更新同名代理快捷方式。以后更换端口只需修改 `$proxy` 并重新执行。

```powershell
$exe = Join-Path $env:LOCALAPPDATA 'Programs\antigravity\Antigravity.exe'
$proxy = 'http://127.0.0.1:20800'
if (!(Test-Path -LiteralPath $exe -PathType Leaf)) { throw "找不到 $exe" }

$desktop = [Environment]::GetFolderPath('Desktop')
$path = Join-Path $desktop 'Antigravity_proxy.lnk'
$shell = New-Object -ComObject WScript.Shell
$link = $shell.CreateShortcut($path)
$link.TargetPath = "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe"
$link.WorkingDirectory = Split-Path $exe
$link.IconLocation = "$exe,0"
$link.WindowStyle = 7
$command = '$env:HTTP_PROXY=$env:HTTPS_PROXY=$env:ALL_PROXY=''{0}''; $env:NO_PROXY=''localhost,127.0.0.1,::1''; Start-Process -FilePath ''{1}'' -ArgumentList ''--proxy-server={0}''' -f $proxy, $exe.Replace("'", "''")
$link.Arguments = '-NoProfile -Command "' + $command + '"'
$link.Save()
$shell.CreateShortcut($path) | Format-List TargetPath,Arguments,WorkingDirectory,IconLocation
```

双击图标时，Windows 最小化启动 PowerShell，执行 `-Command` 后的命令。外层单引号让 `$env:` 变量留到双击时再求值。子进程继承临时代理变量，支持 `NO_PROXY` 的网络库会绕过本机回环地址。另传 `--proxy-server` 给 Chromium 网络栈。两处代理共用一个地址，不修改 Windows 系统代理或永久环境变量。

### 3. 验证客户端连接和切换启动方式

先保存工作并完全退出已有实例，再双击 `Antigravity_proxy`。在窗口加载或发起请求时运行以下命令，按进程 ID 排除其他共用 20800 端口的软件。

```powershell
$ids = (Get-Process -Name Antigravity -ErrorAction Stop).Id
Get-NetTCPConnection -RemoteAddress 127.0.0.1 -RemotePort 20800 -State Established |
    Where-Object { $_.OwningProcess -in $ids } |
    Select-Object OwningProcess, RemoteAddress, RemotePort, State
```

本次启动后窗口正常显示，观察到 Antigravity 进程与 `127.0.0.1:20800` 建立了两条 TCP 连接。该结果仅证明客户端有流量经过代理，未验证账号登录和模型调用。

- 没有连接时，先确认代理端口及协议，再检查托盘是否有旧实例。短连接可能已结束，可在加载页面时重试。
- 若登录跳转到外部浏览器，单独检查浏览器的网络设置。
- 恢复默认启动方式时，完全退出客户端后双击原来的 `Antigravity`。删除代理快捷方式即可移除这套启动配置。
