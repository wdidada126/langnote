# OpenCode 免费模型额度规律与排查

整理日期：2026-10-24（北京时间，UTC+8）  
适用样本：Windows / OpenCode 2.1.3 / `opencode/glm-5.3-flash-free`。  
依据：本机真实 JSONL 请求日志、OpenCode 官方文档及官方仓库讨论。仓库中的用户报告、机器人回复与成员答复分别标注，避免把推测当成固定政策。

## 1. 除了北京时间 08:00，还应知道什么

| 项目 | 当前能得出的结论 | 证据强度 |
| --- | --- | --- |
| 重置时间 | 本次服务端等待时间精确指向北京时间 08:00，符合 UTC 零点边界；仍需成功请求确认恢复 | 本机日志实证；长期固定规则尚未验证 |
| 免费不等于无限 | 同一个免费模型可以先正常工作、费用为零，之后因免费额度耗尽而拒绝请求 | 本机实证 |
| 每天固定多少次或 token | 本次没有查到可适用于当前免费模型、所有账户的官方固定配额承诺 | 未公开/未确认 |
| 可用额度会不会变化 | 官方仓库机器人支持回复称，免费限制随可用容量变化；不能照搬过去的可用时长 | 官方仓库支持说明，非配额合同 |
| 换免费模型有没有用 | 有跨模型同时受限的用户实测，不能把换模型当作拿到新额度；本机没有进行跨模型验证 | 用户报告，精确共享范围待确认 |
| 云服务器和本机是否各有一份 | 不能按机器数量推断；账号、工作区、API key、网络出口都可能影响限额，确切组合未公开 | 部分支持说明，具体账户待核查 |
| 代理或共享出口 | 共享 IP 可能触发免费限制，VPN/代理会影响排查 | 官方仓库机器人支持说明 |
| 给 Zen 余额充值 | 不会解除免费模型自身限额；要消费余额需主动选择付费模型 | 官方仓库成员明确答复 |
| Go 的 5 小时/周/月限额 | 属于订阅计划的规则，不能直接套在当前免费模型上 | 官方文档 |
| 升级客户端、重启或新建会话 | 不能据此认定服务端免费额度重置；升级主要改善错误和倒计时显示 | 服务端限额机制及更新日志 |
| `cost: 0` | 表示该条记录费用为零，不能表示还有多少免费额度，也不能单独证明整套辅助调用都免费 | 本机日志及官方辅助模型说明 |

## 2. 本次真实记录：08:00 是怎样算出来的

这次恢复任务时实际收到：

```json
{
  "type": "provider.free-limit",
  "status": 429,
  "message": "Free usage limit reached. Connect a provider or subscribe to OpenCode Go to keep going, or switch models.",
  "retryAfterMs": 26888000
}
```

| 字段 | 本次值 |
| --- | --- |
| 请求模型 | `opencode/glm-5.3-flash-free` |
| 错误发生时间（UTC） | 2026-10-23 16:31:52.691 |
| 错误发生时间（北京时间） | 2026-10-24 00:31:52.691 |
| 建议等待 | 26,888 秒，即 7 小时 28 分 08 秒 |
| 相加后的预计恢复时间 | **2026-10-24 08:00:00.691，北京时间** |

计算方法：`错误事件时间 + retryAfterMs`。毫秒尾差来自时间记录和等待时长的取整，实用上按 08:00 理解。

这说明本次提示对应一个日界点，不能解释为“每次耗尽后固定等 24 小时”，也不能解释为“从启动 OpenCode 开始倒计时 8 小时”。北京全年 UTC+8，所以 UTC 00:00 对应北京 08:00。云服务器使用 UTC 时，界面可能显示 00:00；要比较绝对时间和时区。

**本报告没有在恢复后调用模型，因此记录的是预计恢复时间，不是已验证的恢复成功时间。**以后应优先看当次返回的时间；到点仍失败，继续查看新错误，不承诺所有账户、所有模型永远按同一时间恢复。

本机证据文件：

- `D:\develops\git\github\java\UniPass\output\opencode\resume-T8-applications.jsonl`
- `D:\develops\git\github\java\UniPass\output\opencode\run-T8-applications.jsonl`

OpenCode 2.1.2 更新说明已介绍免费额度耗尽后的恢复时间显示，以及结构化错误中的 `retryAfterMs` 字段。[官方更新日志](https://opencode.ai/changelog)

## 3. 为什么只发一条任务，也可能很快用完

“用户发了一条消息”与“模型只收到一次请求”是两件事。编码代理会反复进行模型推理、调用工具、读取结果，再发下一次模型请求。

本机前一轮日志在 2026-10-23 18:26:37 至 18:59:34 之间记录到：

| 日志指标 | 数值 |
| --- | ---: |
| `step_finish` 事件 | 121 条 |
| 这些事件的 `cost` 合计 | 0 |
| `tokens.input` 合计 | 292,455 |
| `tokens.output` 合计 | 46,544 |
| `tokens.cache.read` 合计 | 10,070,888 |

这些是**该文件内事件的累计统计**。缓存读取包含反复使用的上下文，不能理解成独立新写了 1,007 万 token；`step_finish` 也不能直接等同于服务端免费配额扣减次数。

这个样本证明一次任务会产生很多模型步骤，但不能据此断言免费额度按什么公式扣减。尤其不能推导“每天 121 次”或“每天 1,000 万 token”。该任务期间还有一次 `provider.transport / ECONNRESET` 网络错误，随后继续产生输出；最终额度错误是在稍后恢复任务时出现的。因此也不能宣称“免费模型固定只能工作 33 分钟”。

目前免费层究竟如何计入 token、缓存、工具循环、失败请求、标题或压缩辅助请求，仍缺少完整公开规则。官方仓库也有专门要求解释这些口径的讨论，尚不能拿讨论中的历史“约 200 次/天”当作当前保证。[额度计数规则讨论 #57540](https://github.com/anomalyco/opencode/issues/57540)

实用做法：按可交接的小里程碑分任务，避免反复读全库、重复输出大文件和多个进程重复做同一件事。这样可以减少无用请求；节约比例无法在服务端计数公式未知时精确量化。

## 4. 不同模型、不同机器、不同账号之间的关系

### 免费模型之间：不要假定每个模型独立发额度

官方仓库有用户记录 Big Pickle 耗尽后换 GLM 免费版仍立即失败，说明至少部分免费访问可能受共同限制。这是用户实测，不是官方对所有模型共享一个桶的完整承诺。[跨模型失败记录 #52894](https://github.com/anomalyco/opencode/issues/52894)

本次按你的要求固定 GLM 免费模型，没有尝试换免费模型，也没有尝试付费回退。

### 云服务器与本机：机器不同不代表配额独立

官方仓库的机器人支持回复说明，Console/Zen 在服务端实施限制，账号、工作区和网络都可能相关，VPN 或共享网络也可能影响结果。[支持说明 #58205](https://github.com/anomalyco/opencode/issues/58205)

因此：

- 同一账号或 key 在两台机器上使用，不能假定各有完整独立额度。
- 两台机器通过同一个代理出口，也不能假定网络限制互不影响。
- 两边同时提示 08:00，只能说明可能使用相同日界点，不能单凭这个证明共享额度。
- `gh auth switch`、Git SSH 别名和 GitHub Actions 额度属于 GitHub 体系，不能据此认定 OpenCode 免费额度也切换了。

本次没有读取账号密钥、调查云服务器出口或进行多账号实验，所以不能确定你两端具体共享哪一层限制。

### 免费额度可能随容量调整

官方仓库机器人在 #57746 回复中说明，免费限制会随可用容量变化，共享 IP 也可能触发限制。这比“某人以前能用整天”的经验更适合解释当前差异，但它不是可用次数或可用时长的承诺。[容量说明 #57746](https://github.com/anomalyco/opencode/issues/57746)

## 5. 三种额度需要分清

| 访问方式 | 主要含义 | 对本次的影响 |
| --- | --- | --- |
| Console/Zen 免费模型 | 指定模型价格为零，但存在免费访问限制 | 本次实际使用这一类 |
| Console/Zen 付费模型 | 从余额按用量计费 | 你未授权切换，因此没有使用 |
| OpenCode Go / Go Plus | 订阅计划，有自己的用量窗口和支持模型 | 不能把这些规则解释成免费模型的恢复规则 |

官方仓库成员 `neriousy` 明确说明，免费模型有独立的免费限制，不消费 Zen 余额，因此充值本身不会解除该限制；订阅 Go 后也要选对 Go provider 才是在使用订阅计划。[成员答复 #45324](https://github.com/anomalyco/opencode/issues/45324)

当前 Go 文档列出了 5 小时、每周、每月的用量窗口。它们属于订阅规则，不足以证明 GLM 免费模型也存在相同窗口。[Go 官方说明](https://opencode.ai/v2/docs/console/go/)

GLM-5.3-Flash Free 被官方标注为限时免费；不要将名称相近的付费 GLM-5.3-Flash 当成同一个免费入口。[官方模型与价格](https://opencode.ai/v2/docs/console/models/)

## 6. 错误判断：不是看到 429 就等到明天 08:00

| 错误或现象 | 判断方式 | 处理 |
| --- | --- | --- |
| `provider.free-limit`、`FreeUsageLimitError` | 免费额度限制；本次为 HTTP 429 | 读取重试时间，停止自动重试，等待后再确认 |
| 其他 `429` / rate limit | 可能是短期请求速率、token 速率、预算或订阅窗口 | 看错误类型、响应说明与重试时间；不能一律按日额度处理 |
| `provider.transport`、`ECONNRESET` | 传输连接中断 | 排查网络；本次这类错误曾自行恢复，不等于额度用完 |
| 余额不足 / `Insufficient account funds` | 付费请求或辅助模型的余额问题 | 核对实际 provider/model 与辅助调用，不能直接归因免费额度 |
| 5xx / 服务不可用 | 服务或上游异常 | 结合响应有限重试，不能推出每日配额规则 |

官方预算规则中也存在 HTTP 429，所以状态码本身不够，必须看具体错误。[预算错误说明](https://opencode.ai/v2/docs/console/budgets/)

官方模型文档还说明，OpenCode 可能使用额外的小模型生成标题。仅把主模型设为免费、或看到部分步骤 `cost: 0`，不足以保证所有后台辅助调用都免费；需要核对完整记录。本报告没有修改你的任何模型配置，也没有因此启动新的模型请求。[辅助模型说明](https://opencode.ai/v2/docs/console/models/)

## 7. 本机与云服务器通用排查办法

先记录版本和实际模型：

```powershell
opencode --version
opencode models --standalone
```

查看已记录的使用量；下列参数已通过本机 2.1.3 的帮助信息核对：

```powershell
# 当前项目，今天，按模型展示费用和 token
opencode stats --days 0 --project . --models --cost

# 最近 7 天
opencode stats --days 7 --project . --models --cost
```

注意：`stats` 是使用记录统计，不是免费剩余额度查询接口。不能用“0 美元”推出“剩余 100%”，也不能仅凭某个项目统计排除其他项目或机器消耗。

如已有 `--format json` 的日志，可以离线计算本次建议恢复时间，**不会发出模型请求**：

```powershell
$logPath = 'D:\develops\git\github\java\UniPass\output\opencode\resume-T8-applications.jsonl'
$quotaEvent = Get-Content -LiteralPath $logPath |
  ForEach-Object { try { $_ | ConvertFrom-Json } catch {} } |
  Where-Object { $_.type -eq 'error' -and $_.error.type -eq 'provider.free-limit' } |
  Select-Object -Last 1

if ($null -eq $quotaEvent) {
  '日志中没有 provider.free-limit 事件'
} elseif ($null -eq $quotaEvent.error.retryAfterMs) {
  '检测到免费额度限制，但服务端没有提供等待时长'
} else {
  $eventTime = [DateTimeOffset]::FromUnixTimeMilliseconds([long]$quotaEvent.timestamp)
  $resetTime = $eventTime.AddMilliseconds([double]$quotaEvent.error.retryAfterMs)
  $resetTime.ToOffset([TimeSpan]::FromHours(8)).ToString('yyyy-MM-dd HH:mm:ss zzz')
}
```

恢复时优先参考当前 UI 或最新错误时间，旧日志只能解释旧事件。若之后获准重试，用一次最小请求确认即可；额度仍耗尽就停止，不持续轮询，不自动换成收费模型。

若到提示时间仍失败，记录时间和时区、版本、精确模型 ID、错误类型及是否使用共享代理；可联系官方支持 `help@anoma.ly`。仓库中的支持机器人将账号与额度问题导向这一渠道，本报告未代你发送消息。[支持渠道说明](https://github.com/anomalyco/opencode/issues/58014)

## 8. 目前不能确定的内容

- 免费模型每天到底有多少次请求、多少 token，以及缓存和失败请求如何计数。
- 所有免费模型是否共享单一额度，还是共同限制与模型单独限制叠加。
- 你本机和云服务器具体共享账号额度、key 额度还是出口 IP 限制。
- 未用完的额度是否累积、连续多天不使用是否增加额度。
- 到北京时间 08:00 后实际恢复的额度，以及这一时间是否长期适用于所有模型和账号。
- 某项后台辅助调用是否影响本次免费额度；目前没有证据建立因果关系。

实际执行原则：**精确固定免费 provider/model；区分额度、速率和网络错误；根据当次重试时间安排恢复；触发免费额度限制后停止，保留代码和交接记录。**
