# GAMES101 HW4：递归 Bézier 曲线与距离反走样

独立分支 `edidada/hw4` 从官方 starter 导入提交 `9d8f389aaab7217ac7cc78aec3409576b984f279` 建立，工作树 `D:/develops/git/github/cpp/games101-hw4`。最终提交 `ead45b1d2b04828c3bc5c7bc65d3c0995cd89c1b` 的 [Actions 44203410141](https://github.com/edidada/games101-official-starters/actions/runs/44203410141) completed/success，远端 HEAD 一致。所有编译、数值测试、渲染与鼠标操作在 Actions；本地仅编辑、PDF 提取/渲染检查、静态检查、Git 和查看下载图像，无新增 Python 源文件。

## 官方要求与实现

`hw4/assignment4.pdf` 要求递归 de Casteljau、绿色曲线，以及用邻近像素到曲线采样点的距离考虑颜色的反走样提高题。交付目录首层必须有全部代码/CMake/README，结果图放 images/，删除 build、.vscode 和 PDF。[官方更正公告](https://games-cn.org/forums/topic/graphics-intro-hw4-rectify/) 明确将整数点改成 Point2f，反走样方法不做硬性限制；现有官方 starter 已是 Point2f。

`recursive_bezier` 在相邻点间按 t 线性插值，递归到单点；支持任意非空有限控制点序列，拒绝非有限或越界 t。`bezier` 使用 0…1000 整数步生成 t，包含两个端点，结果写绿色通道；范围检查在索引转换之前完成。原 naive Bernstein 版本保留为红色参考，也修正为包含端点并检查绘图范围。

提高题 `bezier_aa` 用 4001 个 t 采样，对邻近像素中心的欧氏距离应用 max(0,1-distance) 强度，使用最大值而非反复相加，避免采样密度将颜色累加过亮；保持窗口外邻居安全。它是距离加权采样绘制，不声称解析覆盖率或最优滤波。

默认鼠标左键选四个控制点，调用绿色递归曲线，保存 my_bezier_curve.png；--aa 使用反走样。额外 --render 提供确定性的 green/aa/compare/naive 图像生成，compare 同时画红绿曲线用于黄色重合检查。

## 最终验证

普通与 ASan/UBSan 两构建，各对 1–9 个控制点的九组控制多边形、101 个参数取样，共 909 个点，使用独立 Bernstein 公式检查递归结果；同时检查控制点倒序与 t 反转、精确端点、空序列/越界 t、单点距离权重及屏幕边界。Release 测试显式保留断言。OpenCV 链接运行关闭 leak detection，地址/未定义行为检查启用，不能称泄漏检查通过。

两构建分别生成普通绿色、红绿对照和反走样三图，共六张，跨构建逐像素相同。示例纯绿色像素 854，反走样部分强度绿色像素 1838，红绿像素重合比例 1.0。已查看最终反走样图像，曲线和控制点可见。

Xvfb 中启动真实窗口，识别最大的黑色连通画布并换算窗口坐标，使用 xdotool 实际点击 (80,550)、(180,80)、(500,120)、(620,550)，鼠标日志四次且位置完全匹配；保存图像与同控制点 CLI 绿色图逐像素相同，按键后退出 0。GUI 过程使用正常构建，数值/CLI 图像使用两构建。

[源码 ZIP](GAMES101-HW4-evidence/final/edidada_Homework4.zip) 包含首层 CMake/main.cpp/README 和 images/ 下三种结果，排除 build、.vscode、PDF。Actions 实际解压到临时独立目录，重新配置编译，反走样输出逐像素复现。按 GitHub 用户名命名，个人提交可改真实姓名；未提交 SmartChair，未取得课程评分。

## 失败记录与依赖修复

首轮 `2ff88c6`/run44201035239 的两构建数值/渲染已通过，失败在画布定位：把 Qt 工具栏的黑色文字纳入画布外接范围。改成最大黑色连通区域，不能通过忽略鼠标检查解决。

后续 `0b1e2cc`/run44201098856 在安装依赖阶段持续约 15 分钟后 cancelled，尚未开始代码验证。下载日志显示 us-east-2.ec2.archive.ubuntu.com 区域镜像多个约 1MB 包耗时十几秒。最终安装脚本改用 Ubuntu 主镜像，设置网络超时/重试并关闭不必要推荐项，显式安装 xauth；相同完整验证在最终轮 1分14秒完成。这是两轮实际观测，不能泛化为镜像速度保证。

[证据目录](GAMES101-HW4-evidence) 同时保存首轮失败工件、取消轮完整 gh 日志及最终工件；[结果与逐文件 SHA256](GAMES101-HW4-results.json) 保存映射。目录禁用 Git 文本转换，提交后逐一验证磁盘及 Git 对象原始字节。

## 剩余工作

HW3 更正版官方清华 403/SmartChair 500 的来源缺口仍在；HW5 已另分支通过并归档，下一步 HW6 包围盒/BVH 与 SAH 提高题。其他课程及 M5 稀疏空间缺口继续追踪，Ruby/Java 跳过，全课程目标未完成，并行日期笔记保留。
