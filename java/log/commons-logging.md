# commons-logging


common-io.PNG

Sprig日志库
core jar包pom.xml
org.apache.commons.logging.LogFactory
Spring是使用commons log，Log4j的



https://blog.csdn.net/aselidy/article/details/84721601

导入链接桥
<!-- Apache Commons Logging Bridge -->
<dependency>
<groupId>org.apache.logging.log4j</groupId>
<artifactId>log4j-jcl</artifactId>
<version>2.3</version>
</dependency>



additivity="false" 如果不配上，消息会被打印两遍，这个功能一般用不上，因此配置为false

## 按照年份的更新历史 年份 版本 功能点

Commons Logging（JCL）是薄层日志门面，2014 年 1.2 后停更近九年，2023 年底重启开发：基线升到 Java 8，重写后端发现逻辑并原生支持 Log4j API 与 SLF4J，这也是 Spring Framework 7 计划用其取代 spring-jcl 的原因。

### 2023
- 1.3.0（2023-11）：时隔九年首版；LogFactory 按 系统属性、ServiceLoader 提供者、类路径探测 顺序选择后端（优先 Log4j API / SLF4J，兜底 JDK Logging 与 SimpleLog）；要求 Java 8+。

### 2024
- 1.3.1（2024-03）/ 1.3.2（2024-05）：加入 OSGi Service Loader Mediator 元数据；废弃部分旧 LogSource API。
- 1.3.3（2024-06）/ 1.3.4（2024-08）：修复 SimpleLog NPE 与按 ContextClassLoader 加载工厂（LOGGING-192）等问题。

### 2025-2026
- 1.3.5（2025-01）、1.3.6（2026-03）：常规功能与维护发布。
- 1.4.0（2026-06）：当前最新版，同为 feature and maintenance release。

## 版本 知识点 论文

论文情况：JCL 是纯适配型小库，没有以自身为主题的学术论文；它的机制与 java.util.ServiceLoader 及 OSGi 服务加载规范相关，可引用的是规范文档而非论文。

- 知识点：日志后端动态发现 -> 按 系统属性、ServiceLoader 提供者、类路径探测 顺序绑定实现（Log4j API 优先，其次 SLF4J，兜底 JDK Logging/SimpleLog） -> 无对应论文；工程依据为 java.util.ServiceLoader 规范（JDK 文档）与 OSGi Service Loader Mediator 说明（OSGi 联盟规范）。
- 知识点：桥接与类加载冲突 -> log4j-jcl / jcl-over-slf4j / spring-jcl 多副本同名包极易在容器多处（servlet 容器内嵌类加载层级）冲突，1.3.0 起以原生优先级算法统一收敛 -> 无对应论文，背景可参考 Tomcat Class Loader HOW-TO 等工程文档。
- 知识点：OSGi Service Loader Mediator 集成（1.3.2 加入的 MANIFEST 元数据） -> 同一 JAR 在 OSGi 与普通 JVM ServiceLoader 机制中可互相识别 -> OSGi 官方规范附录（规范文档，非论文）。

总结：JCL 近年演进以"与 SLF4J/Log4j API 融合、降低类加载冲突"为核心，属于工程规范驱动而非学术驱动的组件。

