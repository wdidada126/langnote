# ceph

apt的工作环境

sudo apt-get install `cat doc_deps.deb.txt`
doc_deps.deb.txt


git
gcc
python3-dev
python3-pip
python3-virtualenv
virtualenv
doxygen
ditaa
libxml2-dev
libxslt1-dev
graphviz
ant
zlib1g-dev
cython3


Ceph - a scalable distributed storage system
https://ceph.io/en/
https://github.com/ceph/ceph

C++
65.1%
Python
12.8%
Raku
6.8%
C
5.7%
TypeScript
3.6%
Shell
3.1%
Other
2.9%

GitHub上的Ceph社区并非由某一家特定公司主导，而是一个由全球范围内的开发者、用户、贡献者等组成的开源社区。Ceph项目最早起源于Sage在加州大学Santa Cruz分校就读博士期间发表的研究，并随后贡献给开源社区。在经过了数年的发展之后，Ceph已得到众多云计算厂商的支持并被广泛应用，包括RedHat及OpenStack等都与Ceph有紧密的整合。

Ceph社区的主要特点和贡献包括：

开源与协作：Ceph是一个完全开源的项目，其代码和文档都托管在GitHub等平台上，方便全球范围内的开发者进行协作和贡献。
广泛应用：Ceph被广泛应用于各种场景，包括云存储、大数据存储、虚拟化存储等，其高性能、高可用性和高可扩展性得到了业界的广泛认可。
持续更新：Ceph社区不断推出新版本，以修复已知问题、引入新特性和优化性能，确保Ceph能够满足不断变化的市场需求。
虽然Ceph社区没有明确的“主导公司”，但有一些公司在Ceph的发展过程中起到了重要的推动作用，例如Red Hat等。这些公司不仅为Ceph提供了技术支持和资源投入，还积极参与Ceph社区的建设和发展，共同推动Ceph项目的进步。

因此，可以说Ceph社区是一个由全球范围内的开发者、用户、贡献者以及部分重要公司共同推动的开源社区。


分布式存储

hadoop也算分布式存储，不过主要用途是大数据，所以严格来说，分布式存储目前最广泛的就是ceph了
国内除了华为和曙光，剩下市面上的存储都是基于ceph改的，其中佼佼者是xsky


块存储 对象存储


NAS（Network Attached Storage：网络附属存储）
（1）块存储可以认为是裸盘，最多包一层逻辑卷（LVM）；常见的DAS、FC-SAN、IP-SAN都是块存储，块存储最明显的特征就是不能被操作系统直接读写，需要格式化为指定的文件系统（Ext3、Ext4、NTFS）后才可以访问。优点：读写快（带宽&IOPS）；缺点：因为太底层了，不利于扩展。（2）补充一点，与块存储对应的是文件存储，Ext3、Ext4、NTFS是本地文件存储，NFS、CIFS是网络文件存储（NAS存储）；最明显的特征是支持POSIX的文件访问接口：open、read、write、seek、close等；优点：便于扩展&共享；缺点：读写速度慢。（3）对象存储，对象存储肯定是分布式存储，但分布式存储可能是分布式文件系统，不一定是对象存储；常见的对象存储开源实现有 Ceph 的RADOS、openstack的swift、AWS s3等，常见分布式文件系统，lustre、glusterfs、HDFS等；对象存储和分布式文件系统的表面区别：对象存储支持的访问接口基本都是restful接口、而分布式文件系统提供的POSIX兼容的文件操作接口；最本质的区别：分布式文件系统文件组织方式为目录树、对象存储采用的则是扁平的组织方式；对象存储不支持随机读取和写入，put和get操作都是针对的整个文件。相信使用过网盘的同学都了解。既然都是分布式存储，扩展性肯定都是没问题的。只是使用场景不同。

## source code源代码编译
git clone -b v15.2.17 https://github.com/ceph/ceph.git
cd ceph
git submodule update --init --recursive --progress
sudo apt update
sudo apt install curl -y
sudo apt install python3-routes -y
./install-deps.sh
./do_cmake.sh
cd build
ninja

## 按照年份的更新历史

近年 Ceph 保持每年一个大版本（以海洋动物命名）的节奏，演进主线：部署运维全面走向 cephadm 容器化管理，RADOS/BlueStore 在 RocksDB 调优与 I/O 调度上持续打磨，下一代后端 Crimson/SeaStore 逐步技术预览，RGW 持续向 AWS S3 兼容对齐，纠删码与多站点复制体验不断增强。

### 2020 年

- 15.2.0 Octopus（2020-03，第 15 个稳定版）：引入 cephadm 容器化部署管理工具（后续版本全面转正）；RBD 镜像引入基于快照的 mirroring（逐步取代 journal 方式）。

### 2021 年

- 16.2.0 Pacific（2021-03，第 16 个稳定版）：RADOS 引入 RocksDB sharding 降低磁盘占用；引入 mClock 调度器，为客户端 I/O 与后台操作提供 QoS；balancer 默认开启 upmap 模式；RBD image live-migration 支持从本地文件/HTTP/S3 外部数据源瞬时导入，并首次支持 RBD 客户端加密（LUKS）；CephFS 多文件系统转稳定，新增 cephfs-mirror 远程镜像守护进程与 snapshot schedule 模块；官方 REST API（OpenAPI v3）开始版本化并承诺稳定。

### 2022 年

- 17.2.0 Quincy（2022-04，第 17 个稳定版）：FileStore 弃用，BlueStore 成为唯一默认对象存储；mclock 调度器成为 OSD 默认队列；PG autoscaler 支持 bulk 池与全局开关；OSD 间 msgr2 链路支持在线压缩；cephadm 支持守护进程混部与 OSD 内存自动调优。

### 2023 年

- 18.2.0 Reef（2023-08，第 18 个稳定版）：RocksDB 升级到 7.9.2 并支持按 column family 细粒度调优；cache tiering 正式弃用；新增 read balancer（按池均衡主读）；RGW 多站点支持 bucket reshard，复制一致性与稳定性大幅改进；RBD 支持分层客户端加密。

### 2024 年

- 19.2.0 Squid（2024-09，第 19 个稳定版）：RGW 引入 User Accounts，开放 AWS IAM 兼容的用户/密钥/组/角色/策略自助管理 API；BlueStore 针对快照密集负载优化，RocksDB 默认启用 LZ4 压缩；下一代 Crimson OSD 首个技术预览发布（复制池 RBD 场景）；RBD diff-iterate 支持本地执行，QEMU 同步/备份场景性能大幅提升；CephFS 支持快照/克隆管理与快照调度，Dashboard 导航重构。

### 2025–2026 年

- 20.2.0 Tentacle（2025-11，第 20 个稳定版）：纠删码 FastEC 优化（部分读/部分写，降低带宽与空间放大）；SeaStore 对象存储随 Crimson 技术预览；新增集成 SMB Manager 模块（Samba/CTDB 集群式文件共享）；cephadm 新增 mgmt-gateway（nginx 统一 TLS 管理入口）、OAuth 2.0/OIDC SSO 与 certmgr 证书生命周期管理；支持 NVMe/TCP 网关。
- 持续维护：当前最新修复版为 Squid 19.2.7（2026-10-12，含多个安全修复）与 Tentacle 20.2.4（2026-08-19）。

## 版本 知识点 论文

论文情况：Ceph 源于 Sage Weil 在 UC Santa Cruz 的博士工作，论文链条清晰。核心论文三篇：《Ceph: A Scalable, High-Performance Distributed File System》（S. A. Weil, S. A. Brandt, E. L. Miller, D. D. E. Long, C. Maltzahn，OSDI 2006）；CRUSH 论文《CRUSH: Controlled, Scalable, Decentralized Placement of Replicated Data》（Weil, Brandt, Miller, Maltzahn，SC 2006，ACM/IEEE Supercomputing 会议，注意它发表在 SC 2006 而不是 SOSP 2007）；还有一篇研讨会论文《RADOS: a scalable, reliable storage service for petabyte-scale storage clusters》（Weil, Leung, Brandt, Maltzahn，PDSW 2007，随 SC 2007 举办）。

核心技术知识点：

- CRUSH 伪随机放置 -> 只需集群拓扑图（cluster map）与放置规则，任何节点都能独立计算 PG 到 OSD 的映射，拓扑小变仅引起少量数据迁移 -> 《Ceph》OSDI 2006、《CRUSH》SC 2006。
- RADOS 多副本一致性 -> 对象按 PG 组织，primary OSD 负责排序复制，失败检测与恢复下放给半自主 OSD 集群自治 -> 《RADOS》PDSW 2007。
- BlueStore + RocksDB -> 数据直接落裸盘、元数据存 RocksDB，依托 LSM 的 WAL/列族调优（Reef 按列族、Squid 默认 LZ4）持续优化写放大 -> 《The Log-Structured Merge-Tree》，O'Neil 等，SIGMOD 1996。
- mClock QoS 调度 -> 以保留/配额/权重预算在客户端 I/O 与恢复、重平衡之间分配 OSD 能力（Quincy 默认化，Reef 大改） -> 《mClock: Handling Throughput Variability for Hypervisor IO Scheduling》，Gulati 等，OSDI 2010。
- 纠删码与 FastEC -> 以纠删码替代多副本降低空间放大，Tentacle 引入部分读/部分写优化 -> 思想可追溯 Rabin《Efficient Dispersal of Information for Security, Load Balancing, and Fault Tolerance》，J. ACM 1989。

总结：Ceph 用一篇博士论文打下的分层架构（CRUSH 放置 + RADOS 自治复制 + 统一对象底座）持续演化近二十年，近六年主要是工程化打磨：容器化运维、调度 QoS、存储引擎性能与新后端渐进式落地。