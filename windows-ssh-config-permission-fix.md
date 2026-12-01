# Windows OpenSSH：`Bad owner or permissions on .ssh/config` 问题全记录

> 环境：Windows 11 + Windows 自带 OpenSSH（`C:\Windows\System32\OpenSSH\ssh.exe`）
> 现象：执行 `ssh` 时直接报错，无法加载 `~/.ssh/config`，连配置里已有的主机也全部失效。

---

## 一、问题现象

测试 codeup 主机连通性时：

```powershell
ssh -T -i "$env:USERPROFILE\.ssh\id_ed25519_codeup" `
    -o IdentitiesOnly=yes -o ConnectTimeout=10 `
    mydada@mydada-cn-hangzhou.devops.aliyuncs.com
```

输出（注意：`exitCode` 竟是 0，但并没有真正建立连接）：

```
Bad permissions. Try removing permissions for user: UNKNOWN\UNKNOWN (S-1-5-21-4292564892-2320856531-4151719703-4274709817) on file C:/Users/wdidada/.ssh/config.

Bad owner or permissions on C:\Users\wdidada/.ssh/config
```

关键点：报错发生在 **读取配置文件阶段**，与网络、密钥、目标服务器都无关。

---

## 二、如何一步步定位（排查过程）

### 1. 先怀疑网络 vs 本地

因为是对远端主机的连接，第一反应会是网络/DNS/防火墙。但报错信息明确指向**本地文件 `C:/Users/wdidada/.ssh/config`**，因此可立即排除网络因素。

### 2. 检查文件属主（Owner）

```powershell
(Get-Acl "$env:USERPROFILE\.ssh\config").Owner
```

结果：

```
LAPTOP-WDIDADA\wdidada
```

属主**正常**，就是当前用户。所以问题不在“属主错误”。

### 3. 检查文件的 ACL（访问控制列表）—— 找到真凶

```powershell
icacls "$env:USERPROFILE\.ssh\config"
```

结果：

```
C:\Users\wdidada\.ssh\config S-1-5-21-4292564892-2320856531-4151719703-4274709817:(I)(RX,W)
                             NT AUTHORITY\SYSTEM:(I)(F)
                             BUILTIN\Administrators:(I)(F)
                             LAPTOP-WDIDADA\wdidada:(I)(F)
```

发现一条**无法解析成名字**的条目：

- `S-1-5-21-4292564892-2320856531-4151719703-4274709817` 显示为裸 SID（ssh 报错里显示为 `UNKNOWN\UNKNOWN`）。
- 它带有 `(I)(RX,W)`：`I` = 继承（Inherited），`RX,W` = 读取+执行、**写（Write）**。

这条 SID 正是触发 ssh 安全检查的元凶。

### 4. 确认幽灵 SID 的来源（继承链）

逐级向上查看。先看 `.ssh` 目录：

```powershell
icacls "$env:USERPROFILE\.ssh"
```

```
C:\Users\wdidada\.ssh S-1-5-21-4292564892-...:(I)(OI)(CI)(RX,W)   ← 同样的 SID
                      NT AUTHORITY\SYSTEM:(I)(OI)(CI)(F)
                      BUILTIN\Administrators:(I)(OI)(CI)(F)
                      LAPTOP-WDIDADA\wdidada:(I)(OI)(CI)(F)
```

再看用户目录：

```powershell
icacls "$env:USERPROFILE" | Select-String "S-1-5-21-4292564892"
```

```
C:\Users\wdidada S-1-5-21-4292564892-...:(OI)(CI)(RX,W)
```

**结论：幽灵 SID 挂在用户目录 `C:\Users\wdidada` 上，通过 `(OI)(CI)`（对象继承 + 容器继承）向下传递到了所有子项，包括 `.ssh\config`。**

### 5. 判断它是不是“孤儿 SID”

```powershell
$sid = "S-1-5-21-4292564892-2320856531-4151719703-4274709817"
try {
    (New-Object System.Security.Principal.SecurityIdentifier($sid)).Translate(
        [System.Security.Principal.NTAccount])
} catch {
    "Orphan / Unknown SID（系统中已不存在对应账户）"
}
```

结果确认：该 SID 在当前系统中**找不到对应的用户或组**——典型的“幽灵/孤儿 SID”（常见于：系统重装、用户残留、从别的机器直接拷贝用户目录或带 ACL 的备份恢复）。

---

## 三、原理：为什么 Windows OpenSSH 会拒绝加载

### 1. ssh 的安全检查机制

Windows OpenSSH（以及基于 Win32-OpenSSH 的 Git for Windows 自带 ssh）在读取 `~/.ssh/config` 之前，会调用权限校验逻辑（源码中的 `check_config_permissions` / 类似 `check_secure_permission`）。

判定逻辑大致为：

1. 配置文件的所有者必须是**当前用户**，或 `SYSTEM` / `Administrators`；
2. 除上述主体外，**任何被授予写权限的用户/组**都会导致校验失败；
3. **继承而来的 ACE 同样会被计算在内**。

一旦不满足，就报：

```
Bad owner or permissions on <path>
```

并**直接终止**，不会去加载配置内容。

### 2. 本例为什么触发

- 属主是对的（`wdidada`），所以第 1 条通过；
- 但 ACL 里存在一个非法主体 `S-1-5-21-...`（UNKNOWN），且被授予了 **W（写）**权限，违反第 2 条；
- 该条目是继承来的，仍被计入，违反第 3 条的“继承也算”；
- 于是 ssh 认为：“这个文件可能有别人能改，那配置就不可信”，**为防配置被篡改（例如被注入恶意 `ProxyCommand`）而拒绝加载**。

> 补充：同类问题也会出现在**私钥文件**上。若私钥权限过松，ssh 会报
> `Permissions for 'xxx' are too open` 或 `UNPROTECTED PRIVATE KEY FILE`。
> 本例中私钥没问题，是因为 `ssh-keygen` 创建时已自动设置了只属于当前用户的 ACL（无继承）。

### 3. 为什么 `exitCode` 是 0

Windows OpenSSH 在配置校验失败时，错误走的是 stderr 且进程退码可能仍为 0（不同版本行为不一致）。**不能只看退出码判断成功**，必须看 stderr 或输出内容。

---

## 四、解决方案

### 方案 A：只修复目标文件（最小改动，推荐先做）

```powershell
# 1) 断开继承，移除所有继承来的 ACE（含那条幽灵 SID）
icacls "$env:USERPROFILE\.ssh\config" /inheritance:r

# 2) 替换为仅当前用户完全控制
icacls "$env:USERPROFILE\.ssh\config" /grant:r "$($env:USERNAME):(F)"

# 3) 验证
icacls "$env:USERPROFILE\.ssh\config"
```

修复后应只剩一条：

```
C:\Users\wdidada\.ssh\config LAPTOP-WDIDADA\wdidada:(F)
```

参数说明：

| 参数 | 含义 |
|------|------|
| `/inheritance:r` | 移除该对象上**所有继承**的 ACE（不复制为显式项） |
| `/grant:r` | 替换（而非追加）指定用户的权限；`(F)` = 完全控制 |

### 方案 B：保留 SYSTEM/Administrators，只精确删除幽灵 SID（较稳妥）

```powershell
# 1) 禁用继承，并把原有继承项复制为显式项（保留 SYSTEM/Administrators）
icacls "<file>" /inheritance:d

# 2) 按 SID 精确删除幽灵条目（注意 * 前缀表示按 SID 而非名称）
icacls "<file>" /remove:g *S-1-5-21-4292564892-2320856531-4151719703-4274709817
```

### 方案 C：连根拔起——清理用户目录上的继承源（需管理员权限，谨慎）

因为幽灵 SID 挂在 `C:\Users\wdidada`，只要它还在，**以后新建的任何 `.ssh` 文件都会再次中招**。彻底清理：

```powershell
# ⚠️ 先备份现有 ACL（强烈建议）
icacls "$env:USERPROFILE" /save "$env:TEMP\profile_acl_backup.txt"

# 删除幽灵 SID
icacls "$env:USERPROFILE" /remove:g *S-1-5-21-4292564892-2320856531-4151719703-4274709817
```

或重建为“标准用户目录”ACL：

```powershell
icacls "$env:USERPROFILE" /inheritance:r `
    /grant:r "$($env:USERNAME):(OI)(CI)(F)" `
    /grant:r "SYSTEM:(OI)(CI)(F)" `
    /grant:r "Administrators:(OI)(CI)(F)"
```

如需回滚：

```powershell
icacls "$env:USERPROFILE" /restore "$env:TEMP\profile_acl_backup.txt"
```

> 顺带把 `.ssh` 目录也一起处理，避免后续新文件再次被“污染”：
> ```powershell
> icacls "$env:USERPROFILE\.ssh" /inheritance:r /grant:r "$($env:USERNAME):(F)"
> ```

---

## 五、验证修复效果

1. 检查 ACL 已无幽灵 SID：

   ```powershell
   icacls "$env:USERPROFILE\.ssh\config"
   icacls "$env:USERPROFILE\.ssh"
   ```

2. 确认 ssh 能正常读取配置（`-v` 会打印配置加载过程）：

   ```powershell
   ssh -v github.com 2>&1 | Select-String "Reading configuration"
   ```

   正常会看到：
   ```
   debug1: Reading configuration data C:\\Users\\wdidada/.ssh/config
   ```

3. 实际连接测试：

   ```powershell
   ssh -T -i "$env:USERPROFILE\.ssh\id_ed25519_codeup" `
       -o IdentitiesOnly=yes `
       mydada@mydada-cn-hangzhou.devops.aliyuncs.com
   ```

   成功输出：
   ```
   Welcome to Codeup, root!
   ```

4. 仓库访问验证：

   ```powershell
   $env:GIT_SSH_COMMAND="ssh -i C:/Users/wdidada/.ssh/id_ed25519_codeup -o IdentitiesOnly=yes"
   git ls-remote mydada@mydada-cn-hangzhou.devops.aliyuncs.com:codeup/edidada/testjdk8.git
   ```

---

## 六、如何预防再次发生

1. **不要跨机器拷贝用户目录**：直接把 A 机器的 `C:\Users\xxx` 拷到 B 机器，会把原机器的 SID 一起带过来，形成幽灵条目。
2. **慎用保留 ACL 的复制**：`robocopy /COPYALL`、`/COPY:DATSOU` 等会连同 ACL 一起复制。
3. **备份/恢复用户目录要清理 ACL**：恢复后检查 `icacls` 是否有多余 SID。
4. **定期体检**：

   ```powershell
   # 列出用户目录下带异常 SID 的项
   icacls "$env:USERPROFILE" | Select-String "S-1-5-21-4292564892"
   ```

5. **只信任这几种主体**：当前用户、`NT AUTHORITY\SYSTEM`、`BUILTIN\Administrators`。其它一律视为可疑。

---

## 七、一句话总结

`Bad owner or permissions on .ssh/config` 的本质是：**Windows OpenSSH 出于防篡改考虑，拒绝加载任何“非本人/非系统主体可写”的配置文件**；本例中用户目录上一条来自其它系统/已删除账户的**孤儿 SID** 通过 `(OI)(CI)` 继承到了 `.ssh\config` 并带有写权限，从而触发校验失败。用 `icacls /inheritance:r /grant:r` 重建干净 ACL 即可修复，根治则需清除用户目录上的那条幽灵 SID。

---

## 附：相关命令速查

```powershell
# 看属主
(Get-Acl "<path>").Owner

# 看 ACL
icacls "<path>"

# 判断 SID 是否孤儿
$sid="S-1-5-21-..."; try { (New-Object System.Security.Principal.SecurityIdentifier($sid)).Translate([System.Security.Principal.NTAccount]) } catch { "Orphan" }

# 断开继承 + 只留当前用户
icacls "<path>" /inheritance:r /grant:r "$($env:USERNAME):(F)"

# 备份 / 恢复 ACL
icacls "<path>" /save "$env:TEMP\acl.txt"
icacls "<path>" /restore "$env:TEMP\acl.txt"
```
