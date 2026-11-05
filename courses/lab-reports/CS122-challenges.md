# CS122 剩余两项 Challenge：官方要求与输入核查

2026-11-05重新读取 Caltech CS122 当前公开目录及 Winter2019 说明：[Challenge1](https://courses.cms.caltech.edu/cs122/assignments/challenge1.html)、[Challenge2](https://courses.cms.caltech.edu/cs122/assignments/challenge2.html)。页面分别标注2019-01-25与2019-02-09更新，属于该课程历史公开版本。两项仍未完成，未增加完成总数。

## Challenge1：TPC-H 导入

官方测试固定10 MiB缓存。步骤为导入八表、逐表ANALYZE、关闭、重启；这四步计时，然后核查总行数及分组查询，记录datafiles总大小。最终目标包括事务、索引与键约束全部启用；早期允许关闭部分功能的测试只能作为阶段进度。

已实际下载官方 make-tpch.sql（3639字节，SHA256 `83928ef0f06ffd6b5114c856b7d9d1e3a6341483183669c8de991cf7392b9a0d`）及 SF0.01 s-0.01.tbz（1904784字节，SHA256 `6828f5f22d073f85c22990471d854a77ec55c8c34390afbf9dd8ec201d60b472`）。归档内8个SQL文件逐行均为对应表INSERT：region5、nation25、supplier100、customer1500、part2000、partsupp8000、orders15000、lineitem60175条。这里只核查输入，尚无数据库导入结果。

后续需要独立edidada/challenge1分支与workflow，Actions中下载固定哈希输入，分别保存阶段配置、导入/统计/关闭/恢复时长、全表/分组正确性及存储大小。HW7默认关闭BTree索引，当前尚不能据此声称全部特性的一致性已实现。

## Challenge2：TPC-H 查询

官方要求至少SF0.01、先ANALYZE，再尽可能执行22条查询，逐条检查结果和时间。已核对高级功能需求：Q2/4/17/20/21/22相关查询；Q8/12/14的CASE；Q15视图；Q7/8/9的通用EXTRACT；Q22的SUBSTRING。需要保留所有22条的解析/规划/执行/超时/结果状态，不能仅给成功子集而省略未支持项。

当前只读取要求并核查Challenge1输入，完整查询源码与独立对照结果仍待准备；没有在本地执行SQL、编译或性能实验。后续使用独立edidada/challenge2分支和workflow。学校竞赛排名及正式提交没有执行。

文件清单、各SQL哈希、静态INSERT条数和要求摘要见 [来源记录](CS122-challenges-source-audit.json)。
