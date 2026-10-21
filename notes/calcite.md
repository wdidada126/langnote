# calcite

```xml
<dependencies>
  <dependency>
    <groupId>org.apache.calcite</groupId>
    <artifactId>calcite-core</artifactId>
    <version>1.26.0</version>
  </dependency>
</dependencies>
```

https://github.com/apache/calcite

写个demo

[Apache Calcite](https://calcite.apache.org/) 
是一款开源SQL解析工具, 可以将各种SQL语句解析成抽象语法术AST(Abstract Syntax Tree), 之后通过操作AST就可以把SQL中所要表达的算法与关系体现在具体代码之中。

https://www.jianshu.com/p/2dfbd71b7f0f

总结来说Calcite有以下主要功能：

- SQL 解析
- SQL 校验
- 查询优化
- SQL 生成器
- 数据连接

## 按照年份的更新历史 年份 版本 功能点

近年演进主线：Calcite 从 1.22 起保持"每月到数月一次"的琐碎发版节奏（截至 2026 年已发布至 1.42.0），主线是 SQL 方言与函数库扩展、Adapters（Druid/Elasticsearch/MongoDB/Kafka 等）演进、规划器规则与 hint 体系增强、构建迁移到 Gradle，以及持续的依赖安全升级；社区迁到 GitHub issue（CALCITE-xxxx 编号不变）。

### 2020
- 1.22.0（2020年3月）：包含数百个 issue 修复与大量新特性。
- 1.24.0（2020年7月）/1.25.0（2020年8月）：Interval 表达式、字符字面量作别名、规划器规则参数化重构、移除已弃用 API。
- 1.26.0（2020年10月）：SEARCH 运算符与 Sarg 字面量、SQL PIVOT 运算符、基于希尔伯特空间填充曲线的空间索引、RelNode 可视化工具，支持 JDK 15。

### 2021
- 1.27.0（2021年6月）/1.28.0（2021年10月）：持续推进函数库、方言与 planner 规则。
- 1.29.0（2021年12月）：log4j2 升级到 2.17.0，修复 CVE-2021-44228/CVE-2021-45105（Log4Shell）。

### 2022
- 1.30.0（2022年3月）/1.31.0（2022年8月）/1.32.0（2022年9月）：多态表函数（CALCITE-4865）、Filter/SetOp/Sort/Window/Values 的 SQL hint 支持、括号化连接解析（CALCITE-35）、IS NOT NULL 谓词推导、Firebolt 方言。

### 2023
- 1.33.0（2023年2月）/1.34.0（2023年3月）：持续重构与函数库扩展。
- 1.35.0（2023年7月）：新增 40+ SQL 函数（BigQuery、Spark 等库）。
- 1.36.0（2023年11月）：再添 30+ SQL 函数，并加固 TABLESAMPLE。

### 2024-2026
- 1.37.0（2024年5月）/1.38.0（2024年10月）：方言兼容、函数库与依赖安全的持续迭代。
- 1.39.0（2025年3月，209 个 issue）/1.40.0（2025年5月）/1.41.0（2025年11月，155 个 issue）：保持约两月到七月一次的节奏。
- 1.42.0（2026年5月，249 个 issue）：HepPlanner 大计划优化模式（CALCITE-7422）、MongoDB 下推函数（ABS/CONCAT/SUBSTRING 等，CALCITE-7406/7413/7428）、支持 JDK 8-24。

## 版本 知识点 论文

论文情况：笔记中流传的"Apache Calcite's semantic operator algebra optimizations（SIGMOD 2018）"标题不准确，正式论文核实为 E. Begoli、Jesús Camacho-Rodríguez、Julian Hyde、M. J. Mior、D. Lemire《Apache Calcite: A Foundational Framework for Optimized Query Processing Over Heterogeneous Data Sources》（SIGMOD 2018，DOI 10.1145/3183713.3190662），其脉络来自 ORNL 的 OptIQ 云端查询优化项目。相关核心机制对应下列领域经典：

- Volcano 式规则驱动优化器 -> 用动态规划配合规则引擎产生并追踪备选物理计划，VolcanoPlanner 实现即此风格 -> 《The Volcano Optimizer Generator》，G. Graefe、K. McKenna，ICDE，1993。
- Cascades 自顶向下优化 -> Calcite 顶层规划器直接继承 Cascades 的 top-down、memo 式结构 -> 《The Cascades Framework for Query Optimization》，G. Graefe，IEEE Data Engineering Bulletin，1995。
- 代价模型与访问路径选择 -> 基于统计信息的代价估计选择最优访问路径 -> 《Access Path Selection in a Relational Database Management System》，P. G. Selinger 等，SIGMOD，1979。
- 关系代数与 traits -> RelNode/CorrelationTrait/ConventionTrait 等可注解关系表达式决定了物理化与去关联能力，属 Volcano/Cascades 的延续。

总结：Calcite 的价值不在某一篇突破性研究，而在于把 Volcano/Cascades 的开源工业级实现做成了可被 Hive/Flink/Druid 等系统复用的"无存储数据库框架"，SIGMOD 2018 论文是其对研究界的正式自我介绍。
