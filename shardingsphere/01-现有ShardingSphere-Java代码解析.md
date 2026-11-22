# 现有 ShardingSphere 分库分表 Java 代码解析

> **一句话**：现有代码是 **ShardingSphere 3.x（`io.shardingsphere` 包）** 风格：在 Spring 里装配一个 `ShardingDataSource`，业务照常写「逻辑表」SQL，框架在 JDBC 层做**解析 → 路由 → 改写 → 执行 → 归并**。迁到 TiDB/OceanBase 时，这套装配和分片算法**整块删掉**。

> ⚠️ **代码来源声明**：`shardingsphere/` 目录下**没有 .java 源文件**。以下代码是依据 [`README.md`](README.md)、[`shardingsphere.md`](shardingsphere.md)、[`ss_20200521_ss.md`](ss_20200521_ss.md) 中记录的**类名、方法名、配置项**还原的等价示例，用于说明结构与迁移改动点，**不是从仓库某个 .java 原样摘取**。

---

## 1. 从笔记里能确认的真实代码痕迹

| 笔记原文 | 位置 | 说明 |
| --- | --- | --- |
| `TableRuleConfiguration result = new TableRuleConfiguration(); result.setLogicTable("t_order"); result.setKeyGeneratorColumnName("order_id");` | `README.md:51` | **真实摘抄**：Java API 配置逻辑表与主键列 |
| `io.shardingsphere.api.config.ShardingRuleConfiguration` / `TableRuleConfiguration` | `README.md:47-48` | 分片总规则 / 表规则配置类 |
| `ShardingStrategyConfiguration` 五个实现类 | `README.md:62-66` | Complex / Hint / Inline / Standard / None |
| `InlineShardingStrategyConfiguration(String shardingColumn, String algorithmExpression)` | `README.md:69` | 行内表达式分片（如 `ds${user_id % 2}`） |
| `ShardingDataSource.getConnection()` 返回 `new ShardingConnection(dataSourceMap, shardingContext)` | `shardingsphere.md:428` | **真实摘抄**：数据源入口 |
| `ShardingStatement` / `ShardingPreparedStatement` / `ShardingResultSet` | `ss_20200508_ss.md` | JDBC 层代理对象 |
| `StatementRoutingEngine.route(final String logicSQL)` | `README.md:134` | 路由引擎入口 |
| `MySQLStatementLexer` / `MySQLStatementParser` / `SQLParserFactory` | `ss_20200508_ss.md` | **ANTLR 生成的 SQL 词法/语法器** |
| `ConnectionMode` 枚举 `MEMORY_STRICTLY` / `CONNECTION_STRICTLY` | `README.md:94` | 连接模式（内存严格 / 连接严格） |
| `application-sharding-databases-tables.xml` 里 `sharding:inline-strategy` | `shardingsphere.md:31` | Spring 命名空间 XML 配置（5.0 快照版报错现场） |
| 「分片数据不支持多线程读写」「太重了，引用好多 jar」「启动慢，因为要预解析 SQL」 | `shardingsphere.md:4,11,120` | 当年记录的痛点 |

---

## 2. 还原：Java API 配置方式（3.x 风格）

```java
// io.shardingsphere 包（3.x）——依据 README.md 的类名还原
import io.shardingsphere.api.config.ShardingRuleConfiguration;
import io.shardingsphere.api.config.TableRuleConfiguration;
import io.shardingsphere.api.config.strategy.StandardShardingStrategyConfiguration;
import io.shardingsphere.shardingjdbc.api.ShardingDataSourceFactory;
import javax.sql.DataSource;
import java.util.*;

public class ShardingConfig3x {

    public DataSource build() throws Exception {
        // 1) 多个真实数据源：ds_0 / ds_1（笔记里用 Map 维护 分库id -> mysql://.../db）
        Map<String, DataSource> dsMap = new HashMap<>();
        dsMap.put("ds_0", buildDruid("jdbc:mysql://host0:3306/db0"));
        dsMap.put("ds_1", buildDruid("jdbc:mysql://host1:3306/db1"));

        // 2) 表规则：逻辑表 t_order，数据节点 ds_0.t_order_0..1, ds_1.t_order_0..1
        TableRuleConfiguration orderRule = new TableRuleConfiguration();
        orderRule.setLogicTable("t_order");                       // README.md 原文
        orderRule.setActualDataNodes("ds_${0..1}.t_order_${0..1}");
        orderRule.setKeyGeneratorColumnName("order_id");          // README.md 原文

        // 3) 分片策略：库按 user_id 内联表达式，表按 order_id 标准策略
        orderRule.setDatabaseShardingStrategyConfig(
            new InlineShardingStrategyConfiguration("user_id", "ds_${user_id % 2}"));
        orderRule.setTableShardingStrategyConfig(
            new StandardShardingStrategyConfiguration("order_id",
                    new ModShardingAlgorithm(), new RangeShardingAlgorithmImpl()));

        // 4) 总规则 + 工厂创建 ShardingDataSource
        ShardingRuleConfiguration rule = new ShardingRuleConfiguration();
        rule.getTableRuleConfigs().add(orderRule);
        rule.getBindingTableGroups().add("t_order,t_order_item");   // 绑定表
        rule.getBroadcastTables().add("t_dict");                   // 广播表

        Properties props = new Properties();
        props.setProperty("sql.show", "true");                     // ShardingPropertiesConstant
        rule.setProps(props);

        return ShardingDataSourceFactory.createDataSource(dsMap, rule, props);
    }
}
```

### 2.1 自定义分片算法（笔记里强调「应用方自行实现」）

```java
// PreciseShardingAlgorithm：处理 = 与 IN（README.md:174）
public class ModShardingAlgorithm implements PreciseShardingAlgorithm<Long> {
    @Override
    public String doSharding(Collection<String> availableTargetNames,
                             PreciseShardingValue<Long> shardingValue) {
        long suffix = shardingValue.getValue() % availableTargetNames.size();
        return availableTargetNames.stream()
                .filter(n -> n.endsWith("_" + suffix))
                .findFirst().orElseThrow(IllegalStateException::new);
    }
}

// RangeShardingAlgorithm：处理 BETWEEN AND（README.md:176）
public class RangeShardingAlgorithmImpl implements RangeShardingAlgorithm<Long> {
    @Override
    public Collection<String> doSharding(Collection<String> targets,
                                         RangeShardingValue<Long> v) {
        // 遍历 Range 内每个值取模，收集命中的真实表
        Set<String> hit = new LinkedHashSet<>();
        for (long i = v.getValueRange().lowerEndpoint();
                  i <= v.getValueRange().upperEndpoint(); i++) {
            hit.addAll(targets.stream().filter(n -> n.endsWith("_" + (i % targets.size())))
                              .collect(Collectors.toList()));
        }
        return hit;
    }
}
```

> 迁移时这两段**整个删除**——分区/Region 路由交给内核。

---

## 3. 还原：Spring XML 配置方式（笔记里报错的 5.0 快照版）

```xml
<!-- application-sharding-databases-tables.xml（还原示意） -->
<beans xmlns="http://www.springframework.org/schema/beans"
       xmlns:sharding="http://shardingsphere.apache.org/schema/shardingsphere/sharding">
  <bean id="ds_0" class="com.alibaba.druid.pool.DruidDataSource">
    <property name="jdbcUrl" value="jdbc:mysql://host0:3306/db0"/>
  </bean>
  <bean id="ds_1" class="com.alibaba.druid.pool.DruidDataSource">
    <property name="jdbcUrl" value="jdbc:mysql://host1:3306/db1"/>
  </bean>

  <sharding:inline-strategy id="dbStrategy" sharding-column="user_id"
                            algorithm-expression="ds_${user_id % 2}"/>
  <sharding:data-source id="shardingDataSource">
    <sharding:sharding-rule data-source-names="ds_0,ds_1">
      <sharding:table-rules>
        <sharding:table-rule logic-table="t_order"
                             actual-data-nodes="ds_${0..1}.t_order_${0..1}"
                             database-strategy-ref="dbStrategy"/>
      </sharding:table-rules>
      <sharding:broadcast-tables><sharding:broadcast-table table="t_dict"/></sharding:broadcast-tables>
    </sharding:sharding-rule>
  </sharding:data-source>
</beans>
```

> 笔记 `shardingsphere.md:31` 的真实报错：`cvc-complex-type.2.4.c: 无法找到元素 'sharding:inline-strategy' 的声明` —— XSD 命名空间元素在 5.0 快照版变更，属于版本兼容坑。迁移后这类 XSD/命名空间配置**整体消失**，只剩普通 `DataSource` bean。

---

## 4. 业务代码：迁移前后完全一样的那部分

```java
@Service
public class OrderService {
    @Autowired private JdbcTemplate jdbcTemplate;   // 或 MyBatis Mapper

    public void createOrder(Long userId, Long orderId) {
        // 业务写的是逻辑表 t_order，框架自动路由到 ds_0.t_order_0 ...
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

**这才是迁移的价值所在**：业务层 DAO 几乎不用改，改的是 DataSource 装配和分片算法/事务注解。

---

## 5. 内核五引擎（笔记 `ss_20200521_ss.md` 原文）

```
SQL → ① 解析引擎 → ② 路由引擎 → ③ 改写引擎 → ④ 执行引擎 → ⑤ 归并引擎 → 结果
```

| 引擎 | English | 做什么 | 迁移到 TiDB/OB 后谁做 |
| --- | --- | --- | --- |
| SQL 解析 | SQL parser | 生成 AST（3.0 起 ANTLR：`MySQLStatementLexer`/`Parser`） | TiDB Parser / OB SQL 引擎 |
| 路由 | routing | 根据分片键算 `ds_i.t_order_j` | PD（Region）/ OBServer（Partition） |
| 改写 | rewriting | 改表名、补列、分页改写 | 优化器 + 分区裁剪 |
| 执行 | execution | 多数据源并发执行（`ConnectionMode` 控制） | TiKV coprocessor / OB 分布式执行 |
| 归并 | merge | 排序/聚合/分页归并 | 内核分布式执行算子 |

**ANTLR 视角**（呼应你的编译背景）：ShardingSphere 3.x 的 `SQLParserFactory` 根据 `DatabaseType`（`README.md:91`）选择方言解析器；`.g4` 描述的 SQL grammar 经 ANTLR 生成 Lexer/Parser，`ParseTree` 再被访问器转成 `SQLStatement`。迁移后这套**客户端 SQL 解析链不再需要**——但你在编译实验里学的「词法 → 语法 → AST → 遍历」完全同构，只是搬到了数据库服务端。

---

## 6. 当年笔记里记录的痛点（迁移动机）

| 痛点 | 笔记位置 | 原生分布式如何解决 |
| --- | --- | --- |
| 分片数据不支持多线程读写 | `shardingsphere.md:4` | 内核并发调度，无需应用感知 |
| 太重，引用很多 jar | `shardingsphere.md:11` | 只需 MySQL/PostgreSQL JDBC 驱动 |
| TPS 高时启动慢（要预解析 SQL） | `shardingsphere.md:120` | 解析在数据库侧，应用启动无此开销 |
| 扩容要改规则 + 数据重分布 | `README.md` / 案例 | 加节点自动 rebalance |
| XA 事务性能损耗 | `README.md:181` 及通用知识 | 内核 2PC/Percolator 优化（如 OB 的 ELR） |
| 跨分片 JOIN 需绑定表/广播表 | `ss_20200521_ss.md` | 原生分布式 JOIN + 优化器下推 |
| 分片键缺失导致全路由 | 通用注意 | 不写分片键也能正确执行（但建议写以利用裁剪） |

---

## 7. 迁移时这段代码怎么处理（速查）

| 现有代码/配置 | 迁移动作 |
| --- | --- |
| `ShardingDataSourceFactory.createDataSource(...)` | **删除**，换成普通 `DataSource`（HikariCP/Druid）指向 TiDB/OB |
| 多个 `ds_0/ds_1` DataSource | **合并为一个** JDBC URL |
| `TableRuleConfiguration.setActualDataNodes` | 删除；建一张逻辑表 + `PARTITION BY` |
| `InlineShardingStrategyConfiguration` / `StandardShardingStrategyConfiguration` | 删除，用库内分区表达式替代 |
| `PreciseShardingAlgorithm` / `RangeShardingAlgorithm` 实现类 | **删除** |
| `setKeyGeneratorColumnName("order_id")` + SNOWFLAKE | 改用库内 `AUTO_INCREMENT` / `AUTO_RANDOM` / 序列 |
| `binding-table-groups` / `broadcast-tables` | 删除；JOIN 交给优化器，小表用复制表 |
| `@ShardingSphereTransactionType(XA)` | 删除；用原生事务（或 OB/TiDB 的分布式事务语义） |
| `Hint` 强制路由 | 删除；改用分区裁剪 + 索引 |
| `ShardingProperties` / `sql.show` | 换成 TiDB/OB 自身的慢查询日志 |

**下一步**：[`02-迁移到TiDB与OceanBase.md`](02-迁移到TiDB与OceanBase.md) —— 按阶段执行迁移。
