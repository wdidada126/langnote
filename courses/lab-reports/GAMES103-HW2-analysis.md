# GAMES103 HW2：Cloth Simulation

2026-12-13：隐式积分（含 Chebyshev）及 PBD 两套 C# 求解器已实现，原网格四组远程数值运行和八项独立机制检查通过；**原 32 次迭代仍有明显拉伸，Unity 导入、鼠标交互和渲染尚未验收，不记 HW2 完整完成**。

范围来自[官方 HW2](https://github.com/games-webinar/GAMES103/tree/main/HW2)附带的 2021 两页 `lab2.pdf`。讲义允许任选一种方法，也鼓励两者都做。原包取自该目录 README 的[cloth.unitypackage 链接](https://community-1252524126.file.myqcloud.com/file/ecommunity-50569124.unitypackage)，不是社区答案；未改原 PDF、原包、场景、材质、球体/摄像机交互脚本。

实现分支 `edidada/games103-labs`，本次原始数值运行源码 `6fbb058b8c1696bc89eaa05e994ee0048c55a1a3`。[Actions 49076243761](https://github.com/edidada/games103-official/actions/runs/49076243761) 已 completed-success，headSha 为上述 SHA；编译/模拟仅在 Actions 执行，本地仅资源核对和绘制原始工件。

后续分支更新到 `cd863c32adb9b3a188fd466362951ce03ed7eb9c` 加入 HW3，并修复数值适配器的 Unity Max NaN 行为；同 SHA 的 [HW2 回归 49077464215](https://github.com/edidada/games103-official/actions/runs/49077464215) completed-success、12 项通过，四组模拟指标与下列原始运行逐字段相同，HW2 两份组件不变。[回归摘要](GAMES103-hw2-evidence/49077464215/numerical-summary.json)及运行元数据归档。完整工件 `16660334463`，158546 bytes，SHA256 `eaf14311c8af82d02f1f7145cc8bc950193cc0c3c2154af3a85a2edf35e9899e`，API digest/CRC 通过；下列 CSV/交付包仍对应原 `6fbb058` 运行。

| 原讲义要求 | 已实现与数值证据 | 尚未证明 |
|---|---|---|
| 原网格与固定点 | 441 顶点、800 三角形、1240 去重边；0/20 固定，原 Start 与排序函数 token 不变 | 引擎 mesh 上传/显示 |
| 隐式 1a 预测 | damping=0.99，dt=0.0333；自由落体与速度修正解析检查通过 | 不同帧率下行为 |
| 隐式 1b 梯度 | 惯性、重力、边弹簧等量反向梯度；独立 double 标量能量的 33 个坐标有限差分检查通过 | 全状态收敛证明 |
| 隐式 1c 迭代与收尾 | 原 32 次、对角近似 mass/dt²+4k、k=8000、mass=1；最终速度修正 | 低应变或精确隐式解 |
| 隐式 1d Chebyshev | rho=0.995；初始两步和后续 omega 递推，保存上一迭代位置 | 普遍加速或性能提升 |
| 隐式 1e 球体 | Find("Sphere")、半径 2.7、自由顶点投影及位移/dt 速度修正，无摩擦 | Unity 中的真实拖动 |
| PBD 2a 积分 | 阻尼→重力→位置；自由落体解析检查通过 | 同上 |
| PBD strain limiting | 每轮清空 sum_x/sum_n，Jacobi 同时更新、0.2 自权重、每次修正速度；独立小图解析检查通过 | 原 32 次下的低应变 |
| PBD 球体 | 同隐式球体规则，固定点不更新；零距离有限方向及切向速度检查通过 | 引擎交互 |
| 场景及脚本包 | 61 个 tar 成员，恰好替换两份解答脚本，其余 payload/GUID 保持 | Unity 编辑器导入/重新导出及正式提交 |

原始控制参数和迭代次数保持不变；无 bending spring。精确重合边采用原格点方向，球心重合采用向上法线，避免除零。原 cloth transform 为 identity，因此这里的本地布料坐标与球心世界坐标一致；不宣称任意变换后的碰撞正确。

四组各运行 360 帧（11.988 秒），每帧 32 次，每次使用全部 441 顶点/1240 边。原场景球心为 `(4.5,-5.4133186,13.875066)`；另两组使用明确标记的确定性正弦移动球心，作为数值输入，没有冒充鼠标自动化。

| 求解器 / 球心输入 | 最大边长相对误差 | 最大速度 | 最小自由顶点球心距离 | 固定点最大误差 | 接触帧 |
|---|---:|---:|---:|---:|---:|
| 隐式 / 原场景 | 0.6670629 | 18.433914 | 2.6999996 | 0 | 9 |
| 隐式 / 移动球 | 0.57890046 | 21.164398 | 2.6999996 | 0 | 107 |
| PBD / 原场景 | 1.5380166 | 20.85122 | 2.6999996 | 0 | 9 |
| PBD / 移动球 | 1.4173481 | 21.164396 | 2.6999996 | 0 | 118 |

相对误差按所有边的 `abs(length/rest_length-1)` 统计。PBD 仍有明显拉伸；数值检查只要求有限值、固定点严格不动、自由顶点投影到球外（浮点容差 2e-5），另以相对误差<10、速度<1000 排除发散，这不是课程物理质量门槛，不可凭绿色检查声称低应变或完整验收。未为获得更好结果增加原迭代预算。

梯度有限差分最大绝对误差 `0.00329705765`、最大相对误差 `0.000338189`。原网格第一帧的同一目标能量：初始约 `2.34e-10`，32 次普通迭代 `-19.4288211`，Chebyshev `-23.2612369`；这只说明该例目标下降，不推断普遍收敛或计时加速。

![四组完整原始轨迹](GAMES103-hw2-evidence/49076243761/trajectories.png)

![实际末帧网格，非Unity截图](GAMES103-hw2-evidence/49076243761/final-meshes.png)

工件 `16660242328`，158545 bytes，完整 ZIP SHA256 `53a21f06e1b713a393e7dd160c8557f26381667d0316f2a4eb03f48b0c005786` 匹配 API digest，全部 CRC 通过。远程 `self-study-lab2.unitypackage` 76161 bytes，SHA256 `ef5b2c3b544a8e89a4486eff4f8db1bb4f5bc771fd614fe5d2982eb39a0455b3`。原包 SHA256 `c9067d1a87eaf55a1022ab3bfcba697a5ae11e8ea5bc9de51d15865f703a53f7`，原 PDF SHA256 `5eb4f58ac68d7ef1368cf2df324f9769391afeac815486db521886e34a61032d`。

[完整数值摘要](GAMES103-hw2-evidence/49076243761/numerical-summary.json)、[原资源保持核验](GAMES103-hw2-evidence/49076243761/package-verification.json)、[运行元数据](GAMES103-hw2-evidence/49076243761/run.json)、[下载核验](GAMES103-hw2-evidence/49076243761/download-verification.json)、四份原 CSV、四份末帧网格 JSON 和远程生成包均归档。图由这些数据直接生成并检查，无本地重新模拟。

数值适配器不执行 Unity。原场景默认启用隐式脚本、禁用 PBD，比较时需确保只启用其中一个；还需在真实引擎核查导入、悬垂、固定点、球体拖动、摄像机控制及渲染。当前仓库 Actions secret 名称列表为空，没有配置可用的 Unity 凭证；未新增付费、登录或正式 SmartChair 提交流程。
