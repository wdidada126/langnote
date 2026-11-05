# CS122 Challenge1：全特性导入验证进行中

依据官方Winter2019 Challenge1，分支edidada/challenge1、独立workflow challenge1.yml。最终状态以此页与机器证据记录为准；当前未验收，累计完成仍61项。

## 已取得的真实证据

首轮161ff84的42037762226双构建各274项、四项索引事务集成及完整stores回归成功，TPC-H下载因官方站issuer证书链失败。下载器现仅对固定官方输入的该特定错误回退，写入前硬校验既定大小/SHA256，其他错误不降级。

9f97e53的42039755789已全特性加载官方SF0.01全部八表86805行，ANALYZE、关闭、重启、SQL COUNT、统计行数、逐行索引键/FilePointer与VERIFY均成功。然而独立内容哈希在supplier和customer失败；其余六表与customer分组匹配。源码定位DBPage.writeNumeric将负BigInteger零扩展而非符号扩展。该次运行整体失败，没有记入完成。原始实际/预期哈希、计时和配置见[失败证据](CS122-Challenge1-failed-numeric.json)。错误内容的计时不作为正确性通过的成绩。

## 最新修复与验收目标

最新34da7072833d61e004ee0e7dfe5f4f34a80d8e30修复负数符号扩展，并增加有符号字节/完整15字节边界及物理关闭重开回归。当前[42042508477](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42042508477)进行中，预期两套各276项（含六项Challenge1），实际数量待XML核查。

运行时事务、索引、主外键约束全开，flushAfterCmd=false。每表一个显式事务，共8次数据提交，保留逐行约束、索引和WAL，不减少八表数据。缓存总池固定10MiB，256KiB写回预留包含在总池内，并在启动恢复前生效，记录所有阶段的实际分配峰值。

只有完整八表、统计/关闭/恢复、独立CSV/Decimal内容oracle、分组与索引核对以及最终HEAD完整CI全部通过，才验收。实现和设计见[实验仓库报告](https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/challenge1/reports/challenge1.md)，[实时快照](CS122-Challenge1-progress-CI.json)，[官方输入来源](CS122-challenges.md)。所有Java构建和数据库实验只在Actions执行。

范围为SF0.01公开自学；SF0.1/SF1、官方TPC认证、课程排名/私有grader未验证。索引日志扩展针对单写者模型，并发隔离及DDL回滚不在已实现范围。Challenge2和20门独立公开starter仍待推进。
