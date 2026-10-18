# 调试过程：Windows 上 `codex resume` "闪退"（app-server daemon 未继承代理）

> 记录时间：2026-10-17　环境：Windows 11 专业版 10.0.26200（25H2）、PowerShell 5.1.26100.9444、Windows Terminal、Codex CLI 0.163.0（npm 全局）+ Codex 桌面版 26.1013.4894.0、Clash Verge 监听 7899/7897、Shadowsocks 监听 20800。
>
> 本文只记录排错过程与结论，不涉及本仓库（rust-mini-redis）自身代码。

## 1. 症状

在 `D:\develops\git\github\rust\rust-mini-redis` 里执行 `codex resume` / `codex`，TUI 不进入会话，直接退回提示符，看起来像"闪退"，报错为：

```
Error: account/read failed during TUI bootstrap: account/read failed:
workspace routing discovery timed out (code -32603)
```

会话里另一处表现是同一条链路的表象：

- 交互中出现 `stream closed before response.completed`；
- 在 plan mode 下请求退出（`--exit-plan-mode` / 让模型退出计划模式），审批面板始终不出现，回合直接结束。

早期一次 `codex resume` 甚至**没有任何输出**就退出——原因是错误写在 TUI 的 alternate screen 上，进程退出时屏幕被清掉了。因此判断退出状态要看 `$LASTEXITCODE`，不能只看屏幕。

## 2. 排错过程中踩的语法坑

在同一条命令里用了 PowerShell 写法，但当前窗口是 **cmd.exe**（提示符是 `D:\...>`，没有 `PS` 前缀）：

```
D:\...>$env:HTTP_PROXY="http://127.0.0.1:7899"
The filename, directory name, or volume label syntax is incorrect.
```

两种写法分别是：

```cmd
:: cmd.exe
set HTTP_PROXY=http://127.0.0.1:7899
set HTTPS_PROXY=http://127.0.0.1:7899
echo %HTTP_PROXY%
```

```powershell
# PowerShell（= 两侧不能有空格，值不要加引号外多余空格）
$env:HTTP_PROXY = "http://127.0.0.1:7899"
$env:HTTPS_PROXY = "http://127.0.0.1:7899"
echo $env:HTTP_PROXY
```

设完只对**当前进程及其子进程**生效，不影响任何已经在跑的进程——这是本次问题的关键。

## 3. 诊断证据

### 3.1 不是进程崩溃

`Application` 事件日志、`WER\ReportArchive`、`WER\ReportQueue`、`Local\CrashDumps` 在近 3 天内**没有任何 codex 相关条目**；`codex --version`、`codex doctor`、`codex login status` 均正常返回。所以是"回合异常结束 + TUI 正常退出"，不是 crash。

### 3.2 出网必须走代理

```
via 127.0.0.1:7899   https://chatgpt.com/                       -> 403  (0.7s)
via 127.0.0.1:7899   https://chatgpt.com/backend-api/codex/models -> 401  (1.0s)
直连 --noproxy '*'    https://chatgpt.com/                       -> 连接超时 15s
```

401/403 说明链路通、只是没带凭据；直连超时说明这台机器不走代理就连不上。系统（IE）代理是 `127.0.0.1:9000` 且 `ProxyEnable=0`，而 codex 明确"不使用系统代理"：

```
✓ network      no proxy env vars
               respect system proxy   disabled
⚠ websocket    Responses WebSocket timed out; HTTPS fallback may still work — handshake timed out
✗ reachability one or more required provider endpoints are unreachable over HTTP
               https://chatgpt.com/backend-api/... request timed out (required)
```

### 3.3 真正的阻塞点：常驻 app-server daemon

TUI 不直连 OpenAI，`account/read` 等操作通过本地共享的 **app-server daemon** 转发。故障时的进程状态：

```
PID 41788  codex.exe  启动 2026-10-17 17:54:05  ~/.codex/packages/app-server-daemon/releases/0.162.1-.../bin/codex.exe   (daemon-updater)
PID 41324  codex.exe  启动 2026-10-17 19:55:37  同上 0.162.1                                                                    (app-server daemon)
```

daemon 自己的日志每 4～5 分钟刷一次超时，直到排查当下仍在继续：

```
2026-10-17T12:55:18Z ERROR codex_models_manager::manager: failed to refresh available models: request timed out
```

（UTC 12:55 = 本地 20:55）

这个 daemon 是在一个**没有代理环境变量**的父进程里被拉起来的；之后在任何新窗口里 `$env:HTTP_PROXY` 都追不回去，于是 `codex resume` 的 workspace routing discovery 只能等到 `-32603`。同时 `daemon-updater` 的自更新也一直失败，daemon 版本被钉在 0.162.1：

```
{"stage":"installer_fetch","outcome":"succeeded","elapsedMs":1311}
{"stage":"installer_run","outcome":"failed","elapsedMs":36025,"failure":{"kind":"other"}}
{"stage":"scheduled_update","outcome":"failed","elapsedMs":37339}
{"stage":"installer_run","outcome":"failed","elapsedMs":99313}
```

## 4. 修复动作

在**已经设好代理**的 PowerShell 窗口里：

```powershell
echo $env:HTTP_PROXY
Stop-Process -Id 41324,41788 -Force
Get-Process codex -ErrorAction SilentlyContinue     # 确认无残留
codex doctor                                        # 该命令会重新拉起 daemon，继承本窗口代理
codex exec "回 OK"                                   # 非交互先验证链路
codex resume --last; "exit=$LASTEXITCODE"
```

结果：正常。修复后的进程（三个同一秒创建，说明是 `codex doctor` 重新拉起的）：

```
PID 41084  codex.exe  21:02:55  AppData\Roaming\npm\node_modules\@openai\codex\...\bin\codex.exe   (CLI 0.163.0)
PID 34384  codex.exe  21:02:55  ~/.codex/packages/app-server-daemon/releases/0.162.1-.../bin/codex.exe (新 daemon)
PID 41876  codex.exe  21:02:55  同上                                                                 (新 daemon-updater)
```

新 daemon 日志里 `failed to refresh available models: request timed out` 计数归零。

**注意：这不是"更新好了"**。`packages/app-server-daemon/releases/` 仍是 0.162.1 为最高，`version.json` 的 `last_checked_at` 仍停在 2026-10-14，daemon-updater 这次也没升级成功。变的是 daemon 的**继承环境**：Windows 进程的 `HTTP_PROXY` 在创建那一刻定死，只有杀掉旧 daemon、在带代理的窗口里重生，链路才会通。

## 5. 根因小结（三层，缺一层都排不掉）

1. **出网层**：本机直连 `chatgpt.com` 超时，必须经 127.0.0.1:7899；codex 不读系统（IE）代理，只读 `HTTP_PROXY` / `HTTPS_PROXY` 环境变量。
2. **进程层**：`codex resume` 的 bootstrap 走常驻共享 daemon；该 daemon 在 19:55 由无代理环境拉起，客户端窗口的新 env 无法追溯生效，表现为 `-32603 workspace routing discovery timed out`，TUI 立即退出。
3. **展示层**：错误打在 alternate screen 上，退出即被清除，于是"没有任何输出就闪退"，掩盖了上面两层。

## 6. 复发预防

把代理固化到 User 级，然后**重启 Codex/ChatGPT 桌面程序本身**（它拉起的子进程才会继承）：

```powershell
[Environment]::SetEnvironmentVariable('HTTP_PROXY','http://127.0.0.1:7899','User')
[Environment]::SetEnvironmentVariable('HTTPS_PROXY','http://127.0.0.1:7899','User')
```

- `NO_PROXY` 不要包含 `chatgpt.com` / `openai.com`。
- 开机后若从"没带代理"的入口启动，同样的闪退会复现；先 `codex doctor` 看 Connectivity，再决定是否 `Stop-Process` 重生 daemon。
- 链路通了之后再执行 `codex update`，让 daemon 包从 0.162.1 跟上 CLI 0.163.0。

## 7. 尚未解决的遗留项（不是同一个 bug）

1. **会话状态库不一致**：`codex doctor` threads 段报 3 类问题——`rollout DB rows 95` 对 `active files 85`、`missing active rows 14`、`stale rows 24`、`duplicate rollout DB thread ids 1`。缺失样本全部是 `*.jsonl.zst`，即 DB 记的是未压缩路径、磁盘上文件已压缩，picker 选中这类条目仍会直接失败。处理：`codex migrate-rollouts`（先只报告）→ `codex migrate-rollouts --apply`。
2. **巨型会话**：`sessions/2026/09/18/...01a0b4c0....jsonl` 为 107.2 MB、`sessions/2026/08/16/...01a008c5....jsonl` 为 88.5 MB（21231 行，内部累计 input_tokens 约 3.94 亿）。resume 这类会话要重放全部上下文，慢且易整回合失败；`doctor` 也提示 CODEX_HOME 所在卷仅剩 11.8 GiB（告警阈值 5 GiB）。建议新开 `codex` 或 `codex fork` 取摘要继续，用 `codex archive` / `codex delete` 清理。
3. **限额与模型侧错误也曾造成同样"进去就退"**：该会话最后一条 `task_complete` 是 `You’ve hit your usage limit ... try again at 11:19 PM`，此前还有 `Selected model is at capacity`（`server_overloaded`）和 `Your access token could not be refreshed ... Please sign in again`（`unauthorized`）。鉴权现已正常（`codex login status` → Logged in using ChatGPT），但限额仍需等重置或加额度。
4. **本地 MCP 噪音**：新日志仍有 `rmcp::transport::worker ... http/request failed (http://127.0.0.1:64362|64462/stream)`，对应 config 里 clion / pycharm 两个 IDE 内置 MCP server 没在跑，无害；不用就禁用，或在 IDE 开着时使用。
5. **配置状态确认**：`config.toml` 最新 thread 设置为 `approval_policy = never`、`service_tier = priority`、`[windows] sandbox = "unelevated"`；配合 plan mode 时"退出计划模式审批"本就不易触发，值得确认是否是期望值。`doctor` 还提醒 Microsoft Defender 对 codex 及其 helper（codex.exe、codex-windows-sandbox-setup.exe、codex-command-runner.exe、codex-code-mode-host.exe）的排除项未验证。

## 8. 常用命令速查

```powershell
codex doctor                      # 安装/配置/鉴权/网络/状态库一次性体检
codex doctor --all                # 含全部 feature flag
codex login status                # 是否已登录
codex exec "回 OK"                 # 非交互验证链路（最快区分网络问题 vs 会话问题）
codex resume --last               # 跳过 picker，直接续最近会话
codex resume --all                # picker 不按当前 cwd 过滤（默认按 cwd 过滤会导致"没有可选会话"就退出）
codex migrate-rollouts            # 检查 legacy 会话与状态库不一致
codex remote-control stop         # 停 app-server daemon
Get-Content $HOME\.codex\app-server-daemon\daemon.stderr.log -Tail 20   # 看 daemon 是否仍在超时
$LASTEXITCODE                     # TUI 闪退后看真实退出码
```

关键路径：会话记录 `~\.codex\sessions\YYYY\MM\DD\rollout-*.jsonl(.zst)`；状态库 `~\.codex\state_5.sqlite`、`thread_history_1.sqlite`；daemon 与日志 `~\.codex\app-server-daemon\`；配置 `~\.codex\config.toml`；日志目录 `~\.codex\log\`。诊断时可加 `RUST_LOG=debug`。
