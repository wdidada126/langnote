# debezium

CDC（变更数据捕获） 工具，核心逻辑都是读取数据库日志并转化为事件流。

### 核心同类工具对比

*   **Debezium**：功能最全面，支持 MySQL、PostgreSQL、MongoDB 等多种数据库。它通常依赖 Kafka Connect 生态，适合大规模、多数据源的复杂实时同步场景，但架构相对较重。
*   **Canal**：专注 MySQL（及兼容协议如 OceanBase、PolarDB-X）。轻量、部署简单，在 Java 生态中集成度高，适合只需要同步 MySQL 且不想引入 Kafka 重体系的场景。
*   **Maxwell**：同样专注 MySQL。它将 binlog 解析为 JSON 写入 Kafka，部署和使用比 Debezium 更简单，适合中小规模的 MySQL 实时同步需求。
*   **Flink CDC**：基于 Flink 生态。除了捕获变更，它还能直接利用 Flink 进行流式计算（如 join、聚合），适合需要“同步+实时计算”一体化的场景。

### 选型建议
*   **如果你只用 MySQL**：优先考虑 **Canal** 或 **Maxwell**，轻量且够用。
*   **如果你有多种数据库（如 MySQL + PG）**：**Debezium** 的通用性和生态最成熟。
*   **如果你同步后还要做复杂计算**：直接上 **Flink CDC**，省去中间环节。

如果你能补充具体的数据库类型（如 MySQL/PG）以及下游接收端（如 Kafka/数仓），我可以帮你做更具体的判断。
