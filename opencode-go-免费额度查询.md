# OpenCode Go 免费额度查询方法

> 记录时间：2026-11-04 18:20 CST

## 一、查询命令（一条命令出结果）

额度数据在 OpenCode 的服务端，本机存的是 API key，直接带 key 调官方端点即可：

### 端点

```
GET https://opencode.ai/zen/go/v1/usage
Authorization: Bearer <你的 opencode-go API key>
```

### 本机快捷方式（key 已存在本地 `auth.json`，不用手动抄）

用脚本查询（key 不会回显在屏幕上）：

```powershell
$auth = Get-Content "$env:USERPROFILE\.local\share\opencode\auth.json" -Raw | ConvertFrom-Json
curl.exe -s -H "Authorization: Bearer $($auth.'opencode-go'.key)" https://opencode.ai/zen/go/v1/usage
```

把这两行存成 `go-usage.ps1` 双击/执行都行。

## 二、返回字段含义

```json
{"usage":{
  "rolling":  {"status":"ok","percent":0, "resetsAt":"2026-11-04T15:14:55.000Z"},
  "weekly":   {"status":"ok","percent":3, "resetsAt":"2026-11-09T00:00:00.000Z"},
  "monthly":  {"status":"ok","percent":27,"resetsAt":"2026-11-25T01:21:35.000Z"}}}
```

| 字段 | 含义 |
|---|---|
| `rolling` | **滚动 5 小时窗口**（用满先卡这里，跟 Codex five_hour 一个机制：5h 后自动回满） |
| `weekly` | 7 天窗口（UTC 周一 00:00 对齐重置） |
| `monthly` | 按首次用量起算的月窗口 |
| `percent` | 已用百分比 |
| `status` | `ok` = 有免费额度；耗尽时变成超限状态 |
| `resetsAt` | 该窗口重置时刻（**UTC 时间，+8 换算北京时间**） |

**有没有免费额度**：三个 `percent` 都 < 100 且 `status` 为 `ok` 即可用。
**没有额度时啥时候恢复**：看卡住的那个窗口的 `resetsAt`，到点自动恢复（+8h 即北京时间）。

## 三、当前快照（2026-11-04 18:20 CST 实测）

| 窗口 | 已用 | 重置时间（北京时间） |
|---|---|---|
| rolling (5h) | 0% | 2026-11-04 23:14 |
| weekly | 3% | 2026-11-09 08:00 |
| monthly | 27% | 2026-11-25 09:21 |

结论：**全部剩余充足**，无任何窗口耗尽。

## 四、注意事项

- 超限时会报 "Free usage exceeded, subscribe to Go"——如果订阅了 Go 仍报这种错，一般是 percent==100 触发，等 resetsAt 即可；也可在 [Console](https://opencode.ai/console/go) 开 Extra Usage 走余额
- 该 key 同账号跨机器共享额度（服务端统一记账），本地 opencode.db 只能看到本机流水，不代表真实余额
- 免费额度用满时部分免费模型仍可用（看官方 [Console Go 页](https://opencode.ai/console/go) 说明）
- 历史用量明细目前没有 API（github issue #43983 已提需求），只有上述三个汇总窗口

## 五、参考

- endpoints 出处：github.com/anomalyco/opencode issue #43983
- 官方控制台：https://opencode.ai/console/go
