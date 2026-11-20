# GAMES202 HW5：核心、À-Trous 与源码包合成验证

最新提交 `bbf05afaf156a5b6891f9757da83862178e7644e`，分支 `edidada/hw5`；[Actions 44644477868](https://github.com/edidada/games202-official-starters/actions/runs/44644477868) completed/success。核心与加速实现已通过下列合成范围检查；官方 box/pink-room 及其正式视频仍待，因此没有整项验收。下面旧版本的待验记录由本节取代。

- 双边滤波四项核独立长双精度对照；常量、反向法线和平行面边缘检查。7×7总体方差钳制、EMA与无效历史回退通过。
- 重投影除平移外，手算旋转/缩放/齐次除法和零分母拒绝通过；12帧移动对象逐帧确认历史保留及11次新显露背景ID拒绝，两种算法均检查。
- À-Trous采用5层步长1/2/4/8/16的5×5 B3-spline核，保留原始几何指导、逐层颜色权重。单层冲激响应36/256与24/256、两层膨胀冲激121/4096、常量/边缘/层数边界通过。参考[HPG2010原论文](https://doi.org/10.2312/EGGH/HPG10/067-075)，位置/法线边缘度量沿用题目，不声称逐式复刻论文全部配置。
- 普通与ASan/UBSan/leak完整图像、数值和EXR输出一致；双边/À-Trous两帧CLI实际运行通过。四组合成序列各12帧，数据见下表。
- ZIP排除build/examples/PDF和第三方ext，包含17个自有源码/测试/说明文件及3段明确命名synthetic的视频；17文件与Git blob完全一致。新目录恢复同starter依赖，原生重建后完整PPM、metrics、两模式EXR均精确复现，且OMP1与原OMP2输出一致。

| 合成序列 | 原始MSE | 空域MSE | 时域MSE |
| --- | ---: | ---: | ---: |
| 双边静态 | 0.0301726 | 0.00182593 | 0.000435449 |
| 双边移动 | 0.0300475 | 0.00155551 | 0.000440410 |
| À-Trous静态 | 0.0301726 | 0.000570433 | 0.000141712 |
| À-Trous移动 | 0.0300475 | 0.0000526163 | 0.0000521388 |

固定128×80常量合成帧、OMP2、五次中位数：双边91.4492ms，À-Trous8.74506ms，约10.4572倍。两种核的空间支撑不同；此测量不能外推复杂场景或实体GPU实时性能。

![移动合成序列](GAMES202-HW5-evidence/wavelet-package/hw5-evidence/moving-comparison.png)

最终图已查看：边缘保留，噪声明显降低，À-Trous仍可见轻微格纹；不能据常色合成块证明复杂材质和运动质量。按题目只用屏幕范围/ID拒绝历史，同ID自身遮挡等限制仍在。官方数据下载缺口、正式场景视频和最终提交包保持待办；当前ZIP只证明已有合成范围可复现。所有编译/实验均在Actions，本地仅静态处理与工件分析。

## 历史记录

# GAMES202 HW5：实时光追降噪（实现与验证中）

官方 assignment.pdf 要求联合双边滤波、对象/相机重投影、7×7 邻域方差钳制及指数时间累积；额外 À-Trous bonus 尚未实现。独立工作树 D:/develops/git/github/js/games202-hw5，从 main127ee79 建立 edidada/hw5。

当前 b6e5a3eb4405b12e56d8bbc26d4633abc5367ae5，Actions https://github.com/edidada/games202-official-starters/actions/runs/44643518275 completed/success；已通过下面的合成和I/O验证，但官方场景仍待，不声明整项验收。

滤波实现完整位置/颜色/法线夹角/平面四项核，半径16；法线 acos 钳制修复为[-1,1]。重投影预计算 previousWorldToScreen * previousObject * inverse(currentObject)，不重复相机变换；floor 像素单元取样，越界、背景、ID不匹配及不可用历史拒绝。7×7 两遍总体方差避免近常量HDR相消，再钳制与EMA；尺寸改变重置历史。

框架 TinyEXR malloc/delete[] 配对错误修复为 free；加载失败先返回，避免使用未初始化尺寸。CLI 支持输入/输出目录及帧数，自动创建输出目录，检测矩阵文件计数和截断。

本轮远端已通过：独立长双精度滤波核、常量/反向法线/平行面、运动对象与相机、边界/ID、总体方差/EMA/无效回退、尺寸变化及非法帧；12帧合成边缘噪声MSE，EXR读写及两帧CLI；普通与ASan/UBSan/leak完整输出比较和视频。

[官方发布公告](https://games-cn.org/forums/topic/zuoye5fabugonggao/) 给出独立数据包 [examples.zip 百度网盘](https://pan.baidu.com/s/1HojLh4-edPqUS07R3qAdPg)，提取码7h3z。2026-11-20公开提取码验证成功，可见 examples.zip 1409342270字节；未登录状态普通下载API errno2，尚未获取。不能把合成序列称为官方box/pink-room。两官方序列、结果视频、提交包复现与bonus仍待，不标全作业完成。

本地未编译或运行实验，仅静态编辑和数据源读取；Ruby/Java跳过，总目标继续。

## 本轮工件复核

12帧合成序列MSE：原始0.0301726，单帧0.00182593，时域0.000435449。普通/ASan-UBSan-leak完整序列及EXR输出一致；两帧实际CLI运行通过。已查看最后一帧，边界保留、噪声降低；此固定双法线边缘不能证明官方复杂运动场景的视觉效果。原始日志/PPM/EXR/视频和SHA256见results.json。

![合成序列对照](GAMES202-HW5-evidence/first-core/hw5-evidence/synthetic-comparison.png)
