1. 安装 Google Colab CLI
目前建议 Windows 用户通过 WSL2 Ubuntu 安装。
uv tool install google-colab-cli

2. 创建远程 GPU 环境
colab new --gpu T4

3. 执行远程代码
echo 'print("Hello Colab")' | colab exec

执行本地 Python 脚本：
colab exec -f main.py

进入交互式环境：
colab console

查看算力使用情况：
colab usage

释放算力：
colab stop

4. 让 Codex 学会操作 Colab
Google Colab CLI 自带 Agent Skill：
colab skill

启动 Codex：
codex

然后告诉 Codex：
使用 colab skill 学习 Google Colab CLI 的操作方式。
创建 T4 GPU 运行环境，
将当前 CUDA 工程部署到 Colab，
完成编译、运行、测试及性能分析。

官方开源仓库：googlecolab/google-colab-cli

执行 colab new --gpu T4 创建 GPU 运行环境后，可以采用三种方式将代码部署到 Colab：
方式	适用场景
Git clone	已经存在 GitHub 工程，最简单
本地代码上传	Windows / WSL2 中尚未提交的代码
Google Drive 挂载	持久化保存代码、数据和测试结果

对于你的 C/C++、CUDA、PTX 工程，建议采用 本地 Codex CLI + GitHub + Colab CLI 的方式，实现远程编译、执行、调试。
一、通过 SSH 进入 Colab（最简单）
我核对了 Google Colab CLI 官方仓库，目前已经原生支持 colab ssh、文件上传、下载和远程编辑。
GitHub

在 Windows 的 WSL2 Ubuntu 中执行：
colab new -s cuda-dev --gpu T4

colab status -s cuda-dev

colab ssh -s cuda-dev

此时就进入了 Colab 远程 Linux Shell，可以像操作普通云服务器一样操作。
cd /content

nvidia-smi
nvcc --version

git clone https://github.com/用户名/仓库名.git

cd 仓库名

安装依赖、编译运行：
apt-get update
apt-get install -y build-essential cmake nasm gdb

cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug

cmake --build build -j$(nproc)

ctest --test-dir build --output-on-failure

二、直接上传本地工程（无需提交 GitHub）
假设你的 Windows 工程目录是：
D:\develops\git\github\cuda-demo

在 WSL2 中执行：
cd /mnt/d/develops/git/github/cuda-demo

将整个工程打包：
tar --exclude=.git \
    --exclude=build \
    -czf /tmp/cuda-demo.tar.gz .

上传到 Colab：
colab upload -s cuda-dev \
    /tmp/cuda-demo.tar.gz \
    /content/cuda-demo.tar.gz

远程解压：
colab ssh -s cuda-dev

mkdir -p /content/cuda-demo

tar -xzf /content/cuda-demo.tar.gz \
    -C /content/cuda-demo

cd /content/cuda-demo

ls -la

这样，本地尚未提交的代码也可以直接在 Colab 上编译测试。
三、不进入 SSH，直接执行远程命令
这非常适合 Codex CLI 自动化操作。
colab ssh -s cuda-dev -- nvidia-smi

colab ssh -s cuda-dev -- nvcc --version

远程编译：
colab ssh -s cuda-dev -- \
    'cd /content/cuda-demo && cmake -S . -B build'

colab ssh -s cuda-dev -- \
    'cd /content/cuda-demo && cmake --build build -j$(nproc)'

远程测试：
colab ssh -s cuda-dev -- \
    'cd /content/cuda-demo && ctest --test-dir build'

四、如何调试 C/C++、CUDA、PTX？
调试工具	用途
gdb	C/C++、x86-64 汇编调试
cuda-gdb	CUDA GPU Kernel 调试
compute-sanitizer	GPU 内存越界、竞争检测
nvdisasm	SASS 反汇编
cuobjdump	CUDA 二进制分析
ncu	NVIDIA Nsight Compute 性能分析
nsys	NVIDIA Nsight Systems 性能分析

检查工具是否可用：
which gdb
which cuda-gdb
which compute-sanitizer
which ptxas
which nvdisasm
which cuobjdump
which ncu
which nsys

CUDA Debug 编译：
nvcc -g -G -arch=sm_75 main.cu -o main

启动调试器：
cuda-gdb ./main

GPU 内存检测：
compute-sanitizer --tool memcheck ./main

PTX 汇编与反汇编：
nvcc -ptx -arch=sm_75 main.cu -o main.ptx

ptxas -arch=sm_75 main.ptx -o main.cubin

nvdisasm main.cubin

注意：Colab 的虚拟化环境可能限制 GPU 性能计数器、断点调试权限，不能保证所有 NVIDIA 调试工具均可正常运行。
五、Colab CLI 常用命令大全
命令	功能
colab new --gpu T4	创建 GPU 实例
colab sessions	查看所有实例
colab status	查看实例状态
colab ssh	进入远程终端
colab ssh -- CMD	执行远程命令
colab upload LOCAL REMOTE	上传文件
colab download REMOTE LOCAL	下载文件
colab ls /content	查看远程文件
colab edit PATH	编辑远程文件
colab rm PATH	删除远程文件
colab drivemount	挂载 Google Drive
colab exec -f main.py	远程执行本地 Python
colab url --open	在浏览器中打开实例
colab usage	查看算力余额
colab stop	释放实例
在本地工程目录启动 Codex：
cd /mnt/d/develops/git/github/cuda-demo

codex


给 Codex 输入以下任务：
使用 Google Colab CLI 作为远程 GPU 编译和调试环境。

远程会话名称：cuda-dev
GPU：NVIDIA T4
远程工程目录：/content/cuda-demo

要求：
1. 检查本地工程结构及构建配置。
2. 检查 colab CLI 是否安装及远程实例状态。
3. 将本地源码打包并上传至 Colab。
4. 检查 GCC、CMake、NVCC、PTXAS 等工具链。
5. 远程编译并运行测试用例。
6. 使用 CUDA 调试工具检测内存错误。
7. 根据远程编译和测试结果修复本地源码。
8. 重新上传、编译、测试，直至通过。
9. 下载性能测试报告和必要的编译产物。
以本地工程作为唯一源码基准，不要擅自提交或推送 GitHub，不要擅自创建新仓库。

这样就形成了完整的 AI 自动化远程 GPU 开发闭环。
七、开发结束后释放算力
colab usage

colab stop -s cuda-dev

记得提前下载重要的测试结果，因为 Colab 实例被释放后，临时文件可能丢失。

上述 CLI 命令已对照官方文档，但没有在你的实际实例中运行验证。对于你使用的 Windows 11 环境，目前官方 CLI 仅支持 Linux 和 macOS，因此建议通过 WSL2 使用