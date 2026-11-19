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
