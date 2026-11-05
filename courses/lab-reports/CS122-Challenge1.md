# CS122 Challenge1：SF0.01 全特性导入公开验收

2026-11-05核验，依据[官方Winter2019 Challenge1](https://courses.cms.caltech.edu/cs122/assignments/challenge1.html)。独立分支 `edidada/challenge1`、工作流 `.github/workflows/challenge1.yml`。最终提交 `34da7072833d61e004ee0e7dfe5f4f34a80d8e30` 的 [Actions 42042508477](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42042508477)完整成功，本地HEAD、远端分支、运行SHA与产物来源一致。

## 配置与完整结果

事务、自动索引、主外键约束全开，flushAfterCmd=false。固定官方SF0.01输入，八表region5、nation25、part2000、supplier100、partsupp8000、customer1500、orders15000、lineitem60175，共86805行。每表一个显式事务，共8次数据提交，逐行约束/索引/WAL均保留。

配置总池10485760字节（10MiB），含262144字节内部写回预留；预留在启动恢复前生效。加载、关闭、重启和验证两个实例的实际分配峰值为10223616字节（9.75MiB），未超过上限。

全八表排序完整行SHA256与独立CSV/Decimal输入oracle匹配；SQL COUNT、重启后持久化统计行数、customer按nation分组均匹配。16个自动索引逐条完整键/实际FilePointer核对、条目总数及BTree VERIFY通过。完整stores-28K十三查询回归哈希与HW6基线一致。

| 官方计时阶段 | 秒 |
| --- | ---: |
| 加载（含启动/建表） | 276.144668 |
| ANALYZE | 0.203868 |
| 关闭 | 0.006352 |
| 重启/恢复 | 4.961966 |
| 四阶段合计 | 281.316854 |

内容/索引验证在官方四阶段计时之外。datafiles目录总计1181122560字节，包含表、索引、事务状态及WAL。上述是本次runner上的一次记录，未做跨加载策略的公平性能对照，不申报课程排名或TPC认证。

## 代码与故障修复

BTree页在最后pin释放前，以及提交/回滚边界记录待写变化，避免无日志索引页被逐出。显式FLUSH核查pageLSN；同列顺序索引加速主键/外键存在性查找，缺失时保留扫描回退。该扩展采用单写者模型，没有提供并发隔离。

首轮274项及stores通过后，下载因官方站issuer证书链失败。下载器仅对此特定错误、固定官方输入回退，写入前硬校验既定大小和SHA256，其他错误不降级。该路径不宣称TLS认证成功。

后续全特性导入的计数/统计/索引虽然都通过，独立哈希仍发现supplier/customer负NUMERIC错误：原writeNumeric将负BigInteger零扩展成15字节，现改为符号扩展并增加物理关闭重开回归。原始失败证据保留在 [NUMERIC失败记录](CS122-Challenge1-failed-numeric.json)；最终验证使用同一官方输入和原oracle，没有放宽哈希条件。

## 测试与证据

JDK17 Maven/Gradle各276项，零失败、零错误、零跳过。两套XML逐名确认六项Challenge1检查：索引更新/删除/回滚/重启、主外键拒绝、真实Runtime.halt后的索引redo、索引undo、64KiB严格总池scratch预算、有符号NUMERIC字节/完整15字节边界及物理重开。原九项BTree、四项历史索引及HW1～HW7回归仍保留。

- [最终CI及逐名产物核查](CS122-Challenge1-CI.json)
- [完整数据、索引、配置和计时](CS122-Challenge1-results.json)
- [独立预期哈希及分组](CS122-Challenge1-oracle.json)
- [实现报告及设计边界](https://github.com/edidada/caltech-cs122-nanodb-base/blob/edidada/challenge1/reports/challenge1.md)
- [固定官方输入来源](CS122-challenges.md)

所有Java构建、数据库运行和性能实验均在Actions执行。本地仅源码、Python AST、JSON/XML和Git静态核查。

## 范围

本项为SF0.01公开自学验收，累计62项；仍有20门待确认独立公开starter。SF0.1/SF1、课程私有grader、正式提交及官方TPC认证未验证。并发隔离、DDL回滚、日志编号循环复用、事务ID耗尽和恢复中再次崩溃不在已验证范围。CS122 Challenge2仍待实现，整体课程任务未完成。
