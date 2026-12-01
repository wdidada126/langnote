# Tailscale

如果你的阿里云 ECS 已经有公网 IP，而且安全组开放了 SSH 22 端口，Android 手机通过 Termius、Termux 就可以直接连接 Ubuntu Server，并不一定需要 Tailscale。

Tailscale 主要解决的是私有网络互联、安全访问、NAT 穿透以及避免服务端口暴露到公网的问题。

## 一、公网 IP 直连与 Tailscale 的区别

公网 IP 直连
Android 手机
公共互联网
阿里云安全组
开放 TCP 22
Ubuntu Server
阿里云公网 IP
Tailscale 连接
Android 手机
公共互联网
WireGuard 加密隧道
设备身份认证
Ubuntu Server
100.84.56.114

| 对比项目            | 公网 IP 直连 | Tailscale    |
| --------------- | -------- | ------------ |
| 需要服务器公网 IP      | 通常需要     | 不需要          |
| SSH 通信加密        | 支持       | 支持           |
| 网络层加密           | 不一定      | WireGuard    |
| 公网开放 SSH 22     | 需要       | 不需要          |
| 公网开放 Web 8080   | 直接访问时需要  | 不需要          |
| 公网开放 MySQL 3306 | 直接访问时需要  | 不需要          |
| NAT 穿透          | 不提供      | 支持           |
| 多设备虚拟组网         | 不提供      | 支持           |
| 额外内存消耗          | 无        | 你的实测为 48.7MB |
| 手机需要 VPN 客户端    | 不需要      | 需要           |
| 阿里云公网流量费用       | 正常计费     | 仍然正常计费       |
| 网络延迟            | 通常较低     | 直连较低，中继可能较高  |

注意：SSH 本身就有加密功能，并不是使用公网 IP 连接就不安全。

## 二、Tailscale 的核心作用

### 1. 避免大量服务端口暴露在公网

假设你在阿里云 Ubuntu 上部署以下服务：

| 服务             | 端口   |
| -------------- | ---- |
| SSH            | 22   |
| OpenCode Web   | 4096 |
| code-server    | 8080 |
| ttyd           | 7681 |
| MySQL          | 3306 |
| Redis          | 6379 |
| Kafka          | 9092 |
| Jenkins        | 8081 |
| Grafana        | 3000 |
| Kubernetes API | 6443 |

如果手机直接通过公网访问这些服务，通常需要分别开放相应端口，或者额外部署反向代理、SSH 隧道等设施。

使用 Tailscale 后，可以让这些服务只接受私有网络访问，而不直接暴露到公网。

例如你的 Android 手机可以访问：

```
SSH:
100.84.56.114:22

OpenCode:
http://100.84.56.114:4096

VS Code:
http://100.84.56.114:8080

Grafana:
http://100.84.56.114:3000
```

前提是对应服务已经启动，并且监听地址、防火墙及 Tailscale 访问策略允许连接。

### 2. 将不同地点的电脑组成虚拟局域网
假设你有阿里云 ECS、家里的 Windows 11 电脑、Dell R630 服务器以及 Android 手机。
虚拟组网示例，并非所有流量都经过中央服务器转发。
即使家里的 Windows 11 和 Dell R630 没有公网 IP，也可以加入 Tailscale 网络，实现远程开发、办公、SSH、远程桌面等操作。
这才是 Tailscale 非常有价值的地方。

### 3. 防止公网扫描和暴力破解
公网开放 SSH 后，可能会有机器人不断尝试登录。
你可以检查阿里云服务器的 SSH 日志：

```
sudo journalctl -u ssh --since "24 hours ago"
```

或者：

```
sudo journalctl -u ssh | grep "Failed password"
```

使用 Tailscale 后，可以关闭阿里云安全组中的公网 SSH 22 端口，只允许经过授权的 Tailscale 设备访问。
不过，关闭公网 SSH 之前，一定要先验证 Tailscale SSH 连接正常，并保留阿里云控制台等应急登录方式。

## 三、Tailscale 网络流量如何传输？

Tailscale 有两种常见的数据传输方式。
模式 A：P2P 直连（优先）
模式 B：DERP 中继（无法直连时）
你可以在 Ubuntu 上执行：

```
tailscale ping 100.72.196.85
```

如果显示：

```
pong from redmi-k80-ultra (...) via 1.2.3.4:41641
```

说明已经建立直连。
如果显示：

```
pong from redmi-k80-ultra (...) via DERP(...)
```

说明当前使用中继。

还可以执行：

```
tailscale netcheck
tailscale status
```

## 四、Tailscale 和其他网络软件的区别

| 软件          | 主要作用                  |
| ----------- | --------------------- |
| Tailscale   | 自动组建跨互联网的虚拟私有网络       |
| WireGuard   | 底层 VPN 加密协议及实现        |
| ZeroTier    | 虚拟网络组网                |
| FRP         | 内网服务穿透、端口转发           |
| Headscale   | 自建兼容 Tailscale 的控制服务器 |
| OpenVPN     | 传统 VPN                |
| Shadowsocks | 网络代理                  |
| Mihomo      | 多协议代理及流量分流            |
| SSH Tunnel  | 特定端口的加密转发             |

Tailscale 默认不是用来代理全部互联网流量的。除非你专门配置 Exit Node，否则手机访问其他网站通常仍然走原来的网络。

## 五、你的阿里云服务器到底需不需要 Tailscale？

| 你的需求                     | 是否需要 Tailscale |
| ------------------------ | -------------- |
| 手机 SSH 连接阿里云公网 IP        | 不需要            |
| 手机运行 Codex CLI           | 不需要            |
| 手机通过 Happy Coder 编程      | 通常不需要          |
| 手机访问 OpenCode Web        | 推荐             |
| 手机访问 code-server         | 推荐             |
| 手机访问 MySQL、Redis、Kafka   | 推荐             |
| 手机远程控制家里的 Windows        | 推荐             |
| 手机远程管理 Dell R630、PVE、K8s | 强烈推荐           |
| 不想将业务端口暴露到公网             | 强烈推荐           |

如果你只有一台拥有公网 IP 的阿里云服务器，并且只使用 SSH，那么 Tailscale 确实有些多余。

但如果你准备将阿里云、Windows 11、Dell R630、PVE 虚拟机、K8s 集群以及 Android 手机统一组网，那么 Tailscale 就相当于为你建立了一套个人私有开发网络。考虑到你的服务器实测只占用 48.7MB 内存，我建议保留。
