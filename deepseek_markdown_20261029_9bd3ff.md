# 开源大模型能力上限测试：选型与硬件租用方案

> 时间基准：2026 年 10 月 29 日
> 目标：测试不同开源/开放权重模型的能力上限，并在合适硬件基础上评估上线可行性

---

## 一、核心结论

- 真正称得上"最先进"的开源模型数量很少，部分权重尚未完全开放。
- 测试目标从"跑得动"转为"装得下 + 精度不妥协"。
- 当前可获取权重中，建议测试矩阵：
  **DeepSeek V4-Pro（基准上限）+ Meta Muse Spark Open（美国最强开源 + 非 GPU 路径）+ Reflection Beam（Apache 2.0 + 极致速度）**
- Ling-3.1-flash 作为 MIT 许可补充对照。
- Kimi K3.1 Pro 等 2026 年 11 月 4 日权重发布后再加入。

---

## 二、候选模型清单

### 1. DeepSeek V4-Pro
- **许可**：MIT（OSI 认可的开源许可）
- **能力表现**：GPQA Diamond 得分 91.7%；SWE-bench 与 Claude Opus 5 差距仅 0.6 个百分点
- **架构**：MoE，总参数约 1.6T 级别
- **硬件建议**：8×H100 80GB 起租（INT4/FP8 量化版起步）；若量化后能力下降明显，再升级 H200/B300
- **定位**：当前可获取权重中能力上限最高、许可最宽松的基准模型

### 2. Meta Muse Spark Open
- **许可**：Muse Model License（年收入 2000 万美元以下可商用；产品需显示 "Built with Muse Spark Open"）
- **能力表现**：Artificial Analysis 智能指数 39，美国开源模型第一，领先 Mistral Large 4 和 Reflection Beam
- **架构**：816B 总参数 / 42B 激活 MoE，支持 100 万 token 输入
- **硬件建议**：
  - 非 GPU 路径：2×Mac Studio（512GB 内存），4-bit 下约需 1TB 内存，Meta 与 Apple 官方验证路径
  - GPU 云：多卡节点，租用成本较高
- **定位**：美国最强开放权重模型；非 GPU 部署路径独特

### 3. Reflection Beam
- **许可**：Apache 2.0（商用限制极少）
- **能力表现**：Artificial Analysis 智能指数 30；推理速度 228 tokens/秒，完成 Intelligence Index 任务平均仅 1.4 分钟（AA 测过的最快模型）
- **架构**：501B 总参数 / 23B 激活 MoE，专为编程和 Agent 任务设计，支持 100 万 token 上下文
- **硬件建议**：INT4/FP8 量化后对多卡 H100/H200 显存需求低于 DeepSeek V4-Pro，适合"中大规模但速度优先"
- **定位**：延迟敏感型上线场景的首选测试项

### 4. 小米 MiMo-V2.6-Pro
- **能力表现**：BenchLM 开放权重实时榜单第 1（73.5）；Artificial Analysis 智能指数 46（高于 GLM-5.3 的 45 和 Muse Spark Open 的 39）
- **注意**：部分第三方独立评测数据完整度不如 DeepSeek / Meta，建议以自有任务场景为准，不依赖单一榜单
- **架构**：具体参数规模需在 Hugging Face 模型卡核实后匹配硬件
- **定位**：榜单头部候选，但评测证据链需自行补全

### 5. 蚂蚁 Ling-3.1-flash
- **发布**：2026 年 10 月 27 日开源
- **许可**：MIT
- **架构**：约 560B 总参数 / 25B 激活，混合线性 MoE，BF16 权重开放
- **能力表现**：Artificial Analysis Intelligence Index v4.3.2 得分 44（较上版 +3）；AutomationBench-AA 从 62% 提升至 68%
- **定位**：开源第一梯队边缘；MIT 许可最干净，适合商用再分发灵活性要求高的场景，作为补充对照

### 6. Kimi K3.1 Pro（需等待权重）
- **发布**：2026 年 10 月 24 日发布；完整权重 11 月 4 日前发布
- **能力表现**：Artificial Analysis 全球智能指数第 4、开源第 1；Terminal Benchmark 4.0 得分 65.7%（超过 GPT-6 Astra 的 58.2%，略低于 Claude Opus 5.5 的 66.4%）
- **架构**：3 万亿参数，100 万 token 上下文
- **硬件建议**：MXFP4 量化下显存需求 TB 级别，需多节点 B300/H200 集群；建议联系 CoreWeave / Lambda 销售询价裸金属多节点实例
- **定位**：测试矩阵中"能力上限"的基准点；当前仅能用 API 做行为探测，硬件部署测试延后

---

## 三、测试矩阵建议

| 维度 | 模型 | 理由 |
|------|------|------|
| 能力上限基准 | DeepSeek V4-Pro | MIT 许可，GPQA 91.7%，权重已发布 |
| 美国最强开源 + 非 GPU 路径 | Meta Muse Spark Open | AA 指数 39，2×Mac Studio 可跑 |
| 速度优先 / Apache 2.0 | Reflection Beam | 228 tok/s，501B MoE |
| MIT 许可补充对照 | 蚂蚁 Ling-3.1-flash | 560B MoE，10 月 27 日新开源 |
| 榜单头部待核实 | 小米 MiMo-V2.6-Pro | AA 指数 46，需核实参数规模 |
| 未来上限基准 | Kimi K3.1 Pro | 等 11 月 4 日权重发布 |

---

## 四、硬件租用要点

- **DeepSeek V4-Pro**：8×H100 80GB 起租，INT4/FP8 量化版起步
- **Muse Spark Open**：2×Mac Studio（512GB 内存）非 GPU 路径；GPU 云需多卡节点
- **Reflection Beam**：多卡 H100/H200，显存需求低于 DeepSeek V4-Pro
- **Ling-3.1-flash**：规模与 Beam 接近，按 560B 总参数匹配显存
- **MiMo-V2.6-Pro**：先核实 Hugging Face 模型卡参数规模再匹配硬件
- **Kimi K3.1 Pro**：多节点 B300/H200 集群，联系云商销售询价裸金属实例

### 成本提示
- 存储和出网流量可能使实际成本比标价高 20–40%
- 专业 GPU 云（RunPod 等）通常不收 Pod 出网费；AWS 等约 $0.09/GB
- H200 在 2026 年 10 月租金较年初上涨约 143%，能塞进 H100/A100 的模型暂时避开 H200

---

## 五、执行顺序建议

1. **立即开始**：DeepSeek V4-Pro（8×H100）+ Reflection Beam（速度对照）并行测试
2. **同步进行**：Muse Spark Open 的非 GPU 路径（2×Mac Studio）验证
3. **补充对照**：Ling-3.1-flash（MIT 许可场景）
4. **核实后加入**：MiMo-V2.6-Pro（先查模型卡参数）
5. **11 月 4 日后**：Kimi K3.1 Pro 权重发布，加入能力上限基准测试
6. **API 预探测**：Kimi K3.1 Pro 和 DeepSeek V4-Pro 可先用在线 API 做行为探测，确认值得后再投入硬件租用成本

---

## 六、注意事项

- 部分模型（MiMo-V2.6-Pro）的第三方独立评测数据完整度不足，测试应以自有任务场景为准
- 量化版（INT4/FP8/MXFP4）需单独验证能力是否明显下降，再决定是否升级硬件
- MoE 模型显存按总参数准备，计算按激活参数走
- 预留实例仅对持续满载负载划算，闲置照样计费