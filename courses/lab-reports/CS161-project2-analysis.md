# CS161 Project2：账户、文件、分享与撤销公开自学验证

最终提交 `4b52dbe872e23c5033a9f604d4409657094f484c`，分支 `edidada/cs161-labs`，[Actions 47451642997](https://github.com/edidada/cs161-project2/actions/runs/47451642997) completed/success。[设计文档](CS161-project2-design.md)与源码DESIGN.md字节一致，包含结构图、密钥域分离、文件链与撤销流程。不是隐藏grader、课程DUE/设计审核、Gradescope提交或密码学形式证明。

## 实现

实现全部8个公开接口。账户使用starter所依赖userlib v0.5.1的Argon2Key慢派生，加密与HMAC分钥，认证绑定账户UUID；每用户仅PKE/DS两个Keystore公钥。文件名由秘密HMAC定位，无明文文件名/长度字段；加密认证namespace→分支capability→metadata→反向块链。通用MAC绑定类型、UUID和完整密文，先认证再解密。

Store覆盖共同metadata，Append只读固定索引并写新块和尾指针，Load验证全链并拒绝环。Owner直接分享各建独立分支能力，后代沿用该分支。邀请以接收人公钥包装随机密钥，加密能力指针，再由发送者签名绑定接收人和邀请UUID。撤销轮换文件密钥/metadata/内容位置，仅更新owner与保留分支，删除撤销能力及旧metadata；不要求保留分支重新接受邀请。

## 最终远程证据

| 范围 | 结果 |
| --- | --- |
| 原integration | 原client_test的5/5 specs通过，0跳过，原测试未修改。 |
| 原内部spec | 原client_unittest中的Username检查通过。 |
| 新增10组 | 账户2、文件3、分享2、对抗3全部通过；不把测试函数数量当成隐藏测试覆盖。 |
| 认证与篡改 | 空用户名/空密码、大小写/特殊用户名、错密码/重复用户、截断/非法JSON/密文改位/跨账户记录替换检测。 |
| 文件 | 任意256字节模式、空文件名/内容、50次跨会话追加、覆盖及用户namespace隔离；所有当前读取链对象的破坏被拒绝，明文字符串扫描仅作有限对照。 |
| 分享与撤销 | owner与非owner分享、共享覆盖/追加、多级后代撤销、保留分支及待接受邀请、撤销前未接受的直接/后代邀请、两轮撤销、已缓存旧密钥不能解新metadata。 |
| 邀请绑定 | 错接收人/错发送者、UUID搬移、垃圾和有效JSON内密文改位被拒，已占用文件名不被覆盖。 |
| 撤销后观察 | 测试中被撤销者知道的5个UUID在未来追加与覆盖后全部保持不变；这是该样本的可观测性检查，不是任意攻击的完整证明。 |
| 追加带宽 | 一字节追加在小文件/1MiB/1000次追加后/200000字节文件名均1294字节；200其他文件和200000字节用户名也是1294。 |
| race | client和client_test均通过-race重跑；按课程串行调用模型验收，不承诺并发事务API。 |

账户阶段40a3c89/run47450259845仅两认证组+原1/5登录spec；文件阶段ec2c74b/run47450606100五组+原2/5单用户spec；分享阶段70ed9e1/run47450947955七组+原5/5及race；967ae39/run47451306358增加三对抗组与设计，清除starter示例。归档审计发现client_unittest.go不是*_test.go，之前未实际运行其内部spec；最终4b52dbe在Actions生成临时Go测试入口，调用原TestSetupAndExecution，明确记录1/1通过。该入口也保存在工件，不混入正式源码哈希。前期有意未跑的测试不写成失败或全套成功，五轮原工件均保留。

## 规格、交付边界

参照官方[账户](https://fa26.cs161.org/proj2/userauth/)、[文件](https://fa26.cs161.org/proj2/files/)、[分享](https://fa26.cs161.org/proj2/sharing/)及[威胁模型](https://fa26.cs161.org/proj2/overview/)要求；当前仓库依赖版本采用Argon2Key API，不声称升级到所有后续userlib版本。按课程假定一次只有一个完整函数调用，攻击发生在调用之间，撤销者不与Datastore全局观察者串通且无回滚攻击。

未完成课程身份/小组信息、设计checkpoint/DUE、测试评分、正式最终提交、额外安全审计或生产部署。没有证明任意恶意输入的全路径安全；不支持函数中断恢复、密码更改、旧块垃圾回收或撤销者与获权用户串通。测试中的本地秘密访问仅用于对白盒数据流作对照，不模拟完整远程攻击能力。

全部编译、测试及race在Actions，本地仅编辑、gofmt格式化、JSON及哈希审计。[最终原工件清单](CS161-sharing-evidence/final-47451642997/audit.json)，源码哈希按每轮提交原字节验证，run.json为另取GitHub状态。共24个原文件归档，未混入其他仓库更改。总目标继续。
