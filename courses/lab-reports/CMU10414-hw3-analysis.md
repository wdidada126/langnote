# CMU 10-414 HW3：NDArray 实施报告

上游基线 b8e8825b983e7f0ef494d978a1e272406b482b72，仓库 edidada/dlsys-hw3，本机 D:/develops/git/github/py/dlsys-hw3，独立分支 edidada/hw3、工作流 .github/workflows/hw3.yml。已阅读官方 hw3.ipynb 九部分，未改原始测试/notebook，不需要复制 HW1/HW2 的自动微分实现。

Python 四项操作只修改 shape/strides/offset 并共享内存；切片偏移使用 builtins.sum 避免模块自身 sum 遮蔽。CPU 实现通用逻辑索引到跨步地址的转换、compact/setitem、逐元素/标量/比较/超越函数、连续块归约、普通矩阵乘和分块矩阵乘。AlignedDot 累加到已有输出，外层清零；没有将原生实现转调 NumPy。

CUDA 实现对应索引、逐元素/标量/归约核，以及16×16共享内存协作加载矩阵乘。边缘补零，所有线程参与同步，输出按边界写回。归约按手册允许的每输出单线程方案，尚无速度优势证据，不宣称达到 NumPy 性能。CUDA 源码已实现不等于 GPU 运行验收。

首轮 2e780fe/run46319406805 编译成功但测试收集失败：CMake 使用 python3-config 推断系统 Python3.12，运行测试 Python3.11，扩展 ABI 不一致。dd74d51 移除错误前缀推断，CMake与pybind使用同一显式解释器；[运行46319531536](https://github.com/edidada/dlsys-hw3/actions/runs/46319531536) completed/success，原140项中72通过、68 CUDA跳过。已读取 [日志/XML及API](CMU10414-hw3-evidence/cpu-46319531536/)，不能把跳过算通过。另一个相同提交重复触发的push运行46319528998主动取消，保留手动运行，没有因观察超时重跑。

8b12a34f47827e183526105b6bed43b6e764c8b5 增加独立CUDA编译job，使用CUDA12.6.3开发容器、sm75目标，不依赖GPU。[运行46319617471](https://github.com/edidada/dlsys-hw3/actions/runs/46319617471)已completed/success，headSha匹配；CPU再次72通过68跳过，CUDA编译成功并链接出cpython-312扩展。已下载读取[两项job工件/API](CMU10414-hw3-evidence/verified-46319617471/)，watch27400退出0。编译未执行GPU计算。当前仓库没有自托管GPU runner，后续仍需真实GPU上运行68项CUDA测试并核对设备后端，不可用CPU成功替代。

没有本地课程编译或运行，没有私有 grader 提交。HW3 GPU验证、性能测量及HW4等未完成；全课程长任务保持active。
