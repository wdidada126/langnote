# CS162 Rust HTTP 请求分片与异常连接补验

最终提交 `3b587398dbaf7f6f847500a71c02a18c5ad9daa6`，edidada/hw-http-rs，[run43673755313](https://github.com/edidada/cs162-homework/actions/runs/43673755313) completed/success；本地/远端/artifact HEAD一致。所有编译运行在GitHub Ubuntu24.04，本地仅编辑、静态检查及artifact核对。

原解析器看到任意CR便停止，未确认完整请求头；若请求头分段到达会提前响应，关闭socket时也可能留下未读头部。现保留1024字节上限，逐字节读到CRLFCRLF，EOF前未完成、超限、请求行字段不完整/过多及版本非HTTP/1.0或1.1均拒绝，通过现有handler返回400。文件仍用独立1024字节缓冲流式发送，未改变目录/统计实现。

远端在原12测试与既有网络回归之外增加：GET分为五段发送，CRLF本身跨多次send，完整头后响应正确；四例截断请求、无效请求行、无效HTTP版本、1024字节无终止头返回400；20次GET大文件后SO_LINGER=0触发RST，随后正常GET仍成功；提取listing href，确认文件和父目录链接并真实GET其内容。原2MiB文件、100并发读取、慢请求不阻塞、精确stats非自计数也重新通过。

坏请求与RST发生在已有精确统计断言之后；本轮不宣称验证了异常断开后完整状态计数，计数仍定义为开始响应而非成功交付。原测试、Cargo.toml/Cargo.lock/Rust1.66.1保持不变，没有新增Python源文件；网络Python内嵌shell。

完整header上限是1024字节，超长合法请求仍返回400；未提供请求超时、完整HTTP/1.1/request-body/keepalive、URL解码、HTML转义、符号链接沙箱或特殊文件支持。不将四个坏请求推广为所有恶意输入覆盖；未执行私有grader、sanitizer或系统调用失败注入。单字节读实现优先保证教学解析边界，未做其性能优化测量。

JSON的SHA256覆盖原build/tests/runtime/server/commit，*-text保留字节并核对Git blob。公开范围已有分片/错误/链接证据，后续推进CS162 proj-pregame及其他公开项目，先审计官方要求/AGENTS/测试入口；全课程目标未完成。
