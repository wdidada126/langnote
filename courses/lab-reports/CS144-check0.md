# CS144 Fall 2026 Checkpoint0 公开检查报告

官方要求：https://cs144.github.io/assignments/check0.pdf ，起点 CS144/imp 837d45af2ce837c4ff9cb29bfd2cfaff2578a6a5。
实验分支 edidada/check0，最终提交 33fab9ddc3b77b646e60e148f5a6ff53b8fdf939。
[最终实验仓库 Actions 43017684165](https://github.com/edidada/cs144-imp/actions/runs/43017684165) completed/success。

ByteStream 使用分块队列、首块偏移与累计计数，支持容量截断、无复制peek、跨块pop、关闭后排空；
webget 使用课程 TCPSocket/Address/write_all，请求包含 Host 与 Connection: close，完整输出响应至EOF。

Ubuntu26.04、g++15.2，原始check0不改；ASan/UBSan与优化编译、六组byte-stream、no_skip、
公开HTTP哈希测试、速度测试以及四种容量各10000步独立队列oracle完成。
最终JUnit为12项、0失败、0跳过，其中两项是编译fixture，不称作12个独立功能测试。
结果文件：CS144-check0-public-junit.xml。

初次实现8b54a4a的run43016181334还完成分段/NUL响应和2MiB二进制HTTP字节对照。
脚本迁移后d9446e0/run43017208554因公共仓库token无法访问私有脚本库而失败，未运行实验。
修正为实验仓库执行CMake、私有脚本库执行Python后，实验最终HEAD公开CI已绿；
私有脚本库run43017689098在job开始前因付款/额度限制被拒绝，没有执行完整Python校验。
因此不能把旧提交额外HTTP成绩算作最终HEAD已复验；保留待验证事项。

Python统一位于edidada/ai_agent_scripts/py/verify_cs144_check0.py，脚本库提交009e76e。
恢复私有Actions额度后，用verify_cs144_check0.yml传入上述完整source_ref复验，不新增PAT、不更改可见性。
本地未编译/运行实验；手工SMTP发信未执行；Checkpoint1–7与Stanford私有评分尚未完成。
