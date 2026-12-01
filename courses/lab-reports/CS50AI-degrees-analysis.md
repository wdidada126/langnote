# CS50AI Degrees 公开自学验证

独立分支edidada/degrees，最终fba1b45f65b056d10f8c555132bbb18c6dfe880d，[run46686858861](https://github.com/edidada/cs50ai-projects/actions/runs/46686858861)已实时确认completed/success。源码工作树D:/develops/git/github/py/cs50ai-degrees。

现有ai50/projects是官方检查器仓库。实现来自[官方Degrees发行入口](https://cs50.harvard.edu/ai/projects/0/degrees/)所链2023/x发行ZIP的degrees.py；2024网址当前重定向无年份页面，不能称为2026新版starter。用ETag固定HTTP Range读取ZIP并由zipfile校验成员CRC，原degrees.py为3925字节、SHA256 a5df83f0bd87da0b2a1da7fadfb01930bba6e7b0ba180891380efb9d4d821430。完整ZIP仍下载中，不声称整包SHA已验证。

仅填shortest_path；排除该函数后与官方源的AST完全一致。deque广度优先搜索、发现时记录父边和去重，首次发现目标后反向重建(movie_id,person_id)链；同源返回空列表，无路径返回None。每位演员最多入队一次，没有使用第三方图算法。

最终工件check50.json七项均passed，包括导入、0/1/2/4步及不连通；使用固定check50 3.5.1/lib50 3.2.3的--dev模式执行仓库原检查器，未提交课程服务器。独立Floyd算法核验小数据全部16²=256对的最短距离、每条电影边和最终目标，不只核验几个示例。原检查器/小数据/util均未修改。

首次CI导入缺工作目录、第二次check50错误使用--local目录模式均属于验证接线错误，已修复且最终完整重跑。三份原始工件与哈希见CS50AI-degrees-evidence/run-46686858861。大数据集运行、交互CLI独立验证及其他项目尚无本轮证据，不将本次扩大为整课完成。本地仅AST/来源/工件检查，没有运行课程程序。
## 完整数据及CLI最终复验（2026-12-02）

上文的大数据/CLI缺口现已补齐。最终aa795189f3fdc9aec1a30a11dc924f3f50a81062，[run46687501382](https://github.com/edidada/cs50ai-projects/actions/runs/46687501382) completed/success，工件已下载读取。完整官方ZIP经unzip逐成员CRC检查通过，SHA256为651878e67bca11e0faae923bb81280ac88467d053c0827c37e77f20430067586；这是远程实际下载包的指纹。本地慢速下载尚未结束，不能当作本地整包已核验。

完整large数据1044499演员、344276电影，Emma Watson→Jennifer Lawrence距离3，Tom Hanks→Kevin Bacon（1958）距离1。两组分别用独立电影中心反向分层搜索确定最短距离，并核每条电影边/最终目标；仅这两组大图查询，不声称穷举大图全部演员对。真实stdin交互Kevin Bacon→Tom Cruise输出1步及A Few Good Men。原check50七项和全部256小图演员对也在此最终HEAD重跑通过。

首次large扩展193fd02失败是Kevin Bacon同名消歧缺输入，非最短路径断言失败；检查器显式按1958出生年选择唯一演员，未改原用户交互逻辑。最终七份原工件及哈希归档run-46687501382。未执行submit50、未取得课程评分；其他CS50AI项目仍未完成。