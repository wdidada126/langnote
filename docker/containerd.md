# containerd 

docker 对容器的管理和操作基本都是通过 containerd 完成的

https://www.cnblogs.com/sparkdev/p/9063042.html

Containerd 的技术方向和目标
- 简洁的基于 gRPC 的 API 和 client library
- 完整的 OCI 支持(runtime 和 image spec)
- 同时具备稳定性和高性能的定义良好的容器核心功能
- 一个解耦的系统(让 image、filesystem、runtime 解耦合)，实现插件式的扩展和重用

简单来说：可以，但不完全一样。

- 镜像格式兼容：containerd 和 Docker 都遵循 OCI（Open Container Initiative） 标准。因此，Docker Hub 上的镜像（例如 `nginx:latest`）可以直接被 containerd 拉取和运行，无需转换。
- 命令工具不同：  
  - Docker 使用 `docker pull`  
  - containerd（k3s 使用的）使用 `crictl pull` 或 `ctr image pull`
- 存储位置不同：  
  - Docker 镜像存在 `/var/lib/docker`  
  - k3s 的 containerd 镜像存在 `/var/lib/rancher/k3s/agent/containerd`

所以，你在 Docker Hub 看到的任何镜像，containerd 都可以使用，只是拉取命令和存储路径不一样。例如：
```bash
sudo k3s crictl pull nginx:latest
```

## 按照年份的更新历史

containerd 起源自 Docker daemon 中抽出的核心容器管理模块，2017 年捐入 CNCF，2019 年从 CNCF 毕业，是 Kubernetes 生态 kubelet-CRI-containerd-shim-runc 链路的事实标准运行时，支持矩阵随 K8s 版本（n-3）滚动更新。演进主线：1.6/1.7 两条 LTS 分别维护至 2025-08 与 2026-09；2.0 进入大版本重构（Go client v2 模块化、Sandbox API、CRI v1alpha2 移除），2.1 到 2.4 快速迭代；自 2.3（2026-04）起固定每 4 个月一个小版本（每年 4/8/12 月），发布节奏与 Kubernetes 对齐。

### 2020-2022
- 1.4（2020-08）：对应 Kubernetes 1.19+ 的支持版本，CRI 一体化进一步收敛。
- 1.5（2021-05）：对应 Kubernetes 1.20+ 支持矩阵的开端。
- 1.6（2022-02）：LTS 大版本；对应 Kubernetes 1.26+ 的 CRI v1 主力实现，官方维护到 2025-08 结束生命周期。

### 2023-2024
- 1.7（2023-03）：LTS（延至 2026-09）；引入 Sandbox API（沙箱插件）、Transfer Service（镜像传输服务）与 OpenTelemetry 追踪。
- 2.0（2024-11）：LTS（至 2027-03）；Go client 稳定（module path 改为 containerd/v2）；transfer service 从预览转稳定；Sandbox API/沙箱 controller 转稳定；移除 CRI v1alpha2、AUFS 快照器与 runtime v1 接口；daemon 配置升级到 version 3 并自动迁移。

### 2025-2026
- 2.1（2025-05）：常规小版本，2026-07 已结束生命周期。
- 2.2（2025-11）：当前 active 稳定线，2026-11 到期。
- 2.3（2026-04）：LTS（至 2028-04）；自本版本起小版本按 4 个月节奏发布并与 Kubernetes 发布周期同步，还支持 1.7 -> 2.3 的跨 LTS 直接升级测试。

## 版本 知识点 论文

论文情况：containerd 本身没有专门署名论文，学术脉络由操作系统虚拟化与运行时隔离论文间接承载，官方信息以 RELEASES.md 与 COSI/OCI 标准文档为准。

知识点：
- namespaces/cgroups -> containerd 不重新发明隔离开关，直接以 Linux namespace 隔离视图、cgroup 限资源，并固化进 spec -> Soltesz 等, "Container-based Operating System Virtualization: A Scalable, High-Performance Alternative to Hypervisors"（EuroSys 2007）；Linux man-pages cgroups(7)/namespaces(7)。
- snapshotter/OverlayFS -> 快照插件以写时复制叠加镜像层生成容器根文件系统，默认 overlayfs，另有 zfs、btrfs 等可选 -> Harter 等, "Slacker: Fast Distribution with Lazy Docker Containers"（USENIX FAST 2016）。
- runtime v2 与 shim/runc -> 每 pod 一个 shim 进程经 ttrpc 与 containerd 通信，runc 按 OCI Runtime Spec 拉起容器进程（v2.0 起 CRI 走 sandbox controller）-> "The True Cost of Containing: A gVisor Case Study"（HotCloud 2019）记录了 shim/沙箱生态的工程考量。
- CRI 与解耦 -> kubelet 通过 CRI gRPC 调 containerd，Docker 在 Kubernetes v1.24 起移除 dockershim，containerd 由 1.6/1.7/2.0 对应 K8s 1.26+ -> Burns 等, "Borg, Omega, and Kubernetes"（ACM Queue 2016）为编排侧背景。
- 镜像分发 -> lazy pull 与 schema 清理（v2.0 完全放弃 docker schema1） -> Slacker（FAST 2016）证明懒加载镜像分发显著加速容器启动。

总结：containerd 把 Docker 的运行时能力拆解为标准化的 gRPC 服务与插件体系，其版本选型核心是 Kubernetes 支持矩阵与 LTS 时间表，与现有 k3s/ctr 工作流完全兼容。
