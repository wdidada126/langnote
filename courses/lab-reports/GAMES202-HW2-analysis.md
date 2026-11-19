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
