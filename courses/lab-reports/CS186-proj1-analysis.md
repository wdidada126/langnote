# CS186 Fall2026 Project1：SQL验收

独立分支 `edidada/cs186-proj1`，starter `4e0bd7ef475cdeb58ea18ce4e623ddf88067717c`，最终提交 `7e8b5a1ce6c684024ee8577e6eb1dd0d8df8f0e7`。[Actions 47553080429](https://github.com/edidada/cs186-fa26-proj1/actions/runs/47553080429) completed/success且headSha一致。只在远程运行SQLite和测试，本地未执行实验。

完成全部16个视图：基本筛选与NULL分组、名人堂与学校连接、年度和生涯slugging percentage、动态Willie Mays比较、年度薪资统计、含空区间的10桶直方图、相邻年度差值、并列最高薪和All-Star球队薪资差。球员多队年度记录按题意分别处理；q2iii去除重复学校，通过原始测试自带alternate结果。

原始test.py与expected_output未修改，17项输出比较全部通过。独立内存数据库18项断言覆盖NULL身高、300磅和50次打数边界、学校重复和未上大学、浮点生涯聚合、动态比较阈值、空桶/边界薪水/全相等薪水、并列最高薪及All-Star表球队名。首次独立测试中年薪均值预期误算，修正为220/3后重跑；未放宽课程测试。

[官方新说明](https://cs186berkeley.net/projects/1/getting-started/)及[全部任务](https://cs186berkeley.net/projects/1/your-tasks/)用于核实题意，README旧proj1-specs链接404。官方Drive数据链接需要登录，CI尝试失败后仅下载公开镜像的lahman.db，固定镜像提交834855c8a2e07e19e0f08330009cdd473767549f；未读取镜像解答。数据库SHA256 `1d2e68389c132ca3c9c3fefbd20537af4a3f53ccb7485b642adcb1fcd4498a74`在最终CI执行前强制校验。原课程期望输出全部匹配，但未能与不可访问的官方压缩包逐字节比较。

完整日志、数据来源、17项输出与diff、run元数据和逐文件哈希在CS186-proj1-evidence/47553080429。69bdc6a的成功47552964582保留为加哈希校验前历史，最终验收仅以上述最终HEAD为准。私有grader、正式提交、Java Proj0和RookieDB未验收；本项完成不表示整个课程或总清单完成。
