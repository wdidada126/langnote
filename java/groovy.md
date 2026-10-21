# groovy

既支持编译，又支持动态
可以直接把.java文件改成.groovy文件，去编译
打印函数，很简洁
for循环，很简洁
闭包

## 兼容java代码吗？
groovy

https://github.com/groovy

https://groovy-lang.org/

https://github.com/apache/groovy

antlr

## 按照年份的更新历史 年份 版本 功能点

近年（约2020-2026）Groovy 的主线是 Parrot 解析器现代化并紧随 JDK 演进：3.0 引入新语法，4.0 完成 org.apache.groovy 坐标与 JPMS 迁移，5.0 大幅扩展方法集与 REPL，6.0 于 2026-09 发布。

### 2020
- 3.0（2020-02）：Parrot 解析器（基于 ANTLR4）；支持 lambda 表达式、方法引用、do-while、try-with-resources、var 占位符与 Java 风格数组初始化。

### 2022
- 4.0（2022-03）：Maven groupId 改为 org.apache.groovy；彻底移除旧 ANTLR2 解析器；对齐 switch 表达式、record 等 JDK 新语法；JPMS 模块化完善。

### 2025
- 5.0（2025-08）：兼容 JDK 11-25（许多 JDK 17-25 语言特性可在更早 JDK 使用）；新增/改进 350+ 扩展方法、数组操作提速，加入 @OperatorRename；groovysh 基于 JLine 3 重写（高亮/补全/历史）。
- 5.1.x：5.x 分支小版本陆续维护。

### 2026
- 5.1.3（2026-09）、6.0.0（2026-09，新一代主版本）；4.0.x 仍在维护（4.0.33，2026-08），3.0.x 维护至 3.0.25。

## 版本 知识点 论文

论文情况：Groovy 语言本身没有以它为主题的顶会论文；但其核心技术链路中的解析器有可引用的学术成果，其余机制多体现为 JVM 规范与社区工程文档（非论文）。

- 知识点：Parrot 解析器 -> 以 ANTLR4 自适应 LL(*) 决策实现宽松、可扩展的新语法解析 -> 《Adaptive LL(*) Parsing: The Power of Dynamic Analysis》，Terence Parr、Sam Harwell、Kathleen Fisher，OOPSLA，2014。
- 知识点：动态/静态双模编译 -> 动态模式经运行时 MOP 分派，@CompileStatic 生成静态字节码；释放在 JVM 上常走 invokedynamic 优化调用点 -> 《JSR 292: Supporting Dynamically Typed Languages on the Java Platform》（John Rose 等，JCP 规范，2011，落地于 JDK 7；规范文档非论文）。
- 知识点：闭包与扩展方法 -> 闭包支持柯里化、尾递归 trampoline，配合默认方法注入和扩展方法直接扩展现有类型 API -> 无对应论文，属语言设计工程实践。
- 知识点：JPMS 与模块化改造 -> 在 3.0/4.0 版本中重包装（groovy.xml 等新包名）并最终成为一等 JPMS 模块 -> 无对应论文，参考 JPMS（JSR 376）规范。

总结：Groovy 的学术引用以解析器论文（ANTLR4 自适应 LL(*)）最为扎实，其余价值主要落在 JVM 动态类型支持与工程语法扩展层面。
