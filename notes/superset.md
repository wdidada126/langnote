# Apache Superset

Apache Superset 是开源的探索式数据分析与商业智能（BI）平台，提供无代码仪表盘编辑器、SQL Lab 查询编辑器和丰富的可视化图表，代码仓库为 https://github.com/apache/superset 。项目 2015 年由 Maxime Beauchemin 在 Airbnb 创建（前身 Caravel，后曾短暂改名 Panoramix），2017 年 5 月进入 Apache 孵化器， incubator 记录显示 2020 年 11 月 19 日毕业，2021 年 1 月被 ASF 正式宣布为顶级项目（TLP）。

## 按照年份的更新历史 年份 版本 功能点

近年演进主线：2020 年毕业后的 1.x 巩固安全与元数据模型；2022-2024 年 2.x/3.x/4.x 完成图表向 ECharts 的全面迁移与行级安全、报表体系成熟；2025-2026 年 5.x/6.x 走向 Ant Design 5 动态主题、sqlglot SQL 解析引擎与数据集文件夹等治理能力。项目遵循语义化版本，主版本约一年一次，小版本按季度推进。

### 2020-2021

- 0.36.0（2020-06，孵化期）：1.0 前最后一个孵化期版本。
- 1.0.0（2020-11）：毕业后的首个正式大版本，确立 TLP 后的发行基调。
- 1.2/1.3/1.4（2021）：ECharts 图表插件逐步引入以替代 NVD3；Alerts & Reports 增强；数据集与权限模型持续重构。

### 2022

- 1.5.0（2022-04）：Explore 界面与数据集面板重设计；DB Engine Spec 体系扩张（Trino 等）。
- 2.0.0（2022-07）：数据集统一管理（SIP-68 社区讨论的 datasource 收敛）、form_data 标准化、viz switcher 与 Explore 面板重设计、RLS 支持 SQL Lab、Databricks 原生驱动。

### 2023

- 2.1.0（2023-04）：Alerts & Reports 与缓存体系增强。
- 3.0.0（2023-09）：图表走向 ECharts 一致化，NVD3 体系进入滚动弃用；缓存配置与安全细节整理；为 3.1 的 viz 迁移工具铺垫。

### 2024

- 3.1.0（2024-01）：Waterfall 图、ECharts 版 Bubble 图；SQL Lab 引入 Playwright 截图渲染（SIP-98）；Pandas 升级到 v2；viz-migrations CLI 命令上线；新增 Databend、Apache Doris 支持。
- 4.0.0（2024-04）：Filter Box、legacy Sunburst 等遗留代码下线；Period over Period Big Number 图表；多平台（ARM）Docker 构建；告警与报表 UI 重设计；Scarf 遥测。
- 4.1.0（2024-11）：Big Number with Time Period Comparison 与 Table with Time Comparison；新增 ECharts Heatmap/Histogram/Sankey；数据库 catalog 支持（BigQuery/Databricks/Trino 等）；数据库级 OAuth2；CSV/Excel/Columnar 上传表单重设计。

### 2025

- 5.0.0（2025-06）：800+ 提交的重量级版本；Global Async Queries 支持 Redis Sentinel；OAuth2 数据库连接增强；legacy Area/Bar/Line 等自动迁移到 ECharts；React 17、TypeScript 5、依赖管理迁移到 uv；弃用 Python 3.9。
- 6.0.0（2025-12）：Ant Design 5 主题体系全面落地（动态主题与暗色模式）；sqlglot 取代 sqlparse 成为 SQL 解析/校验引擎；数据集文件夹（dataset folders）；AgGrid 表格插件、Gantt 图；deck.gl 支持跨图表筛选与 OpenStreetMap 默认地图；引入用户组（user groups）。

### 2026

- 6.1.0（2026-05）：6.x 系列的修复与依赖升级维护版本。

## 版本 知识点 论文

Superset 项目的工程知识以 GitHub 的 SIP（Superset Improvement Proposal）提案沉淀，前身 Caravel 亦为工程产品，项目本身无自研顶会论文；核心知识对应以下领域经典论文：

- 语义层（datasets/metrics/dimensions）-> 以 SQLAlchemy 抽象将图表请求编译成目标数据库方言 SQL，形成受治理的指标定义 -> M. Zhu 等，"Apache Calcite: A Foundational Framework for Optimized Query Processing Over Heterogeneous Data Sources"（SIGMOD 2018，SQL 抽象与方言适配的代表工程论文）。
- OLAP 聚合语义 -> 指标与维度组织对应数据立方体切面分析 -> J. Gray 等，"Data Cube: A Relational Aggregation Operator Generalizing Group-By, Cross-Tab, and Sub-Totals"（Data Mining and Knowledge Discovery，1997）。
- 探索式可视化 -> 多维数据库可视化前的操作模型 -> C. Stolte 等，"Polaris: A System for Query, Analysis and Visualization of Multidimensional Databases"（IEEE InfoVis 2002）。
- 图形语法 -> 图表插件的可视化表达体系与声明式规范 -> A. Satyanarayan 等，"Vega-Lite: A Grammar of Interactive Graphics"（IEEE TVCG / EuroVis，2017）。
- RBAC 与行级安全 -> 权限体系与 RLS 过滤 -> R. Sandhu 等，"Role-Based Access Controls"（ACM TISSEC，2000）。

总结：Superset 无自研顶会论文，学术根基是可视化图形语法与 OLAP 数据立方体，工程演进由 SIP 提案驱动。
