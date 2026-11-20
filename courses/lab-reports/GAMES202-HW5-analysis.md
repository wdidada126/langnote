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
