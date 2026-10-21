# Ant

[Ant学习笔记（2） 在Eclipse中使用Ant](https://www.cnblogs.com/shijiaqi1066/p/3472982.html)

ant跟maven对比

maven有jar包仓库的概念

ant没有

ant对比make

## ubuntu 安装ant
sudo apt install ant -y


## ant编译zk老版本

ant compile_jute
Unable to locate tools.jar. Expected to find it in /usr/lib/jvm/java-8-openjdk-amd64/lib/tools.jar
Buildfile: /home/wdidada/zookeeper/build.xml

init:

jute:

BUILD FAILED
/home/wdidada/zookeeper/build.xml:240: Unable to find a javac compiler;
com.sun.tools.javac.Main is not on the classpath.
Perhaps JAVA_HOME does not point to the JDK.
It is currently set to "/usr/lib/jvm/java-8-openjdk-amd64/jre"

Total time: 0 seconds

## 下载安装ant
https://cloud.tencent.com/developer/article/1393883

## 按照年份的更新历史 年份 版本 功能点

近六年演进主线：Ant 项目重心完全放在 1.10.x 分支（要求 Java 8 及以上，支持到最新 Java LTS），1.9.x 分支（Java 5 基线）在 2024-06 正式 EOL；版本多为修复与兼容性改进，重点随 JDK 演进适配（特别是 Java 18 起禁止 SecurityManager 的变更）。

### 2020
- Ant 1.10.8（2020-05）：与 1.9.15 同日发布，修复不安全临时文件漏洞；1.9.15 为 1.9.x 后期维护版。
- Ant 1.10.9（2020-09）：脚本类任务支持 GraalVM JavaScript；收紧自建临时目录权限；不再对缺少 tools.jar 告警。

### 2021
- Ant 1.10.10（2021-04）：java/exec 等任务新增 discardOutput、discardError 属性；junitlauncher 修复与增强。
- Ant 1.10.11 与 1.9.16（2021-07）：修复潜在拒绝服务漏洞；1.10.11 为 1.9.16 的超集。
- Ant 1.10.12（2021-10）：以缺陷修复为主。

### 2023
- Ant 1.10.13（2023-01）：适配 Java 18 起 SecurityManager 默认不可用的问题，使项目可在 Java 18+ 上构建。
- Ant 1.10.14（2023-08）：彻底不再使用或设置 SecurityManager（受 JEP 411 影响）；修复 junitlauncher、资源处理等问题。

### 2024—2026
- Ant 1.10.15（2024-08）：常规修复，官方确认可用到 Java 22；1.9.x 系列于 2024-06 EOL。
- Ant 1.10.16（2026-04 前后归档发布）：Windows junction/symlink 处理、mailto 任务 TLS 服务器身份校验（RFC 2595）、新增 Windows 链接相关任务与条件等改进。

## 版本 知识点 论文

论文情况：Ant 是 Apache 基金会的老牌构建工具，项目自身没有自研顶会论文，相关研究来自构建系统与实证软件工程领域对 make/Ant 类构建系统的分析，可引用的对应经典如下。
- target/task 构建模型 -> build.xml 中 target 按 depends 组织为任务依赖图，task 为原子执行单元，本质与 make 的目标-依赖-规则一致 -> Feldman《Make — A Program for Maintaining Computer Programs》（Software: Practice and Experience，1979）。
- 属性与隐式规则缺失 -> Ant 不提供隐式规则与时间戳增量推断，构建显式声明、可移植但冗长 -> Peyton Jones 等《Build Systems à la Carte》（ICFP/Haskell Symposium，2018，统一抽象了构建系统对增量计算与依赖调度的建模）。
- 构建脚本维护成本 -> 以 XML 显式化全部流程带来维护负担，Ant 生态由此演化出 Maven/Gradle 等约定式工具 -> Martin Fowler《Continuous Integration》（2006，将自动化构建作为 CI 第一要素的行业经典）。
- javac/junitlauncher 等新旧任务 -> 核心任务长期兼容旧 JDK，同时以 junitlauncher 对接 JUnit 4/5 -> 通用经典同 Feldman《Make》（1979）与《Build Systems à la Carte》（2018）。
总结：Ant 的技术思想可直接追溯到 make 的声明式任务模型（Feldman 1979），现代学术视角下的统一框架是 Build Systems à la Carte，工具本身无自研论文。
