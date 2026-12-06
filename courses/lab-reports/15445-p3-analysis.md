# BusTub Fall2026 Project3：执行器与优化器验收

独立分支 `edidada/15445-p3-execution`，starter `c0a5431985287e258a6f25f53d822f0d0d2e63e8`。最终提交 `5e8f089973517beaa4fe41fb0f5e49e31695ec9e`，[Actions 47586070957](https://github.com/edidada/bustub-lab/actions/runs/47586070957) completed/success，Debug/ASan与Release均成功。全部编译与运行在GitHub Actions完成，本地仅做格式、lint、Python AST与Git静态检查。

按[官方P3](https://15445.courses.cs.cmu.edu/fall2026/project3/)实现顺序/索引扫描、插入/更新/删除、聚合、内外排序、TopN、嵌套循环/索引连接、分区哈希连接、窗口函数及三类优化规则。P1/P2前置代码与P3同分支编译验证，P4事务功能尚未引入。

索引优化器将AND/OR常量等值条件展开成有上限的候选约束，保留完整残余谓词；选择各OR分支均可使用的最长前导索引列。完整键调用ScanKey，复合键前缀从B+树下界开始并在前缀改变时停止；多探测结果按RID去重。无法安全建立前导约束时保留顺序扫描。

更新先收集目标元组，避免更新过程中重新读取新元组的Halloween问题。聚合键将两个NULL视为同组，连接键NULL不匹配；COUNT列处理非空组中全部NULL的情形。空输入聚合保持原课程测试约定。排序比较器处理显式NULL顺序与多列方向，窗口函数处理分区、排序同值组及RANK。

外排序的初始排序块按一页实际序列化容量限制，使用支持变长元组的紧凑中间页，执行二路磁盘归并。run持有页所有权，移动转移所有权、归并及析构回收临时页。哈希连接先按16个分区落页，每次仅将右分区的一页元组建表，再扫描对应左分区；偏斜时通过重复探测保持元组负载内存上限。页ID和左侧匹配位图仍使用额外内存。该实现未宣称递归分区最优I/O或leaderboard性能。

原22份p3 SQL文件保持starter原样，共253条query记录，两种配置全部通过。独立测试由CI运行Python标准库SQLite生成，固定种子15445，99次结果对照，覆盖NULL/复合连接、分组、索引OR/前缀及更新删除后探测、变长外排序、TopN、窗口和偏斜LEFT JOIN。独立测试使用16帧和文件磁盘后端，并断言发生磁盘写入与临时页删除。最初内存磁盘后端DeletePage为空操作，其删除计数不能作为资源回收证据；已更正验证后端。starter不支持投影外排序列，独立VARCHAR降序LIMIT测试显式投影排序列，保持该项结果验证。

两种配置均通过完整严格静态检查。工具固定课程CMake及安装脚本指定的clang-tidy15，移除不被工具识别的旧AnalyzeTemporaryDtors配置项，先执行--verify-config，再运行完整原规则与WarningsAsErrors。格式使用clang-format18及仓库自带120列cpplint。早期配置解析报错的tidy结果不算通过。

完整run元数据、原始日志、双配置22份原SQL输出、独立SQL/SQLite元数据及测试日志共54份文件归档于15445-p3-evidence/47586070957，audit.json记录逐文件SHA256。原测试与starter的Git对象字节一致；证据入库后再次按Git对象核对哈希。此前失败的中间提交不算最终验收。

私有grader、Gradescope及正式课程评分未验收。P4及全部仓库总清单仍未完成。
