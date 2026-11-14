# CS149 Program6 合成公开验证

初始剖析run43587395390：assignment164.945546ms、centroid9.476286ms、cost15.215937ms，分配约87%。因此仅并行computeAssignments，按数据点分块至最多8线程；保留原dist的欧氏距离、逐点centroid顺序与严格小于tie规则，其余三个函数不并行，stoppingConditionMet原样保持。移除每次M项minDist临时数组，工作线程用局部最小值，不共享写入。

首版对照run43587469645测得2.6487x。最终5180e50864079f2c0fad150a70c60461f268dec9，run43587495994成功且远端HEAD一致：同编译参数原基线203.680331ms，优化65.32162ms，3.1181x。100000点×100维×10簇全部分配及质心double精确相等。另45尺寸组合及1组重复质心/空簇，共46组ASan/UBSan对照通过，包含数据点少于线程、不可整除与首centroid tie。

性能结果只覆盖明示合成输入，不是官方800MB data.dat。数据文件须Stanford账号获取，未读取、不伪造；原main运行/PCA start/end图、myth机器2.1x要求仍未完成。合成输入只有两次迭代，不能泛化到真实数据收敛过程。共享runner单轮对照非统计保证，ASan/UBSan也不等于线程竞争检测。

源实现变化只在允许的kmeansThread.cpp；额外测试/CI/报告不作为课程提交源码。原收敛函数/接口/距离语义保持。Program1–5异机证据已归档，整个Assignment1仍不能按校内要求宣称完成。本地无编译运行，无新增Python源文件。
