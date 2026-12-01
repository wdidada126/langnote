# Codex 额度定时触发方案

## 背景

Codex 的 Plus 账号有 **5 小时额度窗口**限制。当前问题：

- 下班时间约 21:00，24:00 前睡觉
- 如果不提前触发，只有一个 5h 额度可用（下班后到睡觉前只有约 3 小时）
- 需要在白天提前触发额度窗口，使下班后能使用**两个独立的 5h 额度**

## 方案设计

### 核心思路

在每天的 **7:00 / 12:00 / 17:00 / 22:00** 通过 cron 定时执行脚本：
1. 检测可用代理（7899 优先，不通则用 20800）
2. 对**两个 OpenAI Plus 账号**都执行：
   - `cc-switch auth reset-quota` — 重置额度（消耗 banked reset credit）
   - `cc-switch auth default` — 切换为当前默认账号
   - `codex exec` — 跑一个小任务，触发 5h 额度窗口开始计时

### 时间线效果

```
07:00  触发账号1+2  → 额度窗口 07:00~12:00
12:00  触发账号1+2  → 额度窗口 12:00~17:00
17:00  触发账号1+2  → 额度窗口 17:00~22:00  ← 下班后可用的关键窗口
22:00  触发账号1+2  → 额度窗口 22:00~03:00  ← 睡前可用
```

下班 21:00 后，17:00 触发的窗口（到 22:00 到期）还有 1 小时，22:00 又触发新的 5h 窗口，**两个账号叠加可用**。

### 账号信息

| 账号 | 邮箱 | Account ID |
|------|------|------------|
| 账号1 | wdidada@outlook.com | c16a830d-9583-41de-b53a-713311bd1c89 |
| 账号2 | sandisks555@gmail.com | 05c3c477-2b2a-4973-b876-89ce29457dc4 |

## 文件清单

| 文件 | 用途 |
|------|------|
| `~/.local/bin/codex-quota-warmup.sh` | 主脚本：代理检测 + 双账号重置 + 触发任务 |
| `~/.local/log/codex-warmup.log` | 运行日志 |

## 脚本说明

### 代理选择逻辑
```
1. 尝试 7899 端口 → curl api.openai.com
2. 成功 → 使用 7899
3. 失败 → 尝试 20800 端口
4. 都失败 → 退出并记录错误
```

### 每个账号执行的操作
```
1. cc-switch -a codex auth reset-quota --account-id <ID> --confirm
   → 消耗 banked reset credit 重置额度
2. cc-switch -a codex auth default <ID>
   → 设为当前默认账号
3. codex exec "Say hello..." (timeout 60s)
   → 触发一个最小请求，启动 5h 额度窗口计时
```

## 安装 cron 定时任务

执行以下命令将定时任务写入 crontab：

```bash
# 编辑 crontab
crontab -e
```

添加以下 4 行（每天 7/12/17/22 点执行）：

```cron
# Codex 额度定时触发 - 每天 7:00 12:00 17:00 22:00
0 7 * * * /home/wdidada/.local/bin/codex-quota-warmup.sh >> /home/wdidada/.local/log/codex-warmup.log 2>&1
0 12 * * * /home/wdidada/.local/bin/codex-quota-warmup.sh >> /home/wdidada/.local/log/codex-warmup.log 2>&1
0 17 * * * /home/wdidada/.local/bin/codex-quota-warmup.sh >> /home/wdidada/.local/log/codex-warmup.log 2>&1
0 22 * * * /home/wdidada/.local/bin/codex-quota-warmup.sh >> /home/wdidada/.local/log/codex-warmup.log 2>&1
```

或一键安装：

```bash
(crontab -l 2>/dev/null; echo "# Codex 额度定时触发"; echo "0 7,12,17,22 * * * /home/wdidada/.local/bin/codex-quota-warmup.sh >> /home/wdidada/.local/log/codex-warmup.log 2>&1") | crontab -
```

## 手动测试

```bash
# 手动执行一次测试
~/.local/bin/codex-quota-warmup.sh

# 查看日志
tail -50 ~/.local/log/codex-warmup.log

# 查看 cron 是否已安装
crontab -l
```

## 依赖条件

| 依赖 | 说明 |
|------|------|
| cc-switch | 管理账号、重置额度 |
| codex CLI | 触发任务 |
| 代理 (7899 / 20800) | WSL 访问 OpenAI API |
| crontab | 定时调度 |
| Win11 代理软件需运行 | 端口 7899 和 20800 由 Win11 侧提供 |

## 注意事项

- `reset-quota` 消耗的是 banked reset credit，额度有限，不一定每次都能成功重置
- 即便 reset-quota 失败，codex exec 仍会执行，已有的 5h 窗口仍会被触发
- 代理需要 Win11 侧的代理软件保持运行
- 日志文件会持续增长，可定期清理
