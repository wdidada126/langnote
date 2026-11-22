# 现有 ShardingSphere 5.5.3 分库分表 Java 代码解析

> 一句话：现有代码是 ShardingSphere 5.5.3（org.apache.shardingsphere 包）风格：用 YAML / Spring Boot 属性装配一个 ShardingSphereDataSource，业务照常写「逻辑表」SQL，框架在 JDBC 层做解析 → 路由 → 改写 → 执行 → 归并。迁到 TiDB/OceanBase 时，这套装配和分片算法整块删掉。

> 代码来源声明：shardingsphere/ 目录下没有 .java 源文件。以下代码是依据 Apache ShardingSphere 5.5.3 官方配置项与仓库旧笔记（README.md / shardingsphere.md / ss_20200521_ss.md，3.x 时代）对照还原的等价示例，用于说明结构与迁移改动点，不是从仓库某个 .java 原样摘取。旧笔记保留作历史参考，本文按 5.5.3 重写。

---

## 1. 版本差异速查（3.x 旧笔记 → 5.5.3）

| 项 | 3.x 旧笔记 | 5.5.3 |
| --- | --- | --- |
| 包名 | io.shardingsphere.* | org.apache.shardingsphere.* |
| 数据源工厂 | ShardingDataSourceFactory | ShardingSphereDataSourceFactory / YamlShardingSphereDataSourceFactory |
| 配置形态 | ShardingRuleConfiguration + Spring XML 命名空间 | YAML / spring.shardingsphere.* / Java API / DistSQL |
| 分片表达式 | InlineShardingStrategyConfiguration(shardingColumn, algorithmExpression) | rules: - !SHARDING + shardingAlgorithms(INLINE, props.algorithm-expression) |
| 分片算法接口 | PreciseShardingAlgorithm / RangeShardingAlgorithm | StandardShardingAlgorithm / ComplexKeysShardingAlgorithm / HintShardingAlgorithm + SPI |
| 主键生成 | setKeyGeneratorColumnName + SNOWFLAKE | keyGenerators: snowflake: type: SNOWFLAKE + keyGenerateStrategies |
| 广播表 | broadcastTables | rules: - !BROADCAST(tables) |
| 单表/默认数据源 | defaultDataSourceName | rules: - !SINGLE |
| 日志开关 | ShardingProperties(SQL.show) | props: sql-show: true（5.5.3 移除了 SQL 格式化与 logging rule） |
| 自动分片表 | 无 | autoTables（actualDataSources + shardingStrategy） |
| 分片审计 | 无 | auditStrategy / auditors |
| 运行时管理 | 无 | DistSQL（SHOW / ALTER / CREATE RULE） |
| JDK | 1.7/1.8 | 5.5.3 支持 OpenJDK 24/25 |

---

## 2. Spring Boot 配置（5.5.3 主流写法）

```yaml
# application.yml
spring:
  shardingsphere:
    datasource:
      ds-0:
        type: com.zaxxer.hikari.HikariDataSource
        driver-class-name: com.mysql.cj.jdbc.Driver
        jdbc-url: jdbc:mysql://host0:3306/db0?serverTimezone=Asia/Shanghai
        username: app
        password: "<password>"
      ds-1:
        type: com.zaxxer.hikari.HikariDataSource
        driver-class-name: com.mysql.cj.jdbc.Driver
        jdbc-url: jdbc:mysql://host1:3306/db1?serverTimezone=Asia/Shanghai
        username: app
        password: "<password>"
    rules:
      sharding:
        tables:
          t-order:
            actual-data-nodes: ds-$->{0..1}.t_order_${0..1}
            database-strategy:
              standard:
                sharding-column: user_id
                sharding-algorithm-name: db-inline
            table-strategy:
              standard:
                sharding-column: order_id
                sharding-algorithm-name: table-inline
            key-generate-strategy:
              column: order_id
              key-generator-name: snowflake
        binding-tables:
          - t_order,t_order_item
        broadcast-tables:
          - t_dict
        sharding-algorithms:
          db-inline:
            type: INLINE
            props:
              algorithm-expression: ds-$->{user_id % 2}
          table-inline:
            type: INLINE
            props:
              algorithm-expression: t_order_${order_id % 2}
        key-generators:
          snowflake:
            type: SNOWFLAKE
    props:
      sql-show: true
```

注意：YAML 中 ${...} 在 Spring 里会被占位符解析，需按官方文档用转义（如 ds-$->{0..1}）；纯 YAML 文件（非 Spring）可直接写 ds_${0..1}。

---

## 3. 原生 YAML 配置（ShardingSphere-JDBC / Proxy 通用）

```yaml
# config-sharding.yaml（5.5.3）
databaseName: order_db

dataSources:
  ds_0:
    dataSourceClassName: com.zaxxer.hikari.HikariDataSource
    driverClassName: com.mysql.cj.jdbc.Driver
    jdbcUrl: jdbc:mysql://host0:3306/db0?serverTimezone=UTC&useSSL=false
    username: root
    password:
  ds_1:
    dataSourceClassName: com.zaxxer.hikari.HikariDataSource
    driverClassName: com.mysql.cj.jdbc.Driver
    jdbcUrl: jdbc:mysql://host1:3306/db1?serverTimezone=UTC&useSSL=false
    username: root
    password:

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
    shardingAlgorithms:
      database_inline:
        type: INLINE
        props:
          algorithm-expression: ds_${user_id % 2}
      table_inline:
        type: INLINE
        props:
          algorithm-expression: t_order_${order_id % 2}
    keyGenerators:
      snowflake:
        type: SNOWFLAKE
  - !BROADCAST
    tables:
      - t_dict
  - !SINGLE
    tables:
      - ds_${0..1}.*

props:
  sql-show: true
```

---

## 4. Java API 创建数据源（5.5.3）

```java
import org.apache.shardingsphere.driver.api.ShardingSphereDataSourceFactory;
import org.apache.shardingsphere.infra.config.rule.RuleConfiguration;
import org.apache.shardingsphere.sharding.api.config.ShardingRuleConfiguration;
import org.apache.shardingsphere.sharding.api.config.TableRuleConfiguration;
import org.apache.shardingsphere.sharding.api.config.strategy.sharding.StandardShardingStrategyConfiguration;
import org.apache.shardingsphere.infra.config.algorithm.AlgorithmConfiguration;
import org.apache.shardingsphere.infra.config.props.ConfigurationProperties;

import javax.sql.DataSource;
import java.util.*;

public class ShardingConfig553 {

    public DataSource build() throws Exception {
        Map<String, DataSource> dsMap = new HashMap<>();
        dsMap.put("ds_0", buildHikari("jdbc:mysql://host0:3306/db0"));
        dsMap.put("ds_1", buildHikari("jdbc:mysql://host1:3306/db1"));

        TableRuleConfiguration orderRule = new TableRuleConfiguration("t_order",
                "ds_${0..1}.t_order_${0..1}");
        orderRule.setDatabaseShardingStrategyConfig(
                new StandardShardingStrategyConfiguration("user_id", "database_inline"));
        orderRule.setTableShardingStrategyConfig(
                new StandardShardingStrategyConfiguration("order_id", "table_inline"));
        orderRule.setKeyGenerateStrategyConfig(
                new KeyGenerateStrategyConfiguration("order_id", "snowflake"));

        ShardingRuleConfiguration shardingRule = new ShardingRuleConfiguration();
        shardingRule.getTables().add(orderRule);
        shardingRule.getBindingTableGroups().add("t_order,t_order_item");
        shardingRule.getBroadcastTables().add("t_dict");
        shardingRule.getShardingAlgorithms().put("database_inline",
                new AlgorithmConfiguration("INLINE",
                        Collections.singletonMap("algorithm-expression", "ds_${user_id % 2}")));
        shardingRule.getShardingAlgorithms().put("table_inline",
                new AlgorithmConfiguration("INLINE",
                        Collections.singletonMap("algorithm-expression", "t_order_${order_id % 2}")));
        shardingRule.getKeyGenerators().put("snowflake", new AlgorithmConfiguration("SNOWFLAKE", new Properties()));

        Properties props = new Properties();
        props.setProperty("sql-show", "true");
        return ShardingSphereDataSourceFactory.createDataSource(
                "order_db", dsMap, Collections.<RuleConfiguration>singletonList(shardingRule), props);
    }
}
```

更常见的是直接读 YAML：

```java
DataSource ds = YamlShardingSphereDataSourceFactory.createDataSource(
        new File("config-sharding.yaml"));
```

---

## 5. 自定义分片算法（5.5.3：SPI 或 CLASS_BASED）

```java
// 实现 StandardShardingAlgorithm<T>，T 为分片键类型（Long/String 等）
public final class UserModShardingAlgorithm implements StandardShardingAlgorithm<Long> {

    @Override
    public String doSharding(Collection<String> availableTargetNames,
                             PreciseShardingValue<Long> shardingValue) {
        long suffix = shardingValue.getValue() % availableTargetNames.size();
        return availableTargetNames.stream()
                .filter(name -> name.endsWith("_" + suffix))
                .findFirst().orElseThrow(IllegalStateException::new);
    }

    @Override
    public Collection<String> doSharding(Collection<String> availableTargetNames,
                                         RangeShardingValue<Long> shardingValue) {
        Set<String> hit = new LinkedHashSet<>();
        com.google.common.collect.Range<Long> range = shardingValue.getValueRange();
        for (long i = range.lowerEndpoint(); i <= range.upperEndpoint(); i++) {
            hit.addAll(availableTargetNames.stream()
                    .filter(name -> name.endsWith("_" + (i % availableTargetNames.size())))
                    .collect(Collectors.toList()));
        }
        return hit;
    }

    @Override
    public String getType() {
        return "USER_MOD";
    }
}
```

SPI 注册（自定义 type 必须有这一步）：

```text
# resources/META-INF/services/org.apache.shardingsphere.sharding.spi.ShardingAlgorithm
com.example.sharding.UserModShardingAlgorithm
```

也可不注册 SPI，直接在 YAML 用 CLASS_BASED：

```yaml
shardingAlgorithms:
  user-mod:
    type: CLASS_BASED
    props:
      strategy: STANDARD
      algorithmClassName: com.example.sharding.UserModShardingAlgorithm
```

> 迁移时这两段（实现类 + SPI 文件）整个删除 —— 分区/Region 路由交给内核。

---

## 6. 分布式事务（5.5.3）

```yaml
# 全局事务类型
transaction:
  defaultType: XA   # LOCAL / XA / BASE
```

```java
// 局部覆盖
@ShardingSphereTransactionType(TransactionType.XA)
@Transactional
public void createOrder(Order order, OrderItem item) {
    orderMapper.insert(order);
    itemMapper.insert(item);
}
```

迁移后改为原生 @Transactional，内核提供跨分片一致性。

---

## 7. 业务代码：迁移前后基本不变的那部分

```java
@Service
public class OrderService {
    @Autowired private JdbcTemplate jdbcTemplate;

    public void createOrder(Long userId, Long orderId) {
        // 业务写逻辑表 t_order，框架自动路由
        jdbcTemplate.update(
            "INSERT INTO t_order (order_id, user_id, price) VALUES (?, ?, ?)",
            orderId, userId, 99.9);
    }

    public List<Order> listByUser(Long userId) {
        // 分片键 user_id 必须在 SQL 中，否则全库全表路由
        return jdbcTemplate.query(
            "SELECT * FROM t_order WHERE user_id = ?", new OrderRowMapper(), userId);
    }
}
```

价值所在：DAO 层几乎不用改，改的是 DataSource 装配和分片算法/事务配置。

---

## 8. 内核五引擎与 ANTLR 解析链

```text
SQL → ① 解析引擎 → ② 路由引擎 → ③ 改写引擎 → ④ 执行引擎 → ⑤ 归并引擎 → 结果
```

| 引擎 | English | 做什么 | 迁移到 TiDB/OB 后谁做 |
| --- | --- | --- | --- |
| SQL 解析 | SQL parser | 生成 AST（3.0 起用 ANTLR；5.5.3 持续扩展方言 grammar） | TiDB Parser / OB SQL 引擎 |
| 路由 | routing | 根据分片键算 ds_i.t_order_j | PD（Region）/ OBServer（Partition） |
| 改写 | rewriting | 改表名、补列、分页改写 | 优化器 + 分区裁剪 |
| 执行 | execution | 多数据源并发执行（ConnectionMode 控制） | TiKV coprocessor / OB 分布式执行 |
| 归并 | merge | 排序/聚合/分页归并 | 内核分布式执行算子 |

ANTLR 视角（呼应你的编译背景）：ShardingSphere 用 ANTLR 的 .g4 描述各数据库方言 SQL grammar，生成 Lexer/Parser，ParseTree 经访问器转成 SQLStatement。5.5.3 继续扩展 MySQL/PostgreSQL/Oracle/SQLServer/Hive/Doris 等方言语法（含存储过程、物化视图）。迁移后这套客户端解析链不再需要 —— 但你在编译实验里学的「词法 → 语法 → AST → 遍历」完全同构，只是搬到了数据库服务端。

---

## 9. 5.5.3 特有变化（影响迁移评估）

| 变化 | 对迁移的意义 |
| --- | --- |
| 新增 ShardingSphere BOM | 依赖版本管理更清晰；升级到 5.5.3 比旧 3.x 容易 |
| 功能模块/数据库类型可插拔 | 依赖更精简，旧笔记「jar 太多太重」有所缓解 |
| 移除 SQL 格式化与 logging rule | 旧配置里的相关项需清理 |
| 元数据去掉 default_strategies 前缀 | 从旧版本升级时注册表/配置中心路径变化 |
| 支持 OpenJDK 24/25 | 旧笔记「jdk11 报错、只能 1.7/1.8」的限制已不存在 |
| DistSQL | 可在运行时 SHOW/ALTER 规则，迁移前可先用它梳理现状 |

---

## 10. 迁移时这段代码怎么处理（速查）

| 现有代码/配置（5.5.3） | 迁移动作 |
| --- | --- |
| ShardingSphereDataSourceFactory / YamlShardingSphereDataSourceFactory | 删除，换成普通 HikariCP/Druid DataSource |
| 多个 ds_0/ds_1 DataSource | 合并为一个 JDBC URL |
| actualDataNodes / shardingAlgorithms | 删除，用库内 PARTITION BY |
| INLINE / CLASS_BASED 分片算法实现类 + SPI 文件 | 删除 |
| keyGenerators: SNOWFLAKE | 改用库内 AUTO_INCREMENT / AUTO_RANDOM / 序列 |
| binding-tables / !BROADCAST | 删除，JOIN 交给优化器 |
| transaction.defaultType: XA / @ShardingSphereTransactionType | 删除，用原生事务 |
| Hint 强制路由 | 删除，改用分区裁剪 + 索引 |
| props: sql-show | 换成 TiDB/OB 自身慢查询日志 |

下一步：[02-迁移到TiDB与OceanBase.md](02-迁移到TiDB与OceanBase.md) —— 按阶段执行迁移。
