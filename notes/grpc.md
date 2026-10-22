# grpc

最近在研究gRPC,主要想用他来替代传统的HTTP通讯，以提升server间的通讯效率，中间也接触到了JSON-RPC，都有现成的库做支持，但考虑到最后，还是决定用gRPC，主要还是行业内，他还是主流，虽然有些学习成本，但熟悉之后倒还好，其他的方案毕竟没有接触过，不知道会遇到什么坑。

https://github.com/grpc/grpc/

https://github.com/protocolbuffers/protobuf/releases/download/v3.19.4/protobuf-cpp-3.19.4.zip

windows
vcpkg install grpc
1.48.0

grpc命名空间详解

https://grpc.github.io/grpc/cpp/dir_9da1417219d37d29f30953e77a197f19.html


头文件
https://grpc.github.io/grpc/cpp/files.html

protobuf传输协议

云原生大量使用


```shell
ls /root/vcpkg/installed/x64-linux/tools/grpc
grpc_cpp_plugin  grpc_csharp_plugin  grpc_node_plugin  grpc_objective_c_plugin  grpc_php_plugin  grpc_python_plugin  grpc_ruby_plugin
```

```shell
/root/vcpkg/packages/protobuf_x64-linux/tools/protobuf/protoc --version
libprotoc 3.10.0
```

```shell
ls /root/vcpkg/packages/grpc_x64-linux/lib
libaddress_sorting.a  libgrpc.a    libgrpc_cronet.a       libgrpc++_error_details.a  libgrpcpp_channelz.a    libgrpc_unsecure.a
libgpr.a              libgrpc++.a  libgrpc_csharp_ext.so  libgrpc_plugin_support.a   libgrpc++_reflection.a  libgrpc++_unsecure.a
```

```shell
find_package(gRPC CONFIG REQUIRED)
    # Note: 8 target(s) were omitted.
    target_link_libraries(main PRIVATE gRPC::gpr gRPC::grpc gRPC::grpc++ gRPC::grpc_cronet)
```

vcpkg install grpc

Feb 26, 2015年开源的
Feb 26, 2015 -> release-0_5_0
Apr 8, 2015 -> release-0_6_0
https://github.com/grpc/grpc/releases?page=28


HTTP/2 based RPC
high performance RPC framework


grpc为什么用http2，不用tcp，甚至是quic
go也支持http2

grpc与spring
grpc-client-spring-boot-starter
grpc-server-spring-boot-starter

[springboot 集成 grpc 和 protobuf（二） | 在实际项目中使用 grpc 和 protobuf](https://blog.csdn.net/qq_25112523/article/details/84889951)


- [grpctest example](bitbucket.org/sandisks/grpctest)
- [spring grpc java](https://github.com/edidada/grpc-springboot-lin)
- [grpc-cpp-vcpkg](https://gitee.com/edidada/grpc-cpp-vcpkg)
- [testcppgrcpconan](https://gitee.com/edidada/testcppgrcpconan)

gprc java go c++互相调用



https://www.grpc.io/docs/quickstart/cpp/

```sh
export MY_INSTALL_DIR=$HOME/.local
mkdir -p $MY_INSTALL_DIR
export PATH="$PATH:$MY_INSTALL_DIR/bin"
cmake --version
sudo apt install -y build-essential autoconf libtool pkg-config
git clone --recurse-submodules -b v1.28.1 https://github.com/grpc/grpc
cd grpc
mkdir -p cmake/build
cd cmake/build
cmake -DgRPC_INSTALL=ON \
      -DgRPC_BUILD_TESTS=OFF \
      -DCMAKE_INSTALL_PREFIX=$MY_INSTALL_DIR \
      ../..
make -j
make install
```

cmake 加参数DBUILD_SHARED_LIBS=ON



```sh
cd examples/cpp/helloworld
mkdir -p cmake/build
cmake -DCMAKE_PREFIX_PATH=$MY_INSTALL_DIR ../..
```

20200525不行，换travis去编译

编译让ci/cd工具去

## api doc

### java

https://grpc.io/docs/what-is-grpc/core-concepts/


For detailed information about the gRPC C++ API, including tutorials, best practices, and reference material, you can visit the official gRPC documentation. Here are some useful links:

1. [gRPC C++ API Reference](https://grpc.io/docs/languages/cpp/): This section provides comprehensive details about the gRPC API for C++, including various tutorials and best practices.
2. [gRPC C++ Quick Start](https://grpc.io/docs/languages/cpp/quickstart/): A guide to quickly get started with gRPC in C++.
3. [gRPC C++ Tutorials](https://grpc.io/docs/languages/cpp/basics/): Tutorials covering the basics and advanced topics in gRPC for C++.
4. [gRPC Best Practices for C++](https://grpc.io/docs/languages/cpp/best-practices/): Recommendations for using gRPC effectively in C++ applications.

These resources will help you understand how to implement and use gRPC in your C++ projects.

https://grpc.io/docs/languages/cpp/


https://grpc.github.io/grpc/cpp/

### grpc java
https://grpc.github.io/grpc-java/javadoc/

### grpc go

https://grpc.io/docs/languages/go/api/


## 按照年份的更新历史 年份 版本 功能点

gRPC 2015 年开源、2017 年进入 CNCF（孵化），长期保持约六周一个版本的稳定节奏。2020~2026 年的演进主线：xDS 服务治理与控制面持续标准化、底层 EventEngine/传输栈重构、各语言栈现代化（C++17、protobuf 大版本升级、后量子 TLS），并持续服务云原生与 AI 场景。

### 2020
- 1.28~1.29（2020-03/04）：首次引入 xDS 客户端支持（xds-experimental 方案试点）。
- 1.30（2020-06）：稳定的 xds URI scheme 正式启用，C++/Python/Ruby/PHP/C# 客户端可从 xDS v2 控制面获取配置并按路由做负载均衡；Python AsyncIO 客户端/服务端拦截器；新增 GRPC_ARG_HTTP_PROXY 通道参数。1.31~1.34（2020 下半年）按节奏持续交付。

### 2021
- 1.38~1.44（2021-05~12）：按六周节奏发布七个版本；xDS 治理能力（负载均衡策略、超时、认证等）自 experimental 逐步转正并扩大语言覆盖，gRFC 提案机制成为特性准入流程。笔记中的 vcpkg 1.37.0/1.41.0 均在该时间线上。

### 2022
- 1.46~1.52（2022 年）：以 EventEngine 异步 I/O 抽象与传输栈/过滤器重构为主线，xDS 能力继续扩展；1.48.0（2022-07）成为 vcpkg 等发行渠道广泛使用的长期稳定版本。

### 2023
- 1.60（2023-11）：双栈 IPv4/IPv6 后端支持（gRFC A61，实验开关）；EventEngine 监听器覆盖 POSIX/Windows 全部默认构建路径；证书吊销 CRL 目录监听；客户端通道闲置 30 分钟后自动转 idle 省资源；升级 protobuf v25。

### 2024
- 1.69（2024-12）：xDS RBAC 的 HeaderMatcher 支持 string_match；pick_first 新实现落地；该版本是最后一个支持 C++14 的 gRPC C++ 版本。

### 2025
- 1.70（2025-01）：gRPC C++ 开始要求 C++17（CMake/Bazel 均需显式指定标准）；1.70/1.69 中已知的 Python 客户端重连缺陷随后在 1.71.2/1.72.2/1.73.1 补丁修复。

### 2026
- 1.76（2026-01）进入 1.8x 序列；1.82/1.83（2026-07/08）：TLS 密钥交换默认启用后量子密码学（PQC）；1.84（2026-09）：xDS 支持服务监听地址匹配通配端口、subchannel 指标（A94）、promise 过滤器新实现进入实验；1.85 pre-release（2026-10，截止本笔记日期）。


## 版本 知识点 论文

gRPC 没有同行评审的顶会论文，其设计思想主要沉淀于官方博客（gRPC: Motivation & Design Principles 原则文档）与 gRFC 设计提案（github.com/grpc/proposal）；底层协议与服务治理机制则有对应的 IETF 标准与经典学术论文可以映射。

- 全双工流式 RPC -> 基于 HTTP/2 单连接多路复用，一个 RPC 即一条独立双向逻辑流，统一 unary / server-streaming / client-streaming / bidirectional 四种通信模式 -> "Hypertext Transfer Protocol Version 2 (HTTP/2)"，RFC 7540（M. Belshe、R. Peon、M. Thomson，IETF，2015；现行替代版 RFC 9113，2022）。
- 基于 IDL 的接口契约 -> proto 文件同时定义服务接口与消息编码，protoc 配合各语言插件生成强类型 stub，客户端存根与服务端骨架跨语言互通 -> RPC 奠基论文 "Implementing Remote Procedure Calls"，A. D. Birrell 与 B. J. Nelson，ACM Transactions on Computer Systems，1984。
- 客户端负载均衡与 xDS -> gRPC 内置 pick_first/round_robin，并可经 xDS 协议从 Istio/Envoy 等控制面动态接收路由、LB 与健康检查配置 -> "The Power of Two Choices in Randomized Load Balancing"，M. Mitzenmacher，IEEE Transactions on Parallel and Distributed Systems，2001。
- deadline 与超时传播 -> 超时沿调用链向下传递、到期即取消，配合 keepalive 控制长尾时延 -> "The Tail at Scale"，J. Dean 与 L. A. Barroso，Communications of the ACM，2013。

总结：gRPC 属于工程实践驱动而非论文驱动的项目，把 1984 年的 RPC 理论、HTTP/2 传输标准与 xDS 治理机制工程化为跨语言、可生产使用的高性能 RPC 框架。
