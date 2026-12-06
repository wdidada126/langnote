# BusTub Fall2026 Project0：Robin Hood集合

静态检查更正已补验（2026-12-06）：旧run出现AnalyzeTemporaryDtors配置解析错误，其完整tidy通过结论已撤回。最终补验移除失效配置项，固定课程CMake及packages.sh要求的clang-tidy15，先--verify-config再执行原完整规则与WarningsAsErrors；双配置成功。功能、ASan、格式和cpplint均在新HEAD重新验证。

独立分支 `edidada/15445-p0-robin-hood`，基于原始starter `c0a5431985287e258a6f25f53d822f0d0d2e63e8`。本地目录csdiy-bustub的GitHub仓库已重定向为edidada/bustub-lab，保留现有remote避免影响其他工作分支。

按[官方Fall2026 P0要求](https://15445.courses.cs.cmu.edu/fall2026/project0/)实现固定容量、三态桶、Robin Hood换位、墓碑删除、环回探测、重复键替换、移动后零容量、GetBucket和统计方法。模板定义保留在头文件，支持自定义Hash/KeyEqual；未替换官方默认哈希。其他学期遗留primer占位不是本次Fall2026 P0的要求，未声称已实现。

每个桶拥有独立mutex。冲突操作锁住home到第一个从未使用桶的完整探测链，圆环获取使用try_lock失败释放并重试，避免环形等待。全表统计和Clear按桶序取锁，冲突路径会主动释放，所以不会与环回链构成死锁。无冲突home插入只需一个桶锁。成员数采用缓存行隔离分片，Size锁定全表后获取一致快照；移动操作要求与通常容器相同的独占对象使用权。未声称无锁或保证饥饿自由。

功能提交 `2aa66b040f1a7623751fa0ac59fc7c7dcea99029` 的[Actions 47553728744](https://github.com/edidada/bustub-lab/actions/runs/47553728744) Debug/ASan与Release均成功：16项原始测试、2项独立测试（3万步固定种子高冲突std::set对照及自定义等价类/移动语义）。原始速度测试实测Debug 1.65559x、Release 1.33007x，均超过1.2x门槛；这是特定runner的测量，不是通用性能保证。原始测试未修改。

最终提交 `885a8c7a8cd2bd5ae7580ec7972e0b7e6d75b1bc` 的[Actions 47585221452](https://github.com/edidada/bustub-lab/actions/runs/47585221452) completed/success，Debug/ASan与Release均通过格式、课程自带cpplint、严格check-clang-tidy-p0、16原始测试和2独立测试。速度为Debug 1.60088x、Release 1.86875x，均满足原1.2x断言。原始测试未改；本地未编译运行实验。

严格检查修复桶内字段命名及计数分片的布局填充，保留缓存行隔离。完整原规则未作屏蔽。最初外部cpplint默认80列已更正为仓库120列参数。旧47554227178保留功能历史证据并标记final_head=false；最终证据为15445-p0-evidence/47585221452/audit.json的完整日志、双配置工件及逐文件SHA256。

私有grader、Gradescope提交和正式课程评分未验收。P1/P2严格补验及P3/P4仍继续，总清单未完成。
