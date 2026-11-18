# GAMES101 HW7：路径追踪、多线程与 Microfacet

独立 `edidada/hw7` 从官方starter导入提交 `9d8f389aaab7217ac7cc78aec3409576b984f279` 建立。最终提交 `0dc968847df84799f47f2be96e6bc69d75992362` 的 [Actions 44317935002](https://github.com/edidada/games101-official-starters/actions/runs/44317935002) completed/success，远端HEAD一致。编译、数值/统计测试、性能计时、渲染与源码包复现均在Actions；本地只编辑、静态检查、PDF读取/参考图渲染、查看下载图像和Git，无新增Python源文件。

## 官方范围与实现

官方 `hw7/Assignment7.pdf` 要求迁移HW6三角形/AABB/BVH，在castRay实现路径追踪；第6页要求解决直接可见光源为黑色；第7页要求至少512×512、8spp图像，加分为Ray Generation多线程及Microfacet；第8页README需列分辨率、采样数、计算时间，完整代码/CMake/images、清理构建杂项并ZIP。公开验证不等于课程评分，未提交SmartChair。

沿用HW6已验证的求交并适配发射/面积；路径积分按教学NEE+Russian Roulette：面光源贡献包含BRDF、两侧余弦、距离平方、面积PDF，限制阴影射线在采样点前；继续路径吞吐乘BRDF*cos/(pdf*P_RR)。迭代实现不设固定深度截断。只有摄像机直接命中发光面时加发射，BSDF间接命中光源由NEE负责，避免重复加光；环境为黑。使用0.001场景单位的法线偏移，保留教学框架浮点精度范围。

修正starter两处面积采样问题：BVH用均匀random而非sqrt(random)选择面积CDF；场景多个发光物体乘上面积选择概率。Triangle样本补全对象/材质/发射，Sphere用均匀z采样表面，修复uniform phi的极区偏差。

多线程原子领取行，像素写入互不重叠；随机状态thread_local、每像素按哈希后的seed/编号初始化，图元与BVH渲染阶段只读，输出在join后执行。每次记录实际峰值worker。

Microfacet保持sample/eval/pdf接口，使用各向同性GGX/Trowbridge–Reitz、Smith G1乘积与Schlick Fresnel，alpha=roughness²；金属球Kd=0、F0=(0.85,0.6,0.2)。按作业许可继续均匀半球sample/pdf，未实现重要性采样、MIS或多重微表面散射。`metal`场景在CornellBox前部加入相同位置金属球，两粗糙度之间几何相同；Diffuse保留官方CornellBox。参考 [PBRT microfacet](https://pbr-book.org/4ed/Reflection_Models/Roughness_Using_Microfacet_Theory) 和 [path integration](https://pbr-book.org/4ed/Light_Transport_I_Surface_Reflection/A_Better_Path_Tracer)，并未照搬其MIS积分器。

## 绿色CI之外的条纹缺陷

首轮 `6661f1d` / [44317237629](https://github.com/edidada/games101-official-starters/actions/runs/44317237629) 所有自动检查通过，但查看实际图发现明显横向条纹，故拒绝作为交付。原因：像素初始状态按生成器固定增量排列，相邻像素的随机序列只错开一次调用，彼此重叠；“每线程私有且完全可复现”不足以证明像素采样独立。

最终先非线性哈希像素种子，再进入递增生成器。4096像素回归的序列移位重合数0、相邻相关系数-0.000944919，64值重播相同。Actions用旧6661f1d代码与同一新测试独立构建，必须输出 `adjacent pixel RNG streams overlap` 并失败；最终普通/ASan构建通过。[旧图与日志](GAMES101-HW7-evidence/first-banded) 原样保留，未将旧绿灯当验收。

## 数值和传输验证

普通Release与ASan/UBSan各通过，泄漏检查未关闭：

- 两种入口的面积CDF/多光源统计共100000样本，验证2:6面积比、全局密度1/8、三角形重心与发射信息；半球及球面各50000样本，检查长度、PDF、一阶/二阶矩。
- GGX共2000对互易性、4个法线方向解析高光；9组256×256固体角积分的红色方向反照率0.26083–0.83343，处于物理范围，拒绝背面/非有限值。它验证这些角度，不声称所有参数的形式化能量证明。
- 独立500×500正方形面光源积分参考1.43673987633；RR=0的50000条路径均值1.43781337230，标准误0.00112112058；RR=0.8均值1.43602032854，标准误0.00111961888，均在6SE+0.0005容差内。此场景同时检查光源命中不重复计数。
- 1000条完全遮挡路径为0；摄像机可见发光面返回10，非首跳发射不重复计入，无光源/未命中为黑。

## 正式图像、间接光与性能

Diffuse六次512×512、8spp、seed7，1/4线程三轮交替顺序，完整PPM与显示clamp前线性float图均逐字节相同；正式PPM SHA256为 `e9e014744c8d6031393531a559a3e1bc1b8d97c616cb2f3a90ebe77baf77e6c6`。实际峰值worker为1/4。普通与ASan在128×128、8spp、两线程数的四套PPM/线性图也字节一致。

| 正式图 | 分辨率/spp | 线程 | 计算时间 |
|---|---|---:|---:|
| Diffuse单线程 | 512×512/8 | 1 | 三轮中位数5814.105ms |
| Diffuse多线程 | 512×512/8 | 4 | 三轮中位数2249.635ms |
| Microfacet roughness0.25 | 512×512/32 | 4 | 9129.585ms |
| Microfacet roughness0.65 | 512×512/32 | 4 | 9010.339ms |

该runner多线程时间比2.584，不能泛化。计时仅渲染循环，不含模型载入、输出或包重建；原始逐轮值保存在JSON与日志。不是将两个不同工作量的图拿来比较加速。

另128×128、64spp的全路径/仅直接光对照，排除高亮发射区域后均值0.1793987/0.0945142；直接暗区中3567像素因间接光增亮。正式图光源可见1526像素；两粗糙度图改变103884像素。已实际查看最终三图：明显横向条纹消失，保留正常低spp蒙特卡洛噪声，低粗糙度有集中高光，高粗糙度高光展宽。

![Diffuse](GAMES101-HW7-evidence/final/diffuse-r1-t4.png)

![低粗糙度](GAMES101-HW7-evidence/final/metal-0.25.png)

![高粗糙度](GAMES101-HW7-evidence/final/metal-0.65.png)

## 打包与限制

[edidada_Homework7.zip](GAMES101-HW7-evidence/final/edidada_Homework7.zip) 含全部代码/CMake/模型/README/images三图及render-results，README写明实现、分辨率、spp和当次实际时间；无build/.vs/.vscode。Actions干净解压重建测试，再完整复现Diffuse和Microfacet的512×512 PPM及线性图。下载后另以Git blob核对关键源文件和模型，避免本地CRLF转换混淆。

[结果及逐文件SHA256](GAMES101-HW7-results.json) 包含被拒首轮与最终原始工件，目录禁用文本转换，提交后核对磁盘与Git对象字节。没有TSan覆盖，不将图像一致性当数据竞争的形式化证明；均匀半球采样的低粗糙度方差和8/32spp噪声仍存在，不是生产渲染器。

langnote总课程CI此前[44316120900](https://github.com/edidada/langnote/actions/runs/44316120900)已确认因账户付款/支出上限而在分配runner前失败，不能记成总构建通过；账户设置未改动。此限制与HW7独立仓库已完成验证分开。

下一步HW8：官方要求已读取，包括绳子构造、显式/半隐式Euler、Verlet及阻尼，尚未实现。HW3官方更正版403/500、其他课程及M5空间比例缺口继续；Ruby/Java跳过，全课程目标保持，并行日期笔记不提交。
