# CS285 Spring 2026 HW5：离线RL（远程验收中）

独立分支 `edidada/hw5`，源码 `8f97417c418e0fbef627717613caf13422deb9f1` 与远端一致；[Actions 48953116730](https://github.com/edidada/cs285-spring2026/actions/runs/48953116730) 8项新增独立数值检查已completed-success，完整日志Ran 8 tests / OK且无traceback；不代表真实OGBench训练或整份作业完成。

已实现SAC+BC的双Q均值无熵Bellman备份、终止掩码、重参数策略/Q/按动作维度均值BC/熵项，以及Polyak同步；IQL实现人口expectile回归、V备份、按优势加权log-prob并把权重上限设100；FQL实现BC流匹配、10步Euler、共享噪声蒸馏、one-step策略评估与备份。蒸馏不裁剪学生动作且教师无梯度，送入critic才裁剪；双Q损失按每个critic的batch均值求和。保留原网络、任务配置、数据加载、pyproject及lock，只移除新版W&B不支持的start_method并允许离线日志。

8项新增独立检查验证精确expectile、三种终止Bellman目标/目标无梯度、Polyak、Euler时间网格、精确流匹配、IQL权重裁剪、FQL蒸馏裁剪及教师隔离、三种完整更新的有限指标和评估动作边界。合成夹具不证明真实OGBench成功率。CPU检查显式TORCH_COMPILE_DISABLE=1是调试模式，未改原compile装饰器；ogbench1.2.0和MuJoCo3.4.0与原lock对应，未声称整个联合解析环境完全冻结。

[官方要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw5.pdf)的真实数据百万步调参、各任务成功率、曲线/比较报告、指定目录小于100MB交付包和正式提交均待完成。后续须保留原真实任务、数据与步数，不以小网络或合成数据替代。安全及TS/JS继续跳过，全目标active。

首轮真实OGBench训练已配置独立hw5-training.yml：SAC+BC/IQL/FQL各cube与soccer，共六组，原256×4网络、batch256、百万步、25回合评估，IQL expectile=.9。CPU Actions每组保留checkpoint和完整日志，330分钟超时退出仍属未完成，可从同名工件恢复；额外cube alpha扫描与奖励验收仍待完成。源码分支新增CI提交18b920b，旧数值检查证据8f97417不冒充新HEAD验收。首次dispatch因工作流不在默认分支返回404，已改分支路径限定push触发。


最新48954437862：SAC+BC cube/soccer两job终态failure，IQL两组运行、FQL两组排队。失败原因及checkpoint需核对，不计百万步完成，也不因观察超时重启整组。

