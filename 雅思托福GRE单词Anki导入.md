# 雅思/托福/GRE 单词 Anki 牌组导入清单

日期：2026-11-08　　导入目标：本机 Win11 Anki（通过 AnkiConnect `importPackage`）

## 已导入牌组

| 语言 | 牌组 | 词数 | 大小 | 来源 | 本地文件 |
|---|---|---|---|---|---|
| GRE | 极品GRE红宝书(简体中文) | 7512（全音频） | 30.9MB | AnkiWeb 2054082259 | Downloads\anki-shared\GRE-极品红宝书.apkg |
| 托福 | TOEFL 托福绿宝书 乱序版（词根+联想记忆法） | 4127（4108 音频） | 85.0MB | AnkiWeb 657511105 | Downloads\anki-shared\TOEFL-托福绿宝书乱序版.apkg |
| 雅思 | IELTS-CamDict-Words（剑桥词典雅思词卡 v0.0.3） | ~2000+（带发音） | 89.5MB | GitHub Quasimurdock/IELTS-Anki-Cards-Generator release | Downloads\anki-shared\IELTS-CamDict-Words.apkg |

- GRE/托福对 AnkiWeb 开放直下失败了（新版接口要客户端签名），改走镜像站
  share.mudew.com（OpenList）分块下载（流在 ~3-4MB 处被掐，全部按 Range 分段拉取后合并）。
- 雅思：仓库已按你要求 fork → github.com/edidada/IELTS-Anki-Cards-Generator。
- AnkiWeb 原始页面：
  - GRE: https://ankiweb.net/shared/info/2054082259
  - 托福: https://ankiweb.net/shared/info/657511105
  - 雅思(Cambridge*Advanced 书版, 备用): https://ankiweb.net/shared/info/27053954

## 导入结果（全部成功）

| deck 名（Anki 内） | notes | 来源 |
|---|---|---|
| `极品GRE红宝书` | 7512 | AnkiWeb 2054082259（mudew 镜像下载） |
| `TOEFL词汇词根+联想记忆法：乱序版` | 4253 | AnkiWeb 657511105（mudew 镜像下载） |
| `IELTS-CamDict-Words` | 3409 | GitHub Quasimurdock/IELTS-Anki-Cards-Generator v0.0.3 |
| **合计** | **15174** | |

- 全部通过 AnkiConnect `importPackage` 直接进 Anki 桌面端，未走 md/yanki 流程。
- 雅思生成仓库已 fork：github.com/edidada/IELTS-Anki-Cards-Generator。

## 备注

- 未走 md → yanki 流程（用户明确：不 md 导入）；这些是现成 apkg 直接进 Anki。
- 导入后记得在 Anki 界面手动点一次「同步」推送 AnkiWeb 服务端。
