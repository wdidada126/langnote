# CS162 HW3 HTTP：服务、代理与四种并发模型

最终提交 `1929ee293a05e14e2f555c9e066427fcc68a4bbd`，分支edidada/hw-http，[run43662800842](https://github.com/edidada/cs162-homework/actions/runs/43662800842) completed/success，远端HEAD一致。官方起点29e02c39bd3ee6a11db4e5c1bf57e20b2d096194，工作区D:/develops/git/github/c/cs162-hw-http。当前[官方说明](https://cs162.org/static/hw/hw-http/)编号HW3，Memory编号HW4。全部构建/运行在GitHub Ubuntu24.04，本地仅编辑与检查。

## 实现

- bind/listen启动IPv4服务；文件open/fstat检查后按真实字节数发Content-Length，read/write循环处理短写和EINTR。目录有index.html时优先返回，否则readdir列举即时子项及父目录链接；链接修正为根路径相对形式。不存在返回404，保留路径含..拒绝，非GET返回405。
- 请求解析由单次read改为逐字节累计完整头部，支持TCP请求分段到达；避免只读取请求行后关闭时残留请求头导致RST。请求对象零初始化，错误路径及处理完成后释放method/path/对象。
- 按[代理要求](https://cs162.org/static/hw/hw-http/docs/tasks/proxy/)保留原DNS/连接代码，以两个pthread分别read/write双向转发；任一方向结束或出错shutdown两端唤醒另一方向，join完成后由处理器close，避免工作线程关闭fd后被重用的竞争。支持上游先发数据和同连接多轮交互，不使用select/fcntl实现代理。
- fork子进程关闭监听端，处理后_exit；父进程关闭接入端继续accept，SIGCHLD忽略以自动回收。threadserver为每连接创建detached线程，独立堆参数避免accept循环覆盖。poolserver初始化固定N个工作线程，经原wq_pop条件变量阻塞取任务，主线程仅接收和入队。

Makefile、wq.c/h及utlist.h保持原样。libhttp接口不改，修复其分段解析/内存释放；原gethostbyname2连接块保持，DNS错误仍沿用模板退出进程行为。没有新增Python源文件，测试Python仅内嵌shell脚本。

## 远端证据

四个原Makefile目标均编译通过，无构建警告。tests/http.sh逐一运行：根/子目录index（有无尾斜杠）、空文件及Content-Length、2MiB全部字节模式文件逐字节比对、404/403、目录列举、四段慢速发送请求、12并发客户端共60次读文件、三种并发模型在一个半请求阻塞时仍能处理另一请求。

poolserver检查/proc task数为4（3 worker+1 main），再建立3个半请求占满worker，第四请求必须尚未完成；补全一个半请求后第四请求成功。此检查证明文件服务的固定并发上限与阻塞出队行为。代理每连接另有两个转发线程，不能把代理总线程数也称为N+1。

代理检查四模型各使用本机真实TCP上游：上游先发送hello，随后同连接三轮100000字节二进制帧逐字节双向比对。不是外网服务的可用性测试，也不是用HTTP解析模拟转发。

首版cbbf103/run43662775374通过；最终修复目录href多余前导斜杠形成网络路径风险，并补线程池占满行为后，以1929ee2重跑全部检查成功。

## 性能采样与解释

[官方性能任务](https://cs162.org/static/hw/hw-http/docs/tasks/performance/)要求ab比较模型。本轮均为loopback、10字节index，ab -n 500 -c 10，pool=3；每模型一次，全部Failed requests=0。

| 模型 | req/s | mean time/request ms（含并发因子） |
|---|---:|---:|
| httpserver | 13772.59 | 0.726 |
| forkserver | 7472.61 | 1.338 |
| threadserver | 12829.72 | 0.779 |
| poolserver | 20563.44 | 0.486 |

这是小响应、热缓存、单次采样。pool避免每请求线程创建，fork需要创建地址空间/进程，可能解释本次差距；未做profiler不能当作已证实的耗时分解。basic在无慢请求时可凭低调度开销超过thread；遇慢客户端会串行阻塞。高n/c时basic排队增长，fork/thread可能因进程/线程资源压力受限；pool限制并行handler数量但模板队列无界，等待和fd占用仍增长。这些是机制分析，本次未实测极端负载。

下一步按官方建议增加n/c及pool大小变化、较大响应，保存重复采样，并补消毒器、连接失败/异常断开、队列压力及URL/目录链接边界。当前未验证私有grader，不能宣称整个HW3验收完成。

## 实际边界

不支持完整HTTP/1.1、chunked、TLS、请求体/keepalive文件服务；代理按字节转发可多轮，任一端EOF即终止双方，遵循当前课程要求而非透明半关闭隧道。目录名HTML转义与百分号编码、符号链接越出根目录、路径正规化/沙箱、请求超时、无界队列/创建失败和并发DNS均未硬化。模板gethostbyname2可能涉及共享返回缓冲，尚未并发DNS压力验证；不能作为生产服务器。没有ASan/UBSan/Valgrind覆盖本轮网络路径。

原始日志及ab结果SHA256在JSON；证据*-text，并核对Git blob与磁盘原字节。全课程目标及CS162其他实验保持未完成。
