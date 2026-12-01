# 修改 codex 代理端口后是否要重启后台进程（PowerShell / cmd 命令）

> 记录时间：2026-11-08
> 场景：`~/.codex/.env` 里把代理端口从 7899 改到 20800（或其他端口）后，codex 是否已生效。

## 结论：必须重启 codex 后台进程（app-server daemon）

原因（来自 `chatgpt_codex_env_setup_troubleshooting` 仓库的核心结论）：
daemon 在**被创建那一瞬间**把环境变量抓走，之后无论改 `~/.codex/.env` 还是改 `$env:`，
它都收不到。所以只改端口不重启 = 白改。

便利点：现行方案用 `~/.codex/.env`（由 codex 进程自己加载，不依赖窗口 env），
因此**重启命令在任意窗口执行都行**，不需要「带代理的窗口」，也不需要手动设 `$env:`。

---

## PowerShell（推荐，pwsh 7 / Windows PowerShell 5.1 均可用）

```powershell
# ① 改端口（把 20800 换成你要的端口，例如 7899）
$f = "$HOME\.codex\.env"
Copy-Item $f "$f.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
@(
  '# codex 专属代理，只被 codex 加载',
  'http_proxy="http://127.0.0.1:20800"',
  'https_proxy="http://127.0.0.1:20800"',
  'no_proxy="localhost,127.0.0.1"'
) | Set-Content $f -Encoding UTF8

# ② 重启后台进程（关键！）
Get-CimInstance Win32_Process -Filter "Name='codex.exe'" |
  Where-Object { $_.CommandLine -match 'app-server' } |
  ForEach-Object { taskkill /PID $_.ProcessId /F }
codex app-server daemon restart

# ③ 验证（应看到 Established, 127.0.0.1, 20800 xN）
$p = (Get-Content "$HOME\.codex\app-server-daemon\daemon.pid" -Raw | ConvertFrom-Json).pid
Get-NetTCPConnection -OwningProcess $p | Group-Object State,RemoteAddress,RemotePort |
  ForEach-Object { $_.Name }

# ④ 真实往返
codex exec --sandbox read-only --skip-git-repo-check "只回复两个字母：OK"
```

---

## cmd

cmd 的 `echo` 会把引号吃掉，所以**不要写带引号的值** —— `.env` 支持无引号写法（已实测）：

```cmd
:: ① 改端口（20800 换成你的端口）
copy "%USERPROFILE%\.codex\.env" "%USERPROFILE%\.codex\.env.bak"
(echo http_proxy=http://127.0.0.1:20800& echo https_proxy=http://127.0.0.1:20800& echo no_proxy=localhost,127.0.0.1) > "%USERPROFILE%\.codex\.env"

:: ② 重启后台进程
for /f "tokens=2 delims=," %a in ('wmic process where "name='codex.exe'" get ProcessId^,CommandLine /format:csv ^| findstr /i app-server') do @taskkill /PID %a /F
codex app-server daemon restart

:: ③ 验证（看返回 JSON 里的 pid，再用 netstat 查）
type "%USERPROFILE%\.codex\app-server-daemon\daemon.pid"
netstat -ano | findstr 20800
codex doctor --summary
```

> cmd 第②步的 `wmic` 在较新 Windows 上可能已被移除。更稳的替代（cmd 里调 PowerShell）：
>
> ```cmd
> powershell -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='codex.exe'\" | ? { \$_.CommandLine -match 'app-server' } | %% { taskkill /PID \$_.ProcessId /F }"
> codex app-server daemon restart
> ```

---

## 只想「临时换端口」、不改 .env 的做法

临时试端口、不改文件时，**必须**在「带代理的窗口」里杀 daemon 并重启
（`.env` 没变，得靠窗口 env 顶上）：

```powershell
$env:HTTP_PROXY='http://127.0.0.1:7899'; $env:HTTPS_PROXY='http://127.0.0.1:7899'; $env:NO_PROXY='localhost,127.0.0.1'
Get-CimInstance Win32_Process -Filter "Name='codex.exe'" | ? { $_.CommandLine -match 'app-server' } | % { taskkill /PID $_.ProcessId /F }
codex app-server daemon restart
```

但按文档复盘，这个方案**窗口一关就失效**（VS Code / 桌面 app 拉起的 daemon 依然无代理），
长期还是改 `.env` + 重启最稳。

---

## 三个必须注意的点

1. **重启 daemon 会断掉所有共享它的 `codex resume` TUI 会话**，正在跑的任务会中断
   （文档明确写了「执行前先跟用户确认」）。
2. **别漏 `no_proxy=localhost,127.0.0.1`** —— 否则 codex 连本地控制 socket / MCP 端口
   会被塞进代理，自连自死循环。
3. 改完只认「新 daemon」：`daemon.pid` 里的 pid 会变，验证时要看**新 pid** 的出站连接，
   别看旧进程。

---

## 附：本次实测的验证结果（2026-11-08）

- 新 daemon 出站连接：`Established, 127.0.0.1, 20800 x3`
- `codex doctor`：websocket `HTTP 101`、inference `reachable (HTTP 405)`、CDN `200`
- `codex exec --sandbox read-only --skip-git-repo-check "只回复两个字母：OK"` → `OK`，exit 0，
  模型 `gpt-6.1-sol`

参考：
- `D:\develops\git\github\chatgpt_codex_env_setup_troubleshooting\proxy-env-mechanism.md`
- `...\win\daemon-proxy-without-global-env.md`
- `...\troubleshooting-checklist.md`
