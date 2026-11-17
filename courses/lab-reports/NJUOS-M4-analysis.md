# NJU OS 2026 M4：编译式 C REPL

最终 `9c59349fecfa81ee046bb4c6473ebb947e267863`，分支 edidada/M4，[远端运行](https://github.com/edidada/nju-os2026/actions/runs/44100846164) completed/success。按用户对同一仓库AI限制的明确覆盖实现，约束文件和原测试不改。[官方任务](https://jyywiki.cn/OS/2026/labs/M4.md)要求逐行加载int函数或求整数表达式值，支持后续调用、错误恢复与即时输出。

compile_object为每次编译用mkdtemp建立/tmp私有目录，写源文件后fork/execlp调用gcc -shared -fPIC，父进程waitpid检查状态。函数以RTLD_NOW|RTLD_GLOBAL加载，保存句柄使后续库可解析旧函数；会话退出逆序dlclose。表达式生成唯一包装函数，以局部可见性加载，dlsym后在主进程调用取得int，再关闭临时库。未调用system/popen。

编译或加载失败返回false，主循环输出ERROR并继续；已加载的旧函数保持可用。语法错误诊断写stderr，每个有效输入行在stdout输出OK、结果或ERROR并flush。忽略空行。每次尝试结束删除源文件、库路径和临时目录；已加载库在Linux上unlink后继续有效。句柄数组动态增长，所有权在函数加载成功后移交。支持递归及先前函数依赖；重复同名、全局状态和标准库调用不属于官方合法输入保证。不是不可信代码沙箱，合法C表达式由当前进程直接执行，不承诺处理运行时未定义行为。

远端任务源码严格警告编译，原TestKit保持原文：9/9通过。普通与ASan/UBSan构建各12条输入验证gcd、函数依赖、递归fib、负数整数除法、位操作、坏定义/未定义符号/坏表达式及错误恢复；两者工作目录均为不可写的/proc。管道保持stdin打开逐行验证4次即时刷新及恢复；另加载100个函数并计算f0()+f99()=99。未执行校内私有OJ，不以公开测试代表形式评分。

原输出、预期错误诊断、结果及对象文件归档NJUOS-M4-evidence，逐文件SHA256见结果JSON。本地没有编译或运行实验，没有新增Python源文件。
