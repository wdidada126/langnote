# CS149 Assignment4 分块转置：仅语法验证

最终f211c3d691ecdbf483bde9d2cd548134755029ed与远端edidada/transpose一致；[run43590259162](https://github.com/edidada/cs149-asst4-trainium2/actions/runs/43590259162) completed/success，仅AST解析5份原Python源码，不导入NKI，不编译/仿真/设备执行，不能当成转置正确性。

按原要求，输入(M,N)两维均被128整除。双层tile循环读取输入(m,n)块，HBM→SBUF，Tensor Engine nc_transpose输出PSUM，再tensor_copy到SBUF并写输出(n,m)块。输出形状(N,M)，保留dtype；原向量加法示例、benchmark和Part2测试保持不变。未新增Python源文件，仅修改既有kernels.py。

采用starter的neuronxcc.nki返回值式API；[AWS Neuron2.26.1 nc_transpose](https://awsdocs-neuron.readthedocs-hosted.com/en/v2.26.1/nki/api/generated/nki.isa.nc_transpose.html)说明Tensor Engine输入SBUF/输出PSUM。新版本NKI可能采用不同dst形式，因此必须记录真实课程AMI包版本后编译，AST不提供API兼容性证据。1024需64个tile，忽略片上搬运时HBM最低读写量为2*M*N*sizeof(dtype)；不能凭此判断实际瓶颈，必须取得profile。

设备工作流要求已激活课程Neuron环境的self-hosted/linux/trainium2 runner，先neuron-ls和pip freeze，然后以原run_benchmark运行128×128、128×256、256×128、384×640、1024×1024、4096×4096，最后取得1024的NEFF/NTFF。当前runner API数量0，真实执行0组；未运行install.sh，它会修改bashrc及安装系统服务，不能在无设备普通runner上当成环境验证。

题目要求仍待：Part1向量ROW_CHUNK/FREE_DIM多轮测量、DMA/Vector Engine profiler解释；转置1024时延及profile瓶颈结论、可选4096<700us；Part2 fused convolution/maxpool尚未实现。Assignment5另需H100/校内SUNet及Ed配置队列，不能视为现有公开可执行环境。均未创建付费资源，未冒用校内身份。硬件缺口不使全部课程目标停止，下一步继续Part2实现审计及其他非Ruby/Java可执行实验。本地不编译运行。
