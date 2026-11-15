# CS162 RPC Lab：XDR、二进制KV和真实UDP/TCP

最终提交 `e510ff0935649cb0e1a27a63c9f35b4b62210cc3`，分支edidada/lab-rpc，[run43663287052](https://github.com/edidada/cs162-homework/actions/runs/43663287052) completed/success。本地HEAD、artifact commit及远端HEAD一致。官方起点29e02c39bd3ee6a11db4e5c1bf57e20b2d096194，工作区D:/develops/git/github/c/cs162-lab-rpc。

## 实现与官方要求

依据[官方RPC Lab](https://cs162.org/static/hw/lab-rpc/)及[KV规范](https://cs162.org/static/hw/lab-rpc/docs/kv-store/)，只修改lab内kv_store.x/server.c/kv_store_client.c，原client.c、kv_store_client.h、Makefile保持。

XDR保留程序号0x20000001、version1和EXAMPLE编号1，新增ECHO字符串编号2、PUT结构编号3、GET字节数组编号4。PUT参数结构包含带长度的key/value buf；不以strlen推断二进制长度。rpcgen在远端原Makefile中生成header、XDR编解码、客户端和服务分发，不手改生成物。

服务端GHashTable使用g_bytes_hash/g_bytes_equal，GBytes复制键和值，replace配合销毁回调释放被覆盖条目；解码参数在RPC结束后回收不会使数据库悬空。GET临时GBytes查找键及时unref，返回值复制到静态结果，下一次GET释放旧payload；缺失键返回长度0。PUT返回非NULL静态地址以保证void RPC实际发送回复。ECHO将输入复制到静态字符串，下一次调用释放前一结果。

客户端ECHO真实调用生成stub，strdup后释放XDR结果并销毁CLIENT。PUT封装请求并等待RPC成功。GET从生成stub的静态descriptor移交payload到wrapper静态descriptor，清空生成stub字段，避免下一次rpcgen memset丢失未释放payload；调用者按原接口xdr_free释放payload，wrapper下次GET也先清理旧值。返回descriptor会在下一次GET复用，不应跨GET保存或并发调用，descriptor本身不能free；这与教学stub静态结果模型一致，不是独立持久对象API。

## 远端运行

GitHub Ubuntu24.04安装rpcbind、rpcsvc-proto、libtirpc-dev、libglib2.0-dev、libnsl-dev。先启动rpcbind和server，rpcinfo确认TCP注册，然后运行原CLI example41→42、echo hello rpc、put/get key/value。

独立C网络测试通过：500次ECHO及二进制PUT覆盖/GET逐字节比对；键包含NUL及0xff，值包含多个NUL且每轮修改一个字节，防止字符串截断或假返回。另检查空键、空值、缺失键及空echo。真实TCP client执行二进制PUT/GET，再用默认UDP wrapper读取同键，验证传输间共享服务端状态。rpcinfo.txt保存UDP和TCP注册，runtime.txt保存成功检查。

测试未直接调用服务端函数，不使用本地字典替代网络；所有构建和执行在Actions，本地仅编辑与读取artifact，没有新增Python源文件。

首版9dbf5a4/run43663180110链接失败，原因原Makefile需要的libnsl开发链接缺失。330ecd1添加libnsl-dev，随后e510ff0补TCP/UDP共享状态检查并最终重跑通过，未修改原Makefile规避依赖。

## 范围与下一步

公开ECHO/PUT/GET行为有实现及真实网络证据；无私有grader、ASan/UBSan/Valgrind、分配失败注入或丢包恢复压力证明。原EXAMPLE的INT_MAX+1不属新增RPC验证，原CLI缺参处理保持，不称所有输入均安全。

服务端按课程单线程svc_run，不提供持久化、复制、认证、容量限制或多线程安全；进程结束后KV丢失。客户端static结果也非并发接口，UDP大报文和极限长度未验。下一步补充RPC消毒器/较大消息及多进程客户端检查，再实现Rust gRPC公开实验；CS162其余项目及全课程目标未完成。

JSON记录原始artifact SHA256，目录*-text保留字节，提交后复核磁盘和Git blob。
