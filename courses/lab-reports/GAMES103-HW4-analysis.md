# GAMES103 HW4：Pool Ripples

2026-12-13：已实现必做浅水波与双方块单向耦合，以及可切换的双向刚体 bonus。最终源码 `70ed6bdcb41435bdddbfabcd94f1495474816a6d` 的 [Actions 49088136222](https://github.com/edidada/games103-official/actions/runs/49088136222) completed-success，14 项远程数值检查通过。**真实 Unity 场景导入、播放、鼠标交互和视觉验收尚未完成，HW4 及整套 GAMES103 不记完整完成。**

范围来自[官方仓库 HW4](https://github.com/games-webinar/GAMES103/tree/main/HW4)的原 `lab4.pdf` 与 `wave.unitypackage`。PDF 和 README 均写 2022-01-17 到期，未将历史包冒充新期次。主实现为 C#，继续执行；安全及 TS/JS 主实现 Lab 跳过规则不受影响。

| 讲义项目 | 实现及直接数值证据 | 边界 |
|---|---|---|
| 1a 高度读写、法线更新 | 网格 y 写入 h，每帧八次更新后写回；生产脚本调用法线和 bounds 更新；独立余弦本征模及 r 路径核对真实 Update | 数值适配器不执行法线、bounds 和渲染 |
| 1b 随机守恒水滴 | 随机列增加 r，向所有有效四邻列等量扣除；内点/边/角分别核对 4/3/2 邻居，浮点总量误差为 0 | 适配器使用 System.Random，不声称与 Unity 随机流一致 |
| 1c 波动与 Neumann 边界 | 原 100×100、rate=0.005、damping=0.996、八子步不变；缺失邻居取当前列；old_h 接收上一时刻 h | 增加明确记录的浮点舍入补偿，见下文 |
| 1d 双方块单向耦合 | 原 Cube、Block 分别位于 (0,0,0)、(-2.12,0,0)，单位盒；包围盒限定区域、向上射线获取底面；masked CG 和 gamma=0.004 压力修正 | 两盒合并一个 masked 系统；投影重叠采用最低底面一次；整池完全遮盖的奇异 Neumann 系统不在原场景范围 |
| bonus 双向耦合及旋转 | 虚拟压力积分得到力和力矩；重力、世界惯性、陀螺项、位置和归一化四元数积分；解析旋转盒和非均匀转动惯量核对 | 竖直压力近似，未物理标定，无水平流体阻力/方块碰撞/完整浸没模型 |
| 保存场景、脚本并打包 | 原包 33 个 tar 成员，仅 wave_motion.cs payload 替换；其余场景、脚本、材质、GUID 与原包逐字节相同 | 非 Unity 编辑器重新导出，无正式 SmartChair 提交 |

三个原 CG 方法 A_Times、Dot、Conjugate_Gradient 保持 token 等价，仍为 128 次上限与 `rk_norm<1e-10` 停止条件。每个子步清空 mask 外虚拟高度和全部 CG scratch 数组，避免移动后遗留搜索方向进入新区域的 Laplacian。接触列满足预测水面高于盒底；b=(predicted-low_h)/rate，解后缩减 vh*=gamma，再以 rate*Laplacian(vh) 修正水面。

旋转时在 collider 世界包围盒底下发出向上射线，只查询该 collider；每次查询前同步 Transform。[Unity Collider.Raycast API](https://docs.unity3d.com/2021.3/Documentation/ScriptReference/Collider.Raycast.html) 和 [Physics.SyncTransforms API](https://docs.unity3d.com/2021.3/Documentation/ScriptReference/Physics.SyncTransforms.html) 支持此调用方式；这些文档与解析适配器检查不能证明实际 PhysX 执行正确。原水面变换为单位变换，生产实现明确沿用这一前提。

双向开关 `twoWayCoupling` 默认 false，保持原拖动场景；打开后，对每格面积 0.01 用 gamma 缩减后的正 vh 产生向上力，并用接触点至质心的叉积累计力矩。自选质量均 0.2、子步 dt=0.004、力比例 1、线速度阻尼 0.999、角速度阻尼 0.99，讲义没有给出这些量的单位和标定。手动拖动的方块保持位姿并清零速度，另一个仍参与动力学。未添加 Unity Rigidbody，避免重复积分。

前三轮失败原样归档：

| 源码 / 运行 | 实际结果 | 后续处理 |
|---|---|---|
| 893657c / [49079098227](GAMES103-hw4-evidence/49079098227/numerical-summary.json) | 8/13；四条 CSV 均有 360 帧，但末态 JSON 序列化递归进入 Vector3.normalized；另有 2.0023435e-8 的修正误差略超 2e-8 门槛 | 序列化显式写 x/y/z；独立重算 CG 真残差并约束修正误差，同时保留 1e-7 绝对误差上限 |
| 3cc9ef3 / [49079281692](GAMES103-hw4-evidence/49079281692/numerical-summary.json) | 11/13；移动、双向总高度漂移分别 0.003140214、0.022982309，超原 0.002 自检上限 | 改用 double 中间差分与累加，原 float 存储、CG 和参数不变 |
| 4069e03 / [49079390052](GAMES103-hw4-evidence/49079390052/numerical-summary.json) | 10/13；静止、移动、双向漂移分别 0.009080015、0.006547368、0.038064958 | 仅增加中间精度仍不充分；按精确零频率恒等式补偿 float 量化误差，不放宽原水量门槛 |

两个 Neumann Laplacian 的全局和均为零，因此总高度 S 必须满足 `S_new=S+damping*(S-S_old)`。每子步先按原式计算并写 float，再均匀分配与该总量的舍入差，将二次量化余差放入绝对高度最小的列。该补偿不将总量强制设为零，也不消除真实非零平均速度；独立 256 子步非零模式检查的最大总量误差为 1.4865e-8、最大单列修正 5.3644e-7。完整轨迹另限制单列修正不超过 1e-5，记录实际最大值，而非用全局修正掩盖波动方程错误。该补偿是原连续代数恒等式的浮点保持扩展，原 starter 没有提供此逻辑。

最终 10 项机制检查包含完整原网格、守恒水滴、余弦模八步/old_h、CG 与独立 double 稠密消元、两种 45° 旋转底面、原双方块/重叠/清除旧压力、压力修正恒等式、力/力矩/旋转惯性/拖动、真实 r 分支，以及非零平均速度。CG oracle 使用两块不连通区域、包含池边界的 24 个未知数，最大解误差 5.5720e-7、最大真残差 2.0713e-6。旋转底面 226 列最大误差 2.3860e-7。原双方块首次接触共 231 列，修正误差 2.0023e-8，独立残差推导上界 2.1884e-8；不把递归 CG 残差误称为零。

另四组均使用原 10000 顶点、19602 三角形，运行 360 帧×8=2880 子步。原 old_h=0、原方块位置和尺寸不变；同一初始局部扰动，在第 81、161 帧执行 r 分支。移动模式按预定路径平移、旋转方块；双向模式由压力和重力更新双方块。相机/鼠标拖动组件只编译原代码，不执行其 Update。

| 完整轨迹 | 全程最低/最高水面 | 最大总高度漂移 | 最大单列舍入修正 | 最大相对真 CG 残差 |
|---|---:|---:|---:|---:|
| 自由波 | -0.403845 / 0.744298 | 7.5672e-7 | 3.0400e-8 | 0，无接触求解 |
| 原静止双方块 | -1.502897 / 0.979295 | 6.2550e-7 | 6.1002e-7 | 4.3828e-6 |
| 平移/旋转双方块 | -1.461109 / 1.021103 | 4.3061e-7 | 6.4578e-7 | 3.8484e-6 |
| 双向 bonus | -3.725129 / 1.680310 | 1.8161e-6 | 2.7338e-6 | 4.8384e-6 |

总高度乘网格面积 0.01 才是体积变化，不能将本表直接称为体积误差。CG 残差与接触指标在每帧最后子步重算，未声称穷尽全部 2880 子步残差。非自由组双方块都在 360 帧被检测到接触；双向最大速度 2.91589、最大角速度 0.23130，末帧 Cube y=-1.274709、Block y=-1.732877。**双向过程存在较大下沉和瞬态波幅，不能据有限值与小残差声称浮力精度、任意负载稳定或真实引擎视觉效果合格。** 未改变质量/预算来挑选更好看的结果。

![原始远程 CSV 指标](GAMES103-hw4-evidence/49088136222/trajectories.png)

![末态高度场与投影盒轮廓，非Unity截图](GAMES103-hw4-evidence/49088136222/final-heights.png)

最终完整 artifact `16665138477` 为 330083 bytes，SHA256 `e844b7953b5c072df44a2c98dce1ab58e29abdaa7aa615af6a6df5d0ce8edb3f`，匹配 API digest，全部 ZIP CRC 通过。远程生成 Unity 包为 31234 bytes，SHA256 `f58d45342955c90ac2a4577ea9da7158ecddc76f26270b1bc9532445a86b90d7`；原包 SHA256 `7612a0f9ffed0c0ef582754bdb2651f7496cc72f1becf8a6b4e6ab5de02e6f73`，原 PDF SHA256 `fe7e8f510e3aab9f694a216b0985b93dbb9a4078a2b2c13cb5a0713f46b6f185`。编译输入波动脚本 SHA256 `92ab39a0631e7fccd7dc4a15f16c1a772e7d65cfa34e1d5e6ec56aeb2c2d4c7c`，同时核对最终 Git blob 与实际包 payload。

同一最终 SHA 的 HW1 [49088136073](https://github.com/edidada/games103-official/actions/runs/49088136073)、HW2 [49088177928](https://github.com/edidada/games103-official/actions/runs/49088177928)、HW3 [49088183378](https://github.com/edidada/games103-official/actions/runs/49088183378) 分别 9/12/13 项成功；三个完整工件均已核验 API SHA256 和 CRC。见[最终回归清单](GAMES103-hw4-evidence/final-regressions.json)。HW1 的离散穿透、HW2 的较大应变、各实验引擎验收限制继续保留。

[完整数值摘要](GAMES103-hw4-evidence/49088136222/numerical-summary.json)、[原资源保持核验](GAMES103-hw4-evidence/49088136222/package-verification.json)、[下载核验](GAMES103-hw4-evidence/49088136222/download-verification.json)、[实际运行](GAMES103-hw4-evidence/49088136222/run.json)、四份 CSV、末态高度/位姿、两张已目视检查的图和 [Unity 包](GAMES103-hw4-evidence/49088136222/self-study-lab4.unitypackage) 随报告归档。三轮失败的原日志、CSV、摘要及下载核验也保留。编译和模拟全部在 GitHub Actions，本地只做原文件/哈希/打包检查及从实际数据绘图。真实 Unity 导入、鼠标拖动、r 输入、bonus 开关与视觉检查仍待执行；正式评分和提交未做。
