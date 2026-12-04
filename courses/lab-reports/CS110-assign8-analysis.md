# CS110 Assignment8 / Lab7：恢复框架与实际TCP MapReduce

最终提交 `6609c5aa7906f1c724eb70c3067d19607ed2bb05`，分支 `edidada/cs110-labs`，[Actions 47366486483](https://github.com/edidada/cs110-legacy-starters/actions/runs/47366486483) completed/success。完整Odyssey、map-only、真实葡萄酒数据及强制mapper重试、Makefile五个目标通过。这里验收的是恢复并移植后的本机多进程/TCP框架，**不是Stanford myth/AFS/SSH集群或私有评分**。

## 来源与实现

此前xuzheng465镜像没有assign8；本次从pengwubj/CS110的固定提交 `336017592c1413a4be2e58f1f548a8ddd3d906dd` 恢复57个非Python源码/参考程序/配置/Odyssey文件。[恢复清单](CS110-assign8-source-snapshot.json)及课程仓库assign8/SOURCE-PROVENANCE.json保留原哈希。它含社区实现，不能表述为从官方starter独立完成。

已移植：使用仓库assign6线程池及Ubuntu socket++，显式CS110_LOCAL_WORKERS模式启动本机worker但仍通过真实TCP消息协调；默认SSH路径保留。worker数量按配置，节点轮转分配；server运行标记改atomic并在启动线程前发布；mapper失败后不分区，重试时截断各分区避免append重复；C++流式分组替换Python2脚本，reducer检查分组命令退出状态。未宣称解决所有异常或永久worker崩溃。

## 最终远程证据

| 检查 | 结果 |
| --- | --- |
| 完整Odyssey | 原镜像12分块，88571词、9203不同词；8 mapper/4 reducer worker，32哈希分区输出，与独立Python原文本词频逐项完全一致。 |
| map-only | 相同原始输入，中间记录还原全部88571词/9203词频，output目录为空；独立检查而非复用reduce结果。 |
| 真实葡萄酒 | TidyTuesday公开Kaggle镜像，固定提交4dc81d178d8c05b731a9fbbc016b602824909084，Git blob73c5245e75b21d04b438b8384163061e4673fa92，52908706字节；不是原Stanford预切分chunk。 |
| 数据处理 | 129971原记录，63条缺国家/分数单独计数排除；129908有效记录转成id/country/points顺序并分12块，43国家均值与独立原CSV sum/count在1e-13相对容差内一致。 |
| 强制重试 | 每输入块首次mapper写POISON后返回1，12次全部重排；最终key集合/均值及中间总行数129908精确检查，失败数据未污染最终结果。 |
| Makefile | 在Actions执行directories/default/filefree/clean/spartan；编译器/AFS库参数替换为Ubuntu等价依赖，程序及删除探针断言均通过。未把硬编码AFS路径描述成直接可移植。 |
| 参考ELF | file/readelf只检查原mr_soln/mrm_soln/mrr_soln格式和动态依赖，未执行参考ELF或做逐字节对照。 |

原CSV来源：https://github.com/rfordatascience/tidytuesday/tree/4dc81d178d8c05b731a9fbbc016b602824909084/data/2019/2019-05-28 ，该项目注明Wine Enthusiast/Kaggle来源。下载后Git blob校验，SHA256另存wine-oracle.json。原长description等字段被丢弃，避免把原CSV中跨行描述误当作讲义的一行记录；国家和points不改。

## 边界与工件

run47364627922仅构建；47365091764完整Odyssey成功；47365502513增真实葡萄酒和强制重试成功；47366029874增加map-only成功；最终run再增加Makefile目标。只有最终SHA用于当前交付，前序green不替代最终结论。

没有Memcheck/Helgrind/TSan、永久worker死亡恢复、恶意协议、任意目录/命令注入、生产集群或跨主机网络验收。共享路径和shell命令假定可信且无特殊空格；本机模式不验证远端SSH认证/AFS。Lab7讨论见[讨论题](CS110-lab7-discussion.md)，2017原AFS环境及原葡萄酒切块仍无证据。

全部编译/课程程序/框架运行均在Actions，本地只读源码、JSON与哈希/ZIP审计。[最终证据清单](CS110-assign8-evidence/final-47366486483/audit.json)列出973个原文件。为避免把52MB CSV展开进Git，下载工件按原字节无损打包到raw-artifacts.zip；清单记录每个ZIP成员的SHA256及整个ZIP哈希，非GitHub原下载ZIP本身。可解压得到原CSV、中间分区、输出、日志及检查JSON，run.json为另取GitHub元数据。总目标继续，不能扩大成83课程全部完成。
