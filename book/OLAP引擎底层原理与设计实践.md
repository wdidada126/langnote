# OLAP引擎底层原理与设计实践——Presto/Trino 执行计划笔记

来源：《OLAP引擎底层原理与设计实践》（ISBN 978-7-111-76984-2）第3-4章（SQL 执行流程、执行计划的生成和优化），并以 Presto/Trino 官方文档与论文核实补充。整理日期：2026-11-02。

## 一、Presto/Trino 架构与 SQL 执行流程（双语）

- 协调器 Coordinator：负责接收查询、解析、语义分析、计划生成、调度与元数据管理；Worker 负责实际执行。Presto（Meta 维护）与 Trino（原 PrestoSQL，社区独立维护）共享同一套架构思想，本文统一表述为 Presto/Trino。
- 解析 Parser：基于 ANTLR 4 语法文件生成词法/语法解析器；节点为 SqlParser，把 SQL 文本解析为抽象语法树 AST（Abstract Syntax Tree）。待核实细节：不同版本中 ANTLR 4 语法的组织方式；
- 语义分析 Analysis：Analyzer（语义分析器，entry 为 Analysis）在元数据 Metadata 与 Session 上下文加持下，解析表、列、函数绑定，产出 QueryTracker/Analysis 对象，随后转换为**逻辑计划 Logical Plan**，即 **PlanNode 树**（如 TableScanNode、FilterNode、JoinNode、AggregationNode、OutputNode）。
- 优化 Planner：两路结合的优化器：**RBO（Rule-based Optimization，基于规则的优化）+ CBO（Cost-based Optimization，基于代价的优化）**。规则包括谓词下推 predicate pushdown、投影下推 projection pushdown、limit 下推、join 重排 join reorder 等；CBO 依赖 connector 通过 Metadata 接口返回的**表统计 table statistics 与列统计 column statistics**（row count、distinct values、null fraction、平均行长），在 Session/System Parameters（如 join 计数上限）约束下选择代价最低的计划。
- 物理计划与调度 Scheduling：依据**分布式代价模型**决定各 stage 的任务分配方式（source stage 按 split 均衡调度到 Worker；fixed/单节点 stage 聚合结果）。调度器把 split（数据分片）包装成 task 分发到 Worker，属于"计划即分布式编排"的范畴。
- 执行模型：stage 内的 PlanNode 被拆成若干 **Driver**；Driver 是一段**没有远程数据交换的 operator 管道 pipeline**，一个 task 含多个 driver 并行执行。数据流动是 **Pull-Push 混合**：同一 driver 内相邻算子按页（Page）直接传递，跨 stage 通过 Exchange（远程传输，经 LocalExchange/Split 缓冲）拉取或推送；页是执行期间的统一传输单位。

## 二、页面与列式编码（Page/Block 双语）

- **Page**：执行期数据的基本单元，由多个 **Block**（每个 block 对应一个或多个值的列式编码列式块）横向拼成；常见编码如 RLE、字典编码 dictionary encoding 可被 Translator 编译器优化。
- 核心算子 Operator：
  - TableScan/Spring：扫描与流式发射页；
  - FilterNode / ProjectNode：过滤、投影，均以 Page 为输入输出；
  - 拼接 Join：HashBuilderOperator（build 侧先构建 hash 表）与 LookupJoin（probe 侧循环查找），对应 hash join；
  - 聚合 Aggregation：AggregationOperator；排序 Sort；去重、窗口等；
  - Exchange：跨节点传输；LocalExchange：同节点 stage 内数据交换（如 shuffle 保证 key 分区一致）。

## 三、EXPLAIN 命令（双语）

- `EXPLAIN <sql>`：仅输出逻辑/物理计划（文本形式），不执行；
- `EXPLAIN FORMAT JSON / GRAPHVIZ / HTML`：多种格式；`GRAPHVIZ` 即 plan 可视化（dot 图），满足 plan 可视化 render plan 需求；
- `EXPLAIN ANALYZE <sql>`：真实执行并回填每算子的输入行数、耗时、内存等统计，用于核对估算与实际差距；
- `EXPLAIN ESTIMATE <sql>`：只回访 CBO 的行数/大小估算，不执行，用于检查统计信息的准确性。

## 四、分布式执行 Distributed Execution（双语）

- **Stage 分层**：final stage（聚合/输出）、中间 stage intermediate stage、源 stage source stage（对接 connector/split）。计划自底向上，stage 数=远程 Swap（Exchange）数+1。
- **层级**：query → stage → task（Worker 上的一组分布式任务对象）→ **driver**（并行管道，数量≈CPU 核与并行度参数决定）→ **operator**（最细粒度元素）。
- **内存背压 memory back pressure**：Operator 通过 Futrue（blocked on）暂停，上游不再向其 push 页，自然形成背压；全局通过 memory manager（用户内存/总量内存配额）与重分区协调（partial merge）控制内存。
- **Spill（落盘）**：Presto 旧版本不含 spill，内存一次装下即执行失败。自 Presto OSS 0.18x 版本起，聚合操作率先支持 spill 波次落盘（experimental.spill-enabled），后续扩展到 join、排序、窗口等算子（具体版本号与算子覆盖范围待核实）。Trino 4xx 版本已支持聚合、join（inner/outer）、排序、窗口的溢出落盘。

## 五、执行计划生成与优化要点

- **谓词下推 predicate pushdown**：把 filter 尽量推到扫描算子。前提是 **connector 支持与否**（如 Hive/ORC connector 可按行过滤+列裁剪）；Meta/Trino 文档中谓词裁剪规则支持依据数据层谓词能力判定。
- **动态过滤 Dynamic Filtering**：在 join 的 probe/build 结束后，把 build 侧运行期谓词（runtime predicates，如 value set、min/max）反向推到另一个表（probe/scan 侧），用于分区扫描裁剪与本地过滤（见 Trino 文档 Admin Properties: Dynamic filtering）。
- **代价模型基于表统计**：CBO 输入为 table statistics 与 column statistics（row count/行数、distinct values、null fraction、平均行宽），结合分布式代价模型（网络传输 vs CPU vs 内存）估算可选物理计划。

## 六、理论论文（双语）

- **Presto: SQL on Everything** —— ICDE 2019（**注意：非 SIGMOD 2019，原文按教材版本描述"待核实"已修正**：会议出处 ICDE 2019）。作者：Raghav Sethi*, Dain Sundstrom, David Phillips, Wenlei Xie, Martin Traverso, Nileema Shingte, Christopher Berner, Eric Hwang, Yutian Sun, Nezih Yigitbasi, Haozhun Jin 等（完整作者名单见论文页，比例为"贡献者名单待核实"），维护主体 Presto 公司 = **Meta（Facebook）**。
- **Presto: A Decade of SQL Analytics at Meta** —— ACM SIGMOD 2023。
- **Volcano/Cascades** —— Graefe & McKenna，SIGMOD 1993（Volcano：**迭代器模型 + Rule 引擎**）；Graefe & Haskell, 1995（Cascades：**memo + 自底向上/自顶向下搜索**）。Presto/Trino 优化器结构上是 rule 集合驱动、统计支撑 CBO 的现代变体。
- （早期 Presto 调度相关研究如 TUM 分布式探索、Squirrel 等教材未涉及，此处省略。）

## 七、总结：MPP 内存执行 vs 传统 DB 差异

一句话对比脚本：Presto/Trino 是 **纯 MPP 内存执行**：跨节点 shuffle 依赖 Exchange 页传输、天生无预分区索引，全部访问走 connector 的全表/分区扫描，无 B+ 树、无事务引擎，极致强调**多阶段并行流水线（stage/task/driver）+ 列式 Page/Block + 基于统计信息的 CBO**（运行期通过动态过滤与 spill 兜底）；而传统 RDBMS 执行器以单机索引访问路径 + 代价优化（代价模型建立在基数估计上）+ 缓存池 buffer pool 为核心，执行计划树是编译期固定、运行期不再分布式编排。

## 资料来源

- 《OLAP引擎底层原理与设计实践》（机械工业出版社，ISBN 978-7-111-76984-2）第3-4章
- Trino 官方文档：admin/spill、admin/dynamic-filtering、admin/properties-optimizer
- Presto ICDE 2019 论文（trino.io/Presto_SQL_on_Everything.pdf）；Presto: A Decade of SQL Analytics at Meta（SIGMOD 2023，doi:10.1145/3589769）