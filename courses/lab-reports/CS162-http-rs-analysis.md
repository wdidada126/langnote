# CS162 Rust HTTP：异步流式文件、目录与状态统计

最终提交 `7a40b8910ec7cecac04565281bffc1307dd95eb8`，分支edidada/hw-http-rs，[run43673405803](https://github.com/edidada/cs162-homework/actions/runs/43673405803) completed/success；local/remote/artifact HEAD一致。工作区D:/develops/git/github/c/cs162-hw-http-rs，官方起点29e02c39bd3ee6a11db4e5c1bf57e20b2d096194。

## 实现对应要求

按[官方GET要求](https://cs162.org/static/hw/hw-http-rs/docs/requests/)填充http::end_headers和MIME映射；server监听IPv4并将每个连接交给tokio::spawn，错误记录warn而不退出主接入循环。文件路径添加点前缀，经tokio::fs metadata区分文件和目录。文件使用tokio::fs::File及固定1024字节buffer循环read/write_all，不将大文件整体读入内存；Content-Length来自打开文件metadata。文件/目录不存在返回404。

目录优先index.html，不依赖请求末尾斜杠；无index时tokio::fs::read_dir逐项输出子项和父目录链接，Content-Type text/html。额外拒绝包含..路径段及非GET请求，分别403/405，但不是完整路径沙箱。

按[官方统计要求](https://cs162.org/static/hw/hw-http-rs/docs/stats/)实现HashMap entry计数及Arc<RwLock<Stats>>写锁更新，并实现可选集成：统一响应入口记录状态，/stats优先于同名文件，text/plain状态消息与数量逐行输出，items排序，读取快照后释放锁再发送网络。/stats不记录自身200计数。计数代表开始发送响应的次数，异常断开不保证响应已完整送达。

原src/tests全部保持，Cargo.toml/Cargo.lock和Rust1.66.1保持；build/test均--locked。本地没有编译或执行、无新增Python源文件。源码修改仅http/server/stats三模块，另新增shell内嵌网络测试和独立YAML。

## 远端检查

原12测试全部PASS，覆盖MIME、响应行、空行、参数和统计累加/排序/锁接口。独立网络进程验证根index、子目录有无尾斜杠、空文件、2MiB二进制逐字节、Content-Length、404/403、目录listing、16并发客户端完成100次2MiB读取。

随后/stats必须精确为OK:106、Forbidden:1、Not Found:1，并连续读取两次不变；测试目录刻意创建stats同名文件，证明端点覆盖文件。半请求占住一个socket时另一请求仍能完成，确认异步接入不串行等待。测试通过不等于100个同时handler或所有调度覆盖，100为总请求数。

原始build/tests/runtime/server日志和commit按SHA256归档，*-text保持字节，并核对Git blob与磁盘。全部构建/测试在GitHub Ubuntu24.04运行，CI耗时3m16s终态已确认，未把等待期当成功。

## 限制及后续

沿用原1024字节请求解析器，未专项验证请求分片/超长输入和剩余请求头处理；这些会影响非课程简单GET场景。目录名字HTML转义、URL百分号编码、符号链接越根、请求超时和资源耗尽未硬化。文件打开竞态或读错误会warn并关闭当前连接，未专项注入；不宣称每种内部错误均返回完整HTTP错误页。没有生产负载、sanitizer、Miri或私有grader。

公开主体及可选统计集成已有实现和运行证据，后续补请求分片/异常断开/目录链接可跟随性与并发状态压力，再继续剩余CS162公开实验/项目。全课程目标未完成，C HTTP生产边界与CS149设备性能等缺口继续保留。
