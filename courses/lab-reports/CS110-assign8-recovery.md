> 2026-12-05更新：框架已恢复并完成本机TCP/Odyssey/map-only/真实葡萄酒与重试/Makefile验证，见[最终报告](CS110-assign8-analysis.md)。下文保留此前阶段记录，不作为当前缺口状态。

# CS110 Assignment8 材料恢复记录

2026-12-04通过GitHub代码搜索找到[公开历史镜像pengwubj/CS110](https://github.com/pengwubj/CS110/tree/336017592c1413a4be2e58f1f548a8ddd3d906dd/assign/assign8%20-%20MapReduce)，固定提交 `336017592c1413a4be2e58f1f548a8ddd3d906dd`。这是额外的社区来源，与此前xuzheng465历史镜像分开，不宣称官方原始发行或题目答案的独立实现。

已提取58个选定文件到本地材料目录 `D:/develops/git/github/ai_agent_scripts/tmp/cs110-assign8-snapshot`：源码/头、Makefile、配置、分组脚本、参考mr_soln/mrm_soln/mrr_soln、Odyssey完整12分块与partial3分块。每个下载字节以Git blob SHA1校验，并记录SHA256；[快照清单](CS110-assign8-source-snapshot.json)保留路径/大小/哈希。没有本地编译或运行这些程序。材料获取程序位于ai_agent_scripts/py/fetch_cs110_assign8_snapshot.py。

## 已确认的Makefile行为

- 默认make构建mr、mrm、mrr和两个word-count程序。
- directories先递归删除files/intermediate和files/output，再重建两个目录；不是仅创建目录。
- filefree删除上述两目录内的生成文件。
- clean先filefree，再删除目标程序、对象、core和Makefile.dependencies。
- spartan先clean，再删除编辑器备份*~。

这些是所恢复镜像Makefile的静态读取结果，尚未运行；不能继续描述为“不知道任何版本精确定义”，也不能当成2017本班原版本已确认。

## 运行依赖与后续工作

Makefile硬编码g++-5、AFS头/库及socket++、threadpool等课程库。mr-nodes会读取/usr/class/cs110/WWW/map-reduce/dead-myths.txt，并探测32台myth；server通过ssh启动worker。现有reducer调用python版group-by-key脚本。必须审查、在Actions隔离环境处理依赖和远程启动，不能直接从当前机器探测Stanford集群。

下一步确认参考ELF动态依赖和源码版本，恢复远程构建/真实TCP worker验证，运行Odyssey map-only/完整作业并独立核对词频，之后接入Lab7业务程序。当前没有执行参考ELF，也没有真实葡萄酒数据，因此Lab7完整验收、Assignment8实现与全课程完成仍未证明。
