# GAMES103 HW3：Bouncy House

2026-12-13：StVK 有限元基础题和主伸长 bonus 已实现；最终源码 `cd863c32adb9b3a188fd466362951ce03ed7eb9c` 的 [Actions 49077464237](https://github.com/edidada/games103-official/actions/runs/49077464237) completed-success，13 项远程数值检查通过。**真实 Unity 导入、渲染与交互未验收，HW3 不记完整完成。**

范围来自[官方仓库 HW3](https://github.com/games-webinar/GAMES103/tree/main/HW3)中的原 `lab3.pdf`，以及其 README 链接的[house.unitypackage](https://community-1252524126.file.myqcloud.com/file/ecommunity-83572220.unitypackage)。PDF 原印刷日期为 01/03/2021，README 写 22.01.03；两者原样保留，不自行声称更新期次。主实现为 C#，不属于安全或 TS/JS 跳过项。

| 原讲义要求 | 本次实现与数值证据 | 验收边界 |
|---|---|---|
| 1a 粒子积分、重力、阻尼和地面摩擦 | 原 dt=0.003、mass=1、damp=0.999、每帧 10 子步；独立质量/重力、速度与位置、恢复/切向摩擦检查通过 | 引擎 Update/Input 派发未验 |
| 1b 参考边矩阵 | 列依次为 x1-x0、x2-x0、x3-x0；原网格每个 inv_Dm 及正参考体积缓存；双精度独立消元核对 | 不处理退化参考四面体，明确报错 |
| 弹性力 | F=Ds inv_Dm，G=(FᵀF-I)/2，S=2s1 G+s0 tr(G)I，P=FS；H=-volume P inv_Dmᵀ 的三列为顶点1–3力，顶点0取负和 | 只对 StVK 模型，不声称防翻转模型 |
| 1d Laplacian 平滑 | 利用原 V_sum/V_num 遍历四面体累加其余三个节点的速度；同步半权混合，孤立节点保留 | 邻居按四面体出现次数加权，非去重邻接平均 |
| bonus 主伸长 | 原 SVD 不改；保留 signed stretches，按主伸长能量导数重建 P；零/秩亏/倒置/随机形变均核对能量梯度 | 原近似 SVD 有数值误差，不宣称数学精确等值 |
| 保存场景、脚本并打包 | 原 52 个 tar 成员，仅 FVM.cs payload 替换，SVD、模型、场景、摄像机、材质及 GUID 不变 | 尚未经 Unity 编辑器导入或重新导出；无正式 SmartChair 提交 |

保留原 stiffness_0=20000、stiffness_1=5000、模型缩放 0.4、中心化/交换 y,z 和原全部四面体面片的显示方式。参考体积使用 abs(det(Dm))/6，反向参考单元的方向保留在 inv_Dm 中。新增平滑混合权 0.5、恢复系数 0.5、Coulomb 摩擦系数 0.5；地面采用原场景 y=-3。平滑和阻尼会耗散能量，按单元出现次数加权的平滑不保证不规则网格的总动量守恒；力/力矩平衡只核对弹性装配阶段。

bonus 对每个 signed stretch s_i 取 e_i=(s_i²-1)/2，计算 p_i=s_i(2 stiffness_1 e_i+stiffness_0 Σe_j)，重建 P=U diag(p_i) Vᵀ。所有测试输入均执行课程原 SVD，没有切换回基础应力公式的后备分支。

首轮 `5261e55 / 49077249181` 实际为 9 通过、3 失败，已[保留失败摘要](GAMES103-hw3-evidence/49077249181/numerical-summary.json)。根因是测试适配器将 Mathf.Max 映射到 .NET MathF.Max，两者的 NaN 参数顺序语义不同。课程 SVD 的零 pivot 分支依赖 Unity 的比较选择规则；修复适配器后补上 NaN 首/次参数及 signed-zero 回归检查，原失败用例全部保留。[Unity 官方参考源码的固定提交](https://github.com/Unity-Technologies/UnityCsReference/blob/8e8c216c04ca7eea8b7433e800926be39317fd4d/Runtime/Export/Math/Mathf.cs#L98)和[来源哈希记录](GAMES103-hw3-evidence/mathf-reference.json)支持该修正。失败工件 `16659873955` 完整 SHA256 `d3f798935c56f6baa8260a4625ef11726016f79e3128176515a486ea5a6e2a26` 与 API digest/CRC 均核验，不改写原失败为成功。

最终检查包含 9 项解析/机制/原网格检查和 4 组完整模拟。应力以独立 double 标量 Green-strain 能量的有限差分为 oracle，覆盖 54 个矩阵/486 分量；力以 5 节点/正反参考方向的两个四面体独立能量导数核对，并验证弹性合力/力矩。原 400 节点、1389 单元也单独核对参考映射和两公式的仿射形变装配力。

每组完整模型运行 360 帧、10 子步/帧，共 10.8 秒，保留原 400 节点、1389 单元和 16668 个显示顶点。两种应力分别测试自然落下、在第 120 帧注入一帧 Space 的轨迹。原 starter 在每个子步调用 GetKeyDown 并增加 vy=0.2，因此该帧十个子步各执行一次；测试明确保留此行为，不冒充真实键盘事件验证。

| 完整模拟 | 最低 y | 最大速度 | 最小 det(F) | 最大 det(F) | 最多翻转单元 | 接触帧 |
|---|---:|---:|---:|---:|---:|---:|
| 直接应力 / 落下 | -3 | 4.3361454 | 0.754371458 | 1.111677119 | 0 | 337 |
| 直接应力 / Space | -3 | 4.3361454 | 0.754371458 | 1.111677119 | 0 | 326 |
| 主伸长 / 落下 | -3 | 4.3361444 | 0.754370203 | 1.111675687 | 0 | 337 |
| 主伸长 / Space | -3 | 4.3361444 | 0.754370203 | 1.111675687 | 0 | 326 |

应力能量梯度的最大绝对误差：直接公式 `0.00393062673`，原 SVD 主伸长公式 `0.145530487`；后者 `error/max(1,abs(oracle))` 的最大值为 `0.0327840`，保留近零分量的误差，不误报统一相对误差小于 0.3%。检查容差分别为 `0.05+0.0001*abs(oracle)` 和 `0.3+0.003*abs(oracle)`。两单元的顶点力梯度最大绝对误差 `0.00608122`；原全部单元在同一仿射形变下，两应力装配后的最大节点力差 `0.00601901`，直接力最大幅值 `3221.87134`。参考态逆矩阵最大残差 `3.8147e-6`，参考态最大残余弹性力 `0.00304778`。

这些是所测状态与轨迹的实际结果，没有翻转不代表对任意负载提供防翻转保证。数值运行的硬断言覆盖有限值、地面投影和模型未发散；未伪造课程物理精度/评分门槛。四组都完整参与积分、力装配和平滑，没有用单四面体替代原房屋。

![原始轨迹指标](GAMES103-hw3-evidence/49077464237/trajectories.png)

![末帧外边界网格，非Unity截图](GAMES103-hw3-evidence/49077464237/final-meshes.png)

最终工件 `16660414433` 为 384788 bytes，完整 ZIP SHA256 `0f31c4372100d7d366d2d129d12c46adfc8b015420fbfdd242fc44e916758859`，匹配 API digest，所有 ZIP CRC 通过。远程生成的 Unity 包为 241123 bytes，SHA256 `187dce96608dd1356a8e42f45817a500a445a817afb753f56178cc185365cec8`。原 Unity 包 SHA256 `61cbb738685110fdbe03bc17dea1cd5baaa38223c9d4139c0f6c2736c3af3f14`，原 PDF SHA256 `f3f6ce7c5acf864e2073f1a924200b51fd68c3ce1ba7a03a4402a30e2224f18f`。原 SVD.cs SHA256 `8dfaf267d181b125cb384aafcb39acd52fb596fa593898739b24c84562a5f4c5`，与实际编译输入一致。

[完整数值摘要](GAMES103-hw3-evidence/49077464237/numerical-summary.json)、[包/原资源保持核验](GAMES103-hw3-evidence/49077464237/package-verification.json)、[下载核验](GAMES103-hw3-evidence/49077464237/download-verification.json)、[运行元数据](GAMES103-hw3-evidence/49077464237/run.json)、四份 CSV、末帧网格和远程生成 Unity 包随报告归档。编译和模拟仅在 GitHub Actions 执行，本地只检查文件/哈希和从原工件绘图。数值适配器不执行 Unity 引擎、资源导入、法线/bounds 更新、摄像机或交互。后续仍需在真实引擎打开 SampleScene，对照 Inspector 的 usePrincipalStretchStress 切换、落下/接触、Space 和摄像机行为；没有虚构身份、正式评分或提交。
