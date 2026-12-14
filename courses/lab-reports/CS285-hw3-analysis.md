# CS285 Spring 2026 HW3：DQN 与 SAC

公开自学交付已完成。12 组原预算实验、六页报告和 22.75 MB 作业 ZIP 已归档。MsPacman 从完整状态续训至 1,000,000 步，最高十回合平均回报 2615，达到 1500 门槛。正式 Gradescope 提交未做。[PDF](CS285-hw3-evidence/delivery/CS285-hw3-report.pdf) · [submit.zip](CS285-hw3-evidence/delivery/submit.zip) · [打包 Actions](https://github.com/edidada/cs285-spring2026/actions/runs/49220728479)

独立分支 `edidada/hw3`，源码 `7409bb58d558e5b4556b01a971ecd25ac3214038`，远端SHA一致；[Actions 48950441394](https://github.com/edidada/cs285-spring2026/actions/runs/48950441394) 的9项新增独立检查已成功，下载完整日志含Ran 9 tests / OK且无traceback；12组完整实验运行/排队，实际奖励尚未验收。

已实现epsilon-greedy DQN、终止掩码Bellman目标、Double-DQN在线选动作/目标网络估值、梯度裁剪和周期同步；SAC实现目标critic、连续重参数动作梯度、同一样本熵项、自动温度双对偶更新、多个critic更新、clipped-min备份与Polyak/硬同步。采样循环对TimeLimit截断保留bootstrap，环境/动作空间及numpy/torch均设种子。新版W&B移除不支持的start_method，允许离线模式；未执行本地课程代码。

9项新增独立检查验证DQN精确目标/终止/Double-Q、随机贪心、目标周期；SAC精确目标/终止、clipped-min/Polyak、重参数梯度、温度方向/梯度隔离、多次更新，以及真实小步环境训练与离线日志启动。这些不是官方grader，短集成运行不代表完整奖励验收。

按[官方HW3要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw3.pdf)配置12组完整步数实验：CartPole；LunarLander默认及target周期250/500/2000对照；MsPacman；InvertedPendulum固定/自动温度；HalfCheetah固定/自动温度；Hopper单Q/clipped双Q。保留原官方YAML总步数与网络，仅对照组明确改变一个target周期。每组记录精确参数、解析YAML、实际依赖、原CSV/PKL/模型、离线W&B及自绘回报曲线。门槛、完整曲线比较、PDF和小于100MB交付包均待实际训练核对，正式提交未做。CPU长实验可能耗时很长，不能用小步测试替代。

原pyproject/uv.lock、replay buffer、策略分布与网络文件均与starter59e40fc字节一致。原MuJoCo2.2.0 wheel按lock的URL/SHA256引用；实际CPU依赖联合解析，非原lock冻结环境。阶段快照仅记录源码及运行状态，后续须匹配最终分支SHA和终态日志；安全及TS/JS继续跳过，全课程目标继续。

## CartPole完整训练

同一7409bb5的cartpole job成功，按原配置完成100000训练步，每2500步评估。最佳与末次平均评估均500，首次达到500在40000步；曲线已目视核对，中期有明显回落，末段再次达到500，不能称全程稳定。原CSV、参数、命令、依赖、summary与曲线已归档；其余11组仍运行/排队，全HW3未验收。

## 新增实际训练证据

LunarLander target周期250对照完成50万步，最佳平均评估266.4836、最终247.36324；固定温度InvertedPendulum完成5万步，最佳与最终平均评估均1000，曲线从约3万步起保持该水平至最后一次评估。两图已目视核对，原CSV、配置、精确命令、依赖与summary已归档。训练回合曲线与均值评估采样频率不同，不混作同一统计量。其余任务继续观察原run，整份HW3未验收。

## Lunar默认与自动温度Pendulum核验

默认Lunar完成50万步，最佳264.40662达到200门槛，但末次194.2147低于200；不能将峰值通过写成最终稳定解决。自动温度Pendulum完成5万步，最佳和末次1000，3万步首次达到1000，随后回落至约715，最后恢复；相对固定温度曲线更波动，本次单种子不支持自动温度总是更好。两图已核对，原CSV/参数/命令/依赖/summary归档。温度端点与首次1000步数见 `pendulum-auto/temperature-summary.json`；完整温度曲线及其余对照待统一报告。

固定/自动温度的联合回报与温度曲线已从原CSV生成并目视核对：两者均在30000步首次评估1000；自动温度从0.1先下降至约0.06，随后波动回升，最后记录0.101137，固定值始终0.1。自动调节改变探索压力，但本次同种子结果没有更早达到1000，且中后期回报更波动；不能据此推广到其他任务。曲线见 `CS285-hw3-evidence/48950441394/pendulum-temperature-comparison.png`。


Lunar target周期2000对照完成50万步，最佳243.40068、最终68.30974，末段有明显崩落；原始CSV/配置/命令/依赖及目视核对曲线已归档。相对周期250的最终247.36324，此次较慢同步的后期表现较差；尚缺周期500工件统一核对，不能据单种子断言一般最优周期。HW5首轮run48954437862的两个SAC+BC任务已进入实际训练步骤，其他四组排队，尚无完成/奖励验收。

## Lunar四组统一比较

全部四组50万步原始工件已下载，周期500新增归档；统一曲线目视核对。周期1000/250/500/2000首次达到200分别为11万/18万/15万/30万步，末10次均值227.55/210.35/195.13/146.20。周期250最终回报最高247.36，默认1000较早达到200且末10次均值最高，因此不能只凭末次评估判定250全面更优。较慢2000在本次表现更不稳定、后期较差。较短周期减少目标滞后但使目标更频繁变化，较长周期相反；该机制解释不构成单种子因果证明。周期500最佳258.79、最终237.51。当前七组完整实验已核对，其余五组及整体HW3交付仍待完成。HW5最终18b920b的独立检查run48954437933已成功，完整训练未结束。

最新远程终态：48950441394整体cancelled；checks及除Pacman外11个实验job成功，Pacman job被取消且已有partial artifact，须检查步数/取消日志，不能将整体称success。其余四个新完成实验工件待下载验证，旧7组归档仍有效。


2026-12-12 Hopper 工件复核：run 48950441394 / SHA `7409bb58d558e5b4556b01a971ecd25ac3214038` 的 `16611808468` 选定条目经 ZIP CRC 校验，原 log.csv、flags.json、summary.json、returns.png 已归档 `CS285-hw3-evidence/48950441394/hopper/`。500,000 步原预算，最高评估回报 872.00037，最终 682.45935；summary 未设置奖励阈值，因此其 criterion_met=true 仅支持预算/产物检查，不证明作业奖励目标达成。曲线已人工查看；全 HW3 仍未完成。

## HalfCheetah、Hopper 与 Pacman 原始结果复核（2026-12-12）

再次核对[官方 HW3 要求](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw3.pdf)。源训练 SHA 为 `7409bb58d558e5b4556b01a971ecd25ac3214038`，run `48950441394` 整体 cancelled；终态 job 元数据归档为 `CS285-hw3-evidence/48950441394/terminal-run.json`。三组新完成实验的原 CSV/配置/命令/依赖/summary/曲线均已通过所选 ZIP 条目 CRC 并归档，不冒充完整模型包哈希验证。

| 实验 | 原预算 | 最后评估步 | 最高平均评估回报 | 最后平均评估回报 | 末十次均值 |
|---|---:|---:|---:|---:|---:|
| HalfCheetah fixed | 1,000,000 | 995,000 | 10,389.421 | 10,366.949 | 9,812.7932 |
| HalfCheetah auto | 1,000,000 | 995,000 | 9,514.648 | 9,418.006 | 9,330.0158 |
| Hopper single-Q | 500,000 | 495,000 | 872.00037 | 682.45935 | 747.140364 |
| Hopper clipped double-Q | 500,000 | 495,000 | 2,155.7942 | 1,488.3798 | 1,525.06993 |
| MsPacman **部分训练** | 1,000,000（未完成） | 400,000 | 1,397 | 634 | 903.1 |

### HalfCheetah：固定温度与自动调温

![回报与温度对照](CS285-hw3-evidence/48950441394/comparisons/cheetah-comparison.png)

两组都完成原百万步预算，CSV 最后记录至999999，固定温度已超过6000要求。auto早期回报与fixed相近，后期fixed较高；本次自动调温未超越已调好的固定0.1，不能据单种子推出一般优劣。自动温度从约0.1先降至0.022401（31k），随后回升，763k达到0.121497，末次记录0.118868，后段约0.12波动。根据更新规则，早期策略熵高于目标时温度减小，之后策略收敛、熵下降时温度增大以维持探索；这是与数据相容的机制解释，未做独立因果实验。

### Hopper：回报与记录的 Q 值

![回报与Q值对照](CS285-hw3-evidence/48950441394/comparisons/hopper-comparison.png)

clipped double-Q最高回报2155.79满足至少一次1500的要求；末次1488.38低于1500，不能写成末次达标或持续稳定达标。其末十次平均回报1525.07，高于single-Q的747.14，但波动明显。single-Q记录的Q值早期上升更快且大部分时间更高，clipped的min目标较保守，与抑制过估计的预期相容；不过两条Q曲线来自不同访问状态和batch，未与同状态真实折扣回报校准，不能直接把Q差值当作已测出的过估计误差。

### Pacman：部分产物和恢复限制

![部分训练曲线](CS285-hw3-evidence/48950441394/comparisons/pacman-partial.png)

原job cancelled，CSV最大记录步408000、最后评估400000；没有完整训练summary。最高平均评估1397发生在360000步，未按本项目1500验收门槛通过，且原百万步预算尚未结束。训练单回合偶有超过1500，不替代平均评估。训练与评估早期不同，因为训练保留epsilon随机探索、评估采用贪心策略，且各自轨迹和统计方式不同。该图无平滑，不把训练回合与10回合评估均值混为同一统计量。

原DQN工件虽周期保存agent.pt/log.pkl，但未保存优化器、replay buffer、环境状态与RNG，不能声称能够无损接续现有408k。后续需实现并验证完整可恢复checkpoint，或提供能够承载原完整预算的远程运行环境；不得仅加载权重并重置buffer/调度后冒充同一次百万步训练。其余11组完整实验已核对，Pacman、最终PDF/小于100MB完整ZIP及正式提交仍待完成。

对照图由 `CS285-hw3-evidence/48950441394/plot-comparisons.py` 从归档CSV生成，统计在 `comparisons/comparison-summary.json`；三图已目视检查。本地只读取原始数据并绘图，未执行模型或训练。

Pacman取消原因已由job annotations确认：`The job has exceeded the maximum execution time of 6h0m0s`，不是观察端超时，也不是已完成原百万步。原注释JSON已归档。

## Pacman 完整状态恢复与原预算新训练（2026-12-13）

独立worktree/分支 `edidada/hw3-pacman-resume` 当前源码 `58b7eee1a9b426736b67c632d48226a013bb5601`。新增checkpoint同时保存在线/目标网络、Adam、LR scheduler、原replay的有效前缀及全部索引、三个实际ALE/Gym环境与wrapper状态、当前观察/步数/logger、Python/NumPy/Torch RNG。ALE使用原0.7.5的clone_state(include_rng=True)/restore_state；完整ZIP原子写入，恢复结束后再恢复全局RNG。replay保留原百万transition容量，按有效前缀流式写读，未缩小正式训练配置。

首次b12b05a / 49014126693失败：Gym0.25旧RandomNumberGenerator的deepcopy reducer与NumPy1.26构造器签名不兼容。6766ac0显式保存bit-generator状态并保留Gym类接口，49014327062四项实际Atari检查通过。554031d / [49065008578](https://github.com/edidada/cs285-spring2026/actions/runs/49065008578)进一步通过五项checkpoint测试和原HW3数学/集成检查：空buffer恢复、实际观测/动作/更新/optimizer/RNG逐值一致、TimeLimit强制终止后reset、失败写入保留旧ZIP、身份不符拒绝，以及实际训练循环16步连续运行对比8+恢复到16步。这些小夹具只证明恢复机制，不替代百万步训练。

当前完整训练 [49065342690](https://github.com/edidada/cs285-spring2026/actions/runs/49065342690) 已启动，同SHA恢复检查gate成功，segment1运行中。原mspacman.yaml、总1,000,000步、seed1、batch32、doubleQ、target周期2000、每10000步10回合评价均保留；四段远程job每段最多280000步/270分钟，跨job恢复完整状态，epsilon和LR仍按全局百万步调度。最终审计必须实际重载checkpoint证明completed/next_step=1000000，并核对最高平均评估≥1500；当前不宣称达到。

旧408k产物缺失完整状态，因此本次从头开始一条新轨迹，不能称无损接续旧408k。旧a3dc47b的49065237274已确认completed-cancelled，被修正依赖记录方式的58b7eee版本替代；没有因观察超时重启训练。最终PDF、完整ZIP和Pacman正式预算/门槛仍待完成。

恢复检查的完整artifact16655094738为3384字节，SHA256 `f62488cc9c4fc4be6ac033bacd567806c513b31bedb9dd13e7aeeec2b3f4d0f4` 与API digest一致、全部CRC通过；[原五项checkpoint日志](CS285-hw3-evidence/49065008578/hw3-checkpoint-checks.log)和原九项HW3检查日志已归档，均实际输出Ran/OK。

## 第一段审计失败后的原状态续接

上述49065342690已于2026-12-13终态failure，后续三段skipped，不再标记运行中。第一段按270分钟限制正常保存完整状态至 next_step=279406、status=running；随后 `audit_hw3_pacman_segment.py` 调用 Python 3.11 才提供的 `hashlib.file_digest`，与原 Python3.10 运行环境不兼容。日志明确在保存后报 AttributeError，原失败保持原样。[原终态运行](CS285-hw3-evidence/49065342690/terminal-run.json)和[原job日志末24000字节](CS285-hw3-evidence/49065342690/segment-1-job-log-tail.txt)已归档，后者只是12922632-byte完整job日志的尾部，不冒充完整日志。

原artifact16665850284为182432420 bytes，API digest为 `be959d388ba360f642823b5201ecf086eedae4b695bc5029564ab39abf22e43a`。完整包下载仍在进行，尚未宣称本地整包SHA256核验。已通过ZIP中央目录/字节范围读取并逐条CRC核对[小记录](CS285-hw3-evidence/49065342690/selected-entry-verification.json)：checkpoint sidecar确认279406、原seed1、百万步、batch32和原依赖身份；原log.csv共785行、最大记录279144，28个评估点，最高平均回报860、最后270000步684，未达到1500。不能将sidecar代替远程重载checkpoint，也不与旧408k的1397混成同一训练轨迹。

后续整包核验已完成：182432420-byte ZIP 的实际 SHA256 与上述 API digest 一致，全部外层条目 CRC 通过。内部 checkpoint 为159731478 bytes、SHA256 `d3da2eb2468e147558e6ad98845eb18b3dfd72deeedba676bf657721b5f0a92b`，八个内部条目 CRC 全通过，且与远程恢复前实际重载审计的字节数和哈希相同。本地没有执行 torch、模型或反序列化 `state.pt`；只扫描 ZIP 与字节哈希。完整原训练日志无损 gzip 归档，原 job 日志仍只有尾部，二者不混称。[完整核验](CS285-hw3-evidence/49065342690/whole-artifact-and-checkpoint-audit.json)。

修复源码 `a6280383d2c19120ecea41aa40a0e88bc77f679a` 改为分块SHA256，兼容Python3.10。第一段入口显式绑定旧run49065342690的原artifact名，并要求恢复next_step恰为279406；各后续段也在训练前执行checkpoint CRC、原配置/身份、replay容量、三个环境与导出agent一致性审计。保留原恢复加载器、优化器、replay、环境/RNG与全局步数调度；未从零重启，也未改原训练脚本/模型/数据或总预算。

新 [49089540282](https://github.com/edidada/cs285-spring2026/actions/runs/49089540282) 的实际Atari恢复gate已success，五项完整checkpoint及原HW3检查通过；segment1训练运行中，尚不把启动当作恢复后训练完成。检查artifact16666241438为3419 bytes，完整SHA256 `fc94f373fcfb08dc827dea5027e802dd14b52a60b719dc5b5f6109cab786e021` 匹配API，全部CRC通过。[五个训练源文件的身份哈希](CS285-hw3-evidence/49089540282/training-source-identity-comparison.json)与原checkpoint记录一致；[恢复审计记录](CS285-hw3-evidence/49089540282/recovery-audit.json)区分小记录CRC、完整工件待验、恢复gate成功与长训练未完成。仍须跑满原百万步、实际重载终态并核对平均评估门槛，PDF/ZIP与整份HW3未完成。

## 恢复后的第一段完成，第二段运行中

同一 `a628038` 运行的 segment-1 job `151002963759` 已 completed-success，原 checkpoint 从279406续接到559406，未重置 replay、Adam、环境/RNG或全局调度。训练前实际重载审计确认原 checkpoint 上述 d3da2eb 哈希、running/279406/原百万容量；训练后审计确认新 checkpoint running/559406，301020841 bytes、SHA256 `588cb5d34a2eab73e50dbce5b0c71e6569bf6a87143e7c9f99357c8627ff132b`，并在远程扫描全部内部 CRC 和实际加载完整状态。第二段 job `151074465568` 当前运行，整个 workflow 尚未终态。

该段新 artifact `16675336660` 为322749071 bytes，API digest为 `d13e49d43165bd7e1ae2b20d903a367d5e84040afa98a6227f82bbd9fccd1fd8`；目前只取得9项小记录并逐条CRC通过，尚未下载核验这一新整包，不把前一182MB整包的核验转用到新包。原1476行 CSV 最大记录559273，56个评估点，平均回报最高1397（360000步）、最后917（550000步），仍未达到1500；这里1397来自本条新训练实际 CSV，不是混入旧 cancelled 轨迹。

[第一段审计](CS285-hw3-evidence/49089540282/segment-1-progress-audit.json)及原CSV、前后实际重载摘要、配置/命令/依赖/sidecar、成功job和当前run元数据已归档。该段 success 证明原状态续训和产物检查通过，不代表百万步已结束或奖励门槛已过。正式预算、最终实载门槛、PDF和完整交付仍待完成。

## Pacman 原百万步续训终态

提交 `a6280383d2c19120ecea41aa40a0e88bc77f679a` 的续训运行已终态成功，恢复检查与四段 job 均成功。各段保存步数为 559406、839406、1000000、1000000。第三段完成全部更新，第四段重载同一个终态 checkpoint，SHA256 均为 `2d18c35dbbb7b11513a1852f54fd6199dd3ee974e9d06c043edd95bd221153ba`。每段恢复前的步数与哈希均与上一段保存记录一致，初次恢复点为 279406。[续训 Actions](https://github.com/edidada/cs285-spring2026/actions/runs/49089540282) · [最终审计](CS285-hw3-evidence/49089540282/terminal-segment-4/final-audit.json)

原 CSV 含 2470 条记录及 100 个十回合评估点。570000 步首次超过门槛，平均回报 1788。840000 步达到最高平均回报 2615。最后一个评估点为 990000 步，平均回报 1186。总训练步数由远程重载的 `completed/1000000` 证实，最后评估按原 10000 步间隔发生在训练结束前。[原始 CSV](CS285-hw3-evidence/49089540282/terminal-segment-4/experiment/log.csv)

![Pacman 一百万步的原平均评估回报](CS285-hw3-evidence/49089540282/terminal-segment-4/pacman-full-evaluation.png)

恢复第一段的 322749071 字节整包及内层 checkpoint 已完成 SHA256 和 CRC 核验，内层哈希与实际重载记录一致。最终 553419898 字节工件 `16691703620` 先逐项核对所选 CSV、JSON 和配置条目的 CRC，随后通过下文的远程打包流程完成整包核验。[第一段整包核验](CS285-hw3-evidence/49089540282/segment-1-whole-artifact-verification.json) · [最终选定条目核验](CS285-hw3-evidence/49089540282/terminal-segment-4/selected-entry-verification.json)

## 六页报告与作业 ZIP

按[官方 HW3 说明](https://rail.eecs.berkeley.edu/deeprlcourse/static/homeworks/hw3.pdf)完成报告。CartPole 与 LunarLander 使用原始评估均值，LunarLander 叠加四个 target 周期。MsPacman 同图显示原始训练回合、尾随 30 回合训练均值和每次十回合贪心评估均值。HalfCheetah 比较回报及温度，Hopper 比较回报及记录的批均 Q 值，另附两组 InvertedPendulum。六页均已渲染目视检查。报告中用单种子数据回答现象和机制，保留最终评估低于门槛的实际结果。[PDF](CS285-hw3-evidence/delivery/CS285-hw3-report.pdf) · [报告生成脚本](CS285-hw3-evidence/delivery/build-report.py)

打包分支 `edidada/hw3-delivery` 的远端 SHA `868586d401ce4d60b5bc67c6fa71c293cd2e5da1` 与 [49220728479](https://github.com/edidada/cs285-spring2026/actions/runs/49220728479) 的终态成功 SHA 相同。远程 job `151421516308` 完整下载 12 个原始训练工件，全部通过 API 字节数、SHA256 和外层 CRC 核验，包括 Pacman 最终 553419898 字节整包。本轮整包核验在 Actions 执行，终态 checkpoint 的内部 CRC 和实际模型状态重载由原续训 job 证实。原 cancelled 的 408k Pacman 工件未入包。

`submit.zip` 为 22746796 字节，SHA256 `47a27e2247c18a30fb6c1fd58e4fdb5b9d02429117c321b37bd8954cdec10097`。根目录为 `exp/`、`src/`、`README.md`、`pyproject.toml`、`uv.lock`，共 74 项。七个指定实验目录加三组 Lunar 对照和两组 Pendulum，共 12 组，各含 `agent.pt`、`flags.json`、`log.csv` 和 `log.pkl`。源码取自 `a6280383` 的 Git blobs。恢复任务用固定 `experiment/` 名，包内按官方前缀和原始 run 的 UTC 起始时刻命名为 `MsPacman_dqn_sd1_20261213_041130`。包内 74 项逐个比对大小和 SHA256 并通过 CRC，正式提交未做。[ZIP](CS285-hw3-evidence/delivery/submit.zip) · [逐项校验](CS285-hw3-evidence/delivery/verification.json) · [Actions 工件](https://github.com/edidada/cs285-spring2026/actions/runs/49220728479/artifacts/16720203551)

本地分块取得完整 Actions 外层工件，22752383 字节，SHA256 `80375f1e58854a359d8fe8af7c8875db9e349cb47b92c858ef3d174f75282b1d` 与 API 相同，CRC 通过。解出作业 ZIP 后复核 74 项哈希与 CRC、26 个 Git 源文件原始字节、12 组目录组成。另由 [49221915661](https://github.com/edidada/cs285-spring2026/actions/runs/49221915661) 在 Git 中固定同一交付包，归档分支 `edidada/hw3-artifacts` 的提交为 `cac387d39b027d3441060705a22645a539d45383`。[本地下载核验](CS285-hw3-evidence/delivery/download-verification.json) · [固定版本](https://github.com/edidada/cs285-spring2026/tree/cac387d39b027d3441060705a22645a539d45383)
