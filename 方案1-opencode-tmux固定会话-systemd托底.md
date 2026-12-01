# 方案一：opencode 固定名 tmux 会话 + systemd 开机托底（阿里云 ECS）

> 目的：解决"重启后 tmux 会话连同 opencode 一起消失"。
> 给 opencode 一个永久的固定名会话 `opencode`，开机由 systemd 自动拉起，SSH 断了也不受影响。
> 记录时间：2026-11-07

## 一、原理

- tmux 会话只活在 tmux server 进程内存里，服务器重启 = 全部消失
- systemd **user service**（user 级别，无需 root 跑业务）在每次开机（且开了 linger）时自动执行一次 `tmux new-session -d -s opencode "opencode --auto"`
- `-A` 参数：会话已存在就不重复创建（幂等）
- `enable-linger wdidada`：没有 SSH 登录时也让 systemd --user 服务跟着开机启动（需 root 授权一次）

## 二、服务文件（已在 ECS 部署并实测通过）

**部署文件：`~/.config/systemd/user/tmux-opencode.service`**（注意 systemd 环境极简，必须显式给 PATH）：

```ini
[Unit]
Description=auto-start opencode in tmux session "opencode"
After=network-online.target

[Service]
Type=oneshot
RemainAfterExit=yes
Environment=PATH=/home/wdidada/.nvm/nvm-0.39.3/versions/node/v24.22.0/bin:/home/wdidada/.local/bin:/usr/local/bin:/usr/bin:/bin
Environment=TERM=xterm-256color
ExecStart=/bin/bash -c 'tmux has-session -t opencode 2>/dev/null || tmux new-session -d -s opencode "opencode --auto"'

[Install]
WantedBy=default.target
```

**已在服务器上实测**：`systemctl --user restart tmux-opencode` → `tmux ls` 出现 `opencode: 1 windows` ✅（验证后已清掉测试会话，避免与 github 里现有 opencode 双开）。`Linger=yes` 已开启（root 执行过 `loginctl enable-linger wdidada`）。

## 三、你日常要做的全部操作

```bash
# 看 opencode 会话在不在
tmux ls

# 进去干活（名字永远是固定的 opencode）
tmux attach -t opencode

# 退出但不关掉会话：按 Ctrl-b 然后按 d（detach）
# 注意别退出 opencode 主程序本身
```

**开机后自动就有**，不用你手动拉：systemd 会在启动时创建好 `opencode` 会话。

## 四、服务管理命令

```bash
systemctl --user status tmux-opencode    # 看状态（enabled + 是否已执行）
systemctl --user start tmux-opencode     # 手动现在拉起（幂等，已有会话不会重复）
systemctl --user stop tmux-opencode      # 停止计时态（不会杀已存在的 tmux 会话）
systemctl --user disable tmux-opencode   # 取消开机自动
tmux kill-session -t opencode            # 真正杀掉会话
```

## 五、与旧会话的关系

- 上次留下的 `github` 会话（里面也有一个 opencode）不受影响，想用就 `tmux attach -t github`
- 重复实例可自行取舍：一个够用的话，把不用的那个里 `exit` 退出 opencode 即可

## 六、局限（如实说）

- 托底只保证"开机后有会话"，**不恢复你在 opencode 里的历史对话**（那要看方案二 / opencode 自身的会话数据库 `~/.local/share/opencode/opencode.db`，opencode 本身支持 `opencode` 或 `--auto` 续接最近对话）
- 服务只在"开机"时机生效；若 tmux server 被手动 `tmux kill-server`，需要手动 `systemctl --user start tmux-opencode` 补一次
