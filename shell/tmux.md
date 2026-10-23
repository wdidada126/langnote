# tmux

apt install tmux
tmux (Terminal Multiplexer) 是一个终端复用工具。简单说，它让你在一个终端窗口里管理多个会话、窗口和面板，并且断开连接后程序继续运行。

## 核心概念

| 概念 | 说明 |
|------|------|
| Session（会话） | 最外层容器，可包含多个 window。SSH 断线后会话仍在后台运行 |
| Window（窗口） | 相当于一个标签页，可包含多个 pane |
| Pane（面板） | 窗口内的分屏区域，每个 pane 是一个独立 shell |

层级关系：`Session > Window > Pane`

## 安装

```bash
# Debian/Ubuntu
sudo apt install tmux
# macOS
brew install tmux
# CentOS/RHEL
sudo yum install tmux
```

## 最常用命令（在 shell 中执行）

```bash
tmux                      # 新建一个会话
tmux new -s work          # 新建名为 work 的会话
tmux ls                   # 列出所有会话
tmux attach -t work       # 接入名为 work 的会话（简写 tmux a -t work）
tmux attach               # 接入最近一个会话
tmux kill-session -t work # 杀掉指定会话
tmux kill-server          # 杀掉所有会话
```

## 快捷键（先按前缀键 `Ctrl+b`，松开再按下一个键）

### 会话
- `Ctrl+b d` — detach（脱离会话，程序继续后台运行）
- `Ctrl+b s` — 列出会话并切换
- `Ctrl+b $` — 重命名当前会话
- `Ctrl+b (` / `)` — 切换到上一个 / 下一个会话

### 窗口
- `Ctrl+b c` — 新建窗口
- `Ctrl+b ,` — 重命名窗口
- `Ctrl+b n` / `p` — 下一个 / 上一个窗口
- `Ctrl+b 0-9` — 跳到指定编号窗口
- `Ctrl+b w` — 列出所有窗口选择
- `Ctrl+b &` — 关闭当前窗口

### 面板（分屏）
- `Ctrl+b %` — 左右分屏
- `Ctrl+b "` — 上下分屏
- `Ctrl+b 方向键` — 切换面板
- `Ctrl+b o` — 循环切换面板
- `Ctrl+b z` — 当前面板全屏 / 还原（很实用）
- `Ctrl+b x` — 关闭当前面板
- `Ctrl+b 空格` — 切换面板布局
- `Ctrl+b {` / `}` — 当前面板与上一个/下一个交换位置

### 其他
- `Ctrl+b [` — 进入复制/滚动模式，用方向键翻页，`q` 退出
- `Ctrl+b t` — 显示一个大时钟
- `Ctrl+b ?` — 列出所有快捷键

## 典型工作流

```bash
# 1. 服务器上新建会话跑长任务
tmux new -s train
python train.py
# 2. 按 Ctrl+b d 脱离，SSH 可断开
# 3. 下次登录后重新接入
tmux attach -t train
```

## 配置文件 `~/.tmux.conf` 常用示例

```tmux
# 改前缀键为 Ctrl+a（更顺手）
set -g prefix C-a
unbind C-b
bind C-a send-prefix

# 开启鼠标支持（点击切换面板、拖动调整大小）
set -g mouse on

# 窗口编号从 1 开始
set -g base-index 1
setw -g pane-base-index 1

# 更快的按键响应（无 Escape 延迟）
set -sg escape-time 0

# 状态栏美化
set -g status-bg colour235
set -g status-fg white
set -g status-left '[#S] '
set -g status-right '%Y-%m-%d %H:%M '
```

改完执行 `tmux source-file ~/.tmux.conf` 生效。

## 小技巧

- 滚动查看历史：开启 `mouse on` 后直接滚轮；否则 `Ctrl+b [` 进复制模式。
- 同时向多个面板输入：`Ctrl+b :` 输入 `setw synchronize-panes on`，再输一次 `off` 关闭。
- 保存会话布局：可配合 [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) 插件，重启后恢复窗口/面板布局。

需要我针对某个场景（比如远程开发、多服务器管理、脚本化）展开讲讲吗？