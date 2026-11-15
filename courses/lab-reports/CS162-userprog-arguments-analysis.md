# CS162 Project1 第一阶段：完整参数栈与原测试

最终提交 `5d2fb52a8bb802548e31c6e640b8f0b4702a21ac`，分支edidada/proj-userprog，[run43703843664](https://github.com/edidada/cs162-pintos/actions/runs/43703843664) completed/success；local/remote/artifact HEAD一致。独立仓库edidada/cs162-pintos，官方起点8baa8f6f9f5e3071b51b28c1a81f80150128af56；工作区D:/develops/git/github/c/cs162-proj-userprog。仓库未发现AGENTS，原基础分支保持。

依据[Project1](https://cs162.org/static/proj/proj-userprog/)和[参数传递要求](https://cs162.org/static/proj/proj-userprog/docs/tasks/argument-passing/)，本轮从基础模板实现第一阶段，不将Pregame无argv的临时栈当完整方案。

process_execute拒绝超过单页的命令行，复制至独立页再创建子线程，线程名取程序名；start_process在副本上按空格分词，load仅传argv0。参数指针表动态分配在内核堆，避免把大数组压在4KiB内核栈上。字符串复制至用户栈后构造argv数组、argv[argc]=NULL、argv指针、argc、fake return，填充使最终esp模16=12。写栈前核算字符串、指针和最坏填充不超过单页，正常路径释放内核临时表和副本。

系统调用暂实现HALT/EXIT/PRACTICE和stdout WRITE。参数栈/输出缓冲访问前按页检查用户地址上界、溢出和pagedir映射，零长度不解引用缓冲。WRITE仅接受fd1，其他返回-1；尚未实现通用文件WRITE。未知syscall终止-1，是当前阶段边界，不是最终完整分发。

GitHub Ubuntu24.04构建QEMU执行12个原C/Perl检查器，全部PASS：args-none/single/multiple/many/dbl-space、stack-align-0/1/2/3/4、do-nothing、practice。原测试和期待值未改。原栈测试包含其Make规则指定编译器，未用本地模拟或自建断言取代。所有构建/运行远端，本地仅编辑/静态检查/读取artifact，无新增Python源文件。

12项通过证明正常参数布局/argc/argv终止符/空格处理与栈对齐，不证明全Project1、极限命令行/跨页/内存耗尽等所有边界。load失败清理、子进程父子同步和退出状态仍沿模板，尚待后续重构；未对这些路径做资源泄漏结论。用户内存验证当前只用于syscall参数和stdout读缓冲，不覆盖未来文件读向只读页写入的检查。

下一步按官方Project1范围实现每子进程load/exit握手、exec/wait与一次wait所有权、退出状态/孤儿清理；再文件描述符、全局文件系统同步、可执行文件写保护与异常指针测试，最后完整原套件及设计/报告/概念题。当前不能称Project1完成。

JSON保存原result/output/build/commit的SHA256，*-text保留字节，归档后核对磁盘与Git blob。全课程目标保持未完成，Ruby/Java跳过与三份并行笔记保持。
