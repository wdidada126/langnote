# GAMES202 HW1：实时阴影验证

最终独立分支 `edidada/hw1`，提交 `96f54369826cfd4685a68265eac5b7dc65b64406`。[最终 run44427166965](https://github.com/edidada/games202-official-starters/actions/runs/44427166965) completed/success，远端HEAD一致。本地仅编辑、语法/Git及工件检查，shader编译和程序运行均在Actions。

## 官方范围与实现

根据官方assignment1.pdf，实现光源T*S/lookAt/正交MVP、Two Pass Shadow Map、32点圆盘PCF及搜索blocker后调节滤波范围的PCSS。光源正交xy±100、near1/far300，PCSS先恢复物理深度，半径5的有限平面光源近似半影再除宽200转UV；无blocker/视锥外可见。深度pack/unpack统一255进制匹配RGBA8，滤波比较bias结合接收面斜率与核半径。模型/材质/纹理显式await、shader缓存fetch Promise，缺失资源报错，跳过未使用顶点属性；阴影缓冲每帧仅清一次。默认PCSS，GUI可选SM/PCF/PCSS/无遮挡。

## 最终证据

Chromium141/SwiftShader，100组独立基向量矩阵解析对照最大误差3.9955963e-8；人工半平面纹理15组真实shader检查覆盖硬比较、无blocker、视锥外和过滤。PCSS接收深度0.4/0.6/0.9时部分可见边宽70/211/314像素，验证接收距离增加时半影变宽。

官方双Mary和地面共5子网格，相对无遮挡变暗通道SM19516、PCF21666、PCSS21267，四处远离阴影的地面像素与无遮挡误差≤3，浏览器错误为空。已人工查看三图，双模型完整入镜，大块地面黑区与PCF地面颗粒消失；不将绿灯单独当成图像正确的证明。

![SM](GAMES202-HW1-evidence/final/hw1-evidence/SM_scene.png)

![PCF](GAMES202-HW1-evidence/final/hw1-evidence/PCF_scene.png)

![PCSS](GAMES202-HW1-evidence/final/hw1-evidence/PCSS_scene.png)

源码ZIP包含README与images/SM_、PCF_、PCSS_，按题排除lib/assets/PDF；远程解压到独立目录，仅补回官方原始依赖，四模式完整RGBA逐字节复现。本地四张PNG与原RGBA上下翻转后完全一致，25个ZIP源码文件逐一匹配最终Git blob。原始工件和SHA256清单见 [results.json](GAMES202-HW1-results.json)。

## 边界

核心作业公开自学范围通过；未做可选多光源/动态物体bonus，未提交SmartChair或取得私有评分。渲染仅SwiftShader软件GPU，不声称实体GPU覆盖或实时性能。固定32点与近似斜率bias仍有接触阴影偏移、漏光和采样噪声限制，不是生产阴影系统。HW2及其他课程继续，Ruby/Java跳过，全目标未完成。

## 历史诊断（保留当时证据，以下待验状态已被上文最终结果取代）

# GAMES202 HW1：实时阴影（最终图片待验证）

独立工作树 `D:/develops/git/github/js/games202-hw1`，分支 `edidada/hw1`。官方 2021 assignment1.pdf 要求 SM、PCF、PCSS，以及排除 lib/assets/PDF 的源码包和三种模式截图；多光源/动态物体为可选 bonus，当前未实现。

实现 T*S、lookAt 和正交光源 MVP（xy ±100、near1/far300）；逐帧清理阴影缓冲，多个投射物共享深度。SM 比较解包深度；PCF 使用 32 圆盘样本逐次比较后平均；PCSS 搜索平均 blocker、恢复物理深度后以有限光源半径5计算半影，再除正交范围宽200得到 UV。无 blocker 和视锥外可见。固定 bias0.0008/固定采样存在 acne、漏光和噪声局限，不是精确面积光积分。

## 已取得的真实证据

提交 `351d01bd8b9081c930d79d796d039e230b321d47` 的 [run44326050385](https://github.com/edidada/games202-official-starters/actions/runs/44326050385) completed/success。Chromium141/SwiftShader，100组独立基向量解析光源矩阵对照最大误差3.9956e-8；人工半平面深度纹理15组 shader 检查通过。PCSS接收深度0.4/0.6/0.9的部分可见边宽69/210/313像素，硬阴影无部分像素，无blocker及视锥外全亮。

官方双Mary模型与地面共5子网格，三种阴影相对无遮挡变暗通道69486/77500/73723。源码ZIP排除lib/assets/PDF，解压独立目录补回官方原始依赖，四模式完整RGBA逐字节复现，浏览器错误为空。只在远程编译shader/运行浏览器，本地仅源码、语法、Git和工件检查。

## 尚未关闭的问题

查看截图发现持续绘制下浏览器 screenshot 与同步readPixels存在时序差异：PCF/PCSS截图部分地面黑色，而原RGBA对应地面实际正常（例如500,500三模式均138）。故不能以该轮绿灯直接交付截图。最新 cad3d53 改为同一同步绘制中canvas.toDataURL导出PNG，必须继续跟进最终HEAD CI、查看三图并核对PNG和RGBA后才验收。

首轮run44322395733的源码包第二页面等待超时，后续关闭首个软件渲染页面后包复验通过；诊断版本有括号错误、已修复并node --check通过。最初相机裁掉模型上部，已拉远使两模型完整入镜。保留原始工件及哈希见 [results.json](GAMES202-HW1-results.json)。未提交SmartChair或取得评分，整个课程目标未完成。

## 最终包验证续记

cad3d53/run44327903967 completed/failure：首场景和同步图片通过，本地读图确认四张PNG与原RGBA（上下翻转后）逐字节完全一致，PCSS地面恢复且双模型完整可见。第二个源码包页面停在3/5 meshes、3/5 shadows、scene=true，浏览器错误为空；故仍不能验收最终提交。

当前1f675a9bcb86dd0127106582ca0be76ac6788794/run44330065848启用CI手动绘制标志，加载时不持续占用软件GPU，再显式绘制全部四模式。产品默认仍持续渲染，测试没有降低5子网格或完整RGBA一致的要求。下一步必须跟进该run终态并归档最终结果。

## 2026-11-19 加载修复通过，深度编码修复待验

1f675a9/run44330065848在首页面仍等待超时，证明仅关闭/限制渲染不足以解决加载问题。随后35bf30f将模型、材质、纹理加载明确await，shader使用缓存fetch Promise且HTTP失败抛错；run44425074082 completed/success，100矩阵/15 shader/5子网格、源码包四完整RGBA复现均通过，四PNG与RGBA完全一致，ZIP中25源码文件与该提交Git blob一致。不能将此前GPU争用猜测当作已证实原因。

然而人工查看图像后仍发现地面后方大片异常自阴影，旧starter的深度打包使用256进制，与RGBA8通道按255归一化不一致。最新f468ceb7eb8091662acbd836e012fcaf52d071ff统一pack/unpack为255进制，独立CPU人工纹理编码同步更正。run44425430788最近仍in_progress/安装Chromium依赖，未重启该活跃任务；必须等待终态并查看最终三图，尚不标HW1完成。源码仓库工作区干净，未运行本地实验。

## 深度编码通过后仍需过滤自阴影修复

f468ceb/run44425430788 completed/success，15 shader 与5子网格/源码包复验通过，PCSS部分可见宽70/211/314；看图确认大片地面黑区消失。但PCF地面仍有明显颗粒自阴影，固定bias不足以涵盖倾斜接收面上滤波核带来的深度差。故尚未验收。

新96f54369826cfd4685a68265eac5b7dc65b64406/run44427166965以光线与法线夹角估计接收面斜率，将UV半径转为归一化深度后加入比较bias；人工shader测试的零法线使用原bias。增加四个远离模型阴影的场景地面像素与无遮挡模式对照，误差不超过3。该近似bias仍可能造成接触阴影偏移，需最终图像复核；不声称通用消除所有acne或peter-panning。
