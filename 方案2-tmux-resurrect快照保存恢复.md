# 方案二：tmux-resurrect 手动快照保存 / 恢复 tmux 会话（阿里云 ECS + 任意机器）

> 目的：tmux 会话是内存态、重启即失忆。resurrect 把"当时的会话名 / 窗口 / 工作目录 / 布局"拍成快照落盘，重启后一键恢复。
> 记录时间：2026-11-07

## 一、原理

- 快照写到**快照目录**（版本脚本有 XDG fallback 逻辑，见"故障处理"）：`~/.local/share/tmux/resurrect/last`（`~/.tmux/resurrect` 存在时则用后者），TSV 文件含会话名、窗口、pane 起始目录、布局
- 恢复 = 按快照重建同名会话目录结构（**不恢复进程内容**：里面在跑的程序要靠方案一或重新拉起）
- 手动触发：默认快捷键 `prefix(Ctrl-b) + Ctrl-s` 保存 / `prefix(Ctrl-b) + Ctrl-r` 恢复；也可以命令行无键直调脚本
- 注意（踩过的坑）：ECS 出厂版本脚本的默认落盘路径是 `~/.local/share/tmux/resurrect/`，**不是**网络的 `~/.tmux/resurrect/`

## 二、安装（已在 ECS 完成）

安装过程因 ECS 到 GitHub 时断时通，采用"本机 clone → scp 推上去"的方式（等同 git clone 效果）。当前服务器状态：

- `~/.tmux/plugins/tpm`（TPM 插件管理器，已 chmod +x）
- `~/.tmux/plugins/tmux-resurrect`（快照插件本体）
- `~/.tmux.conf`（新建，内容如下，已 source 生效）

```tmux
# --- tmux-resurrect (会话快照保存/恢复) ---
set-environment -g TMUX_PLUGIN_MANAGER_PATH '/home/wdidada/.tmux/plugins/'
set -g @plugin 'tmux-plugins/tpm'
set -g @plugin 'tmux-plugins/tmux-resurrect'
run '~/.tmux/plugins/tpm/tpm'
```

**已在服务器实测**：`tmux run-shell .../save.sh` 后快照成功落盘，内容包含 github 会话 + opencode pane（目录 `/home/wdidada/git/github/wsl_win11_ubuntu24`）✅

新机器从头装的标准做法（能连 GitHub 时）：

```bash
mkdir -p ~/.tmux/plugins
git clone --depth 1 https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
# ~/.tmux.conf 里加入上面三行 plugin 配置
tmux source-file ~/.tmux.conf
~/.tmux/plugins/tpm/scripts/install_plugins.sh   # 装 resurrect 本体
```

> scp 复制装法要记得 `chmod -R u+x ~/.tmux/plugins`（丢了 exec 位会 126 报错）。

## 三、日常操作（两句话记完）

```bash
# 保存（在 tmux 里按下）
Ctrl-b  然后按  Ctrl-s      # 提示 "Tmux environment saved!"

# 重启 / 掉线之后恢复（在 tmux 里按下）
Ctrl-b  然后按  Ctrl-r      # 提示 "Tmux environment restored!"
```

**不需要进 tmux 的命令行版**（cron / 手工都可）：

```bash
# 立即拍快照
tmux run-shell ~/.tmux/plugins/tmux-resurrect/scripts/save.sh

# 看快照内容（注意两个候选路径）
cat ~/.local/share/tmux/resurrect/last 2>/dev/null || cat ~/.tmux/resurrect/last
```

## 四、推荐习惯（半自动）

1. **重要的当口保存一下**：例如给 opencode 拉了新窗口、调好布局之后 `Ctrl-b Ctrl-s` 一下
2. **每天离开机器前**拍一张（也可以做成 cron 每晚自动 save，命令同上）
3. 重启后 `tmux ls` 发现任意会话即可 `tmux attach` 进去按 `Ctrl-b Ctrl-r`，同名会话/目录瞬间回来
4. 进程级的任务（opencode / 签到脚本）不在复活范围：opencode 靠**方案一**的 systemd 拉起，或 `--auto` 续接

## 五、本机 WSL（如需）

命令与 ECS 完全一致（WSL 里先 `sudo apt install tmux`）；区别是 WSL 的"重启"是 Windows 重启 / `wsl --shutdown`，一样会清内存态，操作同上。

## 六、故障处理

| 症状 | 处理 |
|---|---|
| `Ctrl-b Ctrl-s` 没反应 | `tmux source-file ~/.tmux.conf` 重载；确认插件目录可执行（scp 装法要 `chmod -R u+x`） |
| 快照文件找不到 | 两处候选：`~/.local/share/tmux/resurrect/`（本机当前实际路径）和 `~/.tmux/resurrect/`；想钉死一处，在 `~/.tmux.conf` 加 `set-environment -g @resurrect-dir ~/.tmux/resurrect` |
| scp 装 tm 报 126（Permission denied/returned 126） | exec 位丢失，`chmod -R u+x ~/.tmux/plugins` |
| 恢复后 opencode 没起来 | resurrect 只还原环境不还原进程，用 `systemctl --user start tmux-opencode`（方案一）补 |
| 多个 tmux server/socket | 默认只有一个 default socket；指定过 `-S` 的话 resurrect 只管当前 server |
