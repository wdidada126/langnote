# CS149 Assignment3 SAXPY 实现与待验项

最终 aeb5f8d6291fca5e793deac67a474637373fcb48 与远端HEAD一致，[run43589113027](https://github.com/edidada/cs149-asst3/actions/runs/43589113027) completed/success：CUDA 12.8.1原应用和独立检查程序编译成功，device job skipped。仅编译验证，0组GPU测试实际执行；48组仅已准备。

起点43bf47221f471ecd9e947ad26c6c658ecd2a2130，独立分支edidada/saxpy。实现两个输入缓冲与输出缓冲的分配、H2D、kernel、同步及D2H；结果完全由kernel生成，无需将旧输出复制到设备。原kernel对非整块长度检查保持，零任务不启动kernel；负长度和非空任务的空指针拒绝。CUDA错误抛异常，RAII保护已分配缓冲；正常释放检查返回码。原Makefile和main保持。

kernel计时包含启动与cudaDeviceSynchronize，整体计时包含输入/输出传输和kernel，不含内存分配释放。同步防止只测到启动开销。流量3*N*sizeof(float)，按1024^3标GiB/s。题目要求的CPU对比、T4G设备带宽与总线开销分析仍需真实GPU测量，当前无此结论。

新增独立48组尺寸/alpha检查，覆盖0、1、511/512/513、1023/1024/1025及100003，包含输出哨兵和负长度拒绝；使用可精确表示的二进制输入验证结果，设备工作流要求compute-sanitizer。编译成功仅证明CUDA工具链接受源码，不能证明48组检查通过。

GitHub仓库runner API显示total_count=0，当前没有注册可执行的自托管GPU runner。手动device job仅在workflow_dispatch显式启用，要求self-hosted/linux/gpu标签、CUDA工具链及compute-sanitizer；自动push只运行CUDA编译，不将device skipped当成GPU通过。GitHub托管GPU大型runner需要单独配置且收费；本次未创建付费资源。

CI修复史：run43588548754在编译前因容器无git失败；run43588774294仍在编译前失败，因为checkout先于安装git，使用压缩包下载而无.git。已将工具安装移至checkout之前。run43588956788随后因容器挂载工作区所有权检查失败，使用命令级safe.directory仅信任GITHUB_WORKSPACE修复；未修改全局信任。上述失败均未进入源码编译，保持原Makefile和实验程序。

Assignment3的scan/find_repeats、renderer尚未实现；真实GPU正确性、性能题及参考性能均未完成，整作业和全课程目标继续保留。本地未编译运行，无新增Python源文件。
