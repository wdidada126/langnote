# EML Fall 2026 Lab2：剪枝（实现中）

官方导入源见notebooks仓库SOURCE.json。c2b8537已实现细粒度幅度剪枝、Wanda逐输出行mask、基于down_proj输入通道L2范数的结构化重要性，以及activation-scale加权L2通道重要性。

细粒度函数严格采用题面importance > kth threshold规则，因此幅度并列可能比目标多剪，不宣称任意权重均精确达到给定比例；舍入为零时直接保留。Wanda逐行按abs(weight)*sqrt(sum activation^2)稳定排序，剪int(sparsity*输入通道数)，保留原校准流程。结构化评分匹配down_proj输入通道，配套原函数同步裁剪gate/up输出及down输入。

新增远程独立检查覆盖正负权重精确mask、边界比例、并列阈值及通道L2参考。Wanda校准/掩码、真实预训练模型WikiText PPL、微调、敏感度曲线、参数/体积/延迟和书面比较均待验收。模型实验未在本地执行，暂无真实PPL/性能结果，不计完整完成或正式提交。

c2b8537 / 48955966987基础检查成功。6a42905新增真实tiny nn.Module校准路径检查：对gate/up/down每行Wanda mask用独立逐元素排序oracle核对，验证apply后被剪权重为零、校准hooks移除、activation加权通道分数精确，以及原结构化函数的gate/up/down同步形状裁剪与forward有效。夹具不冒充预训练模型或真实PPL。最新远程检查待终态，Lab0原完整训练run48955837566仍运行，未重复启动。


6a42905 / 48956062837终态success，已实际覆盖tiny校准、Wanda mask/应用、通道分数及原结构化裁剪forward。38607f6补齐Q3 self-check的target_sparsity=.6（25项中剪15项，保留10项），新增直接执行原test_fine_grained_prune两次并核对原打印通过标记，未修改原测试定义。原模型为google/gemma-3-270m-it，WikiText-2数据与原30步微调预算已核对，真实模型实验仍未验收；最新公开测试检查待终态。


完整实验前复核发现原evaluate在4000 token预算末段读取至4096并仍除4000。f3b7b1c已将end_loc限制到subset_len，按labels[:,1:]非忽略项数加权窗口loss并归一化，尊重causal shift及上下文重叠。新增4100-token夹具检查最大读取3999，计算出的PPL与3999个有效预测token的显式参考一致，等待远程终态。该更改属于评估正确性修复，不能与旧预算外计算的PPL直接冒充同一口径比较。真实Gemma/WikiText结果仍未生成。


公开测试扩展时误把结构化函数ns查找键改为tuple，38607f6 / 48956163632因此失败；eada03c已恢复单一函数名查找，48987399245最新终态success，覆盖原两项公开剪枝调用、Wanda/calibration、耦合裁剪及修正PPL检查。无真实预训练模型PPL结果，仍未完成完整Lab2。


2026-12-12 真实模型基线已实际尝试：首次88f59e5 / 48989704874因runner提取函数漏传nn命名空间失败，尚未下载模型；3bc76dd修复后48989946294已进入原google/gemma-3-270m-it加载，但Hugging Face返回401 gated repo，需获授权账号认证。两次summary/log原件已归档 EML-lab2-evidence/。未生成真实PPL，不以其他模型替代原题，也未执行剪枝微调/性能验收。最新3bc76dd的Lab0/Lab2独立检查48989946151 completed-success，只证明相应代码检查。Lab0完整包首个范围下载进程已明确失败；已改用保存分片、刷新临时链接的续传下载器，进程仍运行，完整SHA/CRC未确认。
