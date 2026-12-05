# BusTub Fall2026 Project1：ARC缓冲池验收

静态检查更正（2026-12-06）：该run的clang-format和cpplint有效，但tidy日志出现AnalyzeTemporaryDtors配置解析错误，原“完整tidy通过”结论撤回；功能/ASan测试证据仍有效。已安排兼容配置与固定工具版本的严格补验，完成前不把tidy记为已验收。

独立分支 `edidada/15445-p1-arc`，starter `c0a5431985287e258a6f25f53d822f0d0d2e63e8`，最终提交 `5174234a498c16507236f67552f03d1ea77a3b1d`。[Actions 47554526943](https://github.com/edidada/bustub-lab/actions/runs/47554526943) completed/success且headSha与分支/远程一致。仅远程编译和运行；本地只检查格式、lint和Git。

按[官方Fall2026 P1要求](https://15445.courses.cs.cmu.edu/fall2026/project1/)实现ARC四列表及ghost自适应、磁盘请求队列、缓冲页映射/固定/替换/脏页落盘、页面guard RAII与移动、删除和flush。ARC缓存命中用iterator map做常数时间移动；ghost命中按移除前大小调整target，最小步幅1且夹在容量范围内。原始样例把capacity=7时的frame7当合法标识符，因此ARC接受非负frame标签，不把标签误用为数组下标。

缓冲池和guard代码从已有本地edidada/master实现提取到独立starter分支，再审查修复；不是复用旧CI结论。修复安全FlushPage原先持有pool latch等待page latch的死锁：先在池锁内固定已有frame，再释放池锁等待页面读锁，完成后由guard解除固定。is_dirty改为atomic以支持并行reader检查/flush；unsafe flush先exchange清除，避免完成后覆盖新设置的dirty。unsafe接口仍要求调用者协调页字节访问，不承诺在并发写入裸内存时生成一致快照。

原5份测试文件均与starter逐字节一致，使用--gtest_also_run_disabled_tests真实执行。每个配置通过14项原始测试：ARC3、ARC性能1、disk scheduler1、page guard2、buffer pool7。ARC对262144帧进行十轮访问，平均Debug/ASan 0.0894秒、Release 0.002秒，低于原3秒断言；只是特定runner测量。

另有2项独立回归：4帧/64页、4000次固定种子随机读写和最终全页对照，覆盖脏页反复淘汰持久化；线程持write guard时另线程safe flush，持有者仍能Flush/Drop并让等待者完成，检查锁顺序和pin归零。双配置还执行8 scan+8 get、1ms延迟、1秒测量的原bpm-bench，完成其数据校验；这不等于官方三轮30秒leaderboard或内存预算grader。

格式、仓库自带120列cpplint及check-clang-tidy-p1均成功。docs/p1-design.md已写明锁序、O(N)元数据、功能边界和AI使用。完整日志、原测试输出、性能/基准结果、run元数据及逐文件哈希见15445-p1-evidence/47554526943/audit.json。私有测试、Gradescope正式提交、课程评分和硬性峰值内存预算未验收。P2–4继续，总清单未完成。
