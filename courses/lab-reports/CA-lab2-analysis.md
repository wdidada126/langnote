# CA Fall2026 Lab2：UPMEM 编程（公开自学范围远程验收）

官方要求：[Lab2 handout](https://safari.ethz.ch/architecture/fall2026/lib/exe/fetch.php?media=lab2.pdf)。源码仓库 `edidada/eth-ca-f26`，独立分支 `edidada/ca-lab2`。

当前提交 `6fde50bc327ca9a5d2fccdf171b39663c7046c27`，远程运行 [47519890746](https://github.com/edidada/eth-ca-f26/actions/runs/47519890746)。**最终运行 completed/success，全部九个 job 成功，headSha 与上述提交一致。**

## 实现

- Task0：Actions 使用 Ubuntu20.04 容器安装 SDK 依赖，SDK 2023.1.0 固定到官方 `CMU-SAFARI/UPMEM` 提交 `84a0dcd3f57ded98ea049f2be5d45c71eda96ace`，启用真实 SDK simulator backend。
- Task1：串行/并行双向 DMA、CPU→DPU 广播；使用变化的输入模式，接收前填入哨兵，避免未执行接收也误判成功。带宽计时不包含接收哨兵初始化。
- Task2：AXPY 的 MRAM/WRAM 缓冲、8 字节对齐、有效元素数与传输填充长度分离、非整除多 DPU 分片和尾块。每轮重置输入，CPU 独立逐元素校验；浮点输入包含小数。
- Task3：独立目录实现加、减、乘、除，覆盖 CHAR/SHORT/INT32/INT64/FLOAT/DOUBLE。
- Task4：独立目录实现单 tasklet 最终归约、barrier tree、handshake tree、mutex 累加。树形实现支持非 2 次幂 tasklet 数；使用带正负值的 int64 向量和 CPU 参考和。

未在本地构建或运行课程代码。已有 starter 的 support 保留；新 Task3/4 在独立目录使用同样接口。

## 最终证据

[47519753815](https://github.com/edidada/eth-ca-f26/actions/runs/47519753815) 在前一提交 `dd7a44a` 完成成功：3 种传输、18 组 AXPY 类型/tasklet 组合、24 组运算/类型组合、12 组归约/version/tasklet 组合，均在 3 个 DPU 上检查 257 个元素并包含 warmup 与重复 launch。

当前提交 `6fde50b` 的同一小规模检查也已成功；扩大验证全部完成：

- Task1：63 组，SERIAL/PARALLEL/BROADCAST × DPU数 1/2/4/8/16/32/64 × 每 DPU 1/24/48 MiB。广播回读使用并行读取，非“反向广播”。
- Task4：60 组，4种归约 × tasklet数 1/3/8/16/24 × 16KiB/1MiB/16MiB。
- Task2：六种类型各 24 组，共 144 组，每 DPU 8MiB，覆盖全部 tasklet 数 1–24。

全部原工件保存在 `CA-lab2-evidence/47519890746/artifacts/`；最终 run.json、raw.log 与 audit.json 一并归档。

## 已修复问题和测量边界

首轮 [47519414186](https://github.com/edidada/eth-ca-f26/actions/runs/47519414186) 因缺少 `libpython3.8.so` 在 SDK 链接阶段失败。增加 Python 开发/共享库依赖后，`c163b5a` 的 [47519556152](https://github.com/edidada/eth-ca-f26/actions/runs/47519556152) 完成成功。首轮原始失败日志已保留。

SDK 的 `perfcounter` 是 DPU 共享计数寄存器；starter 提供的 helper 在各 tasklet 的采样区间读取并做量化/开销补偿。报告应呈现这些区间样本，不把它们冒充每个 tasklet 独占的 retired instruction 数。空闲 tasklet 的采样区间也可能包含其他 tasklet 执行的指令。

所有带宽均为 SDK 模拟器/runner 的实测传输耗时，**不是物理 UPMEM 带宽**。真实硬件最大带宽、私有 grader、正式 Moodle 提交、可选 RGB bonus 尚未验收。

[六页 PDF](CA-lab2-evidence/47519890746/report_lab2.pdf) 已生成并逐页检查；包含传输、六种类型 AXPY、四类运算和四种归约图表。`summary.json` 保存解析结果；`CA-lab2-report.py` 强制核对最终状态及完整矩阵后生成报告。页面渲染 PNG 和每个文件的 SHA256 同目录保留。公开 SDK 模拟器范围验收完成，前述物理硬件和正式课程边界不变。
