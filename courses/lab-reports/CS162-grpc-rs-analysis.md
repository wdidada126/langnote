# CS162 Rust gRPC：异步KV与真实并发网络测试

最终提交 `033e3d25f26c120504845f219ed99ce1cdf0af8b`，分支edidada/lab-grpc-rs，[run43663727159](https://github.com/edidada/cs162-homework/actions/runs/43663727159) completed/success；local/remote/artifact HEAD一致。工作区D:/develops/git/github/c/cs162-lab-grpc-rs，官方起点29e02c39bd3ee6a11db4e5c1bf57e20b2d096194。

## 官方范围与实现

按[官方gRPC Lab](https://cs162.org/static/hw/lab-grpc-rs/)的[KV要求](https://cs162.org/static/hw/lab-grpc-rs/docs/kv-store/)完成proto的Echo/Put/Get及对应Request/Reply，bytes字段生成Vec<u8>，Put为空reply，保留Example原协议及字段号。只修改要求的proto、server.rs、client.rs，另新增独立测试与工作流。

服务端KvStore增加Arc<tokio::sync::RwLock<HashMap<Vec<u8>,Vec<u8>>>>，derive Default在start构造时初始化共享空表；Put写锁内insert覆盖，Get读锁内clone出独立值，返回前释放锁。不存在严格返回Code::NotFound和“Key does not exist.”。Echo原样返回字符串。handler锁内没有网络await，异步读写锁避免阻塞运行时线程。

客户端保持原函数签名，真实connect固定SERVER_ADDR，再调用tonic生成stub，提取响应；错误经anyhow传播保留tonic::Status。没有本地缓存替代RPC。

原src/test.rs、lib.rs、两个bin入口、Cargo.toml、Cargo.lock和rust-toolchain.toml保持逐字节不变。远端使用原Rust1.99.1和cargo --locked，原build.rs生成protobuf代码，没有手写生成物。所有编译/测试只在GitHub Ubuntu24.04，本地不编译运行，无新增Python源文件。

## 远端证据

先cargo build --locked启动原server二进制，经真实127.0.0.1:10162接入，再cargo test --locked -- --nocapture。原3测试Example/Echo/KV均通过，未替换断言。

新增network.rs一个多线程Tokio集成测试：16客户端task各独立二进制键，20轮覆盖PUT后GET逐字节比较，共320轮；包含NUL及255。随后空键覆盖长度0/1/4096/65536/1048576字节值，模式覆盖全字节；中文/emoji/NUL字符串echo精确相等；缺失键检查tonic状态码NotFound及完整错误消息。测试调用公开client函数，经独立server进程与HTTP/2真实网络，不直接调用handler。

3个原测试及1个自定义测试均成功。测试数量不能扩写为数百个独立test函数；320是循环覆盖读写次数。cargo build与tests完整日志、server输出和commit保存在证据目录，SHA256由JSON记录并复核Git blob。

## 边界与下一步

这是内存KV，重启后丢失，无认证、持久化、复制或容量限制。并发用独立键，未做同键多写者线性化历史验证、取消/超时、4MiB以上默认gRPC限额边界、断线重连或分配失败注入；私有grader未执行。原Example的u32最大值加一行为未改不在新增功能证明范围。没有Miri、sanitizer或模型检查，不能以Rust类型安全代替全部运行边界。

公开Echo/Put/Get范围实现及原/自定义网络证据已取得；全课程仍未完成。下一步审计CS162 Rust HTTP及其余未完成公开实验，保留C HTTP生产边界和CS149设备等未验范围，继续独立分支/远端验收/中文归档。
