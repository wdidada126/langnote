# CS168 Transport 实现及公开测试验证

最终提交 `465c336728c0a353d53ee501a9795ba1f1e8532b`，分支edidada/cs168-labs，[Actions 47219983793](https://github.com/edidada/cs168-transport/actions/runs/47219983793) completed/success。

来源[官方2024公开起点](https://github.com/berkeley-cs168/cs168-sp24-transport-student/tree/c8ee8c3c5975492e8e40350c446d8d1bca01c46f)，不是2026新版。实现原student_socket.py标记的九阶段：主动握手、接收缓冲/乱序重组、分段发送、ACK及通告窗口、主动/被动/同时关闭、重传队列与指数退避、RTT/RTO估计及Karn采样。按[RFC6298](https://www.rfc-editor.org/rfc/rfc6298.html)估计先更新RTTVAR再更新SRTT，RTO限制在原常量1至60秒。项目仅部分实现TCP，不宣称完整RFC兼容。

最终原九阶段30个配置全部执行，严格要求进程退出0和原测试器输出“All checks passed, test PASSED”；原测试/配置/POX框架/基础socket类与队列、FIN控制、序号工具均保持，基础/helper类AST与原起点一致。仅student_socket.py及新增独立workflow变化；workflow内嵌验证代码，没有新增课程Python工具文件。环境Python3.8/Ubuntu22.04。

独立审计发现原pop_upto按段起点出队会丢掉部分ACK后的未确认尾部，已在自己的ACK处理阶段修正：只移除全确认段，部分确认更新队首序号并保留剩余payload。独立远程测试普通序号100→ACK180及回绕4294967246→ACK30，均留下120字节尾部。独立测试曾因未初始化POX core失败，后采用框架自带unittest初始化入口；不将该启动失败写成协议测试已复现。

[最终32份原工件及SHA256](CS168-transport-evidence/final-47219983793/audit.json)，包含30配置日志、汇总和独立边界结果；早期逐阶段与失败工件一并保留。运行是原POX TCP/IP模拟网络，不是现实互联网端到端互通，也未运行官方私有grader。原Base.shutdown占位等未列入九阶段的接口保持原样，未声称完整socket API实现。无课程提交；本地只源码/AST/工件审计，全部协议执行在Actions。

CS168 Routing原62项虽通过，动态拓扑第五轮缺失ping仍未修复，课程与整体目标未完成。
