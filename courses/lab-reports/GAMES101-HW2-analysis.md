# GAMES101 HW2：三角形光栅化、Z-buffer 与超采样

独立分支 `edidada/hw2` 从官方发行包导入提交 `9d8f389aaab7217ac7cc78aec3409576b984f279` 建立，工作树 `D:/develops/git/github/cpp/games101-hw2`。最终提交 `7e23ab285c7cfbd9093567a3feb6638059300167` 的 [Actions 44200180972](https://github.com/edidada/games101-official-starters/actions/runs/44200180972) completed/success，远端分支 HEAD 一致。本地未编译或运行光栅器，仅编辑、读取官方 PDF、静态检查、Git 和查看下载图像；无新增 Python 源文件。

## 题目和实现

官方 `hw2/Assignment2.pdf` 第 2–4 页要求 bounding box 内像素中心覆盖、插值深度与 z-buffer；模型保持单位矩阵，投影沿用 HW1。提高题要求 2×2 supersampling，每样本独立深度，避免合成黑边；提交完整程序/CMake、结果图、README 和 ZIP。PDF 已提取并渲染核对。发行包来源 [Assignment2.zip](https://games-cn.org/wp-content/uploads/2020/03/Assignment2.zip) 的版本和 SHA256 由既有课程台账保留。

`insideTriangle` 使用有向边，先按三角形绕序归一化方向，再以半开边界规则分配共享边，避免两个三角形同时拥有或同时遗漏同一个边界样本；退化面积直接跳过。bounding box 裁切到视口后扫描，单采样用 (.5,.5)。投影后的屏幕深度按重心坐标线性插值，越小越近，只有通过深度测试才更新颜色和深度。

提高题用 (.25,.25)、(.75,.25)、(.25,.75)、(.75,.75)，每个样本各有深度与颜色，最终像素平均四个样本；跨三角形和 draw 调用保留样本状态，不把一次覆盖的像素均值重新当成所有样本颜色。clear 同时维护对应的样本缓存。已有帧缓冲下标采用 height-1-y，写入时检查屏幕范围和有限性。构造时初始化矩阵及清空缓冲。视口外 bounding box 安全裁切，但没有实现跨近面通用齐次裁剪，clip w 非正或非有限的三角形跳过。

命令行 `Rasterizer single.png` 与 `Rasterizer ssaa.png --ssaa` 输出结果；无文件名时窗口显示，Esc 退出。模型按题目不做旋转。

## 远端验证

普通及 ASan/UBSan 两构建，分别使用 1 和 4 样本，测试 12 个场景，共 48 组：单三角形/反绕序、遮挡/逆绘制顺序、变化深度的相交三角形/逆序、组成同色正方形的两个共享边三角形/逆序、部分越界、全部越界、退化与细长三角形。

独立 oracle 用射线交叉判定覆盖，用三个顶点拟合深度平面，不调用被测 insideTriangle 或重心函数。精确边界样本由共享边正方形专门验证，正方形内部不得有黑缝。比较每样本最近表面及平均颜色，检查两种绕序、绘制顺序及两构建的结果一致，并检查四采样确实出现部分覆盖颜色。原始 64×64 float 帧缓冲和 PNG 均保留。

官方两个 hard-coded 三角形另按原始三维点、相机位置、45° fov 独立计算 700×700 屏幕几何；普通/ASan/UBSan × 单/四采样四张图，各 490000 像素对照，最大通道误差均为 0。已查看四采样结果图，近处浅绿三角形正确遮挡浅蓝三角形。OpenCV 链接运行关闭 leak detection，地址/未定义行为检查仍启用；不能把此结果称为泄漏检查通过。

[交付源码包](GAMES101-HW2-evidence/edidada_Homework2.zip) 包含全部源码、头文件、CMake、README、single.png 和 ssaa.png。仓库测试目标默认关闭；Actions 实际解压到独立临时目录、重新配置/构建并渲染两模式，逐像素复现原图。包以 GitHub 用户名命名，正式个人提交可改真实姓名。未提交 SmartChair，未获得课程评分。

[原始证据](GAMES101-HW2-evidence) 和 [结果及逐文件 SHA256](GAMES101-HW2-results.json) 已归档，目录禁止 Git 文本转换。提交后逐一比较磁盘与 Git 对象的原始字节。成功 CI 只支持上述公开范围，不代表生产级通用渲染器。

## 后续

HW3 官方历史 starter 来源仍需处理，HW4–8 待实现；其他课程和 M5 稀疏空间比例缺口保持。全课程目标未完成，Ruby/Java 继续跳过，并行日期笔记未改。
