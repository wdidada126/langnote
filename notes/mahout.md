# mahout



http://mahout.apache.org/



scala



spark

## 按照年份的更新历史

近五年 Mahout 明显低频低活跃：Samsara/Spark 时代的最后一次功能发行是 14.1（2020-10），2021–2025 无常规版本；2026 年社区以量子计算新方向重启发布节奏（QuMat/QDP），与旧 Mahout（Scala/Spark 机器学习 DSL）属不同技术栈，旧版线实质维护终结。

### 2019

- 0.14.0（2019-03）：Samsara 体系维护版，仅源码分发（无二进制包）。

### 2020

- 14.1（2020-10）：0.14 收尾维护版：Samsara 程序可运行于 Spark 2.x/Flink 1.1 后端；ViennaCL OpenMP 本地求解器（GPU/BLAS 下沉）构建视为稳定，OpenCL 仍处实验阶段；遗留 MapReduce 算法库维护被逐步淘汰。

### 2026

- 0.5.0（2026-02）：版本线重开：QuMat 量子/张量库与 QDP（量子数据管道，Rust+Python）。
- 0.6.0（2026-05）：QDP 把 CUDA 张量直连 GPU 编码扩展至 angle/basis 编码；DLPack 零拷贝 float32 幅度编码；AMD ROCm 成为一等支持（手写 Triton 内核）；支持 S3/GCS 远程数据加载。

## 版本 知识点 论文

说明：Mahout 生态对应两类文献：Samsara 的系统论文与从 MapReduce 到 Spark 的算法经典。

- Samsara DSL -> Scala 线性代数 DSL：分布式矩阵操作先记录为逻辑 DAG，经优化（裁剪冗余转置、按形状/稀疏度选择乘法策略）后派发到 Spark/Flink 后端。 -> Apache Mahout: Machine Learning on Distributed Dataflow Systems（Schelter 等，JMLR 2020）。
- Canopy 聚类 -> 预聚类降低 k-Means 距离计算量。 -> Efficient Clustering of High-Dimensional Data Sets with Application to Reference Matching（McCallum 等，KDD 2000）。
- Streaming k-Means -> 分流方式逼近全局 k-Means。 -> Fast and Accurate k-Means for Large Datasets（Shindler 等，NIPS 2011）。
- 分布式执行底座 -> RDD 容错分布式内存抽象，Samsara 后端引擎基础。 -> Resilient Distributed Datasets（Zaharia 等，NSDI 2012）。

总结：从 MapReduce 原语到 Samsara 代数 DSL，Mahout 记录了 JVM 大规模机器学习的范式迁移，2026 年起转向量子数据管线。

