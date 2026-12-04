# CS170 Fall2026 HW03：分治最近点对

提交 `70154e132316ad9b2b37a13cabdeb34b9e705549`，分支 `edidada/cs170-labs`，[Actions 47449789095](https://github.com/edidada/cs170-fa26-coding/actions/runs/47449789095) completed/success。原notebook q1/q2/q6内嵌Otter全部通过，包括q2与q6的原速度限制。不是Gradescope/隐藏评分验收。

## 实现与复杂度

distance使用hypot，NumPy标量先转native scalar，避免固定宽度整数相减/平方溢出。naive枚举不同输入位置的所有点对，平方距离比较，O(n²)。重复坐标的两个输入位置仍是合法零距离点对；两种算法均要求至少两个点，少于两个抛ValueError，不修改输入。

closest_pair仅在入口按x/y排序一次。递归按x列表的中间下标分割，按实际左侧点集合线性拆分y列表，不能仅以x<median区分，否则相同x会使左右点集不一致。重复点先从x排序的相邻项发现并直接返回，确保分区键唯一。两侧最优距离确定strip，每个点最多检查y序后七点，并以y差提前停止。

每层拆分、重复检查和strip扫描为O(n)，均衡二分得到T(n)=2T(n/2)+O(n)，连同入口排序为O(n log n)；点集合成员测试使用Python set，按常规哈希均摊模型计。递归栈深O(log n)，列表/集合峰值辅助空间O(n)。不把有限规模操作计数当成任意输入最坏复杂度的独立证明。

可选辅助find_median取右半首点的x作为分隔线；closest_pair_recurse要求同一组点分别按x/y排序。closest_pair_in_strip作为无delta参数的一般正确辅助采用朴素比较，O(k²)；**主分治不调用它**，而使用自身已知delta的七邻居扫描，因此未把不具备packing前提的任意strip强行套入七邻居结论。全部六个answer cell均已填写。

## 最终远程证据

| 检查 | 结果 |
| --- | --- |
| 原notebook | 原requirements安装、完整执行notebook，仅pip安装单元替换为说明；q1/q2/q6均All test cases passed，原测试代码保持。 |
| 原速度检查 | q2的25倍参考上界、q6的0.75倍参考上界通过；只是本次runner相对测试，不承诺跨机器固定加速比。 |
| 868组精确oracle | 3×3格点全部大小2–9子集、三点集带重复多重集、300随机集合、同x/同y、10^18相邻点及NumPy int64边界；两算法与独立整数平方距离穷举一致，并检查返回点的输入重数及输入未改。 |
| 实际距离计数 | n=1024/4096/16384分别7271/30232/122098次平方距离计算，均低于40n ceil(log2 n)；未把它表述为所有操作或全部输入证明。 |
| 边界 | 空列表/单点明确ValueError；重复点零距离，负坐标及相同坐标轴已覆盖。 |

没有NaN/无穷坐标、自定义恶意hash对象或无限精度浮点产品验收。课程输入为二维数值点；整数比较保持原生精度，最终欧氏距离返回浮点。

2026-12-05查询官方Berkeley-CS170/cs170-fa26-coding的HEAD `6e58acaee90a6a325b8686ce5cedb35f2e6d6020`，树中仅hw03/closest-pair.ipynb与hw04/dfs-edge-classification.ipynb两份notebook；这两份公开代码已有证据，不代表整课书面作业、考试或校内提交完成。

全部课程执行在Actions，本地仅JSON/源码编辑与哈希审计。[原工件与SHA256](CS170-hw03-evidence/final-47449789095/audit.json)，含完整执行notebook、独立检查、源码哈希与另取GitHub状态。其余课程目标继续。
