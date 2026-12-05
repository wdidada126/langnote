# CS242 Fall2019 Assignment4：System F解释器验收

独立分支 `edidada/cs242-assign4`，最终提交 `7a43a53a071168151919b5ad1c7054d152aa6516`。[Actions 47553696054](https://github.com/edidada/cs242-f19-assignments/actions/runs/47553696054) completed/success且headSha一致，分支和远程已同步。本地未编译或运行课程代码。

完成全部AST构造的类型检查及小步解释器、类型和表达式的捕获避免替换、同时替换、去Bruijn编号与alpha等价。新鲜名称检查整个输入及替换表达式已有名字；Term alpha等价按题目要求擦除类型注解。检查分支一致性、和/积、递归、全称/存在类型及解包约束。函数按call-by-name求值，pair/inject/fold/export保持惰性；布尔双操作数按原规则严格求值，不擅自短路。

原始inline_tests函数内容保留，仅取消其调用注释，链接后初始化时真实执行。原run_tests.py、参考字节码、tests和examples保留；原测试harness实际输出ALL TESTS PASSED。另对12个原始/新增程序逐一比较student/reference的类型和求值输出。独立检查包含169算术组合、12类型拒绝、自由变量捕获和重名遮蔽、未使用的零除参数/字段及严格布尔语义。精确错误文字不属于已验证合同。

现代学生程序用OCaml4.14与Core0.15构建，原CLI状态模块Flags更名Runtime_flags避免现代Core.Flags符号冲突。参考字节码SHA256 `89e1d637b9239190b2cb6e25dacf4460c771372110757fe16ed112f270d77e3b`，保留Caml1999X011格式；单独用官方opam归档仓库安装OCaml4.06.1及Core0.11/ppx_jane0.11，提供原字节码所需全部C stubs。OCaml4.07和Core0.12均不兼容，最终不再依赖早期手工runtime方案。仓库reports/assign4.md中的手工信号栈适配说明属于较早方案，最终流程以此报告和归档workflow日志为准。

完整构建日志、原harness输出、独立断言、12组参考对照及逐文件哈希位于CS242-assign4-evidence/47553696054/audit.json。仅公开2019自学范围；私有grader、课程评分、正式提交未验收。Assignment5安全第3部分依用户要求跳过；Lean extra credit和其他可选final仍未实现，所以未将整个仓库全代码或总清单标为完成。
