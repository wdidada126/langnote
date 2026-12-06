# CS346 RedBase：组件回归与64位匿名页修复

当前分支 `edidada/cs346-labs`，源提交 `2ce1649ea42f6bf9bee9277cbe5f86ae06f2b048`。最终组件回归提交 `5f93357fdf7b993aea40d67414816218253a39e7`，[Actions 47588293756](https://github.com/edidada/cs346-redbase/actions/runs/47588293756) completed/success。只在GitHub Actions编译运行，本地仅Git静态检查。

仓库README说明这是Spring2011历史完整实现，不能把已有源码说成从零完成的starter。[官方2015课程页](https://web.stanford.edu/class/cs346/2015/)将项目分为PF/RM/IX/SM/QL和自选EX扩展。现阶段完成历史代码的远程构建、测试与实际故障修复，不宣称2015完整课程或EX已验收。

首轮a79696c的47587857913编译与67项GoogleTest通过，但原pf_test3出现段错误。匿名内存块原先把64位指针截断成PageNum，哈希对有符号fd+pageNum求模，可能产生负桶下标。修复使用缓冲槽编号作为MEMORY_FD下的唯一页号，DisposeBlock按指针查找槽再解除pin；哈希改为无符号运算，避免负下标和有符号加法溢出。未修改原测试。

最终远程通过原67项GoogleTest（18套件）和独立2项：10000步匿名块分配/释放、每步核对所有活跃负载；INT_MIN/负数/INT_MAX组合的49个哈希键插入/查找/删除对照。另执行原pf_test1、pf_test2、pf_test3、rm_test和ix_test。Makefile仅将独立测试追加到现有GoogleTest构建，未删除旧测试或屏蔽失败。

完整run元数据、原日志、GoogleTest XML与输出、五个原测试程序日志共9份文件归档于CS346-redbase-evidence/47588293756，audit.json记录SHA256。未把未启用的ASan或未运行的私有测试写为通过。SM/QL独立SQL端到端、EX扩展设计与实际实现仍待核对，故CS346总项保持未完成。
