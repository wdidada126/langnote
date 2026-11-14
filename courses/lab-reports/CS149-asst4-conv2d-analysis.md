# CS149 Assignment4 融合卷积 / 池化：仅AST验证

最终2d2137311e1484ee4dea6172b6aaf773a0328391，远端edidada/conv2d HEAD一致；[run43590511853](https://github.com/edidada/cs149-asst4-trainium2/actions/runs/43590511853) completed/success。仅解析5份原Python源码，不导入或编译NKI、不执行仿真或设备，不能称卷积正确性通过。

输出通道按128分块。将每个(out_channel,in_channel)权重子块用nc_transpose转为(in_channel,out_channel)，缓存在SBUF自由维按输入通道块/滤波器位置展开；跨batch及空间行复用。根据[nc_matmul接口](https://awsdocs-neuron.readthedocs-hosted.com/en/v2.26.1/nki/api/generated/nki.isa.nc_matmul.html)的stationary.T@moving布局，直接乘以128输入通道的行patch，沿通道/滤波器位置在FP32 PSUM累加。卷积行完成后搬到SBUF，加bias，按pool_size分组水平max并对垂直两行取max，最后转换X dtype写HBM。无需写完整卷积中间张量。pool=1/2共用路径，输出空间尺寸按floor计算，忽略池化末尾不足的一行/列。

沿用原width<=gemm_moving_fmax与通道128整除假设，权重每输出块常驻SBUF以降低重复HBM加载。每输出行仍独立搬入patch，没有通过profile证实瓶颈或优化收益。FP16/FP32及返回值式NKI接口均待实际课程版本编译；不能以Python解析证明片上内存布局合法、ISA兼容或数值正确。原test_harness及conv2d_numpy oracle完全保持，仅修改既有conv2d.py，无新增Python源文件。

设备工作流准备原--test_maxpool四类正确性及FP32/FP16性能，检查日志恰有4次Passed且无Correctness failed，防止原harness以正常退出掩盖失败。随后profile保存NEFF/NTFF。当前无Trainium runner，真实执行0组，MFU、120%参考性能、small-image额外目标均未验证。Part1向量调优/转置真实运行仍待，Assignment5 H100/校内队列缺口继续保留，Assignment4/全课程均未完成。

下一步优先审计CS162公开homework的规则、起点和普通CPU远端执行条件，继续完成可运行的非Ruby/Java任务；加速器分支和所有待验项保持追账，不以硬件缺口结束全课程目标。本地无编译运行。
