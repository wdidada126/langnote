# CMU15-442 Assignment2 GPU 调度实现与验收边界

官方 starter：`mlsyscourse/assignment2` / `730507edb09afe78add4d9a8c1ca10009a141478`。实现分支：`edidada/mlsys-assignment2` / `edidada/cmu15-442-assignment2`，当前提交 `f7dc3872cb42f792e9e53bd07c2af3a3b599d383`。

## 实现

五项手工调度已补齐：共享内存分块、寄存器分块、线程协同读取、寄存器写缓存及 ReLU/add 尾部融合。保留原工作负载 M=N=K=2048、原 manual_schedule 编排与函数签名。

自动调优空间使用实际连接到 split 的 sample_categorical 随机变量，采样每线程寄存器 tile 4/8 与 K tile 16/32/64，共 12 种配置。每 block 8×8 线程，共享 tile 最多 64×64，两个共享缓冲的理论 tile 总量至多 32768 字节，小于原目标的 49152 字节。原 auto_tune 的 64 次调优预算、CUDA 目标与原数值测试保持不变。

## 远程验证状态

最初 [47848765378](https://github.com/edidada/mlsys-assignment2/actions/runs/47848765378) 显示 success，但日志证明 MLC wheel 导入时发生 FFI 缺符号错误。默认管道没有传播 Python 退出码，因此该绿色结论无效，不能算调度通过。已改用显式 bash（Actions 的 `-eo pipefail`）并在远程从上游 v0.20.0 构建 Apache TVM，避免不兼容的预编译 MLC/FFI 组合。

复验中先后排除了可选 Cython 扩展缺依赖、ctypes 已被上游移除、pytest 间接导入缺失与种子 0 不合法等问题。最终固定上游 Apache TVM v0.20.0、构建 tvm/tvm_runtime 及 Cython Python 绑定，显式 bash 保留失败退出码，随机种子使用 1–64。

最终提交 `f7dc3872cb42f792e9e53bd07c2af3a3b599d383` 的 [Actions 47934579766](https://github.com/edidada/mlsys-assignment2/actions/runs/47934579766) completed-success，远端分支 HEAD 一致。手工调度与原 reference 结构等价，64 次 trace 重放一致，全部 12 种搜索配置覆盖。生成的手工及 12 种候选 TIR、summary.json、TVM 源码 SHA、原始日志、run.json、源码完整性与 SHA256 audit 已存入 `CMU15-442-assignment2-evidence/47934579766/`。

这些只证明调度构造与 trace 重放。64 次 replay 不等于 64 次 GPU tuning trials；summary 明确记录 GPU tuning trials=0、CUDA numerical test NOT RUN、performance NOT MEASURED、best trace PENDING GPU MEASUREMENT。

本地只做 AST 语法与 Git blob 完整性检查：10 个未修改原文件保持 starter 内容，原 workload 与 manual_schedule AST 不变。没有本地 TVM 编译或课程执行。

## 待验收

- 原 CUDA 数值测试：完整 2048 方阵、五轮、rtol/atol 1e-4。
- GPU 实际 64 次调优、性能计时及 T4 分档指标。
- 将实际测量最佳调度的 apply_trace 写入 trace_submission.py；当前保留 starter，未伪造最佳 trace。
- 最终三文件提交包及私有评分。

已核实该仓库当前没有注册 self-hosted runner。这不证明所有其他平台均无 GPU，但尚未获得已授权、可运行本实验的 GPU 环境；没有购买或启动付费 GPU。CPU 调度结构验证只能证明调度构造与重放，不能替代 CUDA 执行正确性、性能或最佳调度验收。
