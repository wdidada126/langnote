# GAMES202 HW4：Kulla-Conty（实现与最终验证中）

官方assignment4.pdf要求离线E(mu)、Eavg、实时PBR及Kulla-Conty补偿，两项bonus为GGX重要性采样与Split Sum。独立工作树D:/develops/git/github/js/games202-hw4，edidada/hw4从官方main127ee79建立，尚未验收。

## 初版实现

统一离线/实时GGX（alpha=roughness²）、Schlick Fresnel及题目指定Smith-Schlick k=(roughness+1)²/8。余弦半球估计E，GGX半程向量采样按Jacobian转换权重；预计算128×128、4096方向，确定性Hammersley数据便于复现。Eavg按PNG每行2*E(mu)*mu积分、同一roughness行相同值；按左下原点写图。保留未量化CSV与PNG，MC原始大于1的值不隐藏，PNG显示时钳制；IS另保存A/B以F0*A+B重建Schlick响应，A+B=E。

实时补PBR的F/D/G、Kulla补偿与开关。修复uEavgFLut拼写、shader大小写路径、LUT加载时序/线性夹边、模型Promise加载、常量反照率Gamma编码和未用属性。启用0.15/0.35/0.55/0.75/0.95上下两排，共41子网格。

重要公式核对：PDF第10页渲染确认fadd=Favg*Eavg/[1-Favg*(1-Eavg)]。初版曾采用Favg²形式，3bc182a已将CPU/GPU统一为题目单Favg形式；白色Favg=1检查无法区分两式，因此仍需补独立有色shader公式对照，不把旧白色测试当成此更改的证据。

## 已有真实证据

336d677/run44526591410 completed/success，仅离线：普通/ASan/UBSan/leak构建，9组能量与有色Split Sum独立512×1024积分对照、3组NDF归一化、3组白色炉/互易/Fresnel/极限和无效参数通过，IS最大误差4.41649e-6。完整PNG/CSV普通与sanitizer字节一致。MC/IS/Eavg图已查看，低粗糙度MC有噪声，IS平滑；不能泛化为零方差。

实时1a3f057/run44527207776 completed/failure：场景已渲染，补偿开关增亮且不变暗，但高roughness相对增益断言失败。原测量不同球位置且仅统计各帧非黑像素，混入视角和像素集合差异。926e73d改所有组同一位置、全画布固定分母并保存groups JSON，保留“高粗糙度补偿更强”断言；结果待远程确认，不假定已解决。

最新f04788d895636bfd9799c069c7bf64fcce826b28/run44640529225当前in_progress，加入低粗糙度0.15的两球与积分检查（总12组），并包含PDF公式修正。继续看同一run终态/真实错误与最终图片。当前未完成完整GPU公式oracle、LUT行/量化检查和源码包独立复现，catalog不标HW4通过。

构建、数值积分和浏览器均只在Actions；本地仅编辑、语法/Git、PDF渲染和下载工件查看。未新增Python源文件；未提交SmartChair/私有评分，不声称实体GPU性能。全课程目标继续，Ruby/Java跳过。

## 2026-11-20 真实诊断与验证修正

926e73d/run44640312353固定位置/全帧分母后仍在原跨roughness平均增益断言失败，组ratio为1.58498/1.28835/1.19026/1.18177（当时Favg平方版本）。因此不能声称测量调整已经解决；整颗球在单方向光下、色调映射后的画布平均比并不等同于固定出射方向的半球能量积分，不具有必然的粗糙度单调性。保留四组原始诊断和每组补偿增亮、无变暗检查，改用受控方向测试对应要求。

f04788d/run44640529225的离线12组积分（含roughness0.15）、sanitizer与LUT一致性通过，最坏IS误差0.000245496；总体仍因旧场景平均断言失败。

最新8deb3ce/run44640985473新增实际PBR/Kulla-Conty完整fragment shader的12组解析对照：三粗糙度0.15/0.55/0.95、两组固定入射/出射角，独立CPU读取PNG双线性LUT、计算GGX/Smith、PDF单Favg补偿与tone/Gamma，像素误差≤3；另保留相同法线与方向下高粗糙度增益更强的检查。当前in_progress，未取得结果，不标完成。源码包独立复现、LUT独立行/量化检查与最终图像复核仍待。
