# GAMES202 HW3：屏幕空间光线追踪核心范围验证

最终独立分支 `edidada/hw3`，提交 `93647ce2b07fddb455697788ea13a2ccb472bc11`。[最终run44524999295](https://github.com/edidada/games202-official-starters/actions/runs/44524999295) completed/success，远端HEAD一致。本地仅编辑、语法/Git与工件分析，shader编译/实验运行均在远程Actions。

## 官方范围与实现

依据官方assignment3.pdf完成直接漫反射光照、屏幕空间求交和单次间接反弹（两处BSDF），三官方场景cube1/cube2/cave均有直接、合成、间接及镜面调试模式。EvalDiffuse返回线性albedo/pi并检查入射/出射半球；直接项再乘cos和shadow可见性。16条cosine半球样本计算接收cos/pdf、命中点直接光与接收BSDF，随机种子固定为像素hash以复现帧。

SSR在世界空间每步0.1、最多128步，clip.w为视深度，与GBuffer比较；候选处二分8次，拒绝视锥外、空深度、近自交、远离射线和背面点。正常起点偏移0.01，厚度0.15、近自交距离0.08、候选射线距离0.18。这是固定参数近似，不是精确几何求交。

模型采用glTF世界变换，检查浮点GBuffer支持，跳过未使用顶点属性，shader请求缓存/失败显式报错。阴影写入与比较使用0..1深度，空纹素清为1，视锥外可见；修正原乘100深度与清屏范围不一致。依赖安装曾503，改用匹配Playwright1.56.0的官方预装浏览器容器；Git归属例外仅限定读取当前提交的单次命令。

## 独立真实shader检查

生产RayMarch直接针对人工浮点平面GBuffer执行：两个射线命中解析z=-4平面，编码/纹素量化后距离解析位置<0.16；平行、朝相机、平面后方向及空深度四种情况均不命中。参考为独立射线平面方程，未用RayMarch自身生成参考。

五组直接光检查覆盖可见性0/0.25/1、入射背面和出射背面，实际生产EvalDiffuse/DirectAt输出对照独立albedo^2.2/pi×radiance×visibility，各RGB误差≤2，背面/完全遮挡均0。

## 三场景与源码包

Chromium141/SwiftShader，320×240，cube1/cube2各2子网格、cave12子网格，全部shadow/GBuffer/SSR资源完成后渲染。间接有色通道10020/18802/76305；合成图比直接图增加>2的通道9048/7544/69569，浏览器错误为空。已查看最终两cube合成、cave直接/合成与镜面调试，间接产生可见填充；cave仍明显噪声和高光裁切，不能声称接近无噪声参考或生产质量。

![cube1合成](GAMES202-HW3-evidence/final/hw3-evidence/cube1-combined.png)

![cube2合成](GAMES202-HW3-evidence/final/hw3-evidence/cube2-combined.png)

![cave直接](GAMES202-HW3-evidence/final/hw3-evidence/cave-direct.png)

![cave合成](GAMES202-HW3-evidence/final/hw3-evidence/cave-combined.png)

源码ZIP包含根README、src/index和12张images，排除lib/assets/PDF。独立解压后只恢复官方lib/assets，三个场景四模式的12个完整RGBA帧逐字节复现；本地12张PNG与原RGBA上下翻转后完全一致，包内35个源码文件匹配最终Git blob。原始日志、RGBA、PNG、ZIP和SHA256见 [results.json](GAMES202-HW3-results.json)。

## 边界

公开作业核心范围通过，未做Mipmap/Hi-Z bonus，未提交SmartChair/取得评分。屏外、背后和被遮挡几何不在GBuffer中，固定步长/厚度会漏薄物体或穿越不连续处；法线偏移与自交阈值需适配场景。16样本、无时间积累/降噪，未做正式Monte Carlo收敛证明，输出clamp有饱和。仅软件GPU/320×240测试，不声称实体GPU覆盖、较高分辨率或实时性能。HW4/HW5及其他课程继续，Ruby/Java跳过，全目标未完成。

## 历史状态（以下待验结论已由最终结果取代）

# GAMES202 HW3：屏幕空间光线追踪（最终验证中）

官方assignment3.pdf要求直接光照、屏幕空间求交、两次反射的间接光照，三场景直接/间接截图及README源码包；Mipmap优化为bonus。独立工作树D:/develops/git/github/js/games202-hw3，从官方main127ee79建立edidada/hw3，尚未验收。

## 已实现

Diffuse=线性albedo/pi并检查入射/出射半球，直接光乘cos与GBuffer shadow。SSR按世界单位0.1步进、最多128步，投影视锥/空深度判断、接近表面后8轮二分，排除近自交/深度不连续及背面候选；固定厚度0.15和距离0.18是近似，可能漏薄物体或接受错误表面。16条cosine半球采样估计一次间接反弹，包含接收cos/pdf与命中处直接光。直接/合成/间接/镜面调试模式，种子按像素确定，未实现Mipmap bonus。

三场景按URL选择cube1/cube2/cave并匹配官方相机与光源，应用GLTF完整父级世界变换，浮点GBuffer能力/完整性显式检查、shader缓存fetch，跳过未使用顶点属性。阴影深度归一化、空纹素清为1、光源视锥外可见，避免原始清0被当作遮挡；normal basis输入归一化。

## 已取得证据与待验事项

首轮e2076d6/run44523603590 completed/success，320×240三场景分别2/2/12网格，直接光亮通道94264/100422/22209，间接亮通道6015/7885/30342，合成相对直接增加5685/4864/29219通道，浏览器错误为空。图片已查看：cube镜面图可见屏幕空间命中；cave首轮明暗/4采样噪声明显，故不能用该绿灯验收后续版本。

新增生产RayMarch的人工平面oracle：两解析交点与平行/向相机/起点在表面后方/空深度等未命中，返回位置考虑浮点纹理和8位读回误差。da250a6/run44523759912仍需看终态。最新79c77c53960f8d70cf242961d04368a3c1c8fa20/run44524376781包含16采样与归一化阴影修复，当前in_progress；继续跟进同一run，读取失败/查看最终三场景图。

后续仍需直接光解析对照、独立SSR oracle真实通过、线性间接光累积/收敛与漏光边界检查、正式分辨率图和源码包独立还原复现。所有构建/shader与浏览器只在Actions，本地仅源码/语法/Git、PDF读取渲染及工件分析；无新增Python源文件。未提交SmartChair/私有评分，屏幕外/遮挡后几何不可见是SSR固有限制，不声称生产GI或实体GPU性能。
