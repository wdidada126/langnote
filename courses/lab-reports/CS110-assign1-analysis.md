# CS110 Assignment 1 内存映射 IMDB 与六度搜索

最终提交 `5aaadd0dfe9cec22b2e4229551f335ea5d87dd64`，分支 `edidada/cs110-labs`，[Actions 47346039430](https://github.com/edidada/cs110-legacy-starters/actions/runs/47346039430) completed/success。首轮 c9e1cf9/run47345838005 也成功；最终轮再以独立原始数据库解码核对搜索边的真实性。

材料为[历史2017社区 starter 镜像](https://github.com/xuzheng465/Stanford_CS110/tree/cfb8b5e6de0c64023e00e4599382c11c0339779f)，PDF截止2017年10月4日，SHA256 `e418f398582ff52c6f241214f85abcfc9b11091a12c5d904f317da1d5929f37f`。原 slink 内已有 actordata/moviedata 及参考可执行文件；使用这份历史数据和可执行文件，不称当期官方发行或 Stanford 私有评分。

实现 imdb.cc 与 search.cc，新增独立 workflow。原 Makefile、imdbtest.cc、公开接口、film比较、path实现与原数据库/参考程序保持。查询按题意使用 STL lower_bound 加捕获lambda，在内存映射的四字节偏移数组上二分；记录按字符串NUL、二字节计数、四字节偏移及条件padding解码。年份读为unsigned byte再加1900；同名不同年份由film::operator<区分。查询前清空输出，查不到保持为空。

映射辅助代码修复原先stat失败后读取未初始化长度、空文件和MAP_FAILED处理；检查offset表长度，失败析构仍释放有效映射和fd。记录读取检查区间与字符串终止，避免直接未对齐short/int解引用。有效排序数据仍是题目前提，不宣称任意恶意数据库验证器。

BFS以演员和距离入队，分别去重演员和电影；记录前驱后只在发现目标时重建path，避免为所有队列节点复制完整路径。距离6的节点不再扩展，所以六步可输出，七步不会。相同起终点输出原path的Empty path；未知演员、数据目录失败与参数错误有独立退出码。保留历史默认目录，search额外支持CS110_IMDB_DATA以便搬移原始数据。

| 远程检查 | 最终结果 |
| --- | --- |
| 原构建 | 原Makefile clean后重建search和imdbtest，非运行仓库预编译学生程序。 |
| 原sanity | 6个imdbtest案例与随附参考ELF逐字节相同，含不存在/前缀和演员名长度四种mod4；4个search案例端点和最短长度与参考相同。不是要求输出同一条最短路径。 |
| 原数据独立查询 | 1616432演员、441334电影中按固定seed抽取及边界共2057次查询，Python独立结构解码逐项比较credits/cast；含输出预填stale后的清空检查。 |
| 原搜索边 | 原4组搜索共7条边，独立二分原电影记录并核对源演员与目标演员都在cast。 |
| 生成数据库 | 344演员/362电影，全部演员和电影及缺失项共711查询；包括301人cast、Hub超过255部credits、0部credits/0人cast、1900/2028/2155年份和同名Remake。 |
| 独立最短路 | 107组路径与Python图BFS比较长度，并逐边检查演员/电影：六步正反、七步截断、孤立节点、同人、同名电影和100组有环随机图。 |
| Valgrind | 全711项生成库查询：4258次分配/释放；六步search：65次分配/释放。两者退出0字节0块、全部堆释放、0 errors。 |
| 错误路径 | 缺参数返回1、缺演员返回3、缺目录/空数据库返回2，不崩溃。此处错误路径未另外套Valgrind。 |

原数据SHA256：actordata `85368a099a7088ed4fe9bd60bd4a51b0e045ec0b3e2edffc764a84740925fa46`；moviedata `ea020ddb460693e45a5b7afdd2aa8357dd77abe2c52a976aeb34f297216dd3e6`。两次运行的原输出、生成fixture、query源代码、107条路径和Valgrind日志按字节归档。

全部构建、课程程序、参考程序、独立fixture测试和Valgrind在GitHub Actions；本地只做源码/PDF/工件分析和文档。没有执行Stanford sanitycheck私有框架，仅逐项执行镜像中SANITY.ini列出的公开命令并独立比对。本次原数据库是抽样查询加原案例，不是穷举161万演员的全部查询或所有最短路；未声称完整恶意文件防护、不同端序格式支持或全部隐藏评分通过。

[最终工件与SHA256](CS110-assign1-evidence/final-47346039430/audit.json)。run.json为另取GitHub状态，其他下载工件保持原字节。历史Assignment1–7已逐项实现并有远程证据，lab讨论题及课程其他材料尚需另行检查，总目标继续。
