# CS162 Project1 公开实现终审：格式与整数边界

最终提交 `c6e7e8e9af4b4877d32b7a4c028856f7e9ae4335`，edidada/proj-userprog，[run43729125324](https://github.com/edidada/cs162-pintos/actions/runs/43729125324) completed/success，local/remote/artifact HEAD一致。

## 源码审查修正

上轮只在create syscall拒绝unsigned值超过INT_MAX，避免off_t窄化为负；继续审查发现filesys/inode.c的bytes_to_sectors在合法非负INT_MAX附近计算size+511时仍会有符号溢出。改为先将非负off_t转换uint32_t再DIV_ROUND_UP。INT_MAX+511可在uint32_t表示，不改变正常小文件算法；创建超出磁盘容量时由原bitmap_scan容量检查返回失败，不人为加入更小文件长度限制。

独立ro-target新增create(0x7fffffff)必须失败，保留create(0xffffffff)检查，随后正常创建/打开一字节文件并验证只读代码页read目标导致受控exit(-1)。最终同HEAD测试PASS，证明本次2MiB测试磁盘下大尺寸失败后仍可创建小文件。不是2GiB真实磁盘创建成功测试，也不证明所有磁盘容量配置。

## 格式验证

使用固定clang-format18.1.8及原src/.clang-format，格式化相对官方起点被本任务修改的13个C/H文件；未重写未修改原测试和全库上游代码。本地只运行格式工具及静态文本核对，没有本地编译、用户程序执行或QEMU。工具是预编译wheel，安装在D:/temp，不在实验仓库新增Python源文件。

最终CI独立format-check安装相同版本，逐文件--dry-run --Werror -style=file全部通过。version/files/result保存在独立artifact，能复核版本及确切13文件范围。不能将此结果推广到所有未改上游文件或未来其他格式工具版本。

## 最终运行证据

同最终HEAD重新构建并完整运行默认make check：95原测试PASS；ro-target/fork-keep两独立Perl检查器PASS，共97份result。独立20轮生命周期压力及实际父先退出顺序断言也通过。结果不是仅沿用格式化之前的绿灯。

原95包括81userprog、1multi-oom、13filesys/base；未配置浮点源文件不自动计入。fork共享file offset、子close后父可读、用户私有页隔离、代码页读目标保护与大create检查分别见原始output。测试不能证明任意调度或所有分配失败；未将压力成功称为完整无泄漏证明。

## 文档和交付范围

[设计说明](CS162-userprog-design.md)、[三概念题](CS162-userprog-concept-check.md)、[报告](CS162-userprog-delivery-report.md)已保存。报告引用的6ab7370是此前证据点，本页及结果JSON提供后续格式/整数边界修正的最终证据；保留历史，不用新结果覆盖旧运行记录。

| 项目 | 状态 |
|---|---|
| 公开参数/进程/文件/fork实现 | 最终HEAD95原测试通过 |
| 报告两个自定义测试 | output/result及潜在缺陷分析已归档，最终重跑通过 |
| 设计/概念/报告Markdown | 已形成实现后可审查文档 |
| 任务文件课程格式 | 13文件固定版本CI通过 |
| 官方事前设计/TA review | 未发生，无法事后伪造 |
| Dropbox模板/15页版式 | 未验证；链接文本访问只得到JS提示 |
| 私有grader/口试/小组评估/课程提交 | 未执行 |

本次完成公开源码和本地文档范围的终审，不称校内正式全部验收。后续进入Project2前先审计当前官方范围、原测试、线程/PCB/页表/文件共享模型，避免把Project1单用户线程假设直接推广。全课程目标继续未完成，Ruby/Java跳过，并行笔记保持。

原始artifact SHA256记录在JSON，*-text保持原字节，归档后核对磁盘与Git blob。所有编译和测试在GitHub Ubuntu24.04运行。
