# CS50AI Degrees 公开自学验证

独立分支edidada/degrees，最终fba1b45f65b056d10f8c555132bbb18c6dfe880d，[run46686858861](https://github.com/edidada/cs50ai-projects/actions/runs/46686858861)已实时确认completed/success。源码工作树D:/develops/git/github/py/cs50ai-degrees。

现有ai50/projects是官方检查器仓库。实现来自[官方Degrees发行入口](https://cs50.harvard.edu/ai/projects/0/degrees/)所链2023/x发行ZIP的degrees.py；2024网址当前重定向无年份页面，不能称为2026新版starter。用ETag固定HTTP Range读取ZIP并由zipfile校验成员CRC，原degrees.py为3925字节、SHA256 a5df83f0bd87da0b2a1da7fadfb01930bba6e7b0ba180891380efb9d4d821430。完整ZIP仍下载中，不声称整包SHA已验证。

仅填shortest_path；排除该函数后与官方源的AST完全一致。deque广度优先搜索、发现时记录父边和去重，首次发现目标后反向重建(movie_id,person_id)链；同源返回空列表，无路径返回None。每位演员最多入队一次，没有使用第三方图算法。

最终工件check50.json七项均passed，包括导入、0/1/2/4步及不连通；使用固定check50 3.5.1/lib50 3.2.3的--dev模式执行仓库原检查器，未提交课程服务器。独立Floyd算法核验小数据全部16²=256对的最短距离、每条电影边和最终目标，不只核验几个示例。原检查器/小数据/util均未修改。

首次CI导入缺工作目录、第二次check50错误使用--local目录模式均属于验证接线错误，已修复且最终完整重跑。三份原始工件与哈希见CS50AI-degrees-evidence/run-46686858861。大数据集运行、交互CLI独立验证及其他项目尚无本轮证据，不将本次扩大为整课完成。本地仅AST/来源/工件检查，没有运行课程程序。