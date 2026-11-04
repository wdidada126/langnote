# USTC 自顶向下网络课程来源核查

核查日期：2026-11-04。本次为来源审计，没有实现或运行实验；不新增实验完成记录，也不把其他教师的课程替换成本课。

## 原条目下载包

实际下载原 CSDIY 链接的 [cn.zip](http://staff.ustc.edu.cn/~qzheng/cn.zip)，大小 52,149,454 字节，SHA-256 为 `8aa9df7838c2591ba56349016543ef10c3b9670b3d5277b2b07532bfa4059d47`。压缩包只有七份 PDF，包括六章讲义和一份合并讲义，没有 Java、Python、C/C++ 或其他源码文件。逐份读取 PDF 页数并检索实验、lab、programming assignment、GitHub 等词，命中仅为讲义中的建筑名称，未得到实验起始代码链接。

文件列表、页数及检索命中保存在[机器审计](USTC-topdown-source-audit.json)。原包仅缓存在 `.git/csdiy-cache/ustc-topdown/cn.zip`，没有将整套讲义重复提交。原 HTTP 地址可下载；HTTPS 访问此前出现 TLS EOF，不据此认定材料不存在。

## 课程归属与排除理由

[官方 MOOC 页面](https://www.icourse163.org/course/USTC-1463123169?tid=1475610452)介绍中国科大自顶向下网络课程，公开页面中未取得匿名实验 starter；这不等于断言课程没有实验或教学平台内没有材料。

[科大网络实验平台](https://if.ustc.edu.cn/course)展示的 2026 秋课程由其他教师开设；[OpenNetLab 2023 文档](https://opennetlab.github.io/OpenNetLab-Edu-Doc/html/index.html)包含 DNS、GBN、SR、交换机等实验。[DNS 说明](https://opennetlab.github.io/OpenNetLab-Edu-Doc/html/lab-manuals/dns_server.html)确实有 Python TODO 框架下载入口，但没有建立其与原郑老师课程的对应关系，故不把其他课程的实验填成本课最新框架。

[appleweiping/top-down-labs](https://github.com/appleweiping/top-down-labs)于 2026 年 7 月创建，README 明确为独立从零实现的课程实验合集。它属于社区实现，不是校方发放的空白框架；发布时间较新也不能改变来源性质。本次没有将其 fork 为 starter 或复制完成答案。

## 当前结论

本课仍待确认独立公开实验起始仓库，`verified_repositories` 保持为空。另一个 Kurose/Ross 教材条目的既有 RDT 实验不在这里重复计数。总台账仍为 83 门课程、63 条来源记录、20 门未确认独立当期公开 starter、57 条实验结果；这些数字不代表所有课程实验已经完成。
