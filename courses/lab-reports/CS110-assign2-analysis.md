# CS110 Assignment 2 Unix V6 文件系统实现与验证

最终提交 `80752c51b11f5f71513a8ca6eee8a7046915f753`，分支edidada/cs110-labs，[Actions 47335280451](https://github.com/edidada/cs110-legacy-starters/actions/runs/47335280451) completed/success。

来源为[历史starter社区镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，不是2026官方发行。仓库题目PDF标注2017年10月11日截止，SHA256 `9ecf9144d3e25cac71843322ef7dd6e7cc35db1c04f146c72391c88e1aed14b0`。已逐页提取阅读六页要求；原头文件定义32字节inode、16字节目录项、512字节扇区。仓库实际包含三份10MB历史磁盘和gold，纠正此前目录中仅有校内路径、无自学数据的笼统描述；不声称外部官方当前下载已恢复。

只改inode.c/file.c/directory.c/pathname.c并添加独立workflow，原Makefile、头文件、磁盘、gold、CLI及校验和框架保持。实现一基inode索引、8直接块/7单重间接区及第8地址双重间接区、文件尾块有效字节、14字节非终止目录名、绝对路径逐层解析及失败返回。支持重复分隔符，拒绝过长名字、非绝对路径、无效inode和越过EOF块等情况。零数据块指针作为无效映射处理，本次不声称额外稀疏文件语义。

远程使用原Makefile构建，原CLI对三磁盘分别执行-qi和-qp，与gold中对应Inode/Path行逐行比对，六组共1268行一致。basic各15行，depth各12行，dirFname各607行；只过滤gold自身的磁盘头信息，未修改预期数据。原sanity脚本依赖Stanford环境，本次没有称其原服务或私有评分已运行，也未依赖未知参考二进制给出结果。

三份原CLI完整-qip遍历在Valgrind下均0错误、所有堆分配释放，无泄漏。独立远程验证直接从原磁盘字节用struct解析，调用实际编译C共享库API核对全部7456个inode槽、16268个文件块的映射/有效字节/数据、679目录项和634路径（另含重复斜杠及错误边界）。已覆盖direct/single/double三种映射，包含7MB文件；独立解析不调用C寻址函数计算预期扇区。共享库仅在Actions编译运行并作为原工件保留。

原OpenSSL SHA1接口有弃用警告，来自未改校验框架，不称构建零警告。没有当前Stanford私有评分、myth集群验收或课程提交，其他CS110作业尚未实现；有限历史样本不能证明所有损坏磁盘安全或所有平台可移植。全部编译与课程执行在Actions，本地仅题目/源码/哈希及工件审计。

[最终原工件与SHA256](CS110-assign2-evidence/final-47335280451/audit.json)。
