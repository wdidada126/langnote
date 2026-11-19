# GAMES202 HW2：PRT 核心范围验证

最终独立分支 `edidada/hw2`，提交 `5cfe67c7c74456acd7bf8410d7b7909f52b20e1b`。[最终 run44430323682](https://github.com/edidada/games202-official-starters/actions/runs/44430323682) completed/success，远端HEAD一致。本地仅编辑、语法/Git及下载工件分析，构建和实验运行均在Actions。

## 官方要求与实现

依据官方assignment2.pdf，完成cubemap环境光球谐投影、Diffuse Unshadowed/Shadowed传输预计算，以及实时PRT材质。l=0..2共9个实基，顺序l*(l+1)+m；环境按像素球面立体角加权，修正六面方向/名称对应及RGB通道与stb释放方式。传输采用共同确定性等面积Fibonacci方向，预缓存SH基，积分cosine×visibility。模型固定、单mesh、单位反照率，离线预览与WebGL统一除pi，最终输出Gamma。

实时端三环境GraceCathedral/Indoor/Skybox可切换，?mode=unshadowed/shadowed选择传输数据；以WebGL同一bunny.obj离线预计算，保留面顶点顺序。修复cubemap加载事件时序、shader请求错误处理与缓存；LT矩阵缓冲按mesh/env缓存，30帧切换不再分配。补齐官方导入缺失的资源生成脚本和Eigen依赖，场景/相机资源正确释放。

## 离线独立检查

普通Nori与ASan/UBSan应用源码构建通过，保留LeakSanitizer，没有关闭泄漏检测；环境自测及Indoor-shadowed/两种矩形fixture共三场景系数与普通构建完全一致。依赖库未全部instrument，不声称全依赖sanitizer覆盖或TSan。

- 常量与线性环境54个RGB系数对照独立解析值，最大误差2.7290972e-6；cubemap面积12.5663710325≈4pi。
- 三环境×有无阴影六组真实预计算，1016唯一顶点、6000面顶点；每环境54000标量传输系数与独立cosine SH卷积（各band核pi、2pi/3、pi/4）对照，max0.000439915、RMS0.000106163。DC非负且遮挡不增加DC，4001面顶点衰减超过0.01。
- 独立上下平面fixture使用16384方向，与400×400矩形面积积分对照9个遮挡系数，最大误差0.000781774；不是用被测rayIntersect生成参考。

## 真实WebGL、图像与交付包

Chromium141/SwiftShader完成三环境×两模式六组实际渲染。模型每帧21720个>10的RGB通道；阴影模式相对无遮挡显著变化通道9625/6695/9112。三组生产PRT shader实际输出与独立CPU九项点积、1/pi、Gamma/负值裁切对照，各通道误差≤2，浏览器错误为空。每mesh三个环境缓存，后续30帧新增缓冲0。

已查看最终环境与阴影图片；模型完整可见，三环境颜色不同且遮挡产生局部变化。六张isolated PNG和原始RGBA上下翻转后完全一致。

![Grace无遮挡](GAMES202-HW2-evidence/final/hw2-evidence/PRT_Unshadowed_0.png)

![Grace有阴影](GAMES202-HW2-evidence/final/hw2-evidence/PRT_Shadowed_0.png)

![Indoor有阴影](GAMES202-HW2-evidence/final/hw2-evidence/PRT_Shadowed_1.png)

![Skybox有阴影](GAMES202-HW2-evidence/final/hw2-evidence/PRT_Shadowed_2.png)

源码ZIP包含README、C++/WebGL源码、六张要求命名的图片、生成系数和缺失脚本support，排除lib/assets/build/ext/include/scenes/PDF。新目录解压后按README仅补回依赖，Nori重新构建、自测及Indoor传输逐字节复现；页面六个完整RGBA帧也全部复现。包内58个源码文件与最终Git blob一致。原始系数、图片、日志、ZIP及SHA256见 [results.json](GAMES202-HW2-results.json)。

## 范围限制

核心公开自学范围通过；未实现间接反射和SH旋转bonus，未提交SmartChair/取得私有评分。只支持单静态mesh、白Lambert；低阶SH有平滑、负瓣裁切与可见性泄漏，法线偏移需适配场景。使用bunny模型，不声称已验证所有Mary子网格或任意模型映射。仅软件GPU，未验证实体GPU实时性能。HW3–5及其他课程继续，Ruby/Java跳过，全目标未完成。

## 历史诊断（当时待验状态已被最终结果取代）

# GAMES202 HW2：PRT（实现与构建中）

官方 assignment2.pdf 要求环境光球谐投影、Diffuse Unshadowed/Shadowed 传输项和 WebGL PRT 材质；间接反射与球谐旋转为 bonus。独立工作树 D:/develops/git/github/js/games202-hw2，分支 edidada/hw2，尚未验收。

## 已实现初版

prt.cpp以每个cubemap像素对应球面面积作权重，将RGB线性环境光投影到l=0..2的9个实球谐基。修正六面方向与名称对应及强制RGB索引，stb图像复制到new[]后stbi_image_free，避免malloc/delete[]混用。直接传输项为max(n·wi,0)，有阴影再乘射线可见性；输出9位精度、验证正采样数/单mesh及输出文件可写。离线预览去掉零结果法线伪装。

实时端增加PRTMaterial及9项内积shader，光照/传输系数文本检查有限数和维度，按环境切换系数；LT矩阵缓冲按mesh/environment缓存，跳过shader未使用的属性。传输存cosine visibility，离线预览与实时输出统一除pi作为白Lambert表面。实时Gamma仅在最终输出施加。

这些代码只做了JavaScript语法和diff静态检查，未在本地构建运行。没有完成的预计算或WebGL结果，不能声称算法已验证。多网格通用索引、不同材质反照率、间接反射、SH旋转与性能尚待处理/界定。

## 首次远程构建与下一步

c5c1a6b/run44427684186 completed/failure：NanoGUI资源生成依赖resources/bin2c.cmake缺失，未进入PRT预计算。4b155ba补入资源嵌入CMake脚本，run44428060015当前in_progress，后续先读终态/真实编译错误。

独立hw2.yml在Ubuntu22构建原Nori，--precompute模式仅运行预计算不启动GUI，异常返回失败。以WebGL同一份bunny.obj作为离线输入，保持三角形/法线顺序；三个官方环境分别无阴影/有阴影，共六组1024采样预计算输出归档。当前工作流仅验证离线链路，不等于完整作业验收。

后续必须补：常量环境光与面积/SH解析oracle、顶点无阴影解析系数、可见性与遮挡独立对照、sanitizer、六组真实输出检查，再把生成系数用于三环境完整WebGL渲染与原始帧缓冲比较，按要求导出PRT_Unshadowed/PRT_Shadowed截图、源码包排除依赖后独立还原验证。未提交SmartChair或取得评分，完整目标继续，Ruby/Java跳过。

## 离线阶段真实通过（整体仍未验收）

最终本阶段ac682d73713ec8f755084e8e2a35d0c349d077e9/run44428542656 completed/success；旧d5b7c35构建亦成功。系统Eigen3和资源生成脚本补齐后，原Nori已远程构建，六组预计算实际执行完成。新增独立常量/线性环境54个RGB系数解析对照，最大误差2.7290972e-6，cubemap球面面积12.5663710325≈4pi。

本地只检查下载的文本工件：三环境×两模式每份光照27数，传输1016唯一顶点、6000面顶点×9系数，全部有限且维度一致。工件归档offline-success。此证据不覆盖传输解析/独立可见性、sanitizer、实时WebGL或源码包，故仍不标HW2完成。下一步用这些生成数据接入真实页面并逐项补验收。

## 实时链路与解析传输检查已接入，等待远程结果

84ab2d0新增六组实际WebGL渲染、三组独立CPU点积/实际PRT shader对照及Gamma、isolated模型帧缓冲/环境差异/有无阴影差异、30帧不再创建LT缓冲检查。离线生成的同一OBJ系数复制给实时端，页面mode参数选择transport-unshadowed/shadowed文件。

新增全部6000面顶点、54000标量传输系数与clamped cosine解析SH卷积系数对照；常量/一次/二次带卷积核分别pi、2pi/3、pi/4，法线独立从OBJ读取归一化。旧已下载工件max误差0.0186382/rms0.0042711，仅用于分析；不同随机样本导致DC单调不能严格比较。最新63fbd9a改为两模式/所有环境共享确定性等面积Fibonacci球面采样并预缓存基函数，保留DC非负/不增加和解析门槛。run44429350915当前in_progress，必须看最终结果；不声称实时渲染已通过。更多遮挡独立fixture、sanitizer、截图查看及源码包仍待。
