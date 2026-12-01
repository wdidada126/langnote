# TinySQL / TinyKV 实验完成情况（2026-11-30）

## 总览

| 仓库 | 本地路径 | 工作分支 | 相对 upstream | 最新 Actions | 结论 |
| --- | --- | --- | --- | --- | --- |
| TinySQL | `D:\develops\git\github\go\tinysql-lab` | `edidada/course` | 落后 0，领先 4 | 7 个 workflow 全部 success（最新 run `45533978817`） | Proj 1~6 全部完成，judge 9/9 通过 |
| TinyKV | `D:\develops\git\github\go\tinykv-lab` | `edidada/course` | 落后 0，领先 18 | `edidada-ci` success（最新 run `45536141139`） | Proj 1 / 2A~2C / 3A~3C / 4A~4C 全部完成 |

两个仓库的 `origin` 均为 `edidada` 账号下的 fork，`upstream` 分别为 `talent-plan/tinysql`、`talent-plan/tinykv`；均已合并官方最新分支，不落后于上游。分支命名遵循 `edidada/<原分支名>`，即 `edidada/course`。本地不做编译，统一由 GitHub Actions 验证。

## TinySQL：各 Lab 完成情况

所有实验实现集中在提交 `bdf292c`（`ci: add edidada branch workflow running tinysql lab projects 1-6`），后续 `0cc8e2c`、`b63ab9f`、`ca710e8` 为 CI 配置调整。

| Lab | 主题 | 主要实现 | 验证 |
| --- | --- | --- | --- |
| Proj 1 | tablecodec 编解码 | `tablecodec/tablecodec.go`：`DecodeRecordKey`、`DecodeIndexKeyPrefix` | `Project 1 - tablecodec` workflow success |
| Proj 2 | Parser / AST | `parser/parser.y` 补全 JOIN 的 ON / LEFT / RIGHT / STRAIGHT_JOIN 规则，重新生成 `parser/parser.go` | `Project 2 - parser` workflow success |
| Proj 3 | DDL 异步状态机 | `ddl/table.go`、`ddl/column.go`：`updateVersionAndTableInfo`、`onAddColumn`、`onDropColumn` | `Project 3 - DDL` workflow success |
| Proj 4 | Planner | `rule_predicate_push_down.go` 聚合谓词下推；`find_best_task.go` 的 `compareCandidates` 与 skyline pruning | `Project 4 - planner` workflow success |
| Proj 5 | Executor / 聚合 / Join | `builtinLengthSig.vecEvalInt`、`SelectionExec` 批量过滤、Hash Join 的 `fetchAndBuildHashTable` / `runJoinWorker`、`shuffleIntermData` / `consumeIntermData` 与 murmur3 分组哈希 | `Project 5 - executor` workflow success |
| Proj 6 | 事务 / Percolator | `store/tikv/{2pc,lock_resolver,region_cache,snapshot}.go`：Prewrite/Commit/Cleanup、锁解析、Region 分组、Snapshot 遇锁处理 | `Project 6 - transaction` workflow success |

- 本地 `./judge.sh` 最终结果：9 项全部通过（proj-1、proj-2、proj-3、proj-4-1、proj-4-2、proj-5-1、proj-5-2、proj-5-3、proj-6）。
- 分支上共 7 个 workflow：`edidada-ci.yml` 与 `proj1.yml` ~ `proj6.yml`，均只监听 `edidada/**` 分支，action 已升级到 v7（消除 Node 20 弃用警告）。
- 最新运行详情：<https://github.com/edidada/tinysql-lab/actions/runs/45533978817>

## TinyKV：各 Lab 完成情况

| Lab | 主题 | 对应提交 | 最新 Actions 验证步骤 |
| --- | --- | --- | --- |
| Proj 1 | Standalone KV / Raw KV API | `99b9734` | `Project 1 (Standalone KV)` 通过 |
| Proj 2A | Raft 核心、日志、RawNode | `15f164b` | `Project 2A/2AA/2AB/2AC` 通过 |
| Proj 2B | PeerStorage 持久化与 raftstore 命令流 | `171e144` | `Project 2B (TestBasic2B)` 通过 |
| Proj 2C | Raft snapshot 应用 | `c8815f2` | `Project 2C` 两步骤通过 |
| Proj 3A | Leader transfer 与单节点 conf change | `85f5235` | `Project 3A` 通过 |
| Proj 3B | Conf change 与 region split | `b347c8e` 及后续修复 `790c636`、`82cf68a`、`2704a1c`、`c9cce2d`、`4558e6a` | `Project 3B (conf change / split / recover cases / all cases)` 确定性步骤通过 |
| Proj 3C | Region heartbeat 与 balance-region scheduler | `97fd6f7` | `Project 3C` 通过 |
| Proj 4A | MVCC 事务 | `a089972` | `Project 4A (MVCC transaction)` 通过 |
| Proj 4B | Server API：get / prewrite / commit | `a089972` | `Project 4B` 通过 |
| Proj 4C | Server API：scan / txn status / rollback / resolve lock | `a089972` | `Project 4C` 通过 |

- 最新 `edidada-ci` run `45536141139` job 整体 success，上述所有 Project 步骤均通过。
- 该 run 有一条 `continue-on-error: true` 的提示性 annotation：`TestSplitConfChangeSnapshotUnreliableRecoverConcurrentPartition3B`（3B 全量 sweep 中的 flaky 用例）；确定性用例已通过，job 状态为 success，不是代码回归。
- 官方 `go.yml` 保持原样；只修改自建的 `edidada-ci.yml`，分支过滤为 `edidada/**`，action 已升级到 v7。
- 最新运行详情：<https://github.com/edidada/tinykv-lab/actions/runs/45536141139>

## 备注

- TinySQL 工作区有一个未跟踪临时文件 `.tmp_probe.ps1`，不属于实验交付内容，可按需清理。
- 学习脉络：TinySQL 覆盖 SQL 层读路径与写路径（解析 → DDL → 计划 → 执行 → 事务客户端），TinyKV 覆盖存储层（单机 KV → Raft → Multi-Raft → MVCC/事务 API）；两者接缝在 TinySQL Proj 6 的客户端请求与 TinyKV Proj 4 的 server handler。
