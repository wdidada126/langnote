# EML Fall 2026 Lab1：GPU 基础（实现中）

官方来源：https://hanlab.mit.edu/courses/2026-fall-65940 。当前仓库为官方ZIP导入，SOURCE.json保留下载URL与SHA256；原始提交794daf83727b48623829120bbde5b0b6e3b18918。独立分支edidada/mit-65940-f26-lab1-labs，首轮实现4a0abae。

已在本地版与Colab版两份notebook同步实现三重循环GEMM、GEMM MAC/理想FP32 I/O、缩放点积注意力及布尔/加性掩码、attention MAC/按题设五pass softmax计算的I/O，以及tanh近似GeLU。全部为源码编辑，本地未执行课程代码。

新增独立远程检查覆盖矩形/空维矩阵、精确运算量、两种掩码及全屏蔽行、注意力值/梯度对PyTorch SDPA、GeLU值/梯度对PyTorch参考及两notebook一致性。检查尚待Actions终态，不是原grader，也不代表完整notebook通过。

仍待实现：roofline绘图与阈值、Gemma模块MAC/I/O、batch/prompt长度分析、延迟采样、profiler导出、compile/CUDA Graphs及书面分析。原GPU实验、真实延迟/显存/trace、bonus Flash Attention均未验收；不能用CPU数学检查替代GPU性能结论。无付费GPU资源操作，正式Canvas未提交。

首轮4a0abae / 48954786825数学检查终态success；后续0833b17补齐两notebook的GEMM/GEMV理论roofline及A6000阈值推导，按原硬件表得到理想FP32方阵N>=303。新增远程绘图执行检查，最新HEAD仍待结果；全部理论点均标为非实测。GPU性能与完整lab未验收。


0833b17 / 48954915785数学和两notebook理论绘图执行终态success。新增0d3c487实现两版decode batch与prefill长度的MLP低精度roofline，复用原calc_mlp_flops/io与原硬件表，明确理论上界。远程检查增加这四个绘图单元执行及强度随复用增加的检查，最新HEAD结果待核实；GPU实测与未实现单元仍未完成。


0d3c487 / 48955070129数学与四类理论roofline远程执行成功。410d916继续实现single-shot同步wall-clock计时、GeLU基准、两实现profiler对照、compiled MLP与CUDA Graph trace导出，预热置于计时窗口外，graph路径使用no_grad。两版notebook的非magic代码仅做本地AST语法核对，新增GPU路径尚未实际执行，不报告性能或trace成功。剩余stub为Gemma模块MAC/I/O与decode全层profiling，书面GPU观察仍待真实工件。


410d916 / 48955164031数学/理论图检查成功，GPU新增路径未被CPU检查执行。8628cbe新增GQA全模块MAC计算与独立精确计数检查：cached decode仅对新token执行Q/K/V投影，attention消费全部kv_len，区分query heads与KV heads；不将RMSNorm/RoPE/softmax算为MAC。该函数按缓存解码语义，非无缓存重算全部K/V语义，prefill时两长度相同。最新检查待终态；余下module I/O与decode profiler仍未实现。


8628cbe / 48955263990终态success，完整日志确认6项数学测试及两版四类理论roofline执行标记，无traceback，证据与Git blob哈希归档。ee3cba6补齐cached decoder profiler：重建原8×4096输入及cache，单独预填充/预热，导出CPU/CUDA时间线；新增GPU路径尚未运行。模块I/O及GPU实测、图像核对与正式提交仍未完成。CS285 HW3四组长任务运行、Hopper-clip排队；HW5两组SAC+BC运行、四组排队。

ee3cba6 / 48955376595已有数学/理论图检查成功，新增decode GPU路径不在CPU运行覆盖内。d12af7a完成最后prefill模块I/O实现，两版notebook已无NotImplementedError代码stub，AST语法通过。I/O明确是逻辑算子边界模型：忽略权重、bf16、norm/rotary单次读写、共享cos/sin、materialized attention/五pass softmax与contiguous输出；不等于Flash/fused kernel实测HBM流量。独立检查新增小配置492字节及batch线性缩放/非prefill拒绝。首个新增测试常数手算有误，已修正为492后推送，最终远程结果待核实。无stub不代表完整lab完成：原GPU实验、真实trace/图像、性能及书面观察未验收。


最终源码/远程分支/成功run均匹配d12af7a，48955492983完整日志确认7项数学检查和两版理论绘图通过且无traceback；已归档终态日志与Git blob哈希。此验收只覆盖数学实现与理论图执行，不覆盖GPU计时/profiler路径，也尚未完成最新版图像目视核对。

最终run四种理论图（两版共8图）已下载归档，四张独特图目视核对：GEMM位于compute roof，GEMV各尺寸强度接近0.5因而图点几乎重叠，decode batch增大向ridge靠近，prefill长度增大后逼近compute roof。均清楚标注not measured。图像不证明GPU实测或完整notebook运行。
