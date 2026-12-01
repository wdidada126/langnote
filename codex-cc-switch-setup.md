# Codex + cc-switch 双账号配置说明

## 环境概述

- **Win11 主机**：cc-switch 桌面版 + Codex CLI，已登录两个 OpenAI Plus 账号
- **WSL2**：cc-switch CLI + Codex CLI，已同步配置好两个 OpenAI Plus 账号

## 账号列表

| 账号 | 邮箱 | 套餐 | Account ID |
|------|------|------|------------|
| 账号1 | wdidada@outlook.com | Plus | c16a830d-9583-41de-b53a-713311bd1c89 |
| 账号2 | sandisks555@gmail.com | Plus | 05c3c477-2b2a-4973-b876-89ce29457dc4 |

## WSL 上的配置状态

WSL 上 cc-switch 已经管理两个账号，状态均为 Ready：

```
$ cc-switch -a codex auth list

┌─────────┬───────────────────────┬──────────────────────────────────────┬──────────┬────────┐
│ Default ┆ Login                 ┆ Account ID                           ┆ Status   │        │
╞═════════╪═══════════════════════╪══════════════════════════════════════╪══════════╪════════╡
│ yes     ┆ wdidada@outlook.com   ┆ c16a830d-9583-41de-b53a-713311bd1c89 ┆ Ready     │        │
├─────────┼───────────────────────┼──────────────────────────────────────┼──────────┼────────┤
│         ┆ sandisks555@gmail.com ┆ 05c3c477-2b2a-4973-b876-89ce29457dc4 ┆ Ready     │        │
└─────────┴───────────────────────┴──────────────────────────────────────┴──────────┴────────┘
```

## 日常操作命令

### 查看当前账号状态
```bash
cc-switch -a codex auth status
```

### 列出所有已登录账号
```bash
cc-switch -a codex auth list
```

### 切换默认账号
```bash
# 切换到 wdidada@outlook.com
cc-switch -a codex auth default c16a830d-9583-41de-b53a-713311bd1c89

# 切换到 sandisks555@gmail.com
cc-switch -a codex auth default 05c3c477-2b2a-4973-b876-89ce29457dc4
```

### 新增账号登录（OAuth 设备流）
```bash
cc-switch -a codex auth login
```
> 执行后会在浏览器中打开 OpenAI 授权页面，登录后自动添加。

### 移除某个账号
```bash
cc-switch -a codex auth remove <Account ID>
```

### 清除所有认证数据
```bash
cc-switch -a codex auth logout
```

## 代理设置（WSL 访问 OpenAI 需要）

WSL 下需先开启代理，有两种端口可选：

```bash
# 端口 7899
source ~/.local/bin/proxy7899.sh

# 端口 20800
source ~/.local/bin/proxy20800.sh
```

## 配置文件位置

| 平台 | 路径 |
|------|------|
| Win11 | `C:\Users\wdidada\.codex\auth.json` |
| WSL2 | `~/.codex/auth.json` |

> cc-switch 直接管理 `auth.json`，切换账号时自动更新该文件。Win11 和 WSL 的 `auth.json` 独立维护，互不影响。

## Win11 桌面版 cc-switch

Win11 上使用 cc-switch 界面版（桌面应用）管理账号，在界面中可：
- 查看已登录账号列表
- 切换默认账号（点击即可切换）
- 新增 / 移除账号
- 设置 provider 和代理路由

Win11 auth.json 为单账号格式（当前激活的账号），cc-switch 界面切换时会更新此文件。WSL 上 auth.json 由 cc-switch CLI 直接管理多账号格式。
