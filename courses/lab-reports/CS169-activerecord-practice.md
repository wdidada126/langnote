# CS169 ActiveRecord Practice 公开验证复核

复核日：2026-11-11；starter 来自 saasbook/hw-activerecord-practice。
分支 edidada/cs169-hw，最终 HEAD 26f90c2fb770a2fb8c85152b9ec872419b8bd29c。
[最终 Actions 42567979514](https://github.com/edidada/cs169-hw-activerecord-practice/actions/runs/42567979514)
为 completed/success；本轮只读取源码差异和该运行日志，未在本地执行 Ruby/SQL。

## 实现与验证范围

lib/activerecord_practice.rb 实现客户数据筛选、排序/限制、Gussie 的生日批量更新、
非法邮箱清理，以及按姓名和出生日期删除；工作流使用锁定的 gems 和 SQLite 数据集。
原始 spec 保持 xspecify 状态，工作流在临时副本中将其改成 specify 后实际执行断言。

日志明确为两段：原始 **13 examples, 0 failures, 13 pending**；
解除 pending 副本为 **13 examples, 0 failures**。
因此实际通过的是 13 个执行的用例，不是原台账写的“26/26”。
0失败与13 pending 不能证明未执行的断言通过；本报告以副本实际执行结果为依据。

这是历史教材公开数据集上的练习范围，不代表 edX 私有评分或真实业务数据库验收。
完整最终 SHA、运行链接和迁移前记录见 CSDIY-20261111-head-audit.json。
