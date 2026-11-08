# PostgreSQL技术内幕：事务处理深度探索——执行器与存储层交互笔记

ISBN 9787121415616（原书为烈日工作室/王健等人编著版本，章节对应不确定处标注待核实）。本笔记以"执行器（Executor）与存储层交互"为主线，接收计划与接受 MVCC、缓冲管理与 WAL 的联动。

## 一、Executor：拉取式执行器（Pull-based Executor）

- 计划经 planner 产出后放入**Portal（游标门面）**：Portal 是计划与执行之间的封装（Simple/Portal strategy：可一次执行的直接 ExecutorRun，慢查询或游标走 materialize/snapshot），是 executor 的启动接口。
- **.pull 模型（Volcano/iterator model）**：`execProcnode` 按节点类型分发，`SeqNext`/`IndexNext` 等逐元组向上返回；PG 至今仍是**一次一元组（tuple-at-a-time），非向量化（non-vectorized）**执行——与 Doris/ClickHouse 的 vectorized engine 对比是高频考点。
- **Tuple Table（元组表）/ Tuple Slot（元组槽）**：执行状态树里每个 Scan 节点持有 TupleTableSlot，返回行的载体；slot 有 virtual/heap/minimal 等类型，配合 ExecStoreXXX 存取。
- **ExprState 表达式编译**：PG 11 起把 Qual/表达式编译为步骤数组（opcode 步进执行），大幅减少逐表达式递归函数调用的开销——执行器内最重要的近年重构（与 JIT LLVM 编译互补）。

## 二、存储层：Buffer Manager 与访问方法

- **Buffer Manager（缓冲区管理器）**：共享缓冲 shared_buffers，页 8KB；替换算法为 **clock-sweep（时钟扫描，使用计数+引用位近似 LRU）**，不做全局精确 LRU。路径：Buffer Manager → OS page cache → 磁盘。
- **Heap Access Method（堆表访问方法 heapam）**：顺序扫描 `heap_getnext`/seqscan 沿 ctid 链推进，结合可见性过滤；读页须先向 Buffer Manager 请求 Pin，必要时 ReadBuffer 落加载。
- **Index Access Method（索引访问方法 AM API）**：PG 把索引类型抽象为 AM 回调接口；B-tree 内部页（internal page）/叶子页（leaf page）结构与并发页分裂是"执行计划为什么用 Index Scan 快"的底层原因。
- **PG 没有 MySQL 式的 Index Condition Pushdown（ICP，索引条件下推）**：MySQL ICP 把 server 层条件下推到引擎层减少回表；PG 的等价物是**Index-Only Scan + Visibility Map（VM，可见性图）**——全可见页免回表（heap fetch），部分可见页才回表检查 xmin/xmax。此对照是两库面试的差异点。

## 三、MVCC 与事务（双语对照）

- **快照 Snapshot / 多版本并发控制（MVCC）**：每行头部有 `xmin`（创建事务 XID）/`xmax`（删除/加锁事务 XID）；`ctid` 是物理位置标识（page, offset）。可见性检查（visibility check）依赖事务状态：**CLOG/commit log（PG 10 后物理文件为 pg_xact）**记录 in-progress/committed/aborted。
- **WAL（Write-Ahead Log，预写日志）**：脏页刷盘前日志先行，保证崩溃恢复与 redo；执行器产生的每个元组变更都同时是 WAL 记录数（EXPLAIN WAL 可见）。
- **VACUUM 与 MVCC 的"代价"**：旧版本元组（dead tuples）靠 VACUUM 清理；**长事务（long running transaction）持有旧快照会阻止清理**，导致表/索引膨胀与 txid wraparound 风险——"性能问题根因常是 MVCC 副作用"这层因果必答。
- **事务与执行计划的关系**：查询开始时取快照，整个计划执行期间同一快照保证语句级一致性读（PG 无 MySQL InnoDB 的显式 consistent read 命名，但机制对应）；故计划在并发更新下的 Heap Fetch 与 ET 代价会随可见性波动。

## 四、串联："执行器如何与存储层交互"（PG 答案链路）

Executor（portal 启动、execProcnode 拉取、TupleSlot 传递行）→ Table AM / Index AM（heap_getnext、IndexNext，回表与仅索引扫描经 Visibility Map 判断）→ Buffer Manager（Pin 页，clock-sweep 管理 shared_buffers）→ OS page cache → 磁盘；写入路径并发 WAL，读路径与 MVCC 快照协同过滤不可见版本。回答时强调：**PG 的执行器与存储耦合比 MySQL 紧（原 InnoDB 式 Server/Engine 分层弱得多——历史上 Server 与 storage 同进程同术语），AM 抽象提供接口解耦**。

（本文件侧重源码视角的执行器/存储交互；书中各章标题与上述节点的精确对应"待核实"，以 PG 官方文档 src/backend/executor、src/backend/storage 代码路径为最终依据。）
