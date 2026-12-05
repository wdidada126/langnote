# CS242 Fall2019 Assignment8：公开自学验收

独立分支 `edidada/cs242-assign8`，最终提交 `e8cee374e551be32f6e20e5a584466e67b716203`。[Actions 47551887707](https://github.com/edidada/cs242-f19-assignments/actions/runs/47551887707) completed/success，headSha一致，远程cargo test --locked且没有TRYBUILD=overwrite。

原始2个TCP、8个购物车测试与1个独立测试通过；含8个编译拒绝快照及128组正常/丢包传输组合，覆盖空数据、空buffer、重传去重和序号排序。原始测试正文保留，启用原TCP模块。Cart状态方法消费self，订单提交累计金额且成功清零；课程backend为原始桩，不是真实认证/支付验收。

旧rand预发布版本在现代Rust出现未对齐指针错误，固定rand0.6.5并更新兼容依赖；trybuild固定1.0.103，最终锁文件已提交。快照先远程生成并审核，最终运行严格比对。模板mpsc transmute改为Any+Send与显式状态移动，避免依赖泛型布局；协议构造字段私有。

完整日志、锁文件、诊断及SHA256见CS242-assign8-evidence/47551887707/audit.json。限2019公开自学范围；不是真实网络TCP，不含超时/攻击处理；私有mutation grader、正式提交与TA未验收。
