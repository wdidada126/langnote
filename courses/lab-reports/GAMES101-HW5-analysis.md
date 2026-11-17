# GAMES101 HW5：主光线与三角形求交

独立分支 `edidada/hw5` 从官方 starter 导入提交 `9d8f389aaab7217ac7cc78aec3409576b984f279` 建立，工作树 `D:/develops/git/github/cpp/games101-hw5`。最终 `44e9b785fe113c327d846a26ef59546140bf7231` 的 [Actions 44202497356](https://github.com/edidada/games101-official-starters/actions/runs/44202497356) completed/success。本地不编译或运行实验，只编辑、静态检查、Git 与查看下载图像；无新增 Python 源文件。

## 范围与实现

官方 `hw5/assignment5.pdf` 要求在 Renderer.cpp 为每个像素生成并归一化主光线，以及在 Triangle.hpp 用 Möller–Trumbore 算法返回 tnear/u/v；原场景应显示两个球体和三角形棋盘地面。交付要求完整代码/CMake/README 和 images/ 图片，源码包排除 build、.vscode、PDF。官方包来源为 [Assignment5.zip](https://games-cn.org/wp-content/uploads/2020/03/Assignment5.zip)，发行包 SHA256 由既有来源台账保存。

主光线经过像素中心，x 按 aspect×tan(fov/2) 缩放，屏幕向下的 y 翻转，相机原点朝 -Z，并归一化。抽成 primary_ray 函数供 Render 和独立检查使用。三角形求交使用双面 Möller–Trumbore，double 中间运算降低 float 行列式误差；相对阈值拒绝近平行，检查重心坐标及非负 t，拒绝退化、三角形外部和负向交点，输出可表示为 float 后才写入。失败调用不改输出。函数接受 t=0，场景沿用官方 epsilon 偏移处理自交。

补齐 Triangle.hpp 的直接 memory 依赖，使其能独立被包含；PPM 颜色转换明确使用 unsigned char，避免从 float 转到有符号 char 的范围问题。沿用官方球体、材质、反射折射、照明和递归结构。

## 验证

两种构建各用 1000 组构造三角形，指定内部重心点、从两侧发射已知距离的射线，检查 t 和重心坐标，翻转绕序后 u/v 对应交换，并拒绝背向和三角形外的交点；另检查规范平行、零方向、退化、顶点命中和失败输出不变。81 条不同分辨率/位置相机光线验证单位长度、-Z 朝向以及独立双精度像平面公式。

默认官方场景实际渲染 1280×960，正常及 ASan/UBSan 完整 PPM 字节相同，非背景像素均为 116142。三个诊断位置分别位于可见左球体、右球体和地面，RGB 为 (32,38,43)、(12,21,26)、(75,21,2)，与背景不同。已查看完整图像，确认两个球体及棋盘地面可见。图像验证是有限场景和数值对照，不替代任意光照场景的正确性证明。

正常程序继承 starter 的 UBSan 编译选项，附加构建开启 ASan/UBSan；正常数值测试目标没有额外 sanitizer。不能将两个构建描述为所有程序都完全无 instrumentation 的性能对照，本次没有性能结论。

[交付 ZIP](GAMES101-HW5-evidence/edidada_Homework5.zip) 包含全部源码、CMake、README 和 images/result.png；实际解压到独立目录重新构建、运行，完整 PPM 与验收版本字节相同。未提交 SmartChair，也未取得课程评分。

## 迭代与证据

首轮 968d1d0/run44202213846 暴露 Triangle.hpp 间接依赖 memory，正式程序当时可编译，独立测试目标失败；4aaa090 加入直接 include。新增 miss 测试另将循环内部变量名误用到外部，1d683f3/run44202390790 编译失败，44e9b78 修正作用域；早期编译失败不算运行通过。最终完整验证如上。

[原始证据](GAMES101-HW5-evidence) 和 [结果/SHA256](GAMES101-HW5-results.json) 已归档，目录禁止文本转换；磁盘和提交 Git 对象逐个核对原始字节。没有实现 BVH/通用场景导入，不能称生产渲染器。HW4 最终 CI 仍单独跟踪，HW3 官方更正版下载仍不可用，HW6–8 继续；Ruby/Java 跳过，全课程目标保持。
