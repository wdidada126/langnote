# 从 ShardingSphere 5.5.3 迁移到 TiDB / OceanBase：工程实施指南

> 一句话：迁移不是「换个 JDBC URL」这么简单，而是五阶段工程 —— 评估 → 全量导出 → 批量导入 → 增量同步 → 灰度切流（保留回滚）。真正容易翻车的是第一阶段（兼容性）和最后一阶段（切流与回滚），中间的数据搬运反而最可控。

---

## 0. 什么时候不该迁

| 场景 | 建议 |
| --- | --- |
| 数据量 < 1 亿、单机 MySQL 加索引/缓存够用 | 先别迁，ShardingSphere 不是瓶颈 |
| 强依赖复杂存储过程、UDF、特定 MySQL 方言 | 先做兼容评估，改造成本可能超过收益 |
| 团队无法承担灰度 + 回滚演练 | 暂缓；硬切是最大风险 |
| 刚升级到 5.5.3、配置尚未稳定 | 先跑稳一个版本再迁，避免双重变量 |

---

## 1. 阶段一：兼容性评估（最容易低估）

| 检查项 | TiDB | OceanBase | 处理建议 |
| --- | --- | --- | --- |
| MySQL 协议/语法 | 兼容 MySQL 5.7 协议，大部分 SQL 可用 | 兼容 MySQL 与 Oracle 双模式 | 用官方评估工具扫一遍 |
| 存储过程 / 触发器 / 函数 | 部分支持，复杂逻辑建议上移到业务层 | 支持存储过程、触发器（Oracle 模式更完整） | 下沉到业务代码 |
| 分区表语法 | 支持 PARTITION BY RANGE/HASH/LIST | 支持 Hash/Range/Key 分区 | 把原分片规则改成分区表达式 |
| AUTO_INCREMENT | 支持；高并发写入建议 AUTO_RANDOM 避免热点 | 支持自增/序列 | 显式主键，避免隐式 _tidb_rowid 热点 |
| 外键约束 | 语法兼容但不强制执行 | 视版本/模式 | 完整性校验放应用层 |
| 事务隔离级别 | 快照隔离（SI）/ 读已提交 | 读已提交 / 可重复读（Oracle 模式） | 核对业务对隔离级别的假设 |
| 跨库 JOIN | 原生支持，优化器下推 | 原生支持 | 删掉 binding-tables / !BROADCAST 配置 |
| 字符集/排序规则 | 注意 utf8mb4_bin vs general_ci | 类似 | 统一大小写敏感语义 |
| 大事务 | 有事务大小限制 | 有大事务限制 | 拆批，避免超大批量 DML |

工具：TiDB 侧用官方兼容性扫描/评估；OceanBase 侧用 OMA（评估）与 OMS（迁移与校验）。

---

## 2. 阶段二：表结构合并设计（核心改动）

把「N 个物理库 × M 张物理表」合并成「一张逻辑大表 + 分区」。

### 2.1 迁移前（ShardingSphere 5.5.3）

```yaml
rules:
  - !SHARDING
    tables:
      t_order:
        actualDataNodes: ds_${0..1}.t_order_${0..1}
        databaseStrategy:
          standard:
            shardingColumn: user_id
            shardingAlgorithmName: database_inline
        tableStrategy:
          standard:
            shardingColumn: order_id
            shardingAlgorithmName: table_inline
        keyGenerateStrategy:
          column: order_id
          keyGeneratorName: snowflake
    bindingTables:
      - t_order,t_order_item
```

### 2.2 迁移后（TiDB）

```sql
CREATE TABLE `t_order` (
  `order_id`  BIGINT PRIMARY KEY AUTO_RANDOM,   -- 避免自增主键写热点
  `user_id`   BIGINT NOT NULL,
  `amount`    DECIMAL(10,2),
  `status`    VARCHAR(16),
  `created_at` DATETIME NOT NULL,
  KEY `idx_user` (`user_id`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin
PARTITION BY HASH(user_id) PARTITIONS 16;
-- 或按时间 RANGE 分区，便于按分区清理历史数据：
-- PARTITION BY RANGE COLUMNS(created_at) (...)
```

关键决策：

- 分区键尽量选查询高频且分布均匀的列（user_id / tenant_id）
- 高频时间范围查询 + 历史清理 → 用 RANGE COLUMNS(created_at)
- 高并发写入不要用连续自增主键 → AUTO_RANDOM 或 SHARD_ROW_ID_BITS
- 不再需要 t_order_item 与主表「绑定表」—— 优化器直接做分布式 JOIN

### 2.3 迁移后（OceanBase）

```sql
CREATE TABLE `t_order` (
  `order_id` BIGINT NOT NULL AUTO_INCREMENT,
  `user_id`  BIGINT NOT NULL,
  `amount`   DECIMAL(10,2),
  PRIMARY KEY (`order_id`),
  KEY `idx_user` (`user_id`)
) PARTITION BY HASH(`user_id`) PARTITIONS 16;
-- OceanBase 多租户：一个集群内按业务划分租户，资源隔离
```

---

## 3. 阶段三：Java 代码改造（前后对照）

### 3.1 DataSource：从 ShardingSphere 到普通数据源

```java
// 迁移前：ShardingSphere 5.5.3
DataSource ds = YamlShardingSphereDataSourceFactory.createDataSource(
        new File("config-sharding.yaml"));

// 迁移后：TiDB / OceanBase
@Bean
public DataSource tidbDataSource() {
    HikariConfig cfg = new HikariConfig();
    cfg.setJdbcUrl("jdbc:mysql://tidb-host:4000/langnote?useSSL=false&serverTimezone=Asia/Shanghai");
    cfg.setUsername("app");
    cfg.setPassword("<password>");
    cfg.setMaximumPoolSize(50);
    return new HikariDataSource(cfg);
}
// 业务 DAO 不变：JdbcTemplate / MyBatis 照常操作逻辑表 t_order
```

TiDB 用 MySQL 协议端口 4000；OceanBase MySQL 模式默认 2881（2882 为 RPC）。改连接串即可，JDBC 驱动不变。

### 3.2 主键：从 SNOWFLAKE 到库内生成

```java
// 迁移前（5.5.3）：keyGenerators: SNOWFLAKE，Java 侧无感知
// 迁移后：让数据库生成，Java 侧 JDBC 取回自增主键
GeneratedKeyHolder holder = new GeneratedKeyHolder();
jdbcTemplate.update(con -> {
    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO t_order(user_id, amount, created_at) VALUES(?,?,NOW())",
        Statement.RETURN_GENERATED_KEYS);
    ps.setLong(1, userId); ps.setBigDecimal(2, amount);
    return ps;
}, holder);
Long orderId = holder.getKey().longValue();
```

### 3.3 事务：从 XA/BASE 注解到原生事务

```java
// 迁移前：transaction.defaultType: XA + @ShardingSphereTransactionType(TransactionType.XA)
// 迁移后：普通 @Transactional，分布式事务由内核保证
@Transactional
public void createOrderWithItem(Order o, OrderItem item) {
    orderMapper.insert(o);       // t_order
    itemMapper.insert(item);     // t_order_item —— 跨分片，内核 2PC/一致性保证
}
```

### 3.4 SQL：从「必须带分片键」到「建议带分区键」

```sql
-- 迁移前：不带 user_id 会触发全库全表路由，必须避免
SELECT * FROM t_order WHERE order_id = ?;   -- 危险：全路由

-- 迁移后：不带分区键也能正确执行（只是扫描范围大），建议带上以利用分区裁剪
SELECT * FROM t_order WHERE user_id = ? AND order_id = ?;
```

跨分片 JOIN / 分页 / 排序不再需要改写：

```sql
-- 迁移前：绑定表 + 广播表 + 应用层拼装
-- 迁移后：一条 SQL，优化器下推
SELECT o.order_id, u.name, o.amount
FROM t_order o JOIN t_user u ON o.user_id = u.id
WHERE o.created_at > '2026-01-01'
ORDER BY o.created_at DESC LIMIT 100;
```

### 3.5 删除清单（对照 [01-现有ShardingSphere-Java代码解析.md](01-现有ShardingSphere-Java代码解析.md)）

| 删除 | 替换 |
| --- | --- |
| ShardingSphereDataSourceFactory / YamlShardingSphereDataSourceFactory | HikariCP / Druid 普通 DataSource |
| actualDataNodes / shardingAlgorithms | 库内 PARTITION BY |
| 分片算法实现类 + META-INF/services SPI 文件 | 无 |
| keyGenerators: SNOWFLAKE | AUTO_INCREMENT / AUTO_RANDOM / 序列 |
| transaction.defaultType: XA / @ShardingSphereTransactionType | 原生 @Transactional |
| binding-tables / !BROADCAST | 优化器 JOIN / 复制表 |
| Hint 强制路由、sql-show | 分区裁剪 + 数据库慢查询日志 |
| DistSQL 运维脚本 | TiDB Dashboard / OB OCP + SQL |

---

## 4. 阶段四：数据迁移（五阶段流水线）

来自 PingCAP 官方 playbook 的五阶段：assess → export → bulk load → replicate → cutover。

| 阶段 | TiDB 工具 | OceanBase 工具 | 要点 |
| --- | --- | --- | --- |
| 1 评估 | 兼容性扫描 | OMA | 先找出不能平滑迁移的特性 |
| 2 全量导出 | Dumpling | OMS | Dumpling 会记录 binlog position（在 metadata 里），丢失就要重导 |
| 3 批量导入 | TiDB Lightning | OMS / LOAD DATA | backend=local 直接写 SST，最快但导入期间目标表不可服务；backend=tidb 走 SQL 保持在线但慢 |
| 4 增量同步 | DM（读 binlog）/ TiCDC | OMS 增量 | 延迟降到 0 才能切流 |
| 5 切流 | 改连接串 + 灰度 | 同左 | 源库保留 1~2 周作为回滚目标 |

### 4.1 全量 + 增量命令示意（TiDB）

```bash
# 1) Dumpling 全量导出（记录 binlog 位点）
tiup dumpling -h mysql-host -P 3306 -u root -t 16 -r 200000 -F 256MiB \
  -B order_db -o /data/export
# 查看 metadata：SHOW MASTER STATUS -> Log: mysql-bin.000004 Pos: 109227

# 2) Lightning 本地模式导入（目标集群尚未对外服务）
cat > tidb-lightning.toml <<'EOF'
[tikv-importer]
backend = "local"
[mydumper]
data-source-dir = "/data/export"
[tidb]
host = "tidb-host"; port = 4000; user = "root"
EOF
tiup tidb-lightning -config tidb-lightning.toml

# 3) DM 从记录的 binlog 位点持续同步
tiup dmctl --master-addr 127.0.0.1:8261 start-task dm-task.yaml
```

速度量级（官方文档）：DM 约 30–50 GiB/h；Lightning local 后端最高约 500 GiB/h。所以 ≥1 TiB 的数据集必须用 Dumpling + Lightning，而不是只靠 DM。

### 4.2 多张分片表 → 一张逻辑表

```text
MySQL: ds_0.t_order_0 ... ds_1.t_order_9  （64 张子表）
   ↓ Dumpling 导出 + Lightning 导入时按正则合并
TiDB: t_order  （一张逻辑表，HASH 分区 16）
```

导入时可用 table-filter 把 t_order_* 统一映射到 t_order；应用侧从此只认一张表。

---

## 5. 阶段五：双写、灰度切流与回滚（成败关键）

### 5.1 标准四步

```text
阶段 A：双写 + 全量 + 增量为旧库读
  应用 → 写旧库 + 写新库；读仍走旧库
  Canal/binlog 增量补齐；行数 + 内容双重校验

阶段 B：双写 + 灰度读新库
  读流量 1% → 10% → 50% → 100%，每档观察 ≥6 小时
  看 P99 延迟、错误率、数据一致性；继续双写（这是回滚保障）

阶段 C：停写旧库
  100% 读新库稳定后，写也只写新库

阶段 D：旧库只读保留 1~2 周再下线
```

### 5.2 灰度切流的硬规矩

| 规矩 | 原因 |
| --- | --- |
| 不要一次性全切 | 灰度 + 可快速回滚是唯一保险绳 |
| 新库写失败不能阻断主流程 | 记日志/告警 + 补偿队列异步重试；靠 binlog 同步与对账补齐 |
| 双写持续到最后一刻 | 任何时刻都能一键切回旧库 |
| 回滚脚本上线前演练 3 次 | 真实回滚时不能摸着石头过河 |
| 旧库先只读保留 1~2 周 | 覆盖未被测试发现的边界场景 |

### 5.3 三层数据校验（缺一不可）

| 层次 | 方法 | 作用 |
| --- | --- | --- |
| 行数校验 | COUNT(*) / 分片计数 | 秒级发现数量差异 |
| 分片哈希 | 按分片键范围做 SUM/HASH 对比 | 分钟级定位不一致批次 |
| 逐行对比 | 抽样/全量字段级比对 | 精确定位字段错位 |

---

## 6. 迁移后调优要点

| 产品 | 要点 |
| --- | --- |
| TiDB | 热点 Region 用 SHARD_ROW_ID_BITS / AUTO_RANDOM；关注 Region 大小与均衡；慢查询用 EXPLAIN + 结构化慢日志；HTAP 用 TiFlash 承接分析查询 |
| OceanBase | 分区键选择决定负载均衡；多租户做资源隔离；利用行列混合存储承接实时分析；压缩降低存储（案例中 22.7TB→2.9TB） |
| 两者通用 | 大事务拆批；DDL 在线执行但仍应避开高峰；监控从第一天就开始（慢 SQL、错误率、延迟） |

---

## 7. 来源

- PingCAP: Legacy Database Migration to TiDB: A Step-by-Step Playbook（五阶段、Dumpling/Lightning/DM、保留回滚 1~2 周、MNC Bank 案例）
- PingCAP Docs: Migrate MySQL of Large Datasets to TiDB（DM 30–50 GiB/h、Lightning local 最高 500 GiB/h、binlog 位点）
- CSDN 实践复盘：3.5TB、灰度 5%→50%→100%、零停机、P99 85ms→12ms、三层校验、回滚演练 3 次
- 平凯数据库社区：中小电商 64 张子表合并为 1 张逻辑表、2.1TB、Lightning 11 小时、DM 延迟优化到 500ms 内
- OceanBase 官方：OMA/OMS 迁移工具、MySQL/Oracle 兼容、多租户、RPO=0 / RTO<8s

下一步：[03-国内外工业界案例.md](03-国内外工业界案例.md) —— 谁迁了、效果如何、代价是什么。
