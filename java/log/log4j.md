# log4j

debug，使用的是slf4j，发现不能打印trace的日志
log4j.properties文件
log4j.appender.CONSOLE.Threshold=INFO改成
log4j.appender.CONSOLE.Threshold=ALL


具体实现


protected final Log logger = LogFactory.getLog(getClass());
        if (logger.isDebugEnabled()) {
            logger.debug("dd" );
        }
BasicConfigurator.configure();//开启日志

log4j.properties

```xml
### set log levels ###
log4j.rootLogger = debug , stdout , D , E

### 输出到控制台 ###
log4j.appender.stdout = org.apache.log4j.ConsoleAppender
log4j.appender.stdout.Target = System.out
## 输出INFO级别以上的日志
log4j.appender.stdout.Threshold = DEBUG
log4j.appender.stdout.layout = org.apache.log4j.PatternLayout
log4j.appender.stdout.layout.ConversionPattern = %d{ABSOLUTE} %5p %c{1}:%L - %m%n

### 输出到日志文件 ###
log4j.appender.D = org.apache.log4j.DailyRollingFileAppender
log4j.appender.D.File = log/log.log
log4j.appender.D.Append = true
## 输出DEBUG级别以上的日志
log4j.appender.D.Threshold = DEBUG
log4j.appender.D.layout = org.apache.log4j.PatternLayout
log4j.appender.D.layout.ConversionPattern = %-d{yyyy-MM-dd HH:mm:ss} [ %t:%r ] - [ %p ] %m%n

### 保存异常信息到单独文件 ###
log4j.appender.E = org.apache.log4j.DailyRollingFileAppender
## 异常日志文件名
log4j.appender.E.File = log/error.log
log4j.appender.E.Append = true
## 只输出ERROR级别以上的日志!!!
log4j.appender.E.Threshold = ERROR
log4j.appender.E.layout = org.apache.log4j.PatternLayout
log4j.appender.E.layout.ConversionPattern = %-d{yyyy-MM-dd HH:mm:ss} [ %t:%r ] - [ %p ] %m%n
``

## 按照年份的更新历史 年份 版本 功能点

近年（约2020-2026）Log4j 2.x 的演进主线：2021 年 Log4Shell 安全事件连续紧急修复；2022-2023 年恢复常规维护并转向 JPMS 模块化；2024 年起融合 3.x 分支成果并支持 Disruptor 4；2025-2026 年补齐 GraalVM 原生镜像支持并持续打补丁。

### 2021
- 2.15.0（2021-12）：Log4Shell（CVE-2021-44228，JNDI Lookup 远程代码执行，2021-12-10 披露）首个紧急修复，默认禁用消息中的 JNDI Lookup。
- 2.16.0（2021-12）：彻底移除消息 Lookup 功能。
- 2.17.0（2021-12-17）：修复 CVE-2021-45105（Lookup 递归求值 DoS）；JndiLookup/JMSAppender 改为需系统属性显式启用；JNDI 移除 LDAP/LDAPS 协议。

### 2022
- 2.17.2（2022-02）：修复 2.17.x 安全收紧带来的 Routing/Rolling 配置属性解析回归，远程配置默认限制 https。
- 2.19.0（2022-09）：SLF4J 绑定拆分为 log4j-slf4j-impl（SLF4J 1.7.x）与 log4j-slf4j2-impl（SLF4J 2.x）；仅支持 Java 8+。

### 2023
- 2.20.0（2023-02）：以 Bug 修复与清理为主，维持 Java 8 基线。
- 2.22.0 / 2.22.1（2023-11 / 2023-12）：改进 JPMS 模块描述与构建工具链（分别用 JDK 11 / JDK 17 构建），运行时仍兼容 Java 8。

### 2024
- 2.23.0（2024-02）：支持 LMAX Disruptor 4.x（保留 3.x 兼容）；重整 StatusLogger。
- 2.24.0（2024-09）：Log4j API 吸收 3.x 分支改进，供 2.x / 3.x Core 共用；JMX 默认禁用；Flume 等组件拆分独立发布；官网文档重写。

### 2025-2026
- 2.25.0（2025-06）：完整支持 GraalVM 原生镜像（GraalVmProcessor 自动生成插件可达性元数据）；日期格式化迁移到标准 java.time DateTimeFormatter，弃用 FastDateFormat / FixedDateFormat。
- 2.26.0（2026-05）：在 2.25.x 基础上增加新特性；截至 2026-10 最新为 2.26.x 系列，官方持续维护。

## 版本 知识点 论文

论文情况：Log4j 是工程性基础库，以自身为主题没有顶会论文；最权威的技术文献是 LMAX Disruptor 官方技术白皮书与 Apache 官方安全公告，学界对 Log4Shell 的分析多为实证研究与工程报告，不构成该库的"经典论文"。

- 知识点：异步日志（AsyncLogger/AsyncAppender） -> 日志事件写入无锁环形缓冲区，由独立线程批量消费，业务线程不做磁盘 IO -> 《Disruptor: High throughput alternative to queues》，Martin Thompson 等，LMAX Exchange 技术白皮书（非期刊/会议），2011。
- 知识点：垃圾回收无开销日志 -> 复用可变对象、避开自动装箱，最大限度降低日志路径上的临时分配 -> 同出于 LMAX 低延迟架构实践（见上白皮书），无专门学术论文。
- 知识点：JNDI Lookup 与 Log4Shell -> 消息插值默认启用 Lookup，${jndi:ldap://…} 可致攻击者注入远程类加载 -> Apache 官方安全页与 CVE-2021-44228（Apache Logging Services，2021-12-10）。
- 知识点：Lambda 延迟求值日志 -> 仅当日志级别通过才调用 lambda 生成消息，避免无谓字符串拼接 -> 无直接论文，属 slf4j/log4j 2 共识接口设计（官方 API 文档）。

总结：Log4j 2 的价值主要体现在工程侧（无锁异步、零分配、安全治理），学术引用以 LMAX Disruptor 白皮书与官方 CVE 文档为准。


