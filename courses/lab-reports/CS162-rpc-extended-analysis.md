# CS162 RPC 大消息、多进程及ASan/UBSan补验

最终提交 `b0863c75505e904195f2f2a9fdcb1f457233a72b`，分支edidada/lab-rpc，[run43663521940](https://github.com/edidada/cs162-homework/actions/runs/43663521940) completed/success，artifact/local/remote HEAD一致。实现源代码与e510ff0保持，本轮增加测试和CI；本地未编译或执行。

## 运行与断言

普通及ASan/UBSan构建分别启动真实RPC server、重复原500轮二进制覆盖/echo、空键值/缺失值和TCP写入后UDP读取。随后同时启动8个独立客户端进程，每个使用含pid的独立键，依次PUT/GET长度0、1、4096、65536、1048576字节；内容按索引计算，覆盖NUL与所有字节模式，GET校验长度并memcmp逐字节比对。两个构建各40个大消息组合，不等于80种不同功能。

通过原rpcgen生成TCP stub，经rpcbind发现和真实网络编码/解码；没有直接调用server stub。8客户端并发提交，但服务端按课程单线程svc_run串行处理，不能称8个handler并行执行，也不证明同键竞争更新语义。大消息只验TCP，不推断UDP支持1MiB数据报。

ASan/UBSan同时插桩服务端、生成XDR代码、客户端wrapper和独立测试；halt_on_error启用，子进程必须全部成功，服务端保持存活且stderr无对应错误。外部libtirpc/GLib系统库本身没有重新插桩。持续服务进程由脚本终止，detect_leaks=0，未做退出泄漏或内存稳态分析；没有TSan、分配失败注入、丢包/重复RPC及服务端重启持久性测试。

原Makefile、client.c及接口头不改。证据包含16个客户端独立输出、两构建runtime、server日志、sanitized-build、commit及rpcinfo。SHA256记录在JSON，*-text保持字节，归档后核对磁盘与Git blob。

公开RPC功能与本轮扩展运行证据已取得，私有grader仍未执行，单线程内存KV/static客户端结果的边界继续见CS162-rpc-analysis.md。下一步Rust gRPC公开实验：审计proto与tonic实现、独立分支、真实网络和并发客户端验证。全课程目标尚未完成。
