# CS149 Assignment2 Part A 公开验证

最终817155db81cf7545c54f3b2760f91f3570aadf52，run43587790740 success且远端HEAD一致。12原同步测试、576组独立bulk launch和9组真实并发/结果可见性检查通过，独立测试使用ASan/UBSan。原Makefile/itasksys/原测试main保持。

spawn每次run创建线程并通过原子计数领取任务，join形成完成屏障。两个pool在构造时建持久工作线程，任务领取及完成计数受mutex保护，回调在锁外执行。finished在runTask返回后增加，等待所有finished才返回，防止把“已领取”当“已完成”。spinning在无工作时yield轮询；sleeping以谓词条件变量等待工作/完成，避免通知先于wait造成丢失唤醒。析构设置stop、通知并join。连续同步调用以caller锁串行化。

原工作负载的时间见各日志。轻任务下创建线程开销可能超过有用计算；pool复用降低这部分成本，但自旋消耗CPU，休眠存在唤醒与互斥成本。当前每任务一次锁领取，极短任务下可进一步优化；不能仅凭正确性声称达到参考性能。12原测试使用4线程/一次计时，非完整性能评测。

独立检查涵盖0任务、少于线程数、不可整除、不同线程数、多次run和析构；原子访问次数验证恰好一次，回调内双参与者屏障拒绝纯串行实现，普通disjoint输出验证run返回后的可见性。ASan/UBSan不能证明无竞争，未运行TSan。回调抛异常/嵌套调用同一pool不作为题目已验证行为。

PartA async接口按题目不需实现；PartB DAG尚未实现。AWS c7g ARM/参考性能未验，不能宣称整个Assignment2完成。无本地编译运行，无新增Python源文件。
