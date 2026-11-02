# NJU OS 2026 实验验收记录

官方来源 [2026 实验页](https://jyywiki.cn/OS/2026/labs/Labs.md) 和 Git 服务 https://git.nju.edu.cn/jyy/os2026.git 。main 与 M1-M9 已完整镜像到 edidada/nju-os2026。本地目录 D:/develops/git/github/c/nju-os2026。

## M1 labyrinth

分支 edidada/M1，最终提交426cfb2b7ff52598bbf4863f8ca38e38587e18cb，[Actions 成功](https://github.com/edidada/nju-os2026/actions/runs/41451570757)。公开测试22/22，额外黑盒验证100×100边界、非法地图、原样输出、失败不改文件，以及500次独立Python状态机核对的真实子进程移动。

公开 tests.c 将程序名放在 SystemTest 参数中，而当前 TestKit 自行补 argv[0]。未经兼容的首次运行18/22；CI生成仅删除重复程序名的 tests_compat.c，原源码和全部断言保留。此兼容过程及实现详见 [报告](https://github.com/edidada/nju-os2026/blob/edidada/M1/reports/M1.md)。没有向私有OJ提交，不能把公开测试结果等同于校内评分；M2-M9尚未实现。
