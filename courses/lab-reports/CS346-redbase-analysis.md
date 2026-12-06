# CS346 RedBase：组件回归与64位匿名页修复

当前分支 `edidada/cs346-labs`，源提交 `2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048`。最终提交 `5ae39de818c9bc7883c9f66bff3a5147f72ef692`，[Actions 47589245094](https://github.com/edidada/cs346-redbase/actions/runs/47589245094) completed/success。只在GitHub Actions编译运行，本地仅Git静态检查。

仓库README说明这是Spring2011历史完整实现，不能把已有源码说成从零完成的starter。[官方2015课程页](https://web.stanford.edu/class/cs346/2015/)将项目分为PF/RM/IX/SM/QL和自选EX扩展。完成历史代码的公开组件回归、独立SQL端到端、故障修复及新增EX块哈希连接；正式课程审批与评分未验收。

首轮a79696c的47587857913编译与67项GoogleTest通过，但原pf_test3出现段错误。匿名内存块原先把64位指针截断成PageNum，哈希对有符号fd+pageNum求模，可能产生负桶下标。修复使用缓冲槽编号作为MEMORY_FD下的唯一页号，DisposeBlock按指针查找槽再解除pin；哈希改为无符号运算，避免负下标和有符号加法溢出。未修改原测试。

最终远程通过原67项GoogleTest（18套件）和独立2项：10000步匿名块分配/释放、每步核对所有活跃负载；INT_MIN/负数/INT_MAX组合的49个哈希键插入/查找/删除对照。另执行原pf_test1、pf_test2、pf_test3、rm_test和ix_test。Makefile仅将独立测试追加到现有GoogleTest构建，未删除旧测试或屏蔽失败。

独立SQL脚本使用SQLite核对24次查询，覆盖建表、插入、筛选、索引点查、连接、更新/删除、索引键变更和drop index；每次查询重开数据库。该对照发现并修复QL先建连接后替换左子节点的悬空引用，以及缺少左归并索引时解引用nullptr的问题。原测试未改。

EX新增EXHashJoin，以至多128条右元组建立块哈希索引，扫描左侧探测，逐块重开左扫描；保留重复键和全部残余谓词，输出明确无全局排序。310条右输入跨越3块，4项连接查询分别运行默认与EX路径并核对SQLite完整多重集，含反向键和残余条件，计划断言确认EX实际启用。docs/ex-proposal.md、src/ex_DOC、docs/ex-demo.sql及src/submit.ex提供设计、接口、内存/I/O边界和演示材料。未声称递归Grace或最优I/O；未将课堂提案审批、现场demo及正式评分写为完成。

最终run元数据、原日志、GoogleTest XML、原程序输出、24次SQL及EX结果等45份文件归档于CS346-redbase-evidence/47589245094，audit.json记录SHA256；旧47588293756标记final_head=false保留组件历史。最终HEAD、远程与run一致。未启用ASan、私有测试和课程正式评分不作通过声明。
