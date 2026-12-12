# Data100 Fall2026 HW02 实现与待验收项

当前结论（2026-12-12）：最终源码 `6d4410d237dcbf8f70dc8c1954054e244bb30b50` / Actions `48922084016` completed-success，分支远端SHA一致。全部13个编程题共53项原公开断言通过，Q4f为1232行；证据见 `Data100-hw02-evidence/48922084016/`。Q3/Q4书面为AI辅助草稿、未人工评分，正式Pensive/PDF提交未完成。以下早期失败及待办为历史记录，以本结论和末节为准。

从原starter 492dcad6956b05a2b75fe15a217963d0f6237a3d建立独立分支edidada/data100-hw02；784043c已推送。未继承HW01答案，不覆盖其它实验分支。

已实现Q1a/1b/2a/2b检查类型最大分数、缺失分数组合计数、商户名称地址连接及最低十分商户；Q5a/5b/6/7/可选8原SQL答题单元补齐最早电影、每年电影数量、1980后演员参演数、大热电影分组及加权制片人评分。保持原SQL保存片段、后续conn.query和原测试不变。未在本地运行课程，只做JSON/Python AST与git diff检查。

独立hw02.yml远程执行原notebook中上述部分，保留原Otter检查，并严格重放这九题原嵌入doctest，输出执行后副本/日志/依赖。排除尚未实现的Q3/Q4不是通过整份作业，所有结果只能称为已实现编程部分；完整执行必须在其余题实现后补验。

尚未完成：Q3图表阅读与六段书面分析；Q4 UC Berkeley 2025加州公立高中来源学校数据下载、2024–25年高中毕业班招生数据源文档核对、清理pivot和跨来源join，以及4d/4e书面答复。原题要求源URL读取CDE数据，不能用合成数据代替。Pensive/PDF与正式评分均未验收。

48704643458 虽被GitHub标为success，实际下载hw02.log末尾AssertionError(5,49)，不是验收成功：shell管道掩盖Python退出码。四项Q2a断言指向left join应改inner join；Q1a在末尾重放时ins已过滤，原测试应在原题状态运行。9059dd6修正连接、在每个原grader.check位置严格执行对应原测试，配置bash pipefail及显式成功标志。保留全部原测试，不按旧绿灯归档成功。Q3/Q4仍未实现。HW01旧证据已单独核对明确50项全部通过和执行标志，不受此次HW02实际失败推翻；HW01流程也补pipefail防止未来误绿，最新HEAD需再复验。

9059dd6 / 48705179545严格流程已completed-success，启用bash pipefail并在原题状态执行原测试，旧假绿灯已被替代；其范围仍不含Q3/Q4。最新32b0b0a在原Q4c答题单元通过pl.read_csv直接读取CDE官方 https://www3.cde.ca.gov/demo-downloads/census/cdenroll2425.txt，tab分隔、Latin-1解码；来源页为https://www.cde.ca.gov/ds/ad/filesenrcensus.asp，对应2025入学前毕业班2024–25学年。独立runner已加入原Q4c测试，最新HEAD待复验。UC招生官方页面确认Tableau视图为https://visualizedata.ucop.edu/t/Public/views/AdmissionsDataTable/Menu，尚未下载所需筛选原始CSV，不用课堂pivoted数据替代。Q4a/b/d/e/f和Q3继续未完成。

32b0b0a / 48705374527 completed-success，官方CDE 2024–25文件直接读取并通过原Q4c行数检查；此前九题49项原测试也在严格流程通过。f1f4375补写Q3a–f六项书面草稿，核对本地原图和原论文Figure 3图注/数据定义：州级粒度、四列视觉变量、申请粒度、稳定学生ID去重、ACT等价阈值和按申请人数加权回归。原题建议不用LLM，本次为AI辅助草稿，未冒充个人独立完成或人工评分；仍需用户审阅，正式提交未完成。Q4a/b/d/e/f及整体HW02继续未完成。新HEAD自动远程复验待终态。

UC源下载诊断：官方页面当前嵌入Tableau AdmissionsDataTable/Menu，直接读取HTML为vizportal shell，Menu.csv响应为text/csv但内容空，不能声称已取得招生数据。应通过真实筛选视图下载题目要求的2025 Berkeley/CA public HS/race-ethnicity原始CSV；课堂pivoted-ucb-data.csv仅作结果对照，不替代源数据。


### 2026-12-12：Q4d/e 书面草稿与范围更新

- f1f43756ecc79ef008c401c8b261155f0f8bb116 的 Actions 48705631523 已 completed-success；原始日志逐题严格断言数为 5/7/8/5/1/8/3/5/4/4，共 50。仅证明 10 个已选编程题，不证明整个 HW02 完成。
- 新提交 04ce139 补写 Q4d 的 inner join 理由与匹配覆盖偏差，以及 Q4e 的实际 translator 错配：GIRLS ACADEMIC LEADERSHIP ACAD → 0135996 / Boys Academic Leadership Academy。模糊匹配仅为原因假设；书面内容为 AI 辅助草稿，未人工评分。新提交远程测试待完成。
- Q4a/b/f 的 UC 官方原始 CSV、清洗透视和最终合并仍未完成。TS/JS 相关 Lab 按用户新要求跳过，Data100 继续。


### 2026-12-12：官方 UC 下载入口远程检查

- Q4d/e 提交 04ce1396940f0412a7c689a2db7884d76cd76a37 的 Actions 48918500423 已 completed-success；书面题仍未人工评分。
- 当前源码 842c3f0caba7af562fe7d532105643795adc4c3f 新增独立只读工作流 `.github/workflows/hw02-uc-source.yml`，使用 Playwright CLI 在 Actions 检查 UC 官方 Tableau 页面，保存快照、截图、网络记录。检查运行 48918650129、当前源码 notebook 回归 48918649959 已启动，尚未作为完成证据。
- 分支首次加入的 workflow 无法通过 workflow_dispatch 调度（默认分支尚无该文件，GitHub 返回 404）；已改为该分支的工作流文件 push 触发，没有改动默认分支或课程测试。


### 2026-12-12：UC 官方筛选与下载菜单已核实

- 9ee8b34 / 48919221828、80d9cc8 / 48919479293 的官方远程浏览检查均 completed-success。真实页面已进入 `FREthbyYr`，2025 / California public high school，选择 Berkeley 成功。Download 菜单中 Data 当前 disabled，Crosstab 可用。后续 b0844d2 继续检查 Crosstab 对话框；尚未取得 CSV，Q4a/b/f 仍未完成。
- 同两次源码提交的 notebook 回归分别为 48919221884、48919479384，均 completed-success；仅覆盖现有10个编程题，不代表全作业。
- CDE 官方字段说明 https://www.cde.ca.gov/ds/ad/fsenrcensus.asp 指明学校总计应选 AggregateLevel=S、ReportingCategory=TA，GR_12 为十二年级人数；后续合并须采用该口径，不能叠加各学生分组。已从远程执行 notebook 输出核对实际列名。


### 2026-12-12：CSV 导出控件修正

- b0844d2 / 48919844166 官方浏览 completed-success：Download Crosstab 只有 FR ENR 工作表，格式为 Excel/CSV，尚未下载。
- 644f298 / 48920240143 失败，真实日志显示 CSV radio 的可见 label 拦截底层 input 的 pointer events；没有取得 CSV，不计为 Q4a 完成。
- 1e897f3 改点可见 CSV 标签并校验 isChecked 后下载，失败时也保存截图和浏览器日志；新运行待验收。Q4a/b/f 仍未完成。


### 2026-12-12：取得官方原始 CSV，Q4a/b 已通过，合并受名称漂移影响

- 官方下载 1e897f3 / 48920580980 completed-success。原始 UTF-16 tab-delimited CSV 已原字节存入 `hw/hw02/data/admitdata.csv`，4671行，SHA256 `936f283e685898178880741152c20b1f74ab56420fede34e0c46cbb5df192167`；来源、2025/Berkeley/California public high school 筛选、FR ENR 工作表记录在 `validation/hw02-uc-source.json`。
- 425000d 已实现 Q4a/b/f，runner覆盖全部13个原编程题，原测试元数据及原cell数量未修改。Q4a的4671行、Q4b的1268行原断言已通过。
- Q4f 初次失败为学校代码非唯一。28691e9 / 48921161883诊断证实只有0000000（District Office，160行）、0000001（Nonpublic, Nonsectarian Schools，449行）重复；translator无这两个代码。3457efe排除这两类汇总，继续保留多对一校验。
- 3457efe / 48921383403、6c0f9a7 / 48921594866仍失败：按真实学校代码合并1205行，原测试要求1232，不改测试。静态对照官方CSV与provided translator发现32个学校名称已变化，如GROVER CLEVELAND HIGH SCHOOL vs CLEVELAND HIGH SCHOOL，导致27个有CDE对应的学校无法用旧名称精确匹配。不能为满足行数直接拼凑别名或填补行；后续需核对稳定学校身份并记录别名来源。
- 当前提交6c0f9a7保持诊断，尚未通过整个HW02；Q3/Q4书面AI辅助草稿未人工评分，正式提交未完成。


### 2026-12-12：全部编程题最终验收与归档

- 32条显式UC学校名称对照保留当前名、课程名、city/county、UC源键及App/Adm/Enr；各对照与原讲义三项人数及地理字段完全一致，结合名称人工比对。计数相同本身不足以证明身份；依据和推断限制在源码 `validation/hw02-uc-name-reconciliation.md`，没有宣称旧讲义提供稳定UC ID。Arroyo/ArTES、SOCES、Health Professions、Green Design、Contreras、City of Angels另有官方学校/学区资料辅助。
- 最终 6d4410d237dcbf8f70dc8c1954054e244bb30b50 / 48922084016 远程全部13题、53项原断言通过；Q4a4671、Q4b1268、Q4c269158、Q4f1232。保留官方原始CSV、原translator及其既有错配，Q4e讨论Girls/Boys错误，不把通过行数当作全部匹配正确的证明。
- 原107cells及所有非source字段、notebook元数据/原测试完全保留，21个答案cell变化；runner临时插入严格原doctest并在题目当时状态执行。归档含执行notebook、原始日志、依赖、run.json、source-integrity、UC来源及名称对照、工件审计。
- 全部编程题已验证；书面未人工评分、正式导出PDF/提交未完成，整个Data100课程继续。
