# BusTub Fall2026 Project2：B+树验收

静态检查更正已补验（2026-12-06）：旧run的AnalyzeTemporaryDtors解析错误使完整tidy结论撤回。最终补验移除失效项，按课程CMake/packages.sh固定clang-tidy15，先--verify-config，再执行原完整规则与WarningsAsErrors；双配置成功，功能/ASan/格式/cpplint也重新执行。

独立分支 `edidada/15445-p2-btree`，starter `c0a5431985287e258a6f25f53d822f0d0d2e63e8`，最终提交 `92fb95657c3ad8e4b23a7bda0dd00c4667c92f52`。[Actions 47585472222](https://github.com/edidada/bustub-lab/actions/runs/47585472222) completed/success，headSha与本地分支和远程一致。仅GitHub Actions编译运行，本地只做格式、lint及Git静态核验。

按[官方Fall2026 P2](https://15445.courses.cs.cmu.edu/fall2026/project2/)完成三类页面、唯一键查找/插入/删除、递归分裂与合并、根更新、跳过墓碑的有序迭代器及乐观页面锁耦合。P1依赖使用已验收分支的ARC、缓冲池、磁盘调度与guard。P2从已有本地edidada/master提取实现并审查修复，不复用旧CI结论。

叶页墓碑维持删除顺序：队列满时只执行最早的删除，物理移动同步更新索引；分裂保留各自队列，借位/合并将donor的删除视为更晚，队列超限按接收方较早项处理。分裂先在临时条目中插入，避免写出物理页面；重复键可恢复墓碑条目。原实现分裂/合并清空全部墓碑的问题已修正。

点查找沿根到叶持读锁交接。常见写入先读内部节点，在父读锁保护下将叶页升级为唯一写锁；需改变结构时重试悲观锁耦合，安全后立即释放祖先。原乐观插入/删除测试的写页面次数断言通过。叶页兄弟锁统一从左到右；删除向左借位/合并前，在父写锁保护下释放并重新获取当前叶锁，避免与正向扫描产生锁序环。迭代器持当前叶读锁获取下一叶后再释放，避免解锁间隙访问已删除页。IsEmpty同时处理所有物理叶条目均为墓碑的情况。

原5份测试文件与starter逐字节一致，全部以--gtest_also_run_disabled_tests运行。Debug/ASan与Release每个配置通过18项原测试：插入4、删除3、并发6、顺序规模1、墓碑4。独立5项测试另放文件：墓碑容量0/1/2/3各12000步固定种子操作，与std::map核对插入返回值、值、点查找、周期全序扫描及最后清空；另以500轮扫描并发30轮删除/逆序插入100键，检查顺序、唯一性和最终全集。

双配置均通过clang-format18、仓库自带120列cpplint、check-clang-tidy-p2及原bustub-btree-bench：100000初始键、1024缓冲帧，--duration 1000，原程序完成读写校验。测得Debug写19005.71/读55800.95次每秒，Release写93268.85/读351783.73次每秒，仅代表该runner的短测量，不等于完整30秒leaderboard或私有压力评分。

完整run元数据、原日志及双配置测试/基准产物归档于15445-p2-evidence/47585472222，audit.json记录逐文件SHA256。严格检查补齐叶页/内部页分裂临时数组reserve；磁盘请求辅助函数保留在缓冲池私有访问边界内。旧47555732869保留功能历史并标记final_head=false，早期47555556147也不是当前HEAD。私有grader、Gradescope提交和正式课程评分未验收；P3/P4与总清单仍未完成。
