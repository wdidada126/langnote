> 2026-12-05更新：框架已恢复并完成本机TCP/Odyssey/map-only/真实葡萄酒与重试/Makefile验证，见[最终报告](CS110-assign8-analysis.md)。下文保留此前阶段记录，不作为当前缺口状态。

# CS110 Lab7：wine mapper/reducer部分验收

提交 `3e655120c4c9f3c815fc023fe954df7f367b994a`，分支 `edidada/cs110-labs`，[Actions 47362593222](https://github.com/edidada/cs110-legacy-starters/actions/runs/47362593222) completed/success，范围仅为两个业务程序及显式分组测试。**Lab7完整框架和真实数据验收未完成。** [讨论题](CS110-lab7-discussion.md)包含Problem1八问及Problem2算法和缺口。

历史社区镜像 xuzheng465/Stanford_CS110 的 `cfb8b5e6de0c64023e00e4599382c11c0339779f` 中lab7仅有PDF，SHA256 `d33677a2e84de9fa8ca703134dcb31385bec8efadcc9e8a8d18afcd27a30983a`。本次新增wine-ratings-mapper.cc、wine-ratings-reducer.cc和独立workflow；没有伪造mr_soln或把分组测试程序命名为原框架。

mapper提取CSV第2/3字段、国家空格转连字符，验证0–100分数；支持字段引号、转义双引号和CRLF。reducer输入一行一个国家及其完整分数向量，long double累加并输出均值，检查key严格排序和有效分数。两者输入/输出文件名接口参照[Stanford后续归档Assignment8](https://web.stanford.edu/class/archive/cs/cs110/cs110.1204/assign8/)，与本地2017讲义的角色要求结合，不宣称原starter逐字恢复。

| 远程证据 | 结果 |
| --- | --- |
| 映射精确比对 | 固定seed的50002条合成记录，8个分块，每条映射结果与独立Python预期字符串完全一致。 |
| 分组归约 | 显式测试程序按key分组后，6国家均值与直接对原记录sum/count比较，相对容差1e-13；结果key排序。不是分块均值再平均。 |
| 数据边界 | 含多词国家、0/100分数、CRLF及被忽略字段中的逗号/双引号。 |
| 无效输入 | 7组：mapper越界/空国家/未闭引号，reducer无分数/越界/非数/未排序；均退出1。 |
| 空输入 | mapper与reducer均成功生成空输出。 |
| 源码 | 两个source.sha256条目与最终git提交原字节一致。 |

测试不包含真实葡萄酒数据，也没有原mr_soln、mrm_soln、mrr_soln、多机任务调度、故障重试、Odyssey词频或原Makefile目标执行。无Memcheck/Helgrind验收；CSV跨物理行记录不支持，符合讲义一行一记录前提。两个程序的额外输入错误检查不等于完整CSV产品库。

已查[2017官方目录](https://web.stanford.edu/class/archive/cs/cs110/cs110.1182/autumn-2017/slides-handouts.html)，其Assignment8链接为 https://cs110.quip.com/JfvPACbPWkuF/Assignment-8-MapReduce ，本次工具无法读取。历史镜像根目录没有assign8，lab7没有框架/配置/数据。后续官方归档可读，但不是2017原框架字节证据，仍需继续找回材料或明确恢复方案。

本地仅源码与JSON/哈希检查，编译及测试全部在GitHub Actions。[原工件与SHA256](CS110-lab7-evidence/final-47362593222/audit.json)，包含全部合成输入、映射、分组及输出，run.json为另取GitHub状态。总目标保持active。
