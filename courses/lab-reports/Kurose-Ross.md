# 自顶向下网络实验

当前9e官网公开编程入口 https://gaia.cs.umass.edu/kurose_ross/programming.php ，RDT原Python lab_only归档已导入，原文件日期2022，不标成2026期次。只导入RDT，其他套接字及视频实验尚待实现。

RDT Alternating Bit：`44cca367424f8c1172e5eb568679e3df2d5e7e87`，[Actions成功](https://github.com/edidada/kurose-ross-official-labs/actions/runs/41641950074)，[报告](https://github.com/edidada/kurose-ross-official-labs/blob/edidada/rdt-alternating-bit/reports/rdt-alternating-bit.md)。12个种子×5组丢包/损坏=60组，每组200消息，另有1500消息绕回及空流。严格逐字节检查按序、无重复、无遗漏；所有协议状态为实例变量。

原Simulator.run在最后一条应用消息交给发送端时停止；独立测试继续分发已有网络/定时事件并停止应用新流量，待排空后核对全部结果。未改模拟器网络行为，不将CLI中未排空统计冒充最终投递率。本地未执行实验。
