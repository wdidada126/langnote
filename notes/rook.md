# Rook

Rook 是一个开源的云原生存储编排器（cloud-native storage orchestrator），仓库位于 https://github.com/rook/rook ，核心思路是把久经考验的分布式存储系统（以 Ceph 为主， 提供块、文件、对象三种存储）转成运行在 Kubernetes 之上的自助化、自管理存储服务，为每种存储后端提供对应的 Kubernetes Operator。项目 2016 年由 Bassam Tabbara 发起，2018 年 1 月成为 CNCF 托管项目（SANDBOX/Inception），2018 年 9 月进入 Incubating，2020 年 10 月 7 日正式 Graduated，是 CNCF 第 13 个毕业项目，也是第一个以块、文件或对象存储入轨后毕业的项目。

## 按照年份的更新历史 年份 版本 功能点

演进主线：Rook 从 0.x 时代"多后端试验田"（EdgeFS、Minio、YugabyteDB、NFS 等都试过）逐步收敛为以 Ceph Operator 为唯一 Stable 后端，围绕三个方向持续打磨：一是把 Ceph 生命周期全面纳入 Kubernetes（部署、扩容、升级、自愈、加密、监控、多站点）；二是深度跟进 Ceph-CSI 驱动，把存储暴露给 PVC/快照/克隆等标准接口；三是跟随上游 Ceph 大版本节奏（Nautilus→Octopus→Pacific→Quincy→Reef→Squid→Tentacle）逐步淘汰旧版并抬高 Kubernetes 最低支持版本。2024-2026 年的重点是把 CSI 配置职责移交给独立的 ceph-csi-operator，让 Rook 专注 Ceph 数据面本身。2026 年已发布 v1.20（6 月）与 v1.21（10 月，当前最新）。

### 2020

- v1.3.0（2020-04）：支持 Ceph Octopus (v15)；OSD on PVC 支持独立元数据设备（BlueStore WAL/DB）、PVC 扩容后自动扩展 BlueStore、免去 LVM、支持 CRUSH device class 注解；删除目录型/旧式 Filestore OSD 支持与 Minio operator；Ceph-CSI v2.x 为默认，允许通过 rook-ceph-operator-config 配置 CSI；引入 pool 内联压缩、Multus 网络、liveness 探针。
- v1.4.0（2020-08）：Ceph-CSI 3.0 默认部署，支持 RBD/CephFS beta 快照、从快照/旧 PVC 建 PVC、ROX 卷；OSD on PVC 支持加密与多路径设备；新增 CephRBDMirror CRD，RGW 多站点 Zone/ZoneGroup/Realm CRD（实验）；新增实验性 admission controller；CephCluster CRD 迁移到 controller-runtime 框架。
- v1.5.0（2020-11）：毕业后的首个 feature 版本；OSD 加密接入 Vault KMS；实验性 Stretch Cluster（跨两个数据中心的 mon/OSD）；CephBlockPool 改进镜像与 replicasPerFailureDomain；Helm 支持 crds.enabled 分离管理 CRD。

### 2021

- v1.6.0（2021-04）：Ceph Pacific (v16) 支持与 CephFilesystemMirror CRD；CSI v3.3 默认并引入 Volume Replication；OSD 供给全面弃用 LVM（新版本 Ceph）；mgr 支持双实例（stretch 集群 HA）；Mon/RGW/MDS/OSD 默认启用 PDB；删除 CockroachDB/EdgeFS/YugabyteDB 后端，全面聚焦 Ceph。
- v1.7.0（2021-08）：支持混合存储池（Hybrid Storage Pools）；CephFS mirroring peer 配置；RGW TLS 证书接 K8s Secret；stretch cluster 转正；CRD 由 v1beta1 升级到 v1；宣布后续将移除 Nautilus 与 Flex driver。
- v1.8.0（2021-12）：移除 Ceph Nautilus 支持并彻底删除 Flex 驱动；Vault KMS 支持 K8s 认证；Operator 与 toolbox 改以 rook 非 root 用户运行；pool 失效域可声明在 CephBlockPool；CR 关键 Secret/ConfigMap 加 finalizer 防误删；RGW bucket 通知（实验）。
- v1.9.0（2022-04）：网络加密与压缩可在 CephCluster CR 配置（需新内核/Quincy）；示例集群 mgr 增至 2 个提供 standby；新增 CephBlockPoolRadosNamespace CRD；内置官方 Ceph Prometheus 告警规则。

### 2022

- v1.10.0（2022-08）：移除 Octopus (v15)，最低 K8s 1.19；Ceph-CSI v3.7 默认；RGW 支持 AWS SSE:S3 服务端加密；OSD 支持 LVM 卷；toolbox 直接使用 Ceph 镜像；kubectl rook-ceph krew 插件发布 v0.2（health/debug 等）。

### 2023

- v1.11.0（2023-02）：Ceph-CSI v3.8 默认；CephCluster 新增 requireMsgr2 以启用 msgr2 加密/压缩；RBD 读亲和（read affinity，按 CRUSH 拓扑就近读）；跨重叠网络的多集群 mirroring（配合 MCS/Submariner globalnet，实验）；mgr standby 改用 readiness 探针；Ceph exporter 作为指标源；PSP 弃用。
- v1.12.0（2023-07）：Ceph Reef (v18) 支持；最低 K8s 1.22；Ceph-CSI v3.9 默认；COSI（Container Object Storage Interface）驱动试验集成，作为 OBC 的将来替代；node loss 后 RWO 卷自动恢复 fencing（依赖 K8s 1.26 特性）；容器权限最小化；multus 校验工具与 RGW 作为 NFS 后端（实验）。
- v1.13.0（2023-12）：移除 Pacific (v16)，仅支持 Quincy/Reef；最低 K8s 1.23；Ceph-CSI v3.10 默认并移除自带 admission controller；CephCluster 增加实验性 cephConfig 直接写 mon 配置库；CephFS SubvolumeGroup 默认启用 pinning；mgr standby exporter 改低权限 keyring；尊重 do-not-reconcile 标签配合插件调试。

### 2024

- v1.14.0（2024-04）：最低 K8s 1.25；支持 RBD/CephFS 的 VolumeSnapshotGroup；单对象存储池元数据中心隔离（RADOS namespaces 托管）与 S3 virtual hosting；CSI 驱动可配置静态前缀；Azure Key Vault KMS（OSD 加密密钥）；operator 弃用 CSI holder pods 并移除 CSI_ENABLE_READ_AFFINITY 配置项。
- v1.15.0（2024-08）：支持 Ceph Squid (v19)；最低 K8s 1.26；Ceph-CSI v3.12；OSD device class 与 CRUSH 权重可动态更新（需显式开关）；keystone 认证（实验）与 COSI 镜像更新；继续推进 CSI holder pods 去除。
- v1.16.0（2024-12）：移除 Ceph Quincy (v17)；最低 K8s 1.27；删除 CSI holder pods、Multus 直连；Ceph-CSI v3.13（支持卷组快照、RADOS namespace omap 等）；CephBlockPoolRadosNamespace 镜像与周期监控；OSD 加密开关可迁移；对象存储支持多实例与 S3 bucket 策略。

### 2025

- v1.17.0（2025-04）：最低 K8s 1.28；Ceph-CSI v3.14；OBC 额外配置默认关闭（安全默认）；CephObjectStoreUser 一等凭证管理与声明式轮换；OBC 可指定既有 RGW 用户为 bucket owner；实验性 external mon（双数据中心场景）与 mon 的 DNS 动态解析；按节点的 ceph.conf 覆盖；多命名空间 operator（每集群独立部署）。
- v1.18.0（2025-08）：最低 K8s 1.29；ceph-csi-operator 成为默认且推荐的 CSI 配置方式，Rook 自动将既往 CSI 设置转换为 operator CR；Ceph-CSI v3.15；CephX 密钥轮换（实验，Ceph 19.2.3+）；节点拓扑校验防错配 CRUSH 层级；mon failover 优化。

### 2026

- v1.19.0（2026-01）：实验性 NVMe over Fabrics（NVMe-oF/TCP）：RBD 卷可通过标准 NVMe-oF 发起端在集群内外访问；Ceph-CSI v3.16（NVMe-oF 驱动、节点故障时 RBD/CephFS fencing 改进、块卷用量统计、可配置块加密密码）；多集群并发 reconcile（ROOK_RECONCILE_CONCURRENT_CLUSTERS）；日志改进。
- 后续：v1.20.0（2026-06）要求改由 ceph-csi-operator 接管 CSI 驱动（Rook 不再自行部署），最低 K8s 1.31；v1.21.0（2026-10）为当前最新版。

## 版本 知识点 论文

Rook 本身没有直接对应的学术论文，其学术根基来自它所编排的 Ceph 与 Kubernetes 两条技术脉络，相关经典论文如下。

- Kubernetes Operator 声明式控制循环 -> Rook 通过 CRD + controller-runtime 的 reconcile 循环把 Ceph 的部署、升级、自愈表达为期望状态收敛 -> 《Large-scale cluster management at Google with Borg》（Abhishek Verma 等，EuroSys 2015）与《Borg, Omega, and Kubernetes》（Brendan Burns 等，CACM 2016），是云原生声明式编排思想的源头。
- CRUSH 数据分布 -> Ceph 用 CRUSH 算法由 OSD 客户端自行计算副本落点，免查中心化元数据表，使存储随节点数线性扩展 -> 《CRUSH: Controlled, Scalable, Decentralized Placement of Replicated Data》（Sage Weil 等，SC 2007）。注意：CRUSH 发表于 SC 2007，OSDI 2006 发表的是 Ceph 文件系统本体《Ceph: A Scalable, High-Performance Distributed File System》（Weil、Brandt、Miller、Long、Maltzahn，OSDI 2006）。
- RADOS 存储集群 -> Ceph 的底层 RADOS 通过 PG/monitor 自治实现自恢复与自再平衡，Rook 只是替代了日常运维的 shell，把 RADOS 自愈能力接到 K8s 上 -> 《RADOS: A Scalable, Reliable Storage Service for Petabyte-scale Storage Clusters》（Sage Weil 等，Petascale Data Storage Workshop @ SC 2007）。
- Monitor 一致性 -> Ceph mon 集群用 Paxos 同步集群图（OSD map、mon map），Rook 也据此自动做 mon failover 与外部 mon 接入 -> 《Paxos Made Live: An Engineering Perspective》（Tushar Chandra、Robert Griesemer、Joshua Redstone，OSDI 2007）。

一句话总结：Rook 的本质是把"以 Paxos/监控自治为核心的 CRUSH 状态机"（Ceph/RADOS 一线）用"声明式控制循环"（Kubernetes/Borg 一线）包了一层，两者都是各自领域有经典论文背书的技术，Rook 是把学术工程成果产品化的胶水层。
