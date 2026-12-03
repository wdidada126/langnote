# CS168 Traceroute 实现与验证

最终提交 `74b093b0a0d35c31f97aa90aa7098fe575a7aa45`，分支 edidada/cs168-labs，[Actions 47217077323](https://github.com/edidada/cs168-traceroute/actions/runs/47217077323) completed/success。

使用[官方2024起点及完整README规格](https://github.com/berkeley-cs168/cs168-sp24-traceroute-student/tree/cc5b943cd4688063e65572a9518c873b5c03e84f)。不将此历史起点称为2026新版；官方README包含测试场景描述，仓库没有公开私有评分器，本次不宣称获得官方满分。

实现IPv4全部字段、ICMP及UDP头解析；IPv4按IHL识别选项长度并拒绝短头。每TTL发三次UDP探测，给各探测分配不同目标端口，按引用原始IP的目的地址/协议和UDP端口关联回包；只接收ICMP TTL超时或端口不可达，过滤外层协议、片段偏移、截断、无关目的地址及旧探测。每探测只计一次响应，路由地址去重，目的主机置于最后；收到目的主机端口不可达后结束，否则最多30跳。正常三回复后不额外select等待。原util.py/README不改；AST去除三个构造器和traceroute后与原起点一致。

远程自建独立检查以struct生成二进制包核对1000组随机IPv4/UDP/ICMP字段；94拓扑覆盖正常、选项、丢包、噪声/截断/错误协议、延迟/重复、多路径、静默路由、循环、缺失主机及正常无额外select。真实原CLI在Linux raw socket loopback得到127.0.0.1。另建src→r1→r2→dst四个网络命名空间及veth，启用两路由器IPv4转发，真实UDP/ICMP返回三跳10.168.1.2→10.168.2.2→10.168.3.2并严格断言。隔离测试仅关闭反向DNS查询避免依赖外部解析，不替换发包、收包或路由内核。

[三份原工件与SHA256](CS168-traceroute-evidence/run-47217077323/audit.json)。模拟不是官方隐藏grader，有限测试不能证明任意恶意流量/互联网路径均正确；没有互联网多站点测量或课程提交。独立端口关联不提供跨运行认证，持续恶意无关流量的资源限制未专门验证。课程程序全部在Actions执行，本地仅静态/工件审计。Routing和Transport仍未实现，CS168及整体目标未完成。
