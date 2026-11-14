# CS149 Assignment3 Scan / Find Repeats

最终c7ad3c222941fb96c2a21492a294bb3d203e8ed0与远端HEAD一致，[run43589529879](https://github.com/edidada/cs149-asst3/actions/runs/43589529879) completed/success。原应用及独立192组检查程序通过CUDA12.8.1编译，device skipped，实际运行0组。首版run43589432755也success。

独立edidada/scan自官方43bf47221f471ecd9e947ad26c6c658ecd2a2130建立。采用题目指定的Blelloch树：先将逻辑输入复制到结果并把补齐区清零，upsweep聚合，根置0后downsweep分配exclusive prefix。原位初始化每线程只读写自己的索引；每层只为有效树节点启动线程，工作量O(N)、层数O(log N)。长度0不启动kernel，负长度与超过2^30拒绝以保证索引运算安全；整数累加要求不超int范围。

find_repeats先对每个位置写0/1相邻相等标记，末位固定0；scan产生稳定输出位置，最后一个逻辑前缀等于总数。相等对按输出位置散射原索引，无需原子操作，输出天然升序。scratch有RAII，启动和关键拷贝/同步检查CUDA错误。保持原wrapper、Makefile、main和checker未修改；原wrapper自身内存管理问题不作为本次改动。

独立测试预备16尺寸×4模式×3操作共192组：0/1、小非2次幂、255/256/257、511/512/513、1023/1024/1025及100003；全相等、无相等、成组三连和带负数模式；原位/非原位scan与重复索引都对比CPU精确oracle，检查补齐缓冲外哨兵。GPU job要求真实设备及compute-sanitizer，并运行两个原checker。checker不以非零退出码保证正确性，工作流额外要求两者分别报告4次Correctness passed且无Correctness failed，并分别归档logs以防第二次覆盖第一次。

编译与GPU运行是独立状态。当前未注册GPU runner，device job跳过，192组实际运行数量仍为0；无性能结果，未验原参考20%性能范围，也未完成renderer或整作业。工具链编译通过不能替代GPU正确性。后续需真实self-hosted/linux/gpu runner后手动启用设备job，继续实现renderer。本地不编译运行，无新增Python源文件。
