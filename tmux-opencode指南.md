# tmux + opencode 后台运行指南

## 目的

Win11 电脑关机后，云服务器上的 opencode 继续运行，下次 SSH 回来可以恢复界面。

## 核心原理

| 启动方式 | Win11 关机后 | 是否满足需求 |
|---|---|---|
| 直接 `opencode` | SSH 断开，进程被杀 | 不行 |
| `nohup opencode &` | 继续运行 | 可以，但看不到实时界面 |
| **tmux 里运行** | 继续运行，随时可恢复界面 | **最佳** |

## 操作流程

### 1. 创建 tmux 会话并启动 opencode

```bash
# 一次性创建会话 + 自动启动 opencode
tmux new -s opencode 'export PATH=/home/wdidada/.nvm/nvm-0.39.3/versions/node/v24.22.0/bin:$PATH && opencode'
```

> 如果报 `duplicate session: opencode`，说明会话已存在，直接 attach 进去即可。

### 2. 进入会话查看

```bash
tmux attach -t opencode
```

> 注意：旧版 tmux 不支持 `-s`，要用 `-t`。

### 3. 脱离会话（不关闭，opencode 继续后台运行）

```
Ctrl+B → 松开 → 按 D
```

会显示 `[detached]`，回到普通 SSH 终端。

### 4. 再次进入（恢复界面）

```bash
tmux attach -t opencode
```

界面、输出历史都在，和脱离时一模一样。

## 常用命令速查

| 操作 | 命令 |
|---|---|
| 创建会话并启动 | `tmux new -s opencode '... && opencode'` |
| 进入会话 | `tmux attach -t opencode` |
| 脱离会话 | `Ctrl+B` 松开 → `D` |
| 查看所有会话 | `tmux ls` |
| 销毁会话（停止 opencode） | 在会话内输入 `exit` 或 `Ctrl+D` |
| 从外部强制销毁 | `tmux kill-session -t opencode` |

## 注意事项

- **脱离 ≠ 关闭**：`Ctrl+B → D` 只是脱离，opencode 继续跑。只有 `exit` / `Ctrl+D` 才会真正关闭。
- **Ctrl+B 无反应**：某些 SSH 客户端（Windows Terminal、PuTTY 等）可能拦截 `Ctrl+B`。如果没有反应，试试 `Ctrl+B` 松开 → `:` → 输入 `detach` → 回车。
- **会话名**：固定用 `opencode`，方便记忆和管理。
- **PATH 问题**：tmux 会话内需要正确设置 node 路径，opencode 才能找到。创建会话时已在命令里 export 了 PATH。
