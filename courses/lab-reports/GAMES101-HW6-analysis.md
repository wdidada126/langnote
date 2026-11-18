# GAMES101 HW6：AABB、BVH 与 SAH

独立分支 `edidada/hw6` 从官方 starter `9d8f389aaab7217ac7cc78aec3409576b984f279` 建立，工作树 `D:/develops/git/github/cpp/games101-hw6`。最终提交 `73cdc4aba29e97363f36a56043d8785cf2f539d9` 的 [Actions 44315231244](https://github.com/edidada/games101-official-starters/actions/runs/44315231244) completed/success，本地与远端 HEAD 一致。所有编译、测试、性能、渲染与源码包复现在 Actions；本地只编辑、静态解析/差异检查、读取 PDF、Git 和查看下载图像，无新增 Python 源文件。

## 官方范围与实现

随包 `hw6/PA6.pdf` 第2页要求迁移主射线与三角形 Intersection，完成 Bounds3::IntersectP 和 BVHAccel::getIntersection；第4–5页要求完整代码/CMake/README/images、删除构建杂项及 ZIP，提高项是 SAH、结果图和 README 时间对照。未提交 SmartChair、未取得课程评分。

主射线使用像素中心、宽高比/FOV、归一化 -Z 方向及原相机(-1,5,10)。三角形采用双精度 Möller–Trumbore，保持原 HW6 的背面剔除，检查重心及 Ray 闭区间，填充全部交点信息；不同于 HW5 双面约定。小三角形不以固定绝对 epsilon 排除。

包围盒逐轴 slab 与 t_min/t_max 取交集；平行轴显式检查原点，避免边界0×infinity。框架 invDir 为 float，改从方向重算 double 倒数以防极小方向溢出/精度损失。BVH 先测节点盒、再求叶交点；左侧命中后收紧右侧上界，选择最近命中，空树安全返回未命中。

SAH 在三个轴分别排序包围盒中心，用前后缀并集扫描所有非空划分，最小化 `N_L*A_L + N_R*A_R`；同节点父面积及遍历成本为常数。保持每叶一个图元，相同成本偏向均衡划分；只记录最优轴/位置后重排一次，避免每个改善候选复制整组指针。这是 exact sweep，非分桶近似或中位数改名。背景参考 [PBRT 4e BVH](https://pbr-book.org/4ed/Primitives_and_Intersection_Acceleration/Bounding_Volume_Hierarchies)，保留教学树结构，未实现线性布局/多图元叶。

补齐节点递归释放，材质及内外层 BVH 使用 RAII；修复空树 root 未初始化、网格旧重载访问未初始化数组、Vector3f 索引跨成员指针算术。CLI 两种方法真实作用于 bunny 内部 BVH。

## 最终验证

普通 Release 与 ASan/UBSan 各通过：

- 12088组 AABB：12000随机盒/射线与平行、正负零、边界、有限区间、空盒、点盒、subnormal方向。独立 oracle 枚举六面穿越、检查其他坐标，非复制生产 slab 公式。
- 5609项三角形检查：内点/失败区间/背面、顶点/边/平行/退化/极小三角形和交点信息；另1000个任意朝向三角形覆盖1e-6/1/1e6尺度及反向射线。独立 oracle 用平面交点与 Gram 矩阵重心。
- 256图元、3000射线逐个暴力求最近距离，与 median BVH、SAH 比较；检查空树、单图元、128相同中心图元、唯一叶子、父盒包含子盒，并独立穷举检查 SAH 根最小成本。

两构建各渲染中位数和 SAH，共四张1280×960 PPM 完整字节一致；每张前景161576像素、148色，SHA256 `40ac0d6163ec3c3f6f7f412bd52499946a2339f97e19144e7a720e0a69963c5e`。已查看最终 PNG：完整灰色三角面 bunny、明暗及轮廓可见。没有 OpenCV，未关闭泄漏检查，ASan/UBSan/LeakSanitizer 正常退出。

![最终 SAH bunny](GAMES101-HW6-evidence/final/normal-sah.png)

## 性能对照

同4968图元、192×144即27648条主射线，先预热两方法，再交替顺序测三轮。原始 [benchmark.csv](GAMES101-HW6-evidence/final/benchmark.csv) 各轮命中3633、距离和一致；另259条 bunny 射线通过独立暴力 oracle。最终run三轮中位数：

| 方法 | 构建 ms | 遍历 ms |
|---|---:|---:|
| median BVH | 24.316 | 11.137 |
| sweep SAH | 99.981 | 8.765 |

本次遍历时间比1.271，SAH构建约4.11倍耗时。首次成功run44314834470为19.618/9.985ms和81.488/7.835ms，遍历比1.274；两轮如实归档，不假定runner性能恒定。构建不含OBJ载入，遍历包含相同命中核对；完整渲染日志另含载入/构建/渲染计时，不能混为纯遍历。Sanitizer不用于发布性能对比，不宣称任意模型均提升。

## 源码包、证据与后续

[edidada_Homework6.zip](GAMES101-HW6-evidence/final/edidada_Homework6.zip) 含全部代码、模型、CMake、README、images两图和benchmark.csv；README说明实现/时间取舍并附当次实测表，排除build/.vs/.vscode。Actions实际解压到独立临时目录、重新配置编译测试，两方法完整 PPM 均复现。用户名命名可在个人平台提交时换真实姓名。

[结果与逐文件 SHA256](GAMES101-HW6-results.json) 保存首轮和最终工件，包括构建/测试/渲染日志、PPM/PNG/ZIP/原始CSV及完整gh日志。目录禁用 Git 文本转换，提交后逐文件核对磁盘与 Git 对象原始字节。模型另外与源 Git blob 核对，避免本地 CRLF 工作树转换影响比较。

HW7官方要求已读取：至少512×512、8spp路径追踪，多线程与Microfacet加分；HW7/8尚未实现。HW3更正版403/500来源缺口及其他课程/M5空间缺口保持，Ruby/Java继续跳过，全目标未完成，并行日期笔记保留。

## langnote 总课程 CI 的独立限制

报告归档提交 b3a94071 触发的 [courses-build 44315883448](https://github.com/edidada/langnote/actions/runs/44315883448) 为 completed/failure，但任务没有分配 runner、steps 为空，日志不存在。Check-run 注解明确为账户付款失败或支出上限需要提高，作业未启动。原始注解和 run JSON 已保存。这不是编译/测试失败，也不能记为目录总构建通过；账户设置未改动。HW6独立仓库最终run44315231244已实际完成全部验证，结论与此分开。
