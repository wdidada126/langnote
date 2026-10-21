# activemq



cd E:\apache-activemq-5.12.2\bin\win64

./InstallService.bat



./activemq console   windows版本好像不行，mac行

[官方下载地址](http://activemq.apache.org/download.html)

### 安装启动
- 第一步：把ActiveMQ 的压缩包上传到Linux系统
- 第二步：解压缩
- 第三步：启动
```
使用bin目录下的activemq命令启动：
[root@localhost bin]# ./activemq start
关闭：
[root@localhost bin]# ./activemq stop
查看状态：
[root@localhost bin]# ./activemq status

进入管理后台：http://IP:8161/admin
用户名：admin
密码：admin
```

登录用户名密码可在 `conf/jetty-realm.properties` 文件中修改

Tasks provided by the sysv init script:
    kill            - terminate instance in a drastic way by sending SIGKILL
    restart         - stop running instance (if there is one), start new instance
    console         - start broker in foreground, useful for debugging purposes
    status          - check if activemq process is running

编程语言java
https://github.com/apache/activemq

https://activemq.apache.org/maven/apidocs/
https://activemq.apache.org/components/classic/documentation
https://activemq.apache.org/


activemq-cpp


2019年 ActiveMQ-CPP v3.9.5 Released

git clone https://gitbox.apache.org/repos/asf/activemq-cpp.git
cd activemq-cpp
git checkout tags/3.9.5

http://127.0.0.1:8161/


61616

activeMQ默认配置下启动会启动8161和61616两个端口，其中8161是mq自带的管理后台的端口，61616是mq服务默认端口 。
8161是后台管理系统，61616是给java用的tcp端口。

https://blog.csdn.net/u010994966/article/details/77895374


### jar包依赖

geronimo-jms_1.1_spec

没有依赖jsm-api这个jar包

Apache Geronimo所带jar包
Apache Geronimo是Apache软件基金会的开放源码J2EE服务器
Apache Geronimo is an open source server runtime that integrates the best open source projects to create Java/OSGi server runtime



### jsm api

- ObjectMessage
- TextMessage


Queue createQueue(String queueName)
Topic createTopic(String topicName)

activemq topic queue区别

Topic用于消息订阅 pub sub,属于一对多;Queue用于消息处理,属于一对一。


ActiveMQ的Queue与Topic区别.png

## 按照年份的更新历史

ActiveMQ 近年呈"双线并行"：Classic（老牌 JMS broker，5.x 持续维护，6.x 完成 Jakarta/JDK 17 现代化）与 Artemis（源自 JBoss HornetQ，走高吞吐多协议路线，后独立为 Apache Artemis 顶级项目）。

### 2020
- Classic 5.15 系列（2020-03 修复 CVE-2020-11994）收官；5.16.0（2020-11）继续以修 bug 和依赖升级为主。
- Artemis 2.11-2.16（2020 年内）：以稳定性与性能优化为主的维护版本。

### 2021
- Classic 5.16.x 持续维护。
- Artemis 2.19.0（2021-10）：起要求 Java 11，JNDI 与审计能力跟进。

### 2022
- Artemis 2.20.0：随发行版完整提供 Jakarta Messaging 3.0 客户端；2.21.0：支持 MQTT 5；2.27.0（2022 下半年）：新增 disk-full-policy 地址策略，Maven groupId 逐步调整为 org.apache.artemis。
- Classic 5.17.0（2022）：常规新特性版本。

### 2023
- Artemis 2.28.0（2023-02）：新增 Mirror 同步复制（sync replication）；2.30.0（2023-07）：新增 artemis shell 交互式 CLI；2.31.x（2023-09/10）随后发布。
- Classic 5.16.7/5.17.6/5.18.3 与 6.0.0 同窗口修复高危 CVE-2023-46604（2023-10）；Classic 6.0.0（2023-11-17）：Jakarta EE 命名空间、部分 Jakarta Messaging 3.1/JMS 2.0 支持、JDK 17/20/21、Spring 6、Jetty 11、Camel 4.x。

### 2024
- Artemis 2.32.0（2024-01）：Mirrored Core Messages 以原生格式发送、无需转换；2.34.0（2024-06）。
- Classic 6.1.x（2024-03 起：6.1.0 / 6.1.1-6.1.4 维护线）；5.18.4-5.18.7（2024，含 Spring/Jetty/Jackson 依赖升级）。

### 2025
- Artemis 2.40-2.43（2025-03 至 2025-10 密集发布），并迁移至 artemis.apache.org 独立项目站点；2.42.0 支持 Java 17-22。
- Classic 5.17.7（2025-03，5.17 系列收尾）与 5.16 系列最后一版（2025-03），引导用户迁向 6.x。

### 2026
- Classic 6.2.x（6.2.7 于 2026-06-29）与 5.19.x（5.19.8 于 2026-06-29）延续安全加固型维护（Stomp 校验、https 控制台加固等）。

## 版本 知识点 论文

论文情况：ActiveMQ 两线均无自研顶会论文，其过程主要体现在版本文档与 JMS 1.1/2.0、AMQP 1.0 等标准而非学术发表；梳理时可关联以下经典：

1. Queue/Topic 与 KahaDB 持久化 -> 消息以 append-only 日志顺序落盘 -> The Design and Implementation of a Log-Structured File System（Rosenblum, Ousterhout，SOSP 1991）。
2. 企业集成模式（Queue/Topic/路由/死信/桥接）-> Classic 的交互原语直接复刻 EIP -> Enterprise Integration Patterns（Hohpe, Woolf，Addison-Wesley 2003）。
3. Network of Brokers 与多协议互操作 -> store-and-forward 桥接 + AMQP 1.0 / STOMP / MQTT -> AMQP 1.0 本身为 OASIS 国际标准（2012）。
4. Shared-storage HA 与 journal 复制 -> primary-backup 需一致性日志支持 -> Raft：In Search of an Understandable Consensus Algorithm（Ongaro, Ousterhout，USENIX ATC 2014，作为 Artemis 纯主备与 quorum 复制选型的参照）。

总结：ActiveMQ 属"规范驱动 + 工程演进"路线，把 JMS/AMQP 标准做到极致，还是类科研中经典分布式存储、企业集成思想的工程实践样本。
