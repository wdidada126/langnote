# Challenge2：SF0.01 原22查询公开验收通过

## 最终结果（2026-11-07）

最终提交 `f23fe69731297bdc6bf197f8ec31570301dd3573`，独立分支 `edidada/challenge2`，独立工作流 `.github/workflows/challenge2.yml`。[Actions 42366973078](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42366973078) 已完成且成功；本地HEAD、远端分支及矩阵/基线记录均为同一提交。本地没有编译或执行Java/SQL，所有构建和实验均在Actions完成。

- Maven、Gradle各307项，0失败、0错误、0跳过；仅统计顶层Maven suite和Gradle各类XML，未重复计算TestNG报告。
- 官方stores-28K四表、13条查询及完整哈希/计划一致性回归通过；保留原关表重开统计步骤，索引缓存已随当前TableInfo重新绑定。
- 事务、自动索引及主外键开启，SF0.01八表86,805行，全内容独立哈希、索引结构、关闭/恢复验证通过。总buffer pool上限10MiB含256KiB内部写回预留，实测峰值10,223,616字节。
- 原22份固定参数SQL全部执行并匹配独立DuckDB；逐行严格排序比较保留重复/NULL，数值容差为绝对1e-5、相对1e-7。Q15保留真实CREATE VIEW/SELECT/DROP，Q1仅独立oracle有明确记录的interval精度方言适配。
- 矩阵记录的单进程总耗时（含启动等阶段）：Q7从120秒超时降至约1.572秒并匹配4行；Q21约6.935秒并匹配1行。原每条120秒上限、模板及参数未放宽；最慢Q19约84.979秒，也在上限内。

最终原始证据：[矩阵](CS122-Challenge2-matrix-f23fe69.json)、[双构建统计](CS122-Challenge2-builds-f23fe69.json)、[完整基线](CS122-Challenge2-baseline-f23fe69.json)、[stores](CS122-Challenge2-stores-f23fe69.json)、[Q7真实计划](CS122-Challenge2-q7-plan-f23fe69.txt)、[Q21真实计划](CS122-Challenge2-q21-plan-f23fe69.txt)。前一版21/22和stores失败证据继续保留，不能替代最终提交证据。

本次验收范围为公开模板、自学固定参数和SF0.01；不是TPC认证，不声明更大SF、并发快照隔离或学校私有评分已完成。整个课程清单仍有待确认源码与未实现实验；本项通过不等于总目标完成。

## 历史过程

下文的“当前”“进行中”“待验证”均指各次记录当时的状态，以以上最终提交和产物为准。

## 2026-11-07 当前状态

当前已验证基线为10ead05的21/22查询匹配（仅Q7执行超时，Q21约8.94秒匹配），完整Challenge2未完成。以下早期记录按时间保留；SSH发布路径已恢复，不能再把旧的workflow scope限制当作当前阻塞。

新增关联等值B+树前缀探测及4组差分/资源回归。e424ae0 的 [42363749306](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42363749306) 在Maven编译失败，原因是List误声明为Set，43cdef5已修正。43cdef5 的 [42364051367](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42364051367) 和88af34e的 [42364184176](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42364184176) 均完成302项Maven、仅1失败：标量子查询计划未被测试的普通树文本捕获，其余301项通过。

提交10ead05f22370234a03eb8d8bb333ec24cf1e226已推送，测试改为在规划器回调中记录实际查询块；[42364318030](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42364318030) 验证中。该提交已完成验证：Maven/Gradle各302项全过，官方stores和完整SF0.01基线通过；完整矩阵21/22匹配，只有Q7在执行阶段120秒超时。Q21约8.94秒匹配。原始矩阵、XML统计及真实索引计划分别保存为CS122-Challenge2-matrix-10ead05.json、CS122-Challenge2-builds-10ead05.json和CS122-Challenge2-q21-plan-10ead05.txt。最新b4a76a2871af466a63db3943d15a3f0e2a493121新增保守索引inner连接候选，并补4组差分与资源回归；[42365772310](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42365772310)已因stores重开句柄失败（详见下文），最新f23fe69正在验证，不能宣称Q7或Q21已经解决。所有Java编译、SQL执行均在Actions进行。

## 历史记录

本地分支edidada/challenge2，提交471e148。已固定dbgen镜像22份模板和哈希，实现标准SUBSTRING及两项SQL测试。尚未实例化或执行22查询，累计仍62项。

发布被GitHub拒绝：CLI凭据缺workflow scope，当前分支连接器不可用。代码及独立challenge2.yml已本地提交，尚无远端测试证据。后续继续完整查询矩阵、独立对照和功能补齐，不将模板存在计为实验完成。

本轮提交d637479：全部22条固定参数实例化，去除dbgen控制标记，将5条结果上限转为LIMIT，Q15保留view建立/查询/删除。参数为自学固定配置，非TPC认证随机流；Q11系数为0.0001/SF。22条输出实际UTF-8字节哈希、五条上限、Q15生命周期和Q16多位参数替换已静态核对，未执行SQL。修复Windows换行转换导致的输出哈希偏差。远端分支实时查询仍404，连接器当前不可用；不把本地提交称为已发布。

## 本轮执行框架（未运行）

本地最新d93837b93958ffdd661b66d44e8ccdb0a8534f86。已新增逐查询独立JVM、120秒超时、启动/解析/规划/执行/关闭阶段检查点，完整SQL/计划/JSONL结果/失败栈/耗时产物。22条全部保留，每次只创建一个临时数据副本，Q15的DDL不会影响其他查询。

独立DuckDB1.4.1版本已核实存在，脚本从官方固定INSERT和类型另建数据库，逐查询独立进程120秒。双方成功才比较完整有序行，保留重复和NULL；数值列按DuckDB元数据采用相对1e-7/绝对1e-5误差，字符串精确比较。排序同值行可能保守地报不匹配，不将其隐藏。矩阵分别记录执行状态和oracle状态，执行器成功不代表实验完成。

Actions入口串联原所有回归、Challenge1全特性内容核验及22查询双引擎矩阵，并上传全部产物。Python只做AST检查，本地没有安装DuckDB或执行SQL/Java。最新推送仍因CLI缺workflow scope被GitHub明确拒绝，当前没有可用分支连接器。远端CI、实际query结果、CASE/EXTRACT/视图等功能仍待完成；累计62项不增加。

## 时间及CASE实现进度

0397012补通用EXTRACT年/月/日/时/分/小数秒，DATE/TIME/TIMESTAMP字面量与外部单位INTERVAL，附闰日、跨年、NULL、非法日期和不兼容字段测试。ac4bb879d61932d208d2cca5238c16a245aab0eb新增CaseOperator，支持searched/simple、多分支/嵌套、ELSE省略NULL、首次匹配短路、表达式遍历/深克隆及类型合并；SQL用例覆盖未选中除零、数值提升和SUM(CASE...)。

本轮仅源码及git diff静态检查，没有本地编译或运行数据库。新增测试尚无CI证据，不将源码实现等同于TPC-H查询正确运行。当前视图未实现，完整22条矩阵和独立oracle尚未执行。发布连接器当前不可用，CLI仍缺workflow scope；不覆盖已有实验分支。完成数仍62项。

## 持久化视图实现（未验证）

最新本地9e7f3eb8355b50da4f32881e224d2ac6c9494bfc新增CREATE VIEW列名列表、DROP VIEW IF EXISTS、数据库目录.view定义文件和每次引用的新AST派生表展开。支持聚合、嵌套及关闭重启；拒绝表/视图重名、重复列名、错误宽度、缺失引用及循环展开。Q15仍保留真实建视图、查询及删视图语句，不在runner改写。

两项新增回归覆盖更新后动态视图、聚合MAX子查询、嵌套/重启/删除和非法定义。当前只做源码/diff检查，无远端编译或SQL证据。只读视图不支持DDL回滚、崩溃原子性、依赖级联或完整信息目录；显式列名遇到原SELECT同名输出时保守拒绝。

本轮按computer-use技能检查替代发布途径：浏览器会话清单为空，内置iab不可用；没有进入登录或扩大凭据权限。CLI workflow scope及连接器限制仍未解除。完成总数仍62项；后续首先需要对完整本地分支编译并运行全部矩阵，不能把多轮源码实现当作已通过实验。

## 静态接口与控制流复核

最新本地f91e8ded783b52721200312015e37c9e45b5a38d。审查发现CASE复用存储列coerceTo，可能按默认VARCHAR(1)/NUMERIC(scale=0)截断表达式结果；已改为仅数值提升，保留完整字符串/小数，并避免只读符号遍历和克隆清空已解析类型。新增长字符串、小数及遍历后类型检查，尚未执行。

普通表枚举原先遍历目录所有文件，现限定.tbl，避免.view/日志/状态被误列。CREATE VIEW失败只清理本次已创建的文件；循环与缺SQL定义夹具检查展开栈异常后清理和后续恢复。两项修复均基于源码证据，并非运行复现或测试已通过。

本轮22模板哈希、Python AST与git diff静态校验通过，Java和SQL未运行。发布连接器仍未恢复，无可用浏览器；没有提高凭据权限。62项验收数不变，后续必须取得完整分支CI和独立对照产物，不能以静态审查替代验收。

## 最新发布与远端验证进展

2026-11-06 已通过本机现有 edidada SSH 身份发布独立 edidada/challenge2 分支；此前 workflow scope 拒绝仅适用于 HTTPS OAuth，发布限制已经解决，无需增加账户权限。

首轮 [42163699874](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42163699874) 在 f91e8de 完成 Maven 286项，7 failures、0 errors、0 skips；未进入 Gradle 或22查询矩阵。下载的 Surefire XML 失败摘要见 CS122-Challenge2-first-failure.json。SUBSTRING/EXTRACT 专用语法未解析 FunctionDirectory，以及 SELECT 无名表达式访问尚未初始化的结果 schema，是七项失败的直接原因。

f2dc9d457ac9a911d31219925c068f548a316f75 修正这两条路径。18e13e1a4340c2902165b4fdc9a4fbb54297e50a 进一步要求22条查询全部匹配独立 oracle 才成功退出，仍先记录所有失败/超时，不以进度采集完成冒充验收。两项均已 SSH 推送。

当前 [42200313921](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42200313921) 与最终提交的 [42200469817](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42200469817) 经实时查询仍在 Maven 步骤；没有完成结论。以上历史段落中的未发布状态已过期；Challenge2 仍未验收，主课程62项完成数不变。本地未编译或运行 Java/SQL。

## 完整矩阵首轮：12/22 独立匹配，尚未验收

[run 42200469817](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42200469817) 已完成，最终失败于查询验收。Maven、Gradle、stores 及 SF0.01 基线步骤通过，双构建XML摘要见 CS122-Challenge2-builds-18e13e1.json；完整逐查询证据见 CS122-Challenge2-matrix-18e13e1.json。

独立匹配：Q2/3/5/9/10/11/12/14/15/16/17/22。Q1在NanoDB执行成功，但DuckDB拒绝 DAY(3) 语法，尚不可比；Q4/7/18/20/21在120秒上限超时；Q6/8/19因BETWEEN边界吞入AND表达式而发生类型转换异常；Q13派生表c_orders(c_custkey,c_count)列别名未保存，规划失败。不能把双构建通过当作22查询完成。

70d15dc 修BETWEEN分隔与NOT BETWEEN逻辑，只在oracle侧明确记录移除DAY精度的方言适配，NanoDB保留原始SQL。e7b122ed7dbc454763a61147f9042d76752f8010 增加派生表按位置列名映射，保留内层排序/限制作用域，并补覆盖非法别名和订单计数分布的回归。当前 [42212115591](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42212115591) 运行中，以上修复未验证。超时计划证实关联子查询反复扫描大表，仍待优化；未增加超时上限或减少查询集合。

## 2026-11-07：缓存与三值逻辑回归收敛

65d312d 增加单次只读SELECT作用域内的有界IN子查询结果复用，整棵嵌套查询树检查外部依赖和函数纯度；未知/易变函数及DML不复用，超限回退流式路径，结束或异常清除。投影允许重复内部输出名，位置别名负责消歧，按名引用仍报歧义，存储表维持唯一列约束。5d0e4a8 修SQL三值逻辑及纯谓词成本排序；73e527e 修测试类共享数据库/函数目录的夹具冲突，并显式输出排序键。

[42213841836](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42213841836) 的Maven为298项、1失败、0 errors/skips，其余缓存、别名及三值逻辑回归通过；XML摘要见 CS122-Challenge2-failure-73e527e.json。唯一失败为廉价条件探针：预期子查询0次，实际3次。未ANALYZE的小表可能让子计划估出零成本。b527bdf1bf8afafd62b17e87a90d68ce6226e117 加入每次子查询启动100工作单位的保守估计，保留原CPU/IO/seek估算和探针断言。

新 [42336180633](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42336180633) 已启动。未本地编译/执行，尚未取得最终22矩阵，不能将298项接近通过等同于完成；关联索引探测仍只是已分析的后续候选，未实现或验证。

## b527bdf 完整矩阵：20/22，剩余 Q7/Q21 超时

[42336180633](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42336180633) 已完成，双构建、stores与全特性SF0.01基线通过，最终因Q7和Q21在120秒执行上限超时而失败。其余20条全部匹配独立oracle，完整矩阵及双构建XML统计见 CS122-Challenge2-matrix-b527bdf.json、CS122-Challenge2-builds-b527bdf.json。之前超时的Q4/18/20现已执行并匹配；不据此声称完整Challenge2完成。

Q7计划仍采用多表嵌套循环，Q21的l2/l3相关EXISTS按l_orderkey反复全扫lineitem。两份原始计划保存为 CS122-Challenge2-q7-plan-b527bdf.txt 和 CS122-Challenge2-q21-plan-b527bdf.txt。后续针对等值连接和关联索引访问优化，保持原22模板、SF0.01、独立对照及120秒上限不变。目前尚未新增哈希连接或参数化索引节点，本地未执行Java/SQL。


## b4a76a2 stores回归与缓存生命周期修复

[42365772310](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42365772310) 双构建各306项、0失败/错误/跳过，但stores全量回归在关表重开后命中索引时读取已关闭的stores.tbl；尚未进入SF0.01基线或22矩阵。详情见CS122-Challenge2-failure-b4a76a2.json。BasicIndexManager的索引缓存持有旧TableInfo，openIndex命中后现用调用者的当前TableInfo重新包装，保留有效索引文件；不删除原关表重开步骤。

最新f23fe69731297bdc6bf197f8ec31570301dd3573已推送，新增明确的重开身份断言与完整连接差分；[42366973078](https://github.com/edidada/caltech-cs122-nanodb-base/actions/runs/42366973078)验证中，当前已验证矩阵仍为10ead05的21/22。

## 索引访问实现与验收边界

关联查询的 `ParameterizedIndexScanNode` 每次初始化从外层环境求取连续索引前缀，NULL 等值键为空结果，B+树前缀遍历后仍检查完整谓词。游标持有自己的索引页引用；推进、提前退出、异常和清理均需释放。成功点查路径额外释放导航引用，不能依赖语句结束时全局清理掩盖泄漏。

Q7 的 `IndexNestedLoopJoinNode` 在每个左行可用后才初始化右探测，右表命中行与当前左行复制为输出。扫描到下一个左行前释放旧行，重复外键不去重，输出不宣称有序或支持mark/reset；clone重新连接独立绑定环境。它没有把全表驻留内存，也没有实现哈希连接。

成本规划器保留普通嵌套循环，只为单个base-table右叶、确定性谓词和连续前导等值索引生成候选，CPU估算更低才选择。外连接的保留侧/补NULL规则不改动，缺首键或无法定位等值键的OR走原路径。索引与连接统计仍是启发式估算，性能是否改善必须看真实执行。

新增远端差分覆盖：单列前缀与复合完整键、等号翻转、别名和残余过滤；重复外键、NULL和无匹配；三表/自连接、外连接和OR回退；二次initialize与duplicate；EXISTS提前退出、除零异常、单pin所有权及索引结构verify。引用规划器仍为SimplePlanner，完整矩阵仍使用独立DuckDB和原始8表输入。构建通过不代替22条匹配，旧提交的成功不代替最终HEAD。
