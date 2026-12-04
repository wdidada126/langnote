# CS170 Fall2026 HW04：DFS与有向边分类

提交 `4622109df72d44eaecc3a770dcf375e6edc4a8ce`，分支 `edidada/cs170-labs`，[Actions 47449361882](https://github.com/edidada/cs170-fa26-coding/actions/runs/47449361882) completed/success。修改官方starter notebook的三个answer cell；内嵌Otter测试、原generated_testcases.pkl及其余单元内容不变。不是Gradescope/隐藏评分验收。

dfs_path以显式栈保存当前顶点和邻居迭代器，用parent回溯首个DFS路径，目标不可达返回空列表；s=t返回单顶点。get_pre_post按编号递增选择未访问根，在发现和完成时直接append事件，计时1到2V，不对结果排序。categorize_edges保持原字典四集合，用白/灰/黑状态和发现时间区分tree/back/forward/cross，自环为back。三个过程均不依赖图算法库，不使用递归。

遍历遵循输入邻接顺序；课程generate_adj_list已将每个邻接表按编号排序，因此符合最小编号打破平局的要求。对未排序的外部邻接表不另行重排，不把这项输入前提隐藏成任意顺序的相同时间戳保证。每个顶点和边只处理常数次，O(V+E)时间，辅助状态/栈O(V)，分类输出另占O(E)。输入要求合法0..V-1顶点。

| 最终远程验证 | 结果 |
| --- | --- |
| 原notebook | 原requirements安装后运行完整notebook；仅把pip安装单元替换成说明，避免内核内重复安装。三个grader.check均All test cases passed。 |
| 原q1 | notebook内嵌公开测试的50个随机图规模20到1000，路径合法性/存在性检查通过。 |
| 原q2/q3 | 原pickle中的pre/post期望与边分类期望全部通过，执行记录保存。 |
| 独立穷举 | 三顶点全部512种含自环有向图，pre/post与独立递归oracle完全一致，边分类使用独立时间区间/树边集合判定。 |
| 路径独立检查 | 每图全部9个s/t，共4608查询；用BFS可达性和简单路径/实际边检查。 |
| 深链/空图 | 20000顶点链的完整路径、2V最终时间与V-1树边通过，不依赖增加Python递归深度；空图编号/分类为空。 |

### 题目Reflect

完整图不一定从某个根可达，因此外层依次启动尚未发现顶点，得到DFS森林。pre按发现顺序输出，post按完成顺序输出；完成列表反向提供递减完成时间，SCC算法可直接用该顺序安排转置图的遍历，不必再排序。编号区间的包含/分离还用于识别祖先关系。路径题只遍历起点可达部分，编号和分类题必须覆盖整个森林。

本地仅编辑JSON/源码和哈希；全部课程执行在Actions。未做私有评分、非法输入恢复或任意大图资源上界验收。[原工件与SHA256](CS170-hw04-evidence/final-47449361882/audit.json)，含完整执行notebook、独立检查、源码/原测试数据哈希和另取GitHub run.json。HW03及其他课程继续。
