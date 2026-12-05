# CA Fall2026 Lab1：实现中

官方要求：[Lab1 Memory Hierarchy](https://safari.ethz.ch/architecture/fall2026/lib/exe/fetch.php?media=lab1_ca_fall2026.pdf)。

仓库 `edidada/eth-ca-f26`，分支 `edidada/eth-ca-f26-labs`，提交 `3f6f7a5496eb3c3a013c5daeb6e9f93d9aa67171`。

本阶段实现保留 dirty bit 的 LRU 提升、带脏淘汰地址返回的插入接口和标脏接口。原始课程输入和 run.py 未修改。本地未构建或运行课程代码。

[Actions 47517966306](https://github.com/edidada/eth-ca-f26/actions/runs/47517966306) 在该提交完成成功：ASan/UBSan 缓存断言与模拟器编译。覆盖子块命中、LRU、脏位移动、干净/脏块淘汰、淘汰地址和独立集合。原始日志、run.json 与日志哈希保存在相邻 evidence 目录。

## 内存层次实现与远程回归

后续提交 `06b91933f68ad9133c9eb047cfa6a167f60863df` 已集成 L2/MSHR、DRAM 调度、管线异步 fill/cancel、写回与刷新。命令/数据总线和 bank 采用未来时间段预留；刷新优先且阻止同 bank 的其他请求；被分支取消的请求仍填入 L2。

[Actions 47518401274](https://github.com/edidada/eth-ca-f26/actions/runs/47518401274) 在该提交完成成功：缓存 sanitizer、闭行/行命中/行冲突延迟、双 bank 共享数据总线、16 个 MSHR 耗尽和刷新阻塞断言。`MODEL_WRITEBACKS=0/1` 与 `REFRESH_INTERVAL=0/1000` 四种组合各通过 95 个原输入的寄存器结果对比，baseline 从原始 starter 提交单独构建。日志管道启用 pipefail。所有构建与运行均在 Actions 执行。

### 测量结果

| 输入 | WB=0,刷新=0 周期 | WB=0,刷新=1000 | WB=1,刷新=0 | WB=1,刷新=1000 |
|---|---:|---:|---:|---:|
| refresh/load_stream | 10929909 | 13139995 | 10929909 | 13139995 |
| writeback/rmw | 10995646 | 13141437 | 24828048 | 22769648 |
| writeback/store_stream | 5431887 | 6569560 | 11409187 | 10695719 |

`load_stream` 没有 DRAM 写操作，开关写回不改变结果。`rmw` 在写回开启时调度 57344 个写请求；`store_stream` 为 24575 个。结束时不刷新缓存脏块，也不等待全部未完成请求，所以调度计数不等于所有创建的请求。

上述输入中，刷新开关不改变 L2 hit/miss 数；`load_stream` 为 32767/65538，另外两项为 0/65538、0/32770。开启刷新使只读流变慢；在写回开启的两个流上反而减少周期。这与刷新关闭行缓冲、改变后续请求的冲突与调度有关，属于模型测量现象；尚需更细的独立调度 oracle 验证，不能推广为真实硬件结论。

## 最终公开范围验收

最终提交 `7bc7a60f7b36b95504bac2ce23512ab9d5fb55b2`，最终 [Actions 47518934637](https://github.com/edidada/eth-ca-f26/actions/runs/47518934637) 完成成功。新增独立断言覆盖行命中优先于内存阶段、读优先于写、内存阶段优先于取指阶段，以及指令 fill 当周期的跨块取消和同块保留。发现并修复了同周期 MSHR 复用边界；done 位现在在 DRAM 传输结束时置位。

四种宏组合各 95 个原输入的架构回归全部通过。课程原始 inputs 和 run.py 保留不变。缓存、内存和管线断言均通过 ASan/UBSan。测量结论与前表一致。

要求的两页 [report_writeback_refresh.pdf](CA-lab1-evidence/47518934637/artifacts/lab1-results/report_writeback_refresh.pdf) 由最终提交的 CI 根据实测 metrics 生成，已渲染两页逐页检查，无溢出或截断。源码、运行编号、机制、对照测量、解释和验收边界均写入 PDF。

`CA-lab1-evidence/47518934637/` 保存最终 run.json、audit.json、原始日志、四组 metrics 和测试日志、PDF 及其两页渲染图。audit.json 记录全部工件 SHA256。台账已记录 **Lab1 公开自学范围验收**，Lab2 仍待实现。此结论不覆盖私有 timing grader、穷举时序证明、正式课程提交或可选 extra credit。
