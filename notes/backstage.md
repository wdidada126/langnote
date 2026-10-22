# Backstage

Backstage 是构建开发者门户（Internal Developer Portal）的开源平台，核心由 Software Catalog、Software Templates、TechDocs 与插件框架组成。GitHub 仓库 backstage/backstage，2016 年诞生于 Spotify 内部（前身为 ServiceDB/System-Z），2020 年 3 月开源，2020 年 9 月进入 CNCF Sandbox，2022 年 3 月进入孵化级别（截至 2026 年仍为孵化状态，尚未毕业）。

## 按照年份的更新历史

演进主线：2020 年开源即发布目录/模板/文档三大支柱与插件生态基础；2021 年扩张社区与插件；2022 年核心框架 1.0 解除 Beta、定义版本生命周期契约；此后保持每月一个 1.x minor 版本的滚动发布；2024 年新后端系统（New Backend System）成为默认，2025 年转向新前端系统与平台化（含 AI 辅助相关探索）。

### 2020
- 开源（03-16）：当日登顶 Hacker News、GitHub trending。
- Software Catalog（06-22）、Software Templates 与 TechDocs（08-05）上线。
- 进入 CNCF Sandbox（09-23）；插件市场与设计系统（09-30）、Cost Insights 插件（10-22）；Thoughtworks Technology Radar 评为 Assess。

### 2021
- Kubernetes 插件（01-13）、Search 插件（06-24）发布。
- 社区与采用扩张：GitHub 星标破万（03-19）、公开采用者 75+；权限框架与 RBAC 方向公布（10-25）。
- Thoughtworks Technology Radar 移至 Trial。

### 2022
- 进入 CNCF 孵化（03-15）；Backstage 1.0 发布（03-17）：Software Catalog 1.0、Software Templates 1.0、TechDocs 1.0 与核心库退出 Beta，确立常规版本编号与发布周期承诺，此后以 v1.x 每月滚动发布。
- Search 1.0（07-19）；首届 BackstageCon（10-24，KubeCon Detroit）；插件市场 80+ 开源插件；采用 Ring（Adopt）。

### 2023
- 保持月度 1.x 滚动发布，重点在目录性能、脚手架动作（Scaffolder）与文档生态打磨；轻率采用者超 500 家（含私有部署）。

### 2024
- New Backend System 1.0（09-18）：后端的模块化架构定型，插件后端改为一等构造。
- 社区设施完善：community 仓库、KubeCon ContribFest（11-14）、CNCF+Linux 基金会推出 Certified Backstage Associate 认证（11-15）。

### 2025
- New Frontend System 达到可采用状态（08-20）：声明式应用组装成为前端方向。
- 生态规模（11 月 BackstageCon 数据）：GitHub 星标 31k+、fork 7k+、开源插件 250+。
- Spotify 侧同步推进托管版 Portal（2025-10-22 GA，SOC 2 合规、插件安装器等，为商业产品而非开源版功能）。

### 2026
- 持续月度 1.x 发布，方向聚焦新前端系统落地、AI 辅助能力探索与平台工程用例。

## 版本 知识点 论文

Backstage 项目没有以自身为主题的权威学术论文，其概念基础由微服务、平台团队等行业文献与图书支撑；下表知识点映射到领域内被广泛引用的经典文献。

- Software Catalog -> 用声明式 YAML 实体（component/api/resource/system 等 kind）集中登记全部软件资产与依赖，形成组织级元数据图谱 -> Microservices（James Lewis、Martin Fowler，行业文章，2014 年）。
- Software Templates（Scaffolder） -> 模板即代码，一键生成脚手架仓库并自动注册进目录，消除各团队重复的工程配置 -> Feature-Oriented Domain Analysis (FODA) Feasibility Study（Kang 等，CMU/SEI 技术报告，1990）所代表的软件产品线/复用思想。
- TechDocs -> docs-like-code：文档随代码仓库以 MkDocs 编写、集中构建与检索 -> Write the Docs 社区提出的 Docs as Code 实践（行业实践文献，2014 年起）。
- 插件架构 -> 前端/后端插件化（现以 New Backend System 与 New Frontend System 模块化扩展门户能力） -> 与 Microservices 一脉相承的去中心化组件自治理念（Lewis、Fowler，2014）。
- 内部开发者平台定位 -> Backstage 是平台工程思潮的代表载体，强调认知负担治理与自主性平衡 -> Team Topologies（Matthew Skelton、Manuel Pais，IT Revolution Press，2019，图书）。

总结：Backstage 以目录、模板、文档和插件四支柱把开发者门户工程化，其思想根基来自微服务、软件产品线与平台团队等经典行业文献，而非学术论文。
