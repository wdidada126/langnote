# GAMES101 HW8：绳子模拟验证

最终独立分支 `edidada/hw8`，提交 `d1837242a31930afdd7b9d3c47aa248ad17e9df0`。[最终 Actions](https://github.com/edidada/games101-official-starters/actions/runs/44320503953) completed/success；本地仅编辑、静态检查与工件查看，编译和运行全部在远程完成。

## 题目与实现

以已导入的官方 `hw8/assignment8.pdf` 为要求：均匀节点与相邻弹簧、固定节点、Hooke 力、显式及半隐式 Euler、位置 Verlet 和默认 0.00005 阻尼。另实现 1.3 节描述的长度约束投影；等质量活动节点各修正一半，固定节点不移动。默认 16 节点，蓝线半隐式、绿线 Verlet，1/2 切换 Euler，C 切换约束，+/- 改子步，Space 暂停、N 单步。每显示帧推进一个模拟时间单位，沿用框架约定，不能视为真实秒同步。

完整实现和 README 位于实验仓库 hw8；新增无 GUI 数值目标和现代 CMake，修复原键盘回调名称、整数步长风险及 Viewer/字体资源释放。拥有型 Rope 释放节点与弹簧，借用型保留外部所有权。未新增 Python 源文件。

## 独立数值检查

普通及 ASan/UBSan/LeakSanitizer 两构建均通过，保留泄漏检测。覆盖 2/3/16/64 节点、六类无效构造、借用生命周期、一步解析公式、Hooke 方向与质量、动量、阻尼、固定点与力清零及重合节点。

对独立解析谐振子，64/128/256/512 步：显式位置误差从 0.00251857 降至 0.000323891，半隐式从 0.00285660 降至 0.000355426，位置 Verlet 从 1.50324e-5 降至 2.31699e-7。步长减半分别约 2/2/4 倍收敛，Verlet 全局位置精度为二阶，不沿用讲义“四阶”的表述。

同初始能量 0.08、100 步 dt=0.05，终点能量显式 0.216385、半隐式 0.0764503、Verlet 0.0764193；这是指定终点观测，不是所有时间的稳定性证明。默认 Verlet 阻尼 50000 步后能量 0.00651421。8 节点长度约束 10000 步、每步 64 轮投影，最大长度误差 5.66981e-6，固定点保持。

四种方法、16 节点、0/1/2/4/8/15 时间的 384 行 CSV 在普通与 sanitizer 构建完全字节一致。下图使用相同坐标轴；Verlet 与 Euler 默认阻尼公式不同，不能将轨迹差全部归因于积分器。

![四方法轨迹](GAMES101-HW8-evidence/final/hw8-evidence/rope-comparison.png)

## 真实窗口与交付包

Xvfb/Mesa 中实际启动窗口，发送 1、2、C、=、-、N、Escape，检查日志、32→64→32 子步、模式切换与进程退出 0。960×640 初始图蓝/绿绳像素 1788/1901，切换图 1832/1890；已人工查看两图，绳子可见且不同。

![初始窗口](GAMES101-HW8-evidence/final/hw8-evidence/gui-initial.png)

![约束切换与单步](GAMES101-HW8-evidence/final/hw8-evidence/gui-constraints.png)

源码 ZIP 包含根目录 README/CMake、源码、依赖及 images，排除 PDF/build/.vscode。远程解压到新目录独立完整编译 GUI/数值目标，重复数值测试与 CSV 完全复现，再执行真实窗口按键及正常退出。本地另对 ZIP 内可对应提交的文件逐项比较 Git blob，数量见 results.json。

## 首轮故障与边界

[首轮 run44320098783](https://github.com/edidada/games101-official-starters/actions/runs/44320098783) 数值和窗口模式检查通过，但 xdotool 向收到 Escape 后已销毁的窗口发送松键，产生 BadWindow。最终脚本先向目标按下 Escape，等待正常退出，再全局松键；未屏蔽程序退出错误。首轮和最终原始日志、截图、CSV、ZIP 及 SHA256 均保存，清单见 [results.json](GAMES101-HW8-results.json)。

未提交 SmartChair 或取得评分；没有私有测试、碰撞、自碰撞或复杂布料验证。GUI 正常构建，sanitizer 覆盖数值目标，不声称 GUI sanitizer 或 TSan 通过。HW3 更正版来源仍有缺口，全课程目标未完成，Ruby/Java 继续跳过。langnote 总课程 CI 此前因账户付款/支出上限未分配 runner，不能用独立实验绿灯代替总课程构建。
