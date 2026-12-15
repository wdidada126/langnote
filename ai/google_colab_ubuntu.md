# Google Colab CLI 实操记录（WSL2 / Ubuntu 26 云服务器通用）

> 实测时间：2026-12-14
> 实测环境：Windows 11 26H2（build 26300）+ WSL 2.7.13 + Ubuntu 24.04（noble），宿主代理 Clash Verge（verge-mihomo，混合端口 7897）与 Shadowsocks（20800）
> 目标环境之二：一台 Ubuntu 26 云服务器（headless，无浏览器、无桌面会话）
> 结论先行：整套流程能不能跑通，取决于三件事——**代理是否进去**、**token 是否有地方落盘**、**授权码是否喂给了同一个进程**。任何一条不满足，表现都是"命令卡住不动"。

---

## 0. 版本与路径清单

| 项 | 值 |
|---|---|
| uv | 0.13.15（`~/.local/bin/uv`） |
| google-colab-cli | v0.8.1（`~/.local/bin/colab`） |
| 工具 venv | `~/.local/share/uv/tools/google-colab-cli/`（内部 Python 3.12） |
| 代理注入脚本 | `~/.wsl_host_proxy.sh`（`~/.bashrc`、`~/.profile` 各接一行） |
| keyring 后端配置 | `~/.config/python_keyring/keyringrc.cfg` |
| OAuth token 落盘 | `~/.local/share/python_keyring/keyring_pass.cfg`（600） |
| CLI 会话状态/日志 | `~/.config/colab-cli/{sessions.json,settings.json,colab.log}` |
| 远端工作目录 | `/content`（实例销毁即丢） |

---

## 1. 网络：代理先通，否则后面全是"卡住"

### 1.1 WSL 走宿主代理（Win11 最省事的做法：镜像网络）

`%USERPROFILE%\.wslconfig`：

```ini
[wsl2]
networkingMode=mirrored
```

要点：

- 改完必须 `wsl --shutdown` 才生效（会杀掉所有 WSL 进程）。
- 生效标志：WSL 里 `ip -4 addr` 能看到和宿主同一张网卡同一网段（本次是 `192.168.31.174/24`），并且 `curl -x http://127.0.0.1:7897 https://www.google.com` 直接通。
- 镜像模式下 WSL **直接可用宿主的 127.0.0.1**，所以代理端口填 `127.0.0.1:7897` 就行，不用查宿主 IP、不用改防火墙、不用 `host.docker.internal`。
- 实测两个端口都能用：7897（verge-mihomo 混合端口，最快，`pypi` 3.1 MB 秒下）、20800（Shadowsocks，`api.github.com` 走它 200、走 7897 反而 403，可作备选）。

### 1.2 环境变量注入脚本 `~/.wsl_host_proxy.sh`

```bash
# WSL 共享 Windows 主机代理
_wsl_proxy_port="${WSL_PROXY_PORT:-7897}"

_wsl_proxy_apply() {
  export PROXY_ADDR="127.0.0.1:${_wsl_proxy_port}"
  export http_proxy="http://${PROXY_ADDR}"
  export https_proxy="http://${PROXY_ADDR}"
  export HTTP_PROXY="$http_proxy"
  export HTTPS_PROXY="$https_proxy"
  export all_proxy="socks5://${PROXY_ADDR}"
  export ALL_PROXY="$all_proxy"
  export no_proxy="localhost,127.0.0.1,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16,.local"
  export NO_PROXY="$no_proxy"
}

_wsl_proxy_reachable() {
  timeout 1 bash -c "exec 3<>/dev/tcp/127.0.0.1/${_wsl_proxy_port}" 2>/dev/null
}

proxy_on()  { _wsl_proxy_apply; echo "[proxy] on -> ${PROXY_ADDR}"; }
proxy_off() { unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY all_proxy ALL_PROXY no_proxy NO_PROXY PROXY_ADDR; echo "[proxy] off"; }
proxy_status() {
  echo "PROXY_ADDR=${PROXY_ADDR:-<unset>}"
  _wsl_proxy_reachable && echo "代理端口可连通" || echo "代理端口不可连通"
  printf "联网自检: HTTP %s (204 正常)\n" \
    "$(curl -s -m 8 -o /dev/null -w '%{http_code}' https://www.gstatic.com/generate_204)"
}

# 启动 shell 时自动探测：宿主代理在线才注入，避免代理没开把网络搞死
if _wsl_proxy_reachable; then _wsl_proxy_apply; fi
```

接入（`~/.bashrc` 和 `~/.profile` 各加一行）：

```bash
[ -f "$HOME/.wsl_host_proxy.sh" ] && . "$HOME/.wsl_host_proxy.sh"
```

### 1.3 三个必踩的坑

1. **非交互调用不读 `.bashrc`**：`wsl -d Ubuntu -- colab sessions` 这种跑法拿不到代理变量，必然卡住。要用 `wsl -d Ubuntu -- bash -lc 'colab sessions'`。
2. **`sudo` 清空环境变量**：`sudo apt-get update` 不带代理会走直连。要么 `apt-get -o Acquire::http::Proxy=http://127.0.0.1:7897 ...`，要么写 `/etc/apt/apt.conf.d/95proxy`：

   ```
   Acquire::http::Proxy "http://127.0.0.1:7897";
   Acquire::https::Proxy "http://127.0.0.1:7897";
   ```
3. **"卡死"的真实长相**：`ss -tnp` 看到进程停在 `SYN-SENT` 到 `[2401:...]:443`（IPv6 直连 Google）。这说明它在绕过代理，不是网络慢。本次第一次踩就是这条。

### 1.4 云服务器上怎么配

服务器没有"镜像网络"这回事，二选一：

- 服务器自己能出国：`/etc/profile.d/proxy.sh` 里 export 上面的变量（地址换成实际网关）；
- 服务器在墙内：用 SSH 隧道最省事，本地建 socks，服务器上用 socks5：

  ```bash
  # 服务器侧（或本地 -D 到服务器）
  export all_proxy="socks5h://127.0.0.1:1080"
  export http_proxy="http://127.0.0.1:1080"
  export https_proxy="$http_proxy"
  ```

  注意 `all_proxy` 用 `socks5h://`（DNS 也走隧道）。

---

## 2. 安装 uv + colab CLI

```bash
# 代理可用后
curl -LsSf https://astral.sh/uv/install.sh -o /tmp/uv-install.sh && sh /tmp/uv-install.sh
export PATH="$HOME/.local/bin:$PATH"     # 官方安装脚本会提示把 ~/.local/bin 加进 PATH

uv tool install google-colab-cli
colab version        # Version: 0.8.1
```

注意：

- `colab --version` 不存在，用 `colab version`。
- 工具装在独立 venv，**给它加依赖要用**：`uv pip install --python ~/.local/share/uv/tools/google-colab-cli/bin/python <pkg>`；直接 `pip install` 到系统环境没用。
- uv 装 Python 解释器不是必需的，`uv tool` 用系统 python3 建 venv（本次系统 3.12，远端 Colab 是 3.13.18）。

---

## 3. 首次授权：它是"复制授权码"，不是本地回调

`colab` 用的是 OAuth installed-app + PKCE，但 `redirect_uri` 指向 `https://sdk.cloud.google.com/applicationdefaultauthcode.html`——浏览器授权完**在网页上显示一串 code，让你粘回终端**。

这带来两个好处：**没有浏览器的服务器也能授权**（URL 在本机开）；也带来一个陷阱：**code 与当前进程的 `code_verifier` 绑定，喂给另一个进程必然失败**。

### 3.1 人工姿势（推荐给交互终端）

```bash
colab sessions      # 或任意命令；首次会打印授权 URL 并等待输入
# 浏览器打开 URL → 选账号 → 允许（scope 里有 colab / drive.file，列表很长）
# 复制页面上的 authorization code → 粘贴回终端回车
```

若报 `Aborted.`，说明 stdin 是 EOF（不是交互终端），去真终端里重来。

### 3.2 自动化姿势（无交互终端，本次实际用的）

用 FIFO 把"等待输入"和"喂码"解耦，进程一直活着，code 与 verifier 就不会错配：

```bash
mkfifo /tmp/colab_auth_in
tail -f /dev/null > /tmp/colab_auth_in &            # 占住写端，防止读端 EOF
PYTHONUNBUFFERED=1 colab sessions < /tmp/colab_auth_in > /tmp/colab_auth.log 2>&1 &

# 10 秒后取 URL（日志有提示后才会出现）
grep -o 'https://accounts.google.com[^ ]*' /tmp/colab_auth.log > /tmp/colab_auth_url.txt

# 授权拿到 code 之后，喂进去
printf '%s\n' "$CODE" >> /tmp/colab_auth_in
```

两个细节：

- **必须 `PYTHONUNBUFFERED=1`**：输出重定向到文件时 Python 是块缓冲，不加的话只能看到"最后一行"，会误判成卡死。
- `tail -f /dev/null` 这个写端要保持存活，否则 FIFO 读端会收到 EOF 直接 `Aborted.`。

---

## 4. token 落在哪里（第二个必翻车点）

CLI 的存法（`colab_cli/auth.py`）：

- `keyring.set_password("google-colab-cli", "oauth_token", token_json)`，service/user 名固定；
- 旧路径 `~/.config/colab-cli/token.json` 现在只读，用于迁移老用户，新写入不再走它。

**没有可用 keyring 后端时**：授权能成功，但保存失败，提示 `Could not save the OAuth token to the OS keyring ... You will be asked to sign in again on the next command.`，于是每条命令都要重新授权一次（我第一次就因为这条白费一个 code）。

### 方案 A：`keyrings.alt` 明文文件（WSL 与无桌面服务器都推荐）

```bash
uv pip install --python ~/.local/share/uv/tools/google-colab-cli/bin/python keyrings.alt
mkdir -p ~/.config/python_keyring
cat > ~/.config/python_keyring/keyringrc.cfg <<'EOF'
[backend]
default-keyring = keyrings.alt.file.PlaintextKeyring
EOF
chmod 600 ~/.local/share/python_keyring/keyring_pass.cfg
```

- token 以 base64 存在 `~/.local/share/python_keyring/keyring_pass.cfg`（实测 1369 字节，含 `[google_2Dcolab_2Dcli] oauth_5ftoken`）。
- 优点：无守护进程、无弹窗、重启后照样可读；缺点：明文（600 权限）。
- 必须显式写 `keyringrc.cfg`：不写的话 keyring 只找到"非推荐后端"，仍会报 `No recommended backend was available` 并退回"保存失败"。

### 方案 B：SecretService + gnome-keyring（**实测不推荐用于自动化**）

实测过程：

```bash
apt-get install -y gnome-keyring libsecret-tools      # 会自带 systemd user socket
systemctl --user start gnome-keyring-daemon.socket    # 总线上出现 Secret Service
printf '\n' | gnome-keyring-daemon --unlock --components=secrets   # 用空口令临时解锁 login keyring
```

结论（本次实测）：

- WSL 里 **没有 PAM 把登录口令传给 gnome-keyring**，所以守护进程一重启，集合立刻回到 locked，读取报 `Failed to unlock the collection!`，解锁会弹 pinentry 密码框（Windows 密码不是 keyring 密码，必然对不上）。
- 空口令 `--unlock` 只对当前进程有效，重启即失效；想真正自动解锁，得让 keyring 用有口令的 login 集合并每次都解锁，属"有交互"的方案。
- 最终处理：回退到方案 A，并 `systemctl --user mask gnome-keyring-daemon.socket gnome-keyring-daemon.service` 防止再弹密码框。

如果一定要"加密落盘"又不想要守护进程，可选 `keyrings.alt.file.EncryptedKeyring`（本地密钥文件做 AES，比明文好一档，但密钥也在本机）。

### 方案 C：ADC（云服务器正文做法，官方推荐的无 keyring 路径）

```bash
gcloud auth application-default login \
  --scopes=openid,https://www.googleapis.com/auth/cloud-platform,https://www.googleapis.com/auth/userinfo.email,https://www.googleapis.com/auth/colaboratory
colab --auth adc sessions
```

ADC 的凭据由 gcloud 管理并自动刷新，完全不碰 keyring。**此路径未在本机实测**，属官方文档给出的替代方案；服务器上若已装 gcloud，优先用它。

---

## 5. 实例操作（实测记录）

```bash
colab new -s cuda-dev --gpu T4      # 本次 3 秒到 READY
colab sessions                      # [cuda-dev] gpu-t4-s-ass1a0-2ti3wa2ombhtx | Hardware: T4 | Variant: GPU
colab status -s cuda-dev            # Status: IDLE
echo 'print("Hello Colab")' | colab exec -s cuda-dev     # Hello Colab / 3.13.18
colab ssh -s cuda-dev -- nvidia-smi                       # Tesla T4, 15360MiB
colab usage                         # 余额 / 计费速率
colab stop -s cuda-dev              # Session terminated.
```

实测环境信息：

| 项 | 值 |
|---|---|
| GPU | Tesla T4（15360 MiB，P8 待机 10W/70W） |
| CPU / 磁盘 | `nproc` = 2；`/content` 236 G |
| Python | 3.13.18 |
| 已带工具 | `nvcc / ptxas / cuda-gdb / compute-sanitizer / cuobjdump / nvdisasm / ncu / nsys / cmake / gcc / g++` |
| 缺 | `gdb`（x86-64 汇编调试要自己 `apt-get install -y gdb`，Colab 直连外网不需要代理） |

计费与生命周期：

- `colab usage` 显示 `Usage rate: 1.32/hr`（T4 标准档），**IDLE 也在计费**；`colab stop` 后速率归零。本次起停一轮消耗 0.05 单位。
- 实例销毁后 `/content` 全部丢失，产物要 `colab download` 或挂 Drive（`colab drivemount`）。
- `colab ssh -s NAME -- CMD` 适合脚本化（不用交互 shell）。

---

## 6. 迁移到 Ubuntu 26 云服务器（headless）清单

同一条流水线，差异只有四处：

| 差异点 | 云服务器上的做法 |
|---|---|
| 代理 | 不能靠 `networkingMode=mirrored`；写 `/etc/profile.d/proxy.sh` 或本地 `ssh -D 1080` + `all_proxy=socks5h://127.0.0.1:1080` |
| keyring | **没有 D-Bus 用户会话/Secret Service，别装 gnome-keyring**；用方案 A（明文 600）或方案 C（ADC） |
| 浏览器 | 授权 URL 在自己电脑上打开，code 复制回服务器终端即可（流程本身就是复制粘贴） |
| 长任务 | 用 `tmux new -s colab` 或 `setsid nohup`，避免 SSH 断线把 `colab new/exec` 杀掉 |

其他提醒：

- 服务器不需要 GPU，Colab 只是控制端；`colab ssh`/`exec` 走 443 上的 WebSocket，普通 NAT/防火墙即可。
- Ubuntu 26 的默认 Python 版本更新，但 `uv tool` 自带 venv，只要系统 Python ≥ 3.9 就行。
- 服务器上到 Colab 的流量同样要过代理，**否则症状还是"命令卡住"**——先 `curl -x $https_proxy -I https://colab.research.google.com` 确认再往下走。
- 建议把三个状态文件纳入备份：`~/.config/colab-cli/sessions.json`（会话映射）、`keyring_pass.cfg`（token）、`~/.config/python_keyring/keyringrc.cfg`（后端选择）。

---

## 7. 命令速查

| 命令 | 用途 |
|---|---|
| `colab version` | 版本（不是 `--version`） |
| `colab sessions` | 列出服务端活动实例；也是触发/校验授权的最快命令 |
| `colab new -s NAME --gpu T4` | 建实例 |
| `colab status -s NAME` | 状态/硬件 |
| `colab exec -s NAME` | 管道或 `-f file.py` 执行代码 |
| `colab ssh -s NAME` / `-- CMD` | 交互 shell / 一次性远程命令 |
| `colab upload LOCAL REMOTE`、`colab download REMOTE LOCAL` | 传文件 |
| `colab install -s NAME pkg...` | 远端装包（内部走 uv） |
| `colab usage` / `colab stop -s NAME` | 计费 / 释放 |
| `colab skill`、`colab readme` | 看 agent 用的 SKILL.md 与完整说明 |
| `colab logout` | 清 token |

---

## 8. 踩坑时间线（按发生顺序，便于对照排错）

1. WSL 里 `curl https://www.google.com` 直连失败 → 确认 `.wslconfig` 的 mirrored 已生效、`127.0.0.1:7897` 可连通。
2. 装好 uv/colab 后 `colab sessions` "卡住" → 其实在等粘贴授权码，非 TTY 时没有提示（`PYTHONUNBUFFERED=1` + 日志文件才看得见）。
3. 第一个 code 输进去后提示 keyring 保存失败 → token 只在内存里，进程一退就没了。
4. 重启进程重新授权，仍然卡 → `ss -tnp` 发现进程**没继承 `http_proxy`**，直连 `oauth2.googleapis.com` 的 IPv6 停在 `SYN-SENT`。带代理后立刻通。
5. 持久化：装 `keyrings.alt` + 指定 `PlaintextKeyring`，此后 `colab` 不再要求登录。
6. 尝试上加密后端（gnome-keyring）：每次守护进程重启 keyring 变 locked、弹 pinentry 密码框，空口令解锁不持久 → 回退方案 A 并 mask 掉相关 unit。

**一句话总结**：先证明"带代理能连上 Google"，再确认"token 有地方存"，最后才谈授权码——顺序错了，看到的全是"卡住"。