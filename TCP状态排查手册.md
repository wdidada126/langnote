# TCP 连接状态排查手册（Windows + WSL）

> 整理日期：2026-10-15。对应教科书 TCP 状态转移图，落到真实命令行工具：怎么看状态、怎么人为制造异常、怎么按状态定位问题。文中"案例 0"就是今天在这台机器上刚发生的真实排查。

---

## 1. TCP 状态转移图（教科书版，ASCII 重画）

### 1.1 三次握手（建连）

```
        主动方(客户端)                                    被动方(服务端)
        CLOSED
          |  active open: connect()
          v
        SYN_SENT  ------------------ SYN -->  LISTEN
          |                                   (收到SYN,回SYN+ACK)
          |  <-  SYN/ACK  --                  v
          |                              SYN_RCVD
          |  ACK -->                         |
          v                                  v
        ESTABLISHED  <==== 数据双向流动 ====>  ESTABLISHED
```

- 客户端只经过 1 个中间态 `SYN_SENT`。
- 服务端经过 `SYN_RCVD`；SYN 洪泛攻击打的就是这个队列（半连接队列 backlog）。
- 没走到 ESTABLISHED 的握手失败，最典型的两副面孔：
  - **对端 DROP（防火墙静默丢包）**：你反复重传 SYN，本地状态长期停在 `SYN_SENT`；
  - **对端 RST（端口无人监听/被拒绝）**：立刻收到 RST，connect 马上返回 `Connection refused`。
  这一对区别是第 5 节所有排查的根基。

### 1.2 四次挥手（断开）

```
        主动关闭方                                被动关闭方
        ESTABLISHED                               ESTABLISHED
          | close()                                 ^
          v                                         | FIN
        FIN_WAIT_1  ------------ FIN ---------->  (收到FIN)
          |  <- ACK -------                       CLOSE_WAIT  (等本层调 close())
          |  <- FIN -------                       LAST_ACK    (回 FIN + ACK)
        FIN_WAIT_2                                  |
          v                                         v
        TIME_WAIT  <------- ACK -------           CLOSED
          |  (2MSL ≈ 60s)
          v
        CLOSED
```

要点：
- `TIME_WAIT` 出现在**主动关闭的一方**，Windows 默认 4 分钟、Linux 默认 60s（`net.ipv4.tcp_fin_timeout`）。高并发短连接的服务器端会堆满 TIME_WAIT。
- `CLOSE_WAIT` 挂在**被动关闭方**且长期不消失 = 对端已断开，本端程序忘了 close() —— **代码泄漏，不是网络问题**。这是面试与实战双高频判据。
- RST 是"掀桌子"：跳过四次挥手直接废掉连接，来源可能是对端进程崩溃、半开连接上写数据、防火墙干预、或本端 keepalive 探活失败。

### 1.3 全状态速查表

| 状态 | 在哪端出现 | 正常吗 | 长期停留说明什么 |
|---|---|---|---|
| LISTEN | 服务端 | 正常常驻 | — |
| SYN_SENT | 客户端 | 瞬时 | 对端 DROP / 网络不通 / IP 不可达 |
| SYN_RCVD | 服务端 | 瞬时 | 半连接队列溢出（SYN flood 或 backlog 太小） |
| ESTABLISHED | 双端 | 正常 | — |
| FIN_WAIT_1/2 | 主动方 | 短暂 | 对端不回 ACK/FIN，链路中间丢包 |
| TIME_WAIT | 主动方 | 正常(2MSL) | 短连接过于频繁，端口耗尽风险 |
| CLOSE_WAIT | 被动方 | 应很快消失 | **程序没 close socket，泄漏** |
| LAST_ACK | 被动方 | 短暂 | 对端收不到最后的 ACK（断链/丢包） |

---

## 2. Windows 看 TCP 状态

### 2.1 netstat（万能老味）

```bat
netstat -ano                  :: 所有连接 + PID
netstat -ano | findstr ESTABLISHED
netstat -ano | findstr :443 | findstr SYN_SENT     :: 专查"发不出去"的连接
netstat -abno > C:\temp\net.txt :: 带进程名（要管理员 cmd）
```

PID 反查进程：`tasklist /FI "PID eq 12345"`；正向找某进程的所有连接：
```bat
netstat -ano | findstr "12345"
```

### 2.2 PowerShell（推荐，可按条件过滤聚合）

```powershell
# 各状态总览
Get-NetTCPConnection | Group-Object State | Sort Count -Desc

# 某进程（例如 ChatGPT 全家）的对外连接按端口统计
$pids = (Get-Process ChatGPT -EA SilentlyContinue).Id
Get-NetTCPConnection | Where-Object { $pids -contains $_.OwningProcess -and $_.RemotePort -ne 0 } |
    Group-Object RemotePort,State | ForEach-Object { "$($_.Name) x$($_.Count)" }

# 只看 SYN_SENT（= 正在被丢 SYN 的受害者）
Get-NetTCPConnection -State SynSent | Select RemoteAddress,RemotePort,OwningProcess

# 连接是谁生的？命令行是什么？
Get-CimInstance Win32_Process -Filter "ProcessId=12345" | Select CommandLine
```

### 2.3 连通性诊断三件套

```powershell
Test-NetConnection chatgpt.com -Port 443     # TCP 握手模拟：TcpTestSucceeded=True/False
ping chatgpt.com                             # 只测 ICMP，很多防火墙禁 ICMP —— ping 不通 ≠ TCP 不通！
tracert chatgpt.com                          # 路由路径，看断在第几跳
```

抓包（不用装东西就能用）：
```powershell
pktmon start --capture --pkt-size 0 -f C:\temp\trace.etl   # 内核级抓包
pktmon stop
pktmon etl2txt C:\temp\trace.etl                            # 转文本（或 etl2pcap 喂 Wireshark）
```

### 2.4 状态与时间参数（注册表/调优向）

```bat
netsh int ipv4 show dynamicport tcp     :: TIME_WAIT 端口回收相关
reg query "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" :: MaxUserPort 等
```

---

## 3. WSL / Linux 看 TCP 状态

### 3.1 ss（比 netstat 快，教科书实验首选）

```bash
ss -s                        # 全局摘要：estab/timewait/closed 计数
ss -tanp                     # 所有 TCP + 进程，-p 需 root
ss -tan state syn-sent       # 只看 SYN-SENT ★ 排查"连不上"第一刀
ss -tan state established '( dport = :443 or sport = :443 )'
ss -tni                      # 每条连接的重传/RTT/拥塞窗口（-i 很值钱）
ss -tan | awk '{print $1}' | sort | uniq -c   # 按状态计数
```

`ss -tni` 输出示例（排查重传就靠它）：
```
ESTAB  0  0  172.x.x.x:52310  104.x.x.x:443
   cubic wscale:7 rto:403 rtt:43.5/12.1 ato:40 mss:1448 pmtu:1500 rcv_rtt:2
   retrans:0/3            ← 重传了 3 次！丢包严重
```

### 3.2 内核计数器与 /proc

```bash
nstat -az | grep -Ei 'retrans|drop|reset'   # TcpRetransSegs/TcpExtListenDrops...
cat /proc/net/snmp | grep -A1 '^Tcp:'
ss -Htan state listen                         # 半连接队列水位:
ip tcp_info metric 4                          # 新内核直读连接详情
```

`tcpdump`（本机未装，`sudo apt install tcpdump` 后）：
```bash
sudo tcpdump -i eth0 -nn 'tcp port 443 and (tcp[tcpflags] & tcp-syn != 0)'  # 只看握手
sudo tcpdump -i any -nn host 127.0.0.1 and port 20800
```

### 3.3 tc netem —— 模拟网络异常的瑞士军刀（第 4 节用）

```bash
sudo tc qdisc add dev eth0 root netem delay 200ms 50ms     # 加延迟
sudo tc qdisc add dev eth0 root netem loss 20%             # 丢 20%
sudo tc qdisc add dev eth0 root netem duplicate 5%         # 重复包
sudo tc qdisc change dev eth0 root netem reorder 25%       # 乱序
sudo tc qdisc del dev eth0 root                            # ★ 一键恢复正常
```

WSL2 注意：WSL2 走 NAT 虚拟网卡，`tc` 对**从 Windows 侧发起**的流量无效，要在 WSL 内部发起连接（如 `curl`、`wget`）做实验；另外新版 WSL 若开了 mirrored 网络模式则行为不同，实验前 `wslinfo --networking-mode` 确认。

---

## 4. 模拟网络异常（lab 素材）

| # | 想模拟什么 | Windows 做法 | WSL/Linux 做法 | 观察到的状态特征 |
|---|---|---|---|---|
| A | 静默丢包(DROP) | 防火墙出站规则 Block（Actions 里 Block 而非 Allow；默认 Block 发 RST 需配 `netsh advfirewall set currentprofile firewallpktaction block`） | `iptables -A OUTPUT -d <ip> -j DROP` | 本地 `SYN_SENT` 长期停留、反复重传，无 RST |
| B | 拒绝(RST/refused) | 直接连一个没人听的端口 | 同上但用 `-j REJECT` | 秒回 `Connection refused`，抓包见 RST |
| C | 高延迟/抖动 | clumsy 工具（Delay 200ms） | `tc netem delay 200ms` | 仍 ESTABLISHED，但 `ss -tni` rto 变大、吞吐骤降 |
| D | 随机丢包 | clumsy: Drop by probability | `tc netem loss 20%` | 重传计数上涨，大文件传输明显变慢甚至断 |
| E | 乱序/重复 | clumsy reorder | `tc netem reorder 25% duplicate 5%` | 抓包看到乱序，SACK 重传变多 |
| F | 中途断链拔线 | 禁用网卡 / `wsl --shutdown` | `ip link set eth0 down` | 已 ESTABLISHED 的连接不会立刻报错，写数据后才 `LAST_ACK`/超时（TCP 的"哑巴断链"） |
| G | 半开连接(half-open) | A 拔网线 B 保留；A 恢复后 B 写数据 | 同 left | B 先发数据收 RST，连接"看起来在、实际死" |
| H | 代理/中间人端口挂掉 | 把 20800 代理进程杀掉 | `fuser -k 20800/tcp` | 客户端连 127.0.0.1:20800 → 立刻 refused（本机没人听=RST，不是 DROP） |
| I | SYN 洪泛打满半连接队列 | 别在家玩 😄 | `hping3 -S -flood` 打靶机 | 服务端 `SYN_RCVD` 暴涨，`ss -s` 中 ListenOverflows/ListenDrops>0 |

实验方法论（每个异常都跑同一套流程）：
```bash
# WSL 里一边制造流量…
curl -o /dev/null -sS https://chatgpt.com &
# …一边同时观察三个维度
watch -n1 'ss -tan state syn-sent; ss -s; nstat -az 2>/dev/null | grep TcpRetransSegs'
```
Windows 侧对应用 `Get-NetTCPConnection` 的循环，或 Resource Monitor → Network 看每连接实时吞吐。

---

## 5. Lab 排查案例

### 案例 0（今天本机实录）：ChatGPT 桌面版 "reconnecting"

**现象**：点带 `--proxy-server` 的快捷方式启动 ChatGPT，UI 正常了但界面反复显示 reconnecting。

**排查过程**：

```powershell
# 1. 先看"谁"在直连——按进程分组看远端端口和状态
$pids = (Get-Process ChatGPT,codex -EA SilentlyContinue).Id
Get-NetTCPConnection | Where-Object { $pids -contains $_.OwningProcess -and $_.RemotePort -ne 0 } |
    Group-Object RemotePort,State
# 结果：
#   ChatGPT.exe  -> 20800 Established x14   (UI 走代理，正常)
#   codex.exe    -> 443 SynSent x16          (后端直连 443，SYN 全被丢!)
```

**判读**：`SynSent` 长期堆积 = 教科书 1.1 的"对端 DROP"特征（GFW 静默丢 443 SYN，不回 RST，所以既不报 refused 也不超时死掉，就是无限重连）。UI 和后端是两个不同网络栈：Chromium 吃命令行参数；Rust 的 reqwest 只吃环境变量。而 UWP/Appx 经 `shell:AppsFolder` 启动**不继承调用方会话环境变量** → 代理失效。

**处置**：把 `HTTP_PROXY/HTTPS_PROXY` 写入用户级环境变量（桌面 SetProxy-20800.bat），重启 app 后：

```
codex conns:  20800 Established x5   ✔
```

**教训**：① 同一个"app"可能有多套网络栈，代理开关不通用；② `SynSent x N` 和 `TcpTestSucceeded=False 且无 RST` 是"被 DROP"的黄金指纹；③ `Test-NetConnection` 的 `PingSucceeded=False` 别当回事（ICMP 常被禁），以 `TcpTestSucceeded` 为准。

### 案例 1：TIME_WAIT 堆积，端口耗尽

**症状**：压测/爬虫服务跑一段时间后 `connect: Cannot assign requested address`。
```bash
ss -s                          # timewait 28000 ← 异常
ss -tan state time-wait | wc -l
```
**判据**：TIME_WAIT 出现在**我方**=我方是主动关闭方 → 客户端型服务短连接太多。
**处置**：改连接池/keep-alive 复用（治本）；`net.ipv4.tcp_tw_reuse=1`（Linux 可用）或扩大 dynamicport 范围。

### 案例 2：CLOSE_WAIT 泄漏

**症状**：服务器 `ss -s` 里 closed 很高；按进程数：
```bash
ss -tan state close-wait | wc -l        # 持续增长
ss -tanp state close-wait | grep -oP 'pid=\d+' | sort | uniq -c | sort -rn | head
```
**判据**：CLOSE_WAIT 在被动方且不掉 = 对端早已 FIN 走了，我方程序没调 close()。**这是 bug，不是网络问题**。重启进程只能止血，翻代码找未关闭 socket 的分支（常见：异常路径漏 finally / 连接对象未析构）。

### 案例 3：连不上，三步定 DROP 还是 REFUSED

```powershell
Test-NetConnection 10.0.0.5 -Port 8080
# 秒失败 TcpTestSucceeded=False 且立刻有 RST（抓包可见） → REFUSED：服务没起/端口错
# 挂 21s 才超时，本地停 SYN_SENT                            → DROP：防火墙拦截/路由黑洞
```
对照实验：`iptables -j REJECT` vs `-j DROP` 抓包看 RST 有无，就是教科书"重传 vs 立即失败"的活体演示。

### 案例 4：连接"看起来在"但对端已死（half-open）

**症状**：拔网线/VM 快照回滚后，客户端仍显示 ESTABLISHED，发第一条消息才炸。
```bash
ss -tni            # 对端无响应，重传窗口耗尽
nstat -az | grep TcpExtTCPTimeouts
```
**判据**：TCP 没有心跳义务，空闲连接不发包就不会发现链路已死——教科书叫"哑终端"，工程叫半开连接。
**处置**：应用层心跳（WebSocket ping）、或调短 `tcp_keepalive_time`（默认 7200s 太久）。

### 案例 5：代理活着但上游死了

**症状**：浏览器能开百度不能开 chatgpt —— 本机到代理 `127.0.0.1:20800` 是 `ESTABLISHED`（本地这段没问题！），代理进程再去连真目标时被 DROP。
**排查方向**：状态只能告诉你"本机→代理 OK"；断点在代理之后，要去看代理自己的日志/它的外连状态。教训：**看到 ESTABLISHED 别急着结案，看清对端地址是谁**——连到 127.0.0.1 的 ESTABLISHED 不代表出了机房门。

---

## 6. 一页速查

```text
状态指纹 → 结论
  SYN_SENT 长期存在，无 RST        = 路径被 DROP（防火墙/GFW/路由黑洞）
  connect 秒报 refused             = 对端 RST：没人监听 / 被 REJECT
  SYN_RCVD 暴涨(服务端)            = 半连接队列溢出 / SYN flood
  TIME_WAIT 海量(我方主动关)        = 短连接滥用 → 连接池
  CLOSE_WAIT 不掉(我方被动)         = 代码泄漏 socket 未 close
  LAST_ACK 滞留                   = 最后的 ACK 丢了（链路问题）
  ESTAB 但 ss -tni 见 retrans 增长  = 中间丢包，跑 netem/丢包实验复现
  ESTAB 到 127.0.0.1 的代理         = 只证明本机一段通，断点可能在代理之后
```

工具矩阵：`Windows: netstat -ano / Get-NetTCPConnection / Test-NetConnection / pktmon`；`WSL: ss -tanp / ss -tni / nstat / /proc/net/tcp / tcpdump(需装) / tc netem / iptables`。
