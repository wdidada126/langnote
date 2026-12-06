# BusTub Fall2026 Project4：MVCC验收

独立starter分支 `edidada/15445-p4-mvcc`，起点 `c0a5431985287e258a6f25f53d822f0d0d2e63e8`。仅GitHub Actions编译运行；本地只做格式、lint和Git静态核验。最终提交 `576de180bdeabc134217ffb1dc0ab1a289282539`，[Actions 47587809163](https://github.com/edidada/bustub-lab/actions/runs/47587809163) completed/success，Debug/ASan与Release均通过28项原始测试、4项独立测试、两项短基准和完整静态检查。

按[官方Fall2026 P4](https://15445.courses.cs.cmu.edu/fall2026/project4/)实现时间戳、水位线、undo重建/收集/合并、快照扫描、事务插入/原地更新/删除、写写冲突、提交、回滚、GC、永久主键RID、主键更新与可串行化验证。P1–3前置代码导入同一独立分支验证。

Begin在事务表锁内读取最新已提交时间戳，Commit由提交锁串行发布，先更新本事务写集的元组时间戳，再发布全局时间戳。水位线计数保留原current_reads_成员，另用有序集合维护活跃时间戳，增删O(log N)，查询O(1)。事务管理器读取水位线时持事务表读锁。

快照扫描原子读取元组和undo链接，重建到read_ts；本事务写入直接可见。undo只记录变化列，NULL用精确比较；同事务重复更新合并为一条before image，已记录字段不会被后来更新覆盖或移除。删除保留字节供旧快照重建，复活删除行记录删除标志。写入通过UpdateTupleAndUndoLink条件检查元组元数据和内容，竞争失败taint并抛ExecutionException。

提交前保持临时时间戳隔离；回滚恢复本事务第一条undo之前的状态与链接，新插入行改为删除标记。stop-the-world GC从水位线所需的版本链收集undo所有者，保留RUNNING/TAINTED事务，释放不再需要的结束事务。可串行化读者存活时额外保留其时间窗内写事务，支持后向验证。

主键索引项永久指向同一RID，删除不移除索引；重插入复用删除行并检查唯一性与快照冲突。并发首次插入依靠索引唯一性决定胜者。主键更新先收集目标、删除全部旧键，再插入全部新键，支持键交换。索引扫描对候选RID执行MVCC重建，再过滤残余谓词。

可串行化事务记录顺序/索引扫描谓词。提交锁内检查read_ts后提交的写事务，对每个修改RID在该写事务提交前后重建并匹配谓词，覆盖插入、删除、更新和跨多次更新的中间版本；只读事务跳过验证。失败执行真正回滚。未使用全局执行锁串行化事务。

原6份txn测试与starter字节一致，共28项，包含原DISABLED测试真实启用。独立4项测试：20000步水位线多重集合对照；4线程800次只读事务时间戳唯一性；500组各8次带NULL更新的undo前镜像对照；100轮主键增改删/提交/回滚历史，以std::map核对本事务、最新与跨GC旧快照的全表及16键点查。

严格静态检查使用clang-format18、仓库120列cpplint、课程指定clang-tidy15及--verify-config，执行完整check-clang-tidy-p4原规则。Debug启用ASan。原Terrier两类基准各3秒、2线程、10个账户和100提交门槛，用于功能与并发不变量验证，不代表正式30秒leaderboard、内存排名或私有grader。

完整日志、run元数据和双配置测试/基准产物共20份文件归档于15445-p4-evidence/47587809163；audit.json记录逐文件SHA256。最终SHA与本地/远程及run一致，原6份测试与starter对象字节一致。Gradescope、正式课程评分和私有测试未验收。全部仓库总清单仍未完成。
