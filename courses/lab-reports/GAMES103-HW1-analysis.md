# GAMES103 HW1：Angry Bunny

2026-12-13：基础刚体和形状匹配 bonus 已实现，远程 C# 数值检查通过；**Unity 编辑器导入、原场景交互与渲染尚未验收，HW1 不记完整完成**。本课程主实现为 C#，不属于安全或 TS/JS 跳过项。

采用[官方 2021 发行仓库](https://github.com/games-webinar/GAMES103/tree/main/HW1)的原 `lab1.pdf` 和 bunny Unity 包。starter 为 `a4e7e8a586568149cc75be1fc36baa8f216106ad`，实现分支 `edidada/games103-labs`，本次运行源码为 `b7f977a0609c9d5b374249147a96976c073e3d13`。

| 原要求 | 实现与本次证据 | 边界 |
|---|---|---|
| 1a 初始旋转、L 发射、R 重置、位置与四元数积分 | 精确编译提交脚本；控制与重置、重力、归一化四元数检查通过 | 由适配器输入驱动，未验证引擎事件 |
| 1b 重力及原阻尼 | 保留 dt=0.015、linear_decay=0.999、angular_decay=0.98 | 原离散时间步，不作帧率无关承诺 |
| 1c 接触点平均 | 仅累积穿透且朝平面移动的顶点 | 离散检测可能穿透 |
| 1d 地面冲量 | 世界惯量、耦合线/角速度冲量；恢复及角动量解析检查通过 | 不保证堆叠或零穿透 |
| 1e 墙面冲量 | 墙面及离开接触点检查通过；摩擦粘着/零切向速度检查通过 | 同上 |
| bonus 形状匹配 | 粒子积分、平面投影、质心/协方差、原 polar decomposition、速度修正 | 拟合后可重新穿透；原场景需单独启用 bonus 组件 |
| 含场景、脚本的导出包 | 工件含 self-study-lab1.unitypackage；49 个 tar 成员、仅两个脚本 payload 改变，其他资源/场景/GUID 保留 | 未经 Unity 编辑器导入或重新导出；未正式提交 |

本次 [Actions 49073378717](https://github.com/edidada/games103-official/actions/runs/49073378717) 已 completed-success，headSha 为上述实现 SHA。9 项检查包括 7 项解析/机制检查和两种算法的完整原 OBJ 数值运行。编译和模拟只在 GitHub Actions 进行；本地仅检查工件、源码和绘制真实 CSV。

后续分支更新到 `6fbb058b8c1696bc89eaa05e994ee0048c55a1a3` 加入 HW2 并扩展测试适配器；同 SHA 的 [HW1 回归 49076243600](https://github.com/edidada/games103-official/actions/runs/49076243600) 仍为 completed-success、9 项通过，两个 HW1 脚本 SHA256 与本次原实现一致。[回归摘要](GAMES103-hw1-evidence/49076243600/numerical-summary.json)和[运行元数据](GAMES103-hw1-evidence/49076243600/run.json)已归档；其完整工件 `16660038219` 为 1499689 bytes，API digest `a6a46443b1b2c8c8e8ea362635ee09281fd620a4e9f5e2294c526864af721a36`，下载全包 SHA256/CRC 通过。下列 CSV 与交付包仍明确对应原 `b7f977a` 运行，不混用历史 SHA。

最新分支 `cd863c32adb9b3a188fd466362951ce03ed7eb9c` 补入 HW3，并按 Unity 官方参考源码修复测试适配器的 Max NaN 语义；[HW1 回归 49077464245](https://github.com/edidada/games103-official/actions/runs/49077464245) completed-success、9 项通过，模拟指标与原运行逐字段相同。[摘要](GAMES103-hw1-evidence/49077464245/numerical-summary.json)、运行及下载元数据已归档。工件 `16660254756` 完整 SHA256 `85026aeb0e76028a3498e783fb0bc1752ec391994dbb3bdee366ae706851f8c9`，1499690 bytes，API digest/CRC 通过；HW1 两份组件不变。

| 实际模拟指标 | 基础刚体 | 形状匹配 |
|---|---:|---:|
| 原 OBJ 位置顶点数 | 29416 | 29416 |
| 帧数 / 每帧步长 | 360 / 0.015 | 360 / 0.015 |
| 最低顶点 y（地面 y=0.01） | -0.011798061 | -0.09330657 |
| 最高顶点 x（墙 x=2） | 2.0000696 | 2.1073022 |
| 抽取 32 对顶点的最大距离误差 | 1.4901161e-7 | 3.543496e-5 |

距离指标只覆盖所抽取的顶点对；完整顶点均参与积分、接触计算和有限值检查。数值测试允许 y>-0.15、x<2.15 的离散穿透界限，不应解释为无穿透验收。输入是原 OBJ 的 raw positions，未模拟 Unity importer 的坐标变换或顶点拆分。

![原 CSV 的轨迹与接触极值](GAMES103-hw1-evidence/49073378717/trajectories.png)

工件 `16659635181`，1499687 bytes，完整 ZIP SHA256 为 `1deaf898babb5e4adb805b94e4797b8cfe4290fb7d88900d8e9038fca2506416`，匹配 GitHub API digest，全部 ZIP CRC 通过。交付包 SHA256 为 `40e2cfd812b5ecca50046963d739a44e0d1c0930003d5a0c3acb0697afc4e2e9`，1475912 bytes。原包 SHA256 `67d51b487130e193b0a8d556f701b8975c9fdbdf9b9c4b3a622b75f747b9e78d`，原 PDF SHA256 `1467f66ed9313c684d541225eee1943bf1473e32e038e36a9c2358b38bd9eb8a`；原提供的 polar decomposition 经 token 对照未改变。

[原始数值摘要](GAMES103-hw1-evidence/49073378717/numerical-summary.json)、[包核验](GAMES103-hw1-evidence/49073378717/package-verification.json)、[远程运行元数据](GAMES103-hw1-evidence/49073378717/run.json)、[下载核验](GAMES103-hw1-evidence/49073378717/download-verification.json)与两份原 CSV 均归档。适配器不执行 Unity 渲染、资源导入、事件派发、法线和 bounds 更新；这些必须在真实 Unity 中补验。无虚构学生身份、课程评分或正式提交。
