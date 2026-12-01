# Windows OpenSSH 报 "Bad owner or permissions" —— 原因与修复记录

时间：2026-10-18
机器：LAPTOP-WDIDADA（win11）
影响命令：`ssh k3s-master "k3s kubectl -n headlamp create token headlamp-viewer --duration=24h"`

---

## 1. 现象

在 **PowerShell / Windows Terminal** 里执行 ssh 直接失败，连 config 都没读进去：

```
PS D:\develops\terminal-1.23.20211.0> ssh k3s-master "k3s kubectl -n headlamp create token headlamp-viewer --duration=24h"
Bad permissions. Try removing permissions for user: UNKNOWN\\UNKNOWN (S-1-5-21-4292564892-2320856531-4151719703-4274709817) on file C:/Users/wdidada/.ssh/config.
Bad owner or permissions on C:\\Users\\wdidada/.ssh/config
```

关键点：报错的是 **`UNKNOWN\UNKNOWN` + 一串 SID**，说明 Windows 已经解析不出这个账号是谁了（孤儿 SID），
但它对文件**拥有写权限**。

同一个命令在 **Git Bash** 里一直是好的（本次排障全程用 Git Bash 连 k3s-master，无一失败）。

---

## 2. 原因

两条独立机制撞在一起：

**（1）Windows OpenSSH 强制检查文件 ACL。**
`C:\Windows\System32\OpenSSH\ssh.exe` 读 `~/.ssh/config` 和私钥前，会确认"除了我（和 SYSTEM/Administrators）
没有别人能写这个文件"。只要 ACL 里存在任何**其他主体的写权限**，就直接拒绝读取并报 `Bad owner or permissions`。
这是设计行为，不是 bug —— 防止别的账号往你的 ssh 配置里塞 `ProxyCommand` 之类的后门。

**（2）这个写权限是从用户目录继承来的。**
逐层查 ACL（`icacls <路径>`）的结果：

| 层级 | 孤儿 SID 那条 ACE | 含义 |
|---|---|---|
| `C:\Users\wdidada` | `(OI)(CI)(RX,W)` **没有 `(I)`** | **显式**，且带 OI/CI → 会向下传播文件和子目录，这就是**源头** |
| `C:\Users\wdidada\.ssh` | `(I)(OI)(CI)(RX,W)` | 继承来的 |
| `C:\Users\wdidada\.ssh\config` | `(I)(RX,W)` | 继承来的 ← ssh 就是嫌这条 |
| `C:\Users\wdidada\.ssh\win_r630_proxmox_vm_192.168.31.77_ed25519`（私钥） | 无 | 干净，只有 `Administrators:(F)` / `SYSTEM:(F)` / `wdidada:(M)` |

所以问题只在 `config` 一个文件上，私钥是好的。

**为什么 Git Bash 不受影响**：`which ssh` → `/usr/bin/ssh`，那是 MSYS2/Cygwin 编译的 OpenSSH，
它按 POSIX 权限位判断，不查 Windows ACL，因此完全无视这条规则。
**这不是"Git Bash 更安全"，只是两套 ssh 实现的标准不同** —— 别把"Git Bash 能用"当成"Windows 侧配置没问题"的证据。

---

## 3. 已执行的修复（只动了 config 一个文件）

```powershell
# 1) 断掉继承：把 config 上所有继承来的 ACE 去掉（包括孤儿 SID 那条，也包括 SYSTEM/Administrators）
icacls $env:USERPROFILE\.ssh\config /inheritance:r

# 2) 重新给当前用户一条显式权限
icacls $env:USERPROFILE\.ssh\config /grant:r "wdidada:F"
```

结果（`icacls $env:USERPROFILE\.ssh\config`）：

```
C:\Users\wdidada\.ssh\config LAPTOP-WDIDADA\wdidada:(F)
```

只剩一条你自己的显式 ACE，孤儿 SID 消失。

> 注意：`/remove` **删不掉继承型 ACE**。先试过
> `icacls config /remove "*S-1-5-21-…-4274709817"`，返回 `Successfully processed 0 files`、ACL 原样不动，
> 因为带 `(I)` 的条目是动态算出来的、文件上并不存储。必须 `/inheritance:r` 断继承再显式授权。
>
> 另：在 Git Bash 里跑 `icacls` 要加 `MSYS_NO_PATHCONV=1`，否则 `/remove`、`/inheritance:r` 会被
> MSYS 当成 Unix 路径翻译成 `C:/Program Files/Git/remove` 而报 `Invalid parameter`。

---

## 4. 验证

用真正的 Windows OpenSSH（不是 Git Bash 那个）复测：

```powershell
ssh k3s-master "k3s kubectl -n headlamp get pod,svc --no-headers"
```

输出正常（`pod/headlamp-74c4cd8c4c-gb7qn 1/1 Running`、`service/headlamp NodePort … 443:30090`），
`Bad permissions` 不再出现 → 修复生效。

---

## 5. 根因还没清（可选，建议做）

第 3 节是"治标"：只修了 `config`。**`.ssh` 下以后新建的文件还会从 `C:\Users\wdidada` 继承到那条写权限**，
比如再生成一把新 key，就会以完全相同的姿势报错。

一次清干净（删掉源头那条孤儿 SID 的 ACE；子目录里的 `(I)` 项是动态计算的，父级删了它们自动消失）：

```powershell
icacls $env:USERPROFILE /remove "*S-1-5-21-4292564892-2320856531-4151719703-4274709817"
```

评估：这是**纯收紧权限** —— 被删的主体是一个系统已经无法解析的账号，没有任何在用程序依赖它。
操作可逆（`icacls $env:USERPROFILE /grant "*S-1-5-21-…-4274709817:(OI)(CI)(RX,W)"` 能加回去）。
代价是它作用于整个用户目录树，所以留给你自己决定何时执行。

执行后复测：

```powershell
icacls $env:USERPROFILE\.ssh\config      # 期望：只剩 wdidada，且不再有孤儿 SID
```

---

## 6. 顺手记下的相关事实

- `~/.ssh/config` 里 `Host k3s-master` 解析为：`user root`、`hostname 192.168.31.77`、
  `IdentitiesOnly yes`、`IdentityFile C:/Users/wdidada/.ssh/win_r630_proxmox_vm_192.168.31.77_ed25519`。
  也就是说 k3s 的别名**只定义在 config 里**，`ssh root@192.168.31.77` 直连是被拒的（`Permission denied (publickey,...)`）。
- Windows OpenSSH 会额外提示
  `** WARNING: connection is not using a post-quantum key exchange algorithm.` ——
  这是服务端 OpenSSH 版本较旧的提示，不影响功能，忽略即可。
- Headlamp 只读 token 的取法（24h 实测不被截断）：
  `ssh k3s-master "k3s kubectl -n headlamp create token headlamp-viewer --duration=24h"`，
  粘到 `http://192.168.31.243:30090/` → 集群 `main` → Connect。
