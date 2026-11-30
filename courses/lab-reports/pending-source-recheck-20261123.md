# 2026-11-23 未确认课程来源复核

- CS229当前官网 https://cs229.stanford.edu/ 仍明确Summer2026；课程材料需要Stanford邮箱身份，PS0经Ed发放。搜索引擎另列的syllabus-new.html有旧日期混杂，不能当作新的2026秋季公开starter。未找到可据此fork的当前独立官方仓库，不使用社区答案替代。
- CS143当前首页 https://web.stanford.edu/class/cs143/ 与course_info.html仍对应Spring2026；额外阅读 https://web.stanford.edu/class/cs143/handouts/PA5.pdf （两页）。PA5明确没有单独starter，需要在PA4代码生成器完成后添加优化，按正确性和spim指令数改善验收。手册页眉截止2026-06-03、页脚仍Spring2025，已保留这处版本混杂。PA5不是新增公开独立仓库的证据，也不能用PKU SysY性能优化替代Cool课程实验。
- CMU11-785 F26 general_logistics.html本次网页工具读取失败；搜索当前官网能看到HW4排期，但不足以证明匿名starter可下载。未将工具读取失败写成课程没有公开代码；保留此前需要身份的HW3P2路径结论，继续待复核。

以上是来源审计，不表示课程实验完成。20条当前未确认来源条目仍按catalog统计；最初44门目标不因此改写为仅处理这些课程，其余有来源课程的未完成实验继续保留。

## 2026-11-23 实际HTTP复核

网页工具读取错误后，使用不经代理的匿名GET成功取得F26动态作业片段：37994字节，SHA256 0f864024e076e11822883b717286d136e28325945e5e5528d5fea235ffd938df，与11月11日完整哈希一致。实际链接仍包含Canvas课程53621及此前四个文件入口，未新增独立GitHub/ZIP/notebook直链。机器证据CMU11785-20261123-source-audit.json记录UTC读取时间、状态、哈希及全部链接。页面不变不能证明登录平台未更新，也不改变当期完整starter仍未取得的状态。
