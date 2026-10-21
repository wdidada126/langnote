# tidb

TiDB 8.5.0 是一个重要的长期支持版本（LTS），它在性能、扩展性、稳定性以及可观测性等多个方面都有显著的改进和新特性。以下是基于你提到的 TiDB 版本（8.0.11-TiDB-v8.5.0）的一些关键新特性和增强功能：

性能与扩展性
并行排序：从 v8.2.0 开始引入，通过并行化排序过程来提高查询性能。
优化 KV 请求批处理策略：从 v8.3.0 开始引入，旨在减少网络交互次数，提高数据处理效率。
并行获取 TSO：从 v8.4.0 开始引入，提高了分布式事务的时间戳服务（TSO）获取效率。
降低 DELETE 操作的资源开销：减少了执行 DELETE 操作时所需的系统资源。
优化缓存表场景性能：提升了使用缓存表时的整体性能。
Hash Join 算法优化：作为实验特性从 v8.4.0 开始引入，进一步提升了特定类型查询的性能。
存储层改进
TiKV MVCC 内存引擎：引入了内存引擎来缓存最新的 MVCC 数据版本，有助于快速访问最新数据，特别是在频繁更新或历史版本保留时间较长的场景下。
分布式框架与资源管理
实例级执行计划缓存：作为实验特性从 v8.4.0 开始引入，允许同一个 TiDB 实例的所有会话共享执行计划缓存，减少SQL编译时间，提升OLTP性能。
分区表全局索引：正式成为功能，支持更高效的非分区列检索，消除了唯一键必须包含分区键的限制。
默认允许将 Projection 算子下推到存储引擎：通过分散负载到存储节点，减少节点间的数据传输，提升数据库性能。
可观测性与诊断能力
日志标识和关联：通过注入会话别名，简化了事务端到端追踪的过程。
索引选择观测：通过新的系统表可以识别并删除无用或低效的索引。
Runaway Queries 支持更多触发条件，并能够切换资源组：提供更加精确的查询控制，保障业务稳定性。
安全性
快照备份数据和日志备份数据支持客户端加密：确保数据在存储和传输过程中的安全性。
其他特性
SQL 外键约束：正式支持外键约束，用于建立表之间的关联关系，保证数据的一致性和完整性。
向量搜索功能：作为实验特性引入，支持基于语义的搜索方法，适用于个性化推荐、欺诈检测等AI应用场景。
这些只是 TiDB 8.5.0 中的一部分改进和新增功能。随着版本的迭代，PingCAP 不断地对 TiDB 进行优化和增强，以满足用户对于性能、稳定性和易用性的需求。如果你正在考虑升级到这个版本，建议详细阅读官方发布的 Release Notes 来了解所有变更和改进建议。

函数名	功能描述
CUME_DIST()	返回一组值中的累积分布
DENSE_RANK()	返回分区中当前行的排名，并且排名是连续的
FIRST_VALUE()	当前窗口中第一行的表达式值
LAG()	分区中当前行前面第 N 行的表达式值
LAST_VALUE()	当前窗口中最后一行的表达式值
LEAD()	分区中当前行后面第 N 行的表达式值
NTH_VALUE()	当前窗口中第 N 行的表达式值
NTILE()	将分区划分为 N 桶，为分区中的每一行分配桶号
PERCENT_RANK()	返回分区中小于当前行的百分比
RANK()	返回分区中当前行的排名，排名可能不连续
ROW_NUMBER()	返回分区中当前行的编号

## doc
https://docs.pingcap.com/zh/tidb/stable

## xx

```
SELECT
	T1.USER_ID,
	TCIT.NAME,
	TCIT.JOB_NO,
	TCIT.ID_NO,
	T1.MONTH,
	ESFM.ITEM_VALUES AS SYS_ITEM_VALUES,
	TBCI.ITEM_VALUES AS IMP_ITEM_VALUES
FROM
	(
	SELECT
		A.USER_ID AS USER_ID,
		A.MONTH AS MONTH
	FROM
		(
		SELECT
			*
		FROM
			HRBASE_UAT2.EMPLOYEE_SOCIAL_SUM_MONTH
		WHERE
			ETP_ID = ?
			AND MONTH = ? ) A
	INNER JOIN (
		SELECT
			*
		FROM
			HRBASE_UAT2.T_BILL_COMPARE_TB
		WHERE
			ETP_ID = ?
			AND MONTH = ? ) B ON
		A.USER_ID = B.USER_ID
		AND ( A.COMPANY_AMOUNT != B.COMPANY_AMOUNT
			OR A.PERSON_AMOUNT != B.PERSON_AMOUNT )) T1
LEFT JOIN HRBASE_UAT2.T_CUSTOM_INFO_TD TCIT ON
	T1.USER_ID = TCIT.EMP_ID
LEFT JOIN (
	SELECT
		A.USER_ID,
		A.MONTH,
		CONCAT('[', GROUP_CONCAT(JSON_OBJECT('code', A.CODE, 'companyAmount', IFNULL(A.COMPANY_UPDATE_AMOUNT, ''), 'personAmount', IFNULL(A.PERSON_UPDATE_AMOUNT, ''))), ']') ITEM_VALUES
	FROM
		(
		SELECT
			USER_ID,
			CODE,
			COMPANY_UPDATE_AMOUNT,
			PERSON_UPDATE_AMOUNT,
			MONTH
		FROM
			HRBASE_UAT2.EMPLOYEE_SOCIAL_MONTH
		WHERE
			ETP_ID = ?
			AND MONTH = ?
	UNION ALL
		SELECT
			USER_ID,
			CODE,
			COMPANY_UPDATE_AMOUNT,
			PERSON_UPDATE_AMOUNT,
			MONTH
		FROM
			HRBASE_UAT2.EMPLOYEE_FUND_MONTH
		WHERE
			ETP_ID = ?
			AND MONTH = ?) A
	GROUP BY
		A.USER_ID,
		A.MONTH ) ESFM ON
	T1.USER_ID = ESFM.USER_ID
LEFT JOIN (
	SELECT
		A.USER_ID,
		A.MONTH,
		CONCAT('[', GROUP_CONCAT(JSON_OBJECT('code', A.CODE, 'companyAmount', IFNULL(A.COMPANY_AMOUNT, ''), 'personAmount', IFNULL(A.PERSON_AMOUNT, ''))), ']') ITEM_VALUES
	FROM
		(
		SELECT
			USER_ID,
			CODE,
			COMPANY_AMOUNT,
			PERSON_AMOUNT,
			MONTH
		FROM
			HRBASE_UAT2.T_BILL_COMPARE_INSURANCE_TB
		WHERE
			ETP_ID = ?
			AND MONTH = ?) A
	GROUP BY
		A.USER_ID,
		A.MONTH)TBCI ON
	T1.USER_ID = TBCI.USER_ID
```

C2311231147301838934081353555974(String), 	(String), C2311231147301838934081353555974(String), 2024-02(String), C2311231147301838934081353555974(String), 2024-02(String), C2311231147301838934081353555974(String), 2024-02(String), C2311231147301838934081353555974(String), 2024-02(String)


在MySQL中，`CONCAT`, `GROUP_CONCAT`, 和 `JSON_OBJECT` 都是字符串处理函数，用于组合、连接和格式化数据。以下是对这三个函数的简要说明，以及它们在您提供的SQL查询中的具体作用：

1. CONCAT()

`CONCAT` 函数用于连接两个或多个字符串。例如，`CONCAT('Hello', ' ', 'World')` 会返回字符串 `'Hello World'`。

在您提供的查询中，`CONCAT` 函数用于将一个字符串 `'['` 和 `GROUP_CONCAT` 的结果连接起来，然后再连接一个字符串 `']'`。这是为了构建一个格式化的JSON数组字符串。
2. GROUP_CONCAT()

`GROUP_CONCAT` 函数用于将多行数据连接成一个字符串。它经常与 `GROUP BY` 子句一起使用，以将每个组的多行数据连接成一个字符串。

在您的查询中，`GROUP_CONCAT` 函数用于将每个 `USER_ID` 和 `MONTH` 组合的多行数据（即多个 `CODE`, `COMPANY_AMOUNT`, 和 `PERSON_AMOUNT`）连接成一个字符串。
3. JSON_OBJECT()

`JSON_OBJECT` 函数用于创建一个JSON对象。它接受偶数个参数，其中每对参数构成一个键值对。

在您的查询中，`JSON_OBJECT` 函数用于创建一个JSON对象，其中 `code` 是键，`A.CODE` 是值；`companyAmount` 是键，`IFNULL(A.COMPANY_AMOUNT, '')` 是值；`personAmount` 是键，`IFNULL(A.PERSON_AMOUNT, '')` 是值。这样，每个 `CODE` 和对应的 `COMPANY_AMOUNT` 和 `PERSON_AMOUNT` 都被封装成一个JSON对象。

将这些函数结合起来，您的查询将为每个 `USER_ID` 和 `MONTH` 组合生成一个JSON数组字符串，其中包含多个JSON对象，每个对象代表一个 `CODE` 和对应的 `COMPANY_AMOUNT` 和 `PERSON_AMOUNT`。

例如，如果查询结果的一个组是：


```yaml
USER_ID: 1
MONTH: 1
CODE: A
COMPANY_AMOUNT: 100
PERSON_AMOUNT: 50
CODE: B
COMPANY_AMOUNT: 200
PERSON_AMOUNT: NULL
```
那么，`GROUP_CONCAT` 和 `JSON_OBJECT` 会生成以下字符串：


```json
"[{\"code\":\"A\",\"companyAmount\":\"100\",\"personAmount\":\"50\"},{\"code\":\"B\",\"companyAmount\":\"200\",\"personAmount\":\"\"}]"
```
这个字符串是一个有效的JSON数组，其中包含两个JSON对象。

`JSON_OBJECT` 函数在 MySQL 中是在 MySQL 5.7.8 版本中引入的。从该版本开始，MySQL 提供了对 JSON 数据类型的原生支持，包括一系列用于处理 JSON 数据的函数。`JSON_OBJECT` 函数是其中之一，它允许用户轻松地创建 JSON 对象。

在 MySQL 5.7.8 及更高版本中，你可以使用 `JSON_OBJECT` 函数来构建 JSON 对象，就像你在问题中描述的那样。这为用户提供了在 SQL 查询中直接生成 JSON 数据的能力，而无需在应用程序级别进行额外的处理。


tidb oracle语法差异对照表
https://docs.pingcap.com/zh/tidb/stable/oracle-functions-to-tidb

屹tong
5.7.25-TiDB-v4.0.16

tidb解决的是容量问题

PingCAP团队的论文《TiDB: A Raft-based HTAP Database》入选VLDB 2020 ，成为业界第一篇 Real-time HTAP 分布式数据库工业实现的论文。
https://blog.csdn.net/tidb_pingcap/article/details/108401113

infra底层类开源是大势所趋，除了star数，团队的布局也很厉害，无论是湾区设office，发VLDB提高reputation，用Rust写存储层做网红，D轮融资不断推进，同时做TP/AP甚至融合成一个HTAP（虽然说Hybrid现在更多是一个学术上的噱头，但是解决方案确实很新，学术上我认为是超过了Google那篇的），开源周边工具（其实这些轮子大公司都在造，但是PingCAP有开源的优势，比较新的比如TiCDC和Chaos Mesh），注重社区技术布道提升话语权和影响力，都让这个公司变得像一个综合性数据库公司。对比其他做infra开源的，你会发现PingCAP真的做得很好。甚至你以后说TiDB开始做分布式Cache或者Stream Service或者networking library我都不奇怪。更不用说中美脱钩的大环境下，保证自主知识产权的基础软件有多难得了。

硬件要求

16核心32G

https://pingcap.com/docs-cn/stable/hardware-and-software-requirements/#tidb-

TiDB 悲观锁 吴雪莲

tcc
tcc_cap
tcc_ord
tcc_red自带数据库

tidb客户端访问兼容myql协议

TiDB Slack

部署 TiDB 集群（包括 PD、TiDB、TiKV 等组件和监控组件） 

[CentOS6 x64下编译TiDB](https://www.cnblogs.com/blogzcan/p/8283883.html)

tidb耗硬件

pd（placement driver，提供时间戳服务和系统拓扑维护）

tidb 在线试用

无
## tikv
https://github.com/tikv/tikv

tidb 翼支付
https://www.infoq.cn/article/dhwGsHXsoIcsF5kPsWoO

## tiflash
TiFlash 暂时无法直接接受数据写入，任何数据必须先写入 TiKV 再同步到 TiFlash。

TiFlash 部署完成后并不会自动同步数据，而需要手动指定需要同步的表。

你可以使用 TiDB 或者 TiSpark 读取 TiFlash，TiDB 适合用于中等规模的 OLAP 计算，而 TiSpark 适合大规模的 OLAP 计算，你可以根据自己的场景和使用习惯自行选择。

https://docs.pingcap.com/zh/tidb/stable/tiflash-overview

## 按照年份的更新历史 年份 版本 功能点

2020-2026 年的主线：4.0 以 "TiKV 行存 + TiFlash 列存" 确立实时 HTAP；5.0 引入 TiFlash MPP 并行分析与聚簇索引；此后采用 LTS（长期支持）+ DMR 双轨发版，LTS 承担生产替换节奏；8.x 重点解决超大规模集群（百万级表千万级 Region）稳定性、资源管控与 SQL 低延迟；云侧从 TiDB Cloud 发展到 Serverless，2026 年起官网公告中已出现 BYOC、Filesystem 与 PostgreSQL 兼容的 TiDB Cloud Starter 公测。

### 2020

- 4.0 GA（2020-05-28）：TiFlash 列存引擎正式提供，行存 TiKV 与同步到 TiFlash 的列存副本共同构成实时 HTAP；引入 TiUP 一键式集群运维工具；提供 TiDB Cloud 云服务起点。
- 4.0 系列长期维护至 4.0.16（2021 年末仍有发布）。

### 2021

- 5.0（2021-04-07 GA）：TiFlash 引入 MPP 计算架构，复杂 OLAP 计划可在 TiFlash 并行执行；支持聚簇索引；引入异步提交（Async Commit）等事务加速机制，官方称在 TPC-C/Sysbench 上获得显著 OLTP 性能提升。
- 后续 5.1（2021-06）、5.4（2022-02）持续打磨兼容性与稳定性。

### 2022

- 6.1 首次成为 LTS（2022-06-13），资源管控（Resource Control，按资源组限制 SQL 消耗）以实验特性引入；6.3（2022-09-30）起分区表默认动态裁剪模式；6.5 LTS（2022-12-29）强化 HTAP 与数据安全能力。

### 2023

- 7.1 LTS（2023-05-31）、7.5 LTS（2023-12）继续以 LTS 汇聚特性；7.6（2023-12）实验引入 Active PD Follower，允许 PD follower 分担 Region 信息查询，为超大规模集群扩展 PD 服务打下基础。

### 2024

- 8.1 LTS（2024-05-31）：TiDB Binlog 之后默认链路转向 TiCDC/PITR 的过渡完成度提升。
- 8.4（2024-10）：引入向量搜索（向量数据类型与向量索引，实验特性）；分区表全局索引成为正式功能；实例级执行计划缓存（实验特性）。
- 8.5 LTS（2024-12-19）：外键约束 GA；TiKV 引入 MVCC 内存引擎（IME）加速多版本扫描；Active PD Follower GA；加速建表 GA；快照与日志备份支持客户端加密 GA。

### 2025-2026

- 8.5.x LTS 持续维护（如 8.5.8 发布于 2026-08-27）。
- 2026 年 TiDB Cloud 官方公告 BYOC、TiDB Cloud Filesystem 与 PostgreSQL 兼容的 TiDB Cloud Starter 进入公测。

## 版本 知识点 论文

自研顶会论文：PingCAP 团队的《TiDB: A Raft-based HTAP Database》入选 VLDB 2020（PVLDB 13(12)），是业界第一篇描述实时 HTAP 分布式数据库工业实现的论文，正文同时阐述 Raft 复制、TiFlash 列存同步与 HTAP 执行设计。

- Raft 多副本一致性 -> TiKV 以 Region（默认 3 副本）为单位做 Raft 日志复制与多数派提交，自动选主与故障转移 -> 《In Search of an Understandable Consensus Algorithm》（Raft），Diego Ongaro、John Ousterhout，USENIX ATC，2014。
- 中心化 TSO 全局时钟 -> PD 提供单调递增时间戳，为分布式事务提供一致性快照与线性一致读的排序基准 -> 《Spanner: Google's Globally-Distributed Database》，James C. Corbett 等，OSDI，2012。
- 分布式事务快照隔离 -> 采用 Percolator 式 primary/secondary 锁与两阶段提交 -> 《Large-scale Incremental Processing Using Distributed Transactions and Notifications》，Daniel Peng、Frank Dabek，OSDI，2010。
- TiFlash 列存同步 -> TiFlash 以 Raft Learner 身份异步复制行存 region 数据并转为列存，做到读写互不阻塞 -> 对应 TiDB 自研 VLDB 2020 论文。
- Cascades 优化器 -> TiDB 自 5.0 起基于 Cascades 风格规则重写优化器 -> 《The Cascades Framework for Query Optimization》，Goetz Graefe，IEEE Data Engineering Bulletin，1995。

总结：TiDB 的技术骨架是 "Raft 共识 + Percolator 事务 + Spanner 式中央时钟 + X100 之后的 MPP 列存扩展"，顶会论文以 VLDB 2020 为标志性成果。