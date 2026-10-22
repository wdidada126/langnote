# Apache ECharts

Apache ECharts 是一个基于浏览器的开源可视化图表库，用 Canvas/SVG 双渲染器 + 声明式 option 配置覆盖柱状、折线、饼图、地图、关系图等数十种图表类型，以大数据量流畅渲染与丰富交互动画著称。GitHub 地址：https://github.com/apache/echarts。项目最早由百度团队开发，2018 年初百度将其捐赠给 Apache 软件基金会进入孵化器，2021 年 1 月毕业成为 Apache 顶级项目（TLP），是 Apache 基金会中首个由中资企业捐赠孵化的可视化项目。

## 按照年份的更新历史 年份 版本 功能点

演进主线：2018—2019 年项目处于 Apache 孵化期（4.x 系列：4.2/4.4/4.6/4.8/4.9 引入 dataset、SVG 渲染器并逐步退役内置地图数据）；2020 年 12 月的 5.0 是里程碑——代码整体迁移到 TypeScript、支持 tree-shaking 按需打包、新增统一的状态动画（emphasis/select/blur）；5.1～5.4 补齐全局过渡动画、数据变换、服务端渲染等；2024—2026 进入 5.5→6.x 阶段，2025 年 7 月发布重构主题系统的 6.0，2026 年 5 月发布 6.1。当前最新正式版为 6.1.0。

### 2020

- 4.6～4.9 系列收尾发布，维护孵化后代码。
- 5.0（2020-12）：代码库全部迁移为 TypeScript，并提供 d.ts 类型；引入按需打包的 tree-shaking API（`echarts/core` + `echarts.use`）；新增统一状态体系——除 emphasis 外提供 select、blur 两种状态及状态切换动画；labelLayout 标签布局、柱状图竞赛动画（bar race）、基于 dataset 的声明式数据变换插件、decal 底纹（无障碍）、更强大的 gauge 等；官方默认主题改版。
- 数据埋点同步：Largest-Triangle-Three-Buckets 降采样算法与 dirty rect 提升高数据量线图的性能。

### 2021

- 项目于 2021 年 1 月从 Apache 孵化器毕业成为顶级项目（TLP）。
- 5.1（2021-03）：geo 组件与 map 系列支持 SVG 格式底图、图例默认设计更直观、resize 动画可配置、tooltip 性能优化。
- 5.2（2021-09）：universalTransition 跨系列形态过渡（饼图↔柱状图↔散点图任意变换），配合 groupId 实现数据拆分/合并/下钻动画；colorBy 调色板策略；极坐标柱状图标签；空数据占位灰圆；高维 dataset 多系列共享存储性能优化（千维场景从卡顿降到 300ms 内）。
- 5.3（2021-11）：多轴刻度自动对齐、tooltip.valueFormatter 数值格式化、geo 地图投影（projection）、渲染性能与动画表现力增强、SSR 支持。

### 2022

- 5.4（2022-09）：智能指针吸附（Intelligent Pointer Snapping，小尺寸饼图/扇形便于点按）；饼图可放入直角坐标、日历坐标、地理坐标等更多坐标系；仪表盘（gauge）标签旋转；乌克兰语国际化（第 17 种语言）。

### 2023

- 全年以 5.4.x 补丁维护为主，未发布新的次版本，社区重心转向服务端渲染、类型体验与安全修复。

### 2024

- 5.5（2024-02）：包默认改为 ESM（明确 break change）；服务端渲染（SSR）与客户端注水（hydration）；universal transition 支持多级下钻；饼图 padAngle、endAngle；tooltip 的 appendTo 自定义容器等。
- 5.5.1（2024-06）：修复 tooltip XSS、坐标轴刻度/标签位置自定义、bar startValue 等。
- 5.6（2024-12）：geo/map 支持直接样式化 GeoJSON 原始数据中的区域、坐标轴标签 tooltip、两段式 sunburst 极端 emphasis focus 'relative'、瑞典语/波斯语（共 22 种语言），内存与渲染多处修复。

### 2025

- 6.0（2025-07）：全新默认主题并支持动态注册/切换主题；新增 chord（弦图）系列与 matrix（矩阵）坐标系，可把各种系列和组件声明式铺进矩阵和日历单元格；轴标签反溢出与防碰撞默认开启；散点图 jitter（抖动）、断轴（broken axis）支持；漫游（roam）基建增强、graph 缩略图；custom series 可复用与 compoundPath；主题样式变动提供了 v5 兼容主题以回退。
- 相对于 v5 的主要破坏性变更：默认主题与图例位置等多项默认值变化（提供 echarts/theme/v5.js 以恢复旧观感），另有 label 布局等多项细节变更。
### 2026

- 6.1（2026-05~06）：在 6.0 基础上继续进行行为修正与打磨（含 tooltip.valueFormatter 参数语义改为 rawDataIndex、bar 边缘溢出消除等修复）。
- 目前最新发布为 6.1.0，6.0/6.1 为活跃维护线；5.x 不再增加新特性。

## 版本 知识点 论文

说明：ECharts 及其底层渲染库 ZRender 都不是学术论文驱动的项目，没有团队自研顶会论文；其设计思想的坐标系可以引用图形学与可视化领域的经典论文/书籍。核心知识点如下：

- 声明式 option 配置体系：用一整棵 JSON 配置树描述"数据→编码→视觉映射→组件协作" -> 本质是把图形语法一路的声明式可视化思想落进 option 树 -> 出处：*The Grammar of Graphics*, Leland Wilkinson, Springer/Wiley, 1999（2005 年再版，书）。
- 浏览器中的数据文档渲染：ZRender 抽象 Canvas/SVG 双渲染器，用 DOM→数据模型驱动图形元素 -> 与 D3 "为文档驱动数据"的浏览器内可视化思想同源 -> 出处：*D³: Data-Driven Documents*, Michael Bostock, Vadim Ogievetsky, Jeffrey Heer, IEEE InfoVis (TVCG), 2011。
- dataset 数据变换：支持过滤、排序、回归、聚类等声明式变换，让数据计算进入图表配置 -> 这本质上是把"数据流静态绑定"做成可组合的可视化语言，与 Vega-Lite 的目标同构 -> 出处：*Vega-Lite: A Grammar of Interactive Graphics*, Arvind Satyanarayan 等, IEEE InfoVis (TVCG), 2016。
- 大数据量降采样：线图表在数十万点上仅取代表性点渲染，内建 largest-triangle-three-buckets -> 该算法出自青年学者对时序降采样的开源研究 -> 出处：*Downsampling Time Series for Visual Representation*, Sveinn Steinarsson, 硕士论文, University of Iceland, 2013。
- 状态/保真动画叙事：v5 的 emphasis/select/blur 状态、v5.2 universalTransition 跨类型形态变化，让图表承载叙事 -> 动画设计需避免失真、促进理解 -> 出处：*Animation: Can it Facilitate?*, Barbara Tversky, Julie Bauer Morrison, Mireille Bétrancourt, International Journal of Human-Computer Studies, 2002。

小结：ECharts 与学术界的连接不是靠自己的论文，而是借用了从 Wilkinson 图形语法、D3（InfoVis 2011）到 Vega-Lite、降采样与动画研究的整套"可视化工程化地基"，自己则把这些理论压进了一个工业级、无需服务端的浏览器库。
