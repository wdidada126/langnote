# GAMES101 HW1：旋转与透视投影

从官方发行包导入提交 `9d8f389aaab7217ac7cc78aec3409576b984f279` 建立独立分支 `edidada/hw1`，工作树 `D:/develops/git/github/cpp/games101-hw1`。最终提交 `55f179bb75e01f1893046ae7fea8a2b815633520` 的 [Actions 44119375267](https://github.com/edidada/games101-official-starters/actions/runs/44119375267) completed/success。本地只编辑、读取官方 PDF、检查静态文件与 Git、查看下载截图；所有编译与运行均在 Actions。没有新增 Python 源文件。

## 官方范围与实现

依据仓库 `hw1/Assignment1.pdf` 第 2、6 页（已渲染检查），要求模型绕 Z 旋转、透视投影、现有线框三角形与 A/D 或命令行旋转；提高题为绕通过原点的任意轴旋转；交付包括全部程序文件、CMakeLists.txt、说明提高题状态的 README 及源码 ZIP。官方包来源为 [Assignment1.zip](https://games-cn.org/wp-content/uploads/2020/02/Assignment1.zip)，既有来源台账保存了发行包 SHA256。

`get_rotation` 采用归一化轴的 Rodrigues 公式，角度按度数并对 360 取余，拒绝零轴和非有限输入；绕 Z 的模型矩阵复用此函数。透视矩阵使用列向量、相机朝 -Z、正 near/far 距离，x/y 缩放由垂直 fov 和宽高比决定，齐次 w=-z，近/远平面映射 NDC -1/+1。验证透视参数的有限性和有效区间。

命令行支持 `Rasterizer -r 20` 默认 output.png 与显式路径；拒绝非法选项、非有限角度与尾随字符。保持 A 增加 10 度、D 减少 10 度、Esc 退出。额外修正 starter 的 framebuffer 行索引从 height-y 改为 height-1-y，避免 y=0 越过最后一行；这是对已有 rasterizer.cpp 的明确修复，不能描述成只改矩阵模板。

## 运行证据

普通 Release 与 ASan/UBSan 各检查 200 组任意轴旋转，包括正交性、行列式、轴不变、逆旋转、轴缩放不变、周期性以及独立几何分解得到的点坐标；48 组 fov/aspect/near/far 组合检查视锥角点和近远深度；8 种无效输入及模型/视图、上下行像素索引通过。Release 测试显式保留断言。OpenCV 链接运行关闭 leak detection，地址/未定义行为检查启用。

两构建分别渲染 0/10/20/90/-30/180/360 度，共 14 张 700×700 图。独立脚本直接按三角顶点、旋转三角函数和透视尺度计算屏幕坐标，要求每个白像素到三条解析边的最小距离小于 2.1 像素，三顶点附近都有像素，图像仅为黑白且非空；0 与 360 度图像逐像素相同。默认输出与显式 20 度路径结果相同，7 种非法 CLI 返回非零。

Xvfb 中实际启动窗口并发送 A/D/Esc，保存初始、A 后、D 后截图，分别与命令行 0/10/0 度图像匹配。误差 0、1.684e-7、0，Esc 退出码 0；窗口日志非空且 stderr 为空。已查看 A 后截图，线框三角形可见。该过程是远端自动键盘交互，不称本地人工操作。

[源码包](GAMES101-HW1-evidence/edidada_Homework1.zip) 包含完整 C++、头文件、CMake 与 README。默认关闭仓库专用测试目标，因此脱离仓库 ci 也能构建；Actions 实际解压到临时目录、独立配置/编译并渲染 20 度，输出与原构建逐像素一致。包按 GitHub 用户名命名，正式个人提交可改真实姓名。

首轮 c17849a/run44118863295 因新增函数测试对象未获得 OpenCV include 路径而编译失败，正式程序当时可构建；035a53d 补齐该目标路径。最终成功提交还包含独立源码包验证，不能以中间状态代替最终结论。

原始截图、图像、JSON、日志和 ZIP 在 [evidence](GAMES101-HW1-evidence)，逐文件 SHA256 在 [results](GAMES101-HW1-results.json)。归档目录禁用文本转换，逐个校验磁盘与提交 Git 对象字节。

## 边界及后续

未提交历史 SmartChair 平台，未取得课程评分；实现对应固定三角形线框作业，不宣称通用裁剪、填充或深度测试完成。GUI 验证是正常构建，sanitizer 覆盖矩阵/帧缓冲边界及命令行渲染。HW2/4–8 仍待实现，HW3 官方历史直链仍需修复来源；M5 稀疏空间比例及其他课程继续追账。Ruby/Java 继续跳过，全课程目标保持。
