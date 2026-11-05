# 高性能MySQL

[高性能MySQL 第三版豆瓣链接](https://book.douban.com/subject/23008813/)
mysql 5.5
现在
8
5.6
5.7

Windows电脑
高性能MySQL（第3版）.pdf

Baron Schwartz  https://www.xaprb.com/blog/
https://www.jianshu.com/p/52ffbadf6b12

Peter Zaitsev，曾经是MySQLAB公司高性能来组的经理，目前源在运作 baimysqlperformanceblog.com

1、基于测试结果 进行性能提高
2、数据库 值类型优化
3、使用索引
4、查询优化
5、服务器设置
6、os 硬件优化
7、高可用 主从 避免单点失效

mysql 历史
2010 5.5
innodb

5.6

5.7

8.0

explain 解释 说明
show profile
需要百度例子，做实验
execute plan 执行计划

MySQL-8.0执行器及其改进
https://cloud.tencent.com/developer/article/1461353

MySQL Internals Manual.pdf
Understanding Mysql Internals(老外写的MySQL核心内幕).pdf
MySQL核心内幕(国人写的).pdf
MySQL技术内幕InnoDB存储引擎.pdf

show variables xxx
都有哪些变量

### Chap. 1 连接器

mysql的内部架构

连接器
一个连接有一个线程
线程池 线程重用

死锁
事务日志
事务是由存储引擎实现的
myasma 不支持事务
innodb实现事务

mysql，提到事务，最先想到innodb存储引擎

mysql server 服务器层也实现表锁

select  ... lock in share mode
select ... for update

mysql 事务性数据引擎实现的都不是简单的行级锁，提升并发，使用mvcc

oracle pgsql 等rdbms都实现了mvcc

rdbms和nosql的区别包括事务支持与否

可以认为mvcc是行级锁的一个变种
mvcc没有规范，不同数据库厂商自己实现

#### 1.5 schema与数据类型优化
windows

mysql新建一个数据库
D:\mysql-5.7.17-winx64\data
新建一个文件夹，文件夹名称是数据库名称

数据字典保存在 .frm文件中
ibd保存数据，索引
innodb不支持hash索引

.idb
索引 数据保存在哪儿？ .ibd

[mysql之frm,MYD,MYI.idb,par文件说明](https://www.cnblogs.com/jdbeyond/p/11373802.html)

如数据库a，表b。
1、如果表b采用MyISAM，data\a中会产生3个文件：
a.frm ：描述表结构文件，字段长度等
a.MYD(MYData)：数据信息文件，存储数据信息(如果采用独立表存储模式)
a.MYI(MYIndex)：索引信息文件。
2、如果表b采用InnoDB，data\a中会产生1个或者2个文件：
b.frm ：描述表结构文件，字段长度等
如果采用独立表存储模式，data\a中还会产生b.ibd文件（存储数据信息和索引信息）
如果采用共存储模式的，数据信息和索引信息都存储在ibdata1中
如果采用分区存储，data\a中还会有一个b.par文件（用来存储分区信息）

### mysql之 共享表空间与独立表空间

https://blog.csdn.net/zhang123456456/article/details/72802056

独立表空间：
在配置文件（my.cnf）中设置： innodb_file_per_table 为 On

数据库 schema

performance_schema

### Chap.2 mysql基准测试

sysbench

千金良方：MySQL性能优化金字塔法则.pdf
上有例子

### Chap.3 服务器性能剖析

sysbench压力测试工具简介: sysbench是一个开源的、模块化的、跨平台的多线程性能测试工具,可以用来进行CPU、内存、磁盘I/O、线程、数据库的性能测试。

https://github.com/akopytov/sysbench


### Chap.4 schema与数据类型优化

 

### Chap. 5 index

hint表达式可以指定索引

前缀索引和索引选择性

聚簇索引
聚簇索引是一种数据的存储方式，它描述的是数据的一种存储方式。
在InnoDB中，数据以B+Tree的形式存储，聚簇索引的数据行都存储在索引的叶子节点中，非叶子节点上只存索引信息。
这种索引和数据的存储方式就叫做聚簇索引，“聚簇”的意思是数据行和相邻的关键字挨着。
InnoDB通过主键来聚集数据，聚簇索引的B+Tree上的叶子结点所存储的key总是主键，如果没有定义主键，InnoDB会选择一个唯一的非空索引代替，如果没有这样的索引，InnoDB会隐式地定义一个主键来聚集（存储）数据，这个隐式的主键被称为rowID。

聚簇索引也叫簇类索引，是一种对磁盘上实际数据重新组织以按指定的一个或多个列的值排序。由于聚簇索引的索引页面指针指向数据页面，所以使用聚簇索引查找数据几乎总是比使用非聚簇索引快。每张表只能建一个聚簇索引，并且建聚簇索引需要至少相当该表120%的附加空间，以存放该表的副本和索引中间页。

mysql表默认使用聚簇索引
如果没有主键，mysql表会新建一个影藏列

非聚簇索引
聚簇索引的叶子节点就是数据节点，而非聚簇索引的叶子节点仍然是索引节点，只不过有指向对应数据块的指针。

1. 聚集索引（聚簇索引）：以innodb作为存储引擎的表，表中的数据都会有一个主键，即使你不创建主键，系统也会帮你创建一个隐式的主键。这是因为innodb是把数据存放在B+树中的，而B+树的键值就是主键，在B+树的叶子节点中，存储了表中所有的数据。这种以主键作为B+树索引的键值而构建的B+树索引，我们称之为聚集索引。 
2. 非聚集索引（非聚簇索引）：以主键以外的列值作为键值构建的B+树索引，我们称之为非聚集索引。非聚集索引与聚集索引的区别在于非聚集索引的叶子节点不存储表中的数据，而是存储该列对应的主键，想要查找数据我们还需要根据主键再去聚集索引中进行查找，这个再根据聚集索引查找数据的过程，我们称为回表。

### Chap. 6 查询性能优化

MVCC

MVCC 不是mvvc，mvvc是前端的概念

mvcc对应的是lock base version control

mvcc 加了三个隐藏的字段 
事务id roll指针 行id
1.DB_TRX_ID：一个6byte的标识，每处理一个事务，其值自动+1
下面提到的“创建时间”和“删除时间”记录的就是这个DB_TRX_ID的值
如insert、update、delete操作时，删除操作用1个bit表示。 
DB_TRX_ID是最重要的一个，可以通过语句“show engine innodb status”来查找 
2.DB_ROLL_PTR: 大小是7byte,指向写到rollback segment（回滚段）的一条undo log记录
（update操作的话，记录update前的ROW值）
3.DB_ROW_ID: 大小是6byte,该值随新行插入单调增加。
当由innodb自动产生聚集索引时聚集索引(即没有主键时,因为MYSQL默认聚簇表,会自动生成一个ROWID)
包括这个DB_ROW_ID的值，
不然的话聚集索引中不包括这个值,这个用于索引当中。

### 第7章 mysql 高级特性

### 第8章 优化服务器设置


### Chap. 9 操作系统和硬件优化



https://www.cnblogs.com/zzq-include/p/13532019.html

硬件

### 第10章 复制


### 第11章 可扩展的mysql

### Chap. 12 高可用性
HA

提升平均失效时间（mtbf）
降低平均恢复时间（mttr）



### Chap. 13 云端的mysql

Cloud & MySQL

### 第14章 应用层优化

### 第15章 备份与恢复

15.3.4 存储引擎和一致性

索引和实际的数据是分开的，只不过是用索引指向了实际的数据，这种索引就是所谓的非聚集索引

SQL Sever索引类型有：唯一索引，主键索引，聚集索引，非聚集索引。
MySQL 索引类型有：唯一索引，主键（聚集）索引，非聚集索引，全文索引。
聚集（clustered）索引，也叫聚簇索引。
> 定义：数据行的物理顺序与列值（一般是主键的那一列）的逻辑顺序相同，一个表中只能拥有一个聚集索引。

非聚集（unclustered）索引。
定义：该索引中索引的逻辑顺序与磁盘上行的物理存储顺序不同，一个表中可以拥有多个非聚集索引。
spatial index

https://cloud.tencent.com/developer/news/199266
MySQL5.7对于GIS进行了大幅重构和优化，InnoDB引擎原生支持地理空间数据类型，内部通过R-树来实现空间索引。MySQL5.7还提供了原生的st_geohash函数，可将地理空间坐标转化为Geohash格式，通过SPATIAL KEY添加空间索引。
优点：5.7新版功能，未来值得期待
缺点：数据库版本升级较复杂，对于现有业务系统来讲是个巨大的挑战。另外对于大数据量下的空间索引支持有待线上系统检验。
API：http://mysqlserverteam.com/mysql-5-7-and-gis-an-example/
## 跨年摘录（2020–2026 日常笔记聚合，2026-09-23 整理）

### 2020-12
> 《高性能Mysql》


## 精读补写（系统整理，2026-09-23）

### 版本与 ISBN
- **《高性能 MySQL（第 4 版）》**（*High Performance MySQL, 4th ed.*，Silvia Botros、Jeremy Tinley 著，宁海元、周振兴、张新铭 译），电子工业出版社，2022-10，**ISBN `978-7-121-44257-5`**（344 页，¥100）。第 4 版以 **MySQL 8.0 + 云环境 + 可靠性工程**为主线，新增云端 MySQL、合规性、Kubernetes 部署等章节。
- 前作：第 3 版（2013，Baron Schwartz 等，中文 ISBN `978-7-121-19112-1`）仍是许多调优经验的出处，但**复制、优化器与云化内容已大幅过时**，笔记引用时须注明版本。

### 主线脉络
**架构**（连接管理、解析器/优化器、存储引擎、并发控制与锁）→ **监控**（Performance Schema、可靠性工程视角的指标）→ **操作系统与硬件优化**（CPU/内存/存储/文件系统/网络）→ **服务器设置优化**（缓冲池、日志、IO 配置）→ **Schema 设计与管理**（数据类型选择、范式与反范式、在线 DDL）→ **索引**（B+Tree、聚簇/二级索引、覆盖索引、联合索引最左前缀、索引选择性）→ **查询性能优化**（慢查询、EXPLAIN、优化器成本模型、重写查询）→ **复制**（binlog 格式、GTID、半同步、组复制、延迟与故障切换）→ **备份与恢复**（逻辑/物理备份、PITR）→ **扩展**（读写分离、分库分表、中间件、缓存）→ **云端 MySQL** → **合规性**。

### 经典论文与原始文献根基
- **Bayer & McCreight**《Organization and Maintenance of Large Ordered Indices》(1972)——B+ 树索引的理论来源，InnoDB 索引结构的基础。
- **Mohan 等《ARIES: A Transaction Recovery Method》**(TODS 1992)——**WAL 与崩溃恢复**；InnoDB 的 redo log / undo log / checkpoint 与 doublewrite 均可视为 ARIES 的工程实现。
- **Jim Gray & Reuter《Transaction Processing: Concepts and Techniques》**(1993)——事务、隔离级别与两阶段锁（2PL）的经典体系；MySQL InnoDB 的 MVCC 与隔离级别（RR/RC）由此理解。
- **Bernstein & Hadzilacos & Goodman《Concurrency Control and Recovery in Database Systems》**(1987)——可恢复性与隔离性的形式化基础。
- 工程文献：Facebook《Online Schema Change》(2010) 与 `gh-ost`(GitHub, 2016)——在线 DDL 的现实方案；Google/Facebook 关于 row-based replication 一致性的实践文章。

### 最新研究与产业进展
- **MySQL 8.0 重要能力**：原子 DDL(8.0)、直方图统计(8.0.2+)、CTE 与窗口函数、不可见索引、资源组、Clone Plugin、EXPLAIN ANALYZE 与 `EXPLAIN FORMAT=JSON`、并行扫描改进、JSON 多值索引(8.0.17+)。
- **版本节奏变化**：**8.4 LTS（2024）成为新的长期支持主线**，随后是 9.x 创新版（2024-2025）；升级时应区分 LTS 与创新版的定位差异，并注意 8.4 起若干默认参数与权限模型的变化。
- **Oracle 方向**：MySQL **HeatWave**（列存 + 向量检索 + 生成式 AI 能力，2023 起持续增强）把 OLTP/OLAP/向量检索合并到同一服务，是官方最重要的新形态。
- **生态分支与替代**：MariaDB、Percona Server；国产与云原生方向 **PolarDB**（共享存储一写多读）、**Aurora**（日志即数据库）、**TiDB**（HTAP + Raft）、**OceanBase**。
- 运维现代化：Performance Schema + `sys` schema + `pt-*` 工具链；**可观测性转向 OpenTelemetry/Prometheus**，与书中以 `SHOW STATUS`/慢日志为中心的方法互补。

### 常见误区 / 纠错
- **"分库分表是性能银弹"错误**：正确顺序是**优化索引与 SQL → 优化参数与硬件 → 读写分离/缓存 → 最后才考虑分片**；分片会带来分布式事务、跨片查询与运维复杂度的数量级增长。
- **最左前缀与索引下推**：MySQL 5.6+ 的 **ICP（Index Condition Pushdown）**、MRR、BKA 改变了联合索引的行为，不能只按最左前缀机械判断；应结合 `EXPLAIN` 的 `Using index condition` 等字段解读。
- **"count(*) 一定慢"需分情况**：取决于引擎（MyISAM vs InnoDB）、是否有合适的小索引、以及 8.0 的并行扫描改进；应实测而非照搬结论。
- **"MySQL 8 移除了查询缓存"**：查询缓存（Query Cache）在 **5.7 弃用、8.0 彻底移除**，调优笔记中若仍建议"开启 query cache"须删除；替代方案是应用层/中间件缓存（Redis）或 Proxy 层缓存。

## 执行计划深度笔记（对应本书：索引与查询优化，第4版第5章索引、第8章查询优化）

### 1. 查询处理流水线（Query Processing Pipeline）

一条 SQL 从文本到结果集，要依次经过四道工序：

| 阶段 | 中文名 | 做什么 |
|---|---|---|
| Parser | 词法/语法分析器 | 把 SQL 文本切词、按语法规则构建**解析树（Parse Tree / 抽象语法树，AST）**；8.0 起解析器完全重写为基于 Java 的 ANTLR 语法定义再转 C++ 的方式（仅指语法文件工程方式） |
| Resolver / Preprocessor | 预处理器（语义分析） | 校验库/表/列存在性与权限；**语义分析（Semantic Analysis）**；**视图展开（View Expansion，View Resolution）**；**常量折叠（Constant Folding，如 `WHERE a=1+1` → `a=2`）**；**外连接转内连接（Outer Join → Inner Join 重写，Outer-to-Inner Conversion）**——当 WHERE 中有左表列非空的否定条件（如 `IS NOT NULL`、与右表列比较）时 LEFT JOIN 可安全降级为内连接 |
| Logical Rewrites | 逻辑重写（规则优化） | **基于规则（Rule-Based）**的重写：子查询解关联（Unnesting）、**半连接（Semi-Join）转换**、谓词下推（Predicate Pushdown）、派生表合并（Derived Merge，`derived_merge=on`）、等价谓词改写（`BETWEEN`/`IN` 展开）等 |
| Cost-Based Plan Selection | 基于代价的计划选择 | 对每个查询块枚举访问路径（Access Path）与连接顺序，估算成本，选出总成本最低的**执行计划（Execution Plan）** |

最终计划交给**执行器（Executor）**：8.0 用**基于迭代器的执行模型（Iterator-based Executor / Volcano 迭代器）**替换了旧的"策略 + 快"式执行器，`EXPLAIN ANALYZE` 与 `EXPLAIN FORMAT=TREE` 正是迭代器树的直接呈现。

### 2. 优化器（Optimizer）的构成

MySQL 优化器是**规则 + 代价的混合体**：逻辑重写与简单转化按规则执行，访问路径选择与连接顺序按代价执行。传统优化器的连接顺序搜索是**左深树（Left-Deep Tree）**搜索——先确定驱动表，再逐层向右扩展连接，对表数量采用贪心 + 动态规划的有限搜索，多表时搜索空间受限。

**Hypergraph 连接优化器**：8.0.21 起新增实验性 **超图连接优化器（Hypergraph Join Optimizer）**，通过 `optimizer_switch='hypergraph_optimizer=on'` 显式开启，支持 **丛生树（Bushy Tree）** 与水杉样式更一般的连接形状（连接条件建模为超边）。要点：
- 社区版/InnoDB 下降级为实验特性，**默认关闭**；9.x 社区版仍默认关闭（worklog WL#17265 配置 `ENABLE_HYPERGRAPH_OPTIMIZER` 默认 OFF）。
- HeatWave 的 RAPID 列存引擎自 8.0.31 起部分默认启用该优化器。
- 该优化器设计目标即 Graefe 的 **Volcano/Cascades** 框架。

### 3. 代价模型与统计信息（Cost Model & Statistics）

**成本常数（Cost Constants）**存放在 mysql 系统库两张可配置表中：
- `mysql.server_cost`：Server 层成本，如 `disk_tempsingle_row_cost`、`memory_temptable_create_cost`、`key_compare_cost`、`cpu_tuple_cost`（读一行 tuple 的 CPU 成本）等；
- `mysql.engine_cost`：引擎层成本，核心是 `io_block_read_cost`（从磁盘读一个页，默认 1.0）与 `memory_block_read_cost`（从内存缓冲池读一页，默认约 0.25）。
- 5.7 起引入并可在 GA 中配置（官方博客记录为 5.7.5 DMR 引入；GA 交付的精确小版本**待核实**，常见说法为 5.7.9/5.7.12 起），修改后需执行 `FLUSH OPTIMIZER_COSTS` 生效。

**InnoDB 统计信息（Statistics）**：
- **索引下潜 / 等值范围统计（Index Dive）**：对 `a > 5 AND a < 100` 这类范围谓词，直接沿 B+ 树快速下潜目测（sample）范围行数，比统计表更准；
- **持久化统计（Persistent Statistics）**：`innodb_stats_persistent=ON`（5.6+ 默认开），写入 `mysql.innodb_index_stats` / `innodb_table_stats`；
- 采样页数：瞬时统计 `innodb_stats_transient_sample_pages`（旧名 `innodb_stats_sample_pages`）与持久化统计 `innodb_stats_persistent_sample_pages` **默认均为 20 页**；表数据分布倾斜时调大可减少坏计划；
- `ANALYZE TABLE` 手动刷新；`innodb_stats_auto_recalc=ON` 时数据变化超约 10% 自动重算。

**直方图（Histogram）**：8.0.3+ 支持 `ANALYZE TABLE t UPDATE HISTOGRAM ON col WITH n BUCKETS`（桶数 1–100），多数值为**等高直方图（Equi-Height Histogram）**，唯一值很少时用**单例直方图（Singleton Histogram）**。信息存 `mysql.column_stats`，Server 层用它改进 `rows`/`filtered` 估算与 `range` 计划选择。

### 4. EXPLAIN 全解

**传统格式（traditional / tabular）输出列：**

| 列 | 含义 |
|---|---|
| `id` | SELECT 编号；相同 id 自上而下顺序（即连接顺序）；子查询编号不同 |
| `select_type` | 查询块类型（见下） |
| `table` | 对象表；派生表为 `<derivedN>`、物化子查询 `<subqueryN>` |
| `partitions` | 命中的分区 |
| `type` | **访问类型 / join type（Access Type）**，性能阶梯（好→坏）：`system` > `const` > `eq_ref` > `ref` > `fulltext` > `ref_or_null` > `index_merge` > `unique_subquery` / `index_subquery` > `range` > `index` > `ALL` |
| `key` / `possible_keys` | 实际用/可选的索引 |
| `key_len` | 用到的索引前缀字节数（判断联合索引用了哪几列） |
| `ref` | 与索引做等值查找的列或常量 |
| `rows` | 估算扫描行数（估算值，非精确） |
| `filtered` | 经索引取数后 Server 层还会保留的行比例 |

**select_type 主要取值**：`SIMPLE`（无子查询/联合）、`PRIMARY`（最外层）、`UNION` / `DEPENDENT UNION`、`UNION RESULT`、`SUBQUERY` / `DEPENDENT SUBQUERY`（相关子查询）、`UNCACHEABLE SUBQUERY`（结果不可缓存，如含 `RAND()`）、`DERIVED`（派生表）、`MATERIALIZED`（被物化的子查询）、LATERAL 派生表、常见外部表公司常见别名（如兼容匹配）。相关子查询意味着外层每行内层都要执行，是最差形态之一。

**Extra 高频项（按用途记忆）：**

| Extra | 中英文对照与含义 |
|---|---|
| `Using index` | **覆盖索引（Covering Index）**：从二级索引即可取到全部字段，无需回表 |
| `Using where` | **Server 层过滤（Server-Side Filter）**：索引/引擎之外还有谓词需要过滤 |
| `Using index condition` | **索引条件下推（ICP, Index Condition Pushdown，5.6+）**：把部分 WHERE 条件推到引擎层先用索引条目过滤再回表 |
| `Using MRR` | **多范围读（MRR, Multi-Range Read）**：二级索引批量拿到 PK 后排序回表，减少随机 IO |
| `Using filesort` | 无法利用索引顺序，需额外排序（filesort），不一定真落磁盘 |
| `Using temporary` | 使用临时表物化中间结果（DISTINCT、GROUP BY 无索引、UNION 等） |
| `Backward index scan`（8.0） | 反向索引扫描（降序走索引） |
| `Using join buffer (hash join)` / `(Block Nested Loop)` | 用内存缓冲执行无索引连接 |
| `LooseScan` / `FirstMatch` / `Materialize` / `MATERIALIZED` 等 | 半连接策略的执行痕迹 |

**三种格式：**
- `EXPLAIN`（traditional）：上面全部；
- `EXPLAIN FORMAT=JSON`：树形 `query_block` 嵌套，含 `cost_info`（每个块的 `query_cost`）、ICP/MRR/半连接策略细节，最完整；
- `EXPLAIN FORMAT=TREE`（8.0.16+）：面向**迭代器（Iterator）**的执行树文本，显式显示 Hash Join、CTE 等；
- `EXPLAIN ANALYZE`（8.0.18+）：在 TREE 基础上**实际执行**，给出迭代器的 **actual time（真实耗时，含首次/平均/末次）**、`loops`（迭代次数）、实际行数——把"估算 vs 实测"一次呈现；早期仅支持 SELECT 且不支持外连接（外连接支持**待核实**具体版本）；
- `EXPLAIN` 本身不执行非 SELECT 语句；`optimizer_trace`（`SET optimizer_trace='enabled=on'` 后查 `INFORMATION_SCHEMA.OPTIMIZER_TRACE`）可看到优化器每一步重写、候选计划与成本决策过程。

### 5. 连接算法（Join Algorithms）

| 算法 | 中英文 | 机制与要点 |
|---|---|---|
| Naive Nested-Loop | **朴素嵌套循环连接（Nested-Loop Join, NLJ）** | 外表每行驱动内层全扫，成本 O(N*M)，必须有索引才可行 |
| Index Nested-Loop | **索引嵌套循环（Index Nested-Loop Join, INLJ）** | 内表连接列上有索引，外表每行走索引点查；这是**小表驱动大表**的物理基础——驱动表选小结果集的那张 |
| Block Nested-Loop | **块嵌套循环连接（Block Nested-Loop Join, BNL）** | 内表无索引时把外表分批装入 **join buffer（`join_buffer_size`）**，每批扫一次内表，把 M 次全扫压为 M 批次；8.0.18 起被哈希连接逐步接管，**8.0.20 起 BNL 不再被任何场景使用，等值无索引连接一律改为 Hash Join**（`optimizer_switch` 的 `block_nested_loop` 标志此后改为控制哈希连接，默认 on，`NO_BNL` hint 可干预） |
| Hash Join | **哈希连接（Hash Join，8.0.18+）** | 两阶段：**构建阶段（Build Phase）**读小表建哈希表（放内存超限则借用临时表空间**外溢到磁盘（Spill to Disk）**，8.0.20 起），**探测阶段（Probe Phase）**流式扫大表逐行探测；内存上限即 `join_buffer_size`；适合"连接列无索引 + 一次性的大批量数据"场景；等值之外的 Theta 条件 8.0.20 起在哈希连接结果上附加过滤处理 |

**子查询转换与半连接（Semi-Join，5.6+ 起）**：`IN`/`EXISTS` 子查询不再只能按相关子查询逐行执行，优化器把其转为半连接并用 5 种策略之一：

| 策略 | 中英文 | 思路 |
|---|---|---|
| FirstMatch | **首次匹配（FirstMatch）** | 外表一旦在内表中遇到第一条匹配就输出它并跳到下一外层行 |
| LooseScan | **松散扫描（LooseScan）** | 内表按内表索引扫描以"每值一条"的形式快速列出候选 |
| Materialization | **物化策略（MaterializeLookup / MaterializeScan）** | 把子查询结果物化成带唯一键的临时表，之后按外行探测或连接 |
| DuplicateWeedout | **去重除重（DuplicateWeedout，临时表打勾）** | 用唯一键（PK）记录已见过的外表 ROWID |

反之，是"半反连接（Anti-Join）"处理 `NOT IN`/`NOT EXISTS` 的思路；**子查询物化（Subquery Materialization + index lookup / index check）**用于标量与行子查询，配合哈希/索引探测避免反复执行。

### 6. 排序与聚合执行（Sorting & Aggregation）

- **filesort** 排序固定会先在 **sort_buffer（`sort_buffer_size`，会话级、用时分配）** 中做；搞不下时多轮**归并排序（Merge Sort）**写磁盘临时文件，再合并结果，成本模型对应 `disk_tempsingle_row_cost`；
- **LIMIT 分页的优先队列优化**：`ORDER BY ... LIMIT k` 不再需要全部排序，维护一个 k 大小的**优先队列（Priority Queue / 堆）**即可，代价随 k 而非 N 增长——这也是深分页代价主要花在跳过前 N 行的真实原因；
- **GROUP BY / DISTINCT 的索引利用**：
  - **松散索引扫描（Loose Index Scan）**：跳跃所从每个 distinct 组选第一条，`Extra` 中可见，见 `Using index for group-by`；
  - **紧凑索引扫描（Tight Index Scan）**：顺序扫索引前段即可分组；
  - 都失败才落到 **Using filesort / Using temporary**；
- **窗口函数（Window Functions，8.0+）**：`OVER ... ORDER BY n ROWS BETWEEN ... PRECEDING` 按行数帧可用**滑窗缓冲（Buffering）**增量计算；无框/大帧则退化为**物化（Materialization）**中间结果；依赖于排序，除非索引顺序可用。放于 CTE/派生表上时常见 `Using temporary`。

### 7. 优化器陷阱（Pitfalls）

- **统计信息过期（Stale Statistics）**导致错索引/错连接顺序：调大采样页数、`ANALYZE TABLE`、`FORCE INDEX ... FOR JOIN` 等 hint 干预；
- **OR 条件与 index_merge**：不同列的 OR 走 `index_merge`（union/intersection，`Extra` 显示 `Using union(...)`），合并排序后往往昂贵——常改写为 `UNION ALL`；同一列多区间 OR 则是简单 `range`；
- **JSON 列查询**：`->`/`->>` 不计传统索引；必须用 **函数索引（Functional Index，8.0.13+）** 或 **多值索引（Multi-Valued Index，8.0.17+，可用 CAST 到数组以配合 `JSON_STA_CONTAINS`/`JSON_OVERLAPS`）**——原笔记已记 8.0.17+，与此一致；
- **深分页（Deep Pagination）与延迟关联（Deferred Join）**：`SELECT ... JOIN (SELECT id FROM t ORDER BY .. LIMIT 90000,10) x USING (id)`，先在覆盖索引上取 PK 回表，避免全部列参与排序/回表；更彻底是**基于书签/键集分页（Keyset / Seek Pagination）**——`WHERE id > ? LIMIT 10`；
- **optimizer_switch 矩阵**（`@@optimizer_switch`）：关键开关有 `index_condition_pushdown`、`mrr/mrr_cost_based`、`skip_scan`（8.0 的索引跳跃扫描）、`semijoin` 系（`firstmatch/loosescan/materialization/duplicateweedout`）、`block_nested_loop`（现控制哈希连接）、`derived_merge`；线上用 `SET optimizer_switch` 会话级试验。

### 8. 理论根基与经典论文（每条中英双名）

| 文献 | 出处 |
|---|---|
| 《关系数据库管理系统中的存取路径选择》"Access Path Selection in a Relational Database Management System"，P. G. Selinger, M. M. Astrahan, D. D. Chamberlin, R. A. Lorie, T. G. Price | SIGMOD 1979，System R；首创**动态规划（Dynamic Programming）**式基于代价的连接枚举，MySQL 传统优化器的直接思想源头 |
| 《大型数据库查询求值技术》"Query Evaluation Techniques for Large Databases"，Goetz Graefe | ACM Computing Surveys 25(2), 1993，查询执行形态百科全书 |
| 《Volcano 优化器生成器》"The Volcano Optimizer Generator: Extensible Optimization with Extensible Operators"，Goetz Graefe, Kevin McKenna | ICDE 1993，基于记忆检索式自底向上/纪念物化的可扩展框架 |
| 《Cascades 优化器框架》"The Cascades Framework for Query Optimization"，Goetz Graefe | IEEE Data Engineering Bulletin 18(3), 1995；主流现代优化器（含常见的基于 Cascades 的 Hypergraph 设计与工程实践思想源头的多个商业系统） |
| 《两个既有与一个新的动态规划算法：用于生成无笛卡尔积的最优丛生连接树》"Analysis of Two Existing and One New Dynamic Programming Algorithm for the Generation of Optimal Bushy Join Trees without Cross Products"，Guido Moerkotte, Thomas Neumann | VLDB 2006，DPccp 等超图 DP 算法，即 Hypergraph 优化器的理论基础 |
| 《查询优化器究竟有多好？》"How Good Are Query Optimizers, Really?"，Viktor Leis, Andrey Gubichev, Atanas Mirchev, Peter Boncz, Alfons Kemper, Thomas Neumann | VLDB 2015；用真实数据基准证明**基数估计（Cardinality Estimation）误差才是计划变差主因**，成本模型本身并无大错 |
| MySQL 手册 §10.8 "Understanding the Query Execution Plan" | 官方权威，10.2.1（SELECT 优化）与 10.9（optimizer_switch/直方图）配合阅读 |

### 9. 总结：如何回答"执行计划如何生成与如何执行"

**生成**：Parser 产出解析树 → Resolver 做语义检查与标准改写（视图展开、常量折叠、外连接转内连接）→ 逻辑重写（半连接转换、派生表合并）→ 用 InnoDB 统计（index dive / 持久化统计 / 直方图）+ 代价模型（`mysql.server_cost`/`engine_cost` 常数）对访问路径与连接顺序（传统左深搜索，8.0.21+ 可选 Hypergraph）做代价选择 → 生成迭代器执行树。

**执行**：8.0 迭代器模型；索引访问走 index dive 下潜/范围扫描 + ICP/MRR/覆盖索引；无索引连接走 Hash Join（8.0.20 起全面取代 BNL），有索引连接走嵌套循环；排序走 sort_buffer + 优先队列 + 归并；GROUP BY 走松散/紧凑索引扫描或临时表。`EXPLAIN FORMAT=TREE` 看结构、`EXPLAIN FORMAT=JSON` 看成本、`EXPLAIN ANALYZE` 看**实际计时**；计划的正确性边界就是统计信息与基数估计的准确性（Leis et al., VLDB 2015）。工程上默认顺序：先让代价模型看到对的统计，再让索引能提供对的顺序（排序/分组走索引），再考虑 sort_buffer/join_buffer 这些执行期参数——与本书"便利索引、优化查询、最后才调参"的次序一致。

（本节版本事实核实情况：EXPLAIN ANALYZE=8.0.18、Hash Join=8.0.18、BNL 移除=8.0.20、EXPLAIN FORMAT=TREE=8.0.16（已知官方 changelog 记录，未在本次检索直接确认的**待核实**）、直方图=8.0.3、Hypergraph=8.0.21 实验性/默认关闭、InnoDB 采样页默认 20；其余以 MySQL 官方手册为准。）
