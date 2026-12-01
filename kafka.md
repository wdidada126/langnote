# k3s 多 Namespace 部署：Kafka / Pulsar 迁移到 middleware Namespace 的存储问题整理

## 背景

- 集群：k3s
- 现状：Kafka / Pulsar 与业务代码部署在同一个 Namespace
- 目标：将 Kafka / Pulsar 迁移到独立的 `middleware` Namespace
- 疑问：AI 工具不建议迁移，理由是 Kafka / Pulsar 使用了 `emptyDir`

---

## 一、AI 工具的说法是否成立？

**结论：部分正确，但结论过于笼统。**

AI 工具把"使用 emptyDir 存储"和"跨 Namespace 迁移"这两件事错误地绑定在了一起。

- 如果当前**确实使用了 `emptyDir`**：不建议迁移的理由成立，但理由与 Namespace 无关，而是 **`emptyDir` 本身就不适合生产环境**，迁移操作（Pod 重建）会直接导致数据丢失。
- 如果当前使用的是 **PVC（持久卷）**：迁移到 `middleware` Namespace **是合理且常见的做法**，AI 的反对理由不成立。

### 为什么 AI 会提到 emptyDir？

Kafka 和 Pulsar 的 Helm Chart 在某些简化配置或测试模式下，会默认或允许使用 `emptyDir`：

- **Kafka**：`emptyDir` 卷的数据在 Pod 重启、删除或重新调度时会**永久丢失**。官方文档明确指出，这仅适用于开发测试，不适用于生产环境，尤其对于单节点 ZooKeeper 或副本因子为 1 的 Topic 会导致数据丢失。
- **Pulsar**：其 Helm Chart 的 `values-no-persistence.yaml` 示例中明确警告，禁用持久化（即回退到 `emptyDir`）时，**所有数据会在 Pod 重启、重新调度或集群关闭时丢失**，且该配置**仅用于临时的测试 / CI** 环境。

---

## 二、如何正确决策？

先确认当前部署的存储配置，再决定是否迁移。

### 场景一：当前使用 `emptyDir`

- **AI 的建议是对的，但原因错位**。问题不在于"能不能放 `middleware` Namespace"，而在于中间件**根本没有持久化**。
- **行动建议**：**先不要迁移**。优先将存储方案从 `emptyDir` 改为 **PVC（PersistentVolumeClaim）**。在 k3s 中，通常可以配合 `local-path` 等 StorageClass 提供本地持久卷。完成存储持久化改造后，再规划 Namespace 迁移。

### 场景二：当前已经使用 PVC（持久卷）

- **AI 的建议不成立**。跨 Namespace 部署 Kafka 是标准实践，只要处理好网络访问即可。
- **需要注意的真实问题**：
  - **Kafka 的 `advertised.listeners` 配置**：当 Kafka 从业务 Namespace 移到 `middleware` 后，客户端通过 Service 连接时，Kafka 返回给客户端的 broker 地址如果仍然是短域名（如 `kafka-0:9092`），处于其他 Namespace 的业务 Pod 将无法解析。需要确保 `advertised.listeners` 使用**全限定域名（FQDN）**，例如 `kafka-0.kafka-headless.middleware.svc.cluster.local:9092`。
  - **Pulsar 的注意事项**：Pulsar 有自己内部的"租户 / 命名空间"概念，与 Kubernetes 的 Namespace 是两个维度。迁移 K8s Namespace 通常不影响 Pulsar 内部的数据逻辑，但需确认 Helm Chart 生成的 JWT 密钥、配置等是否随迁移正确重建。

### 操作清单

1. **检查存储**：运行 `kubectl get pvc -n <当前namespace>`。如果没有 PVC，说明正在用 `emptyDir`，**先解决持久化，再谈迁移**。
2. **如果已是 PVC**：可以迁移，但必须配置好 Kafka 的 `advertised.listeners` 为 FQDN，确保跨 Namespace 可访问。
3. **k3s 补充**：k3s 默认的 `local-path` StorageClass 在迁移 Pod 时（如果 Pod 被调度到另一节点），数据不会自动跟随。如果 k3s 是多节点集群，需确保 PVC 的亲和性，或使用支持跨节点漂移的存储方案。如果是单节点 k3s，则无此顾虑。

---

## 三、PVC 理解：从 emptyDir 到持久化的关键概念

### 1. PVC 是什么？

**PVC（PersistentVolumeClaim）** 是 Kubernetes 中"申请持久存储"的声明。可以把它理解为**存储世界的"点餐单"**：应用说"我要 10Gi、可读写的存储"，K8s 负责去满足这个请求，而不需要应用关心底层存储到底在哪个磁盘、哪台机器上。

它和另一个概念 **PV（PersistentVolume）** 配对使用：

- **PV**：集群里**实际存在的一块存储**（由管理员或 StorageClass 自动创建）。
- **PVC**：应用**对存储的申请**（大小、访问模式）。
- **绑定**：K8s 把 PVC 和 PV 配对绑定，Pod 挂载 PVC 就相当于挂载了那块 PV。

### 2. 为什么 emptyDir 不行，PVC 才行？

| 特性 | emptyDir | PVC |
|---|---|---|
| 生命周期 | 跟随 **Pod**，Pod 删除即清空 | 独立于 Pod，Pod 重建后数据仍在 |
| 数据持久性 | ❌ 重启 / 删除 / 重新调度即丢失 | ✅ 持久保存 |
| 适用场景 | 临时缓存、测试 | 数据库、消息队列、生产数据 |
| 跨节点 | 只存在于 Pod 所在节点 | 取决于底层存储，可支持漂移 |

**关键点**：Kafka / Pulsar 迁移 Namespace 时，Pod 必然会被删除重建。如果用的是 `emptyDir`，**重建那一刻数据就没了**——这才是 AI 工具真正担心的问题，与 Namespace 本身无关。

### 3. PVC 在 k3s 中怎么工作？

k3s 内置了一个名为 **`local-path`** 的 StorageClass（基于 Rancher 的 local-path-provisioner）。它的工作方式：

1. 创建一个 PVC，声明 `storageClassName: local-path`。
2. provisioner 自动在节点上创建一个目录（通常在 `/var/lib/rancher/k3s/storage/`），并生成对应的 PV。
3. Pod 挂载这个 PVC，数据就写在这个目录里。

**但要注意 `local-path` 的局限性**：

- 它本质是**节点本地存储**，PV 与某个节点**绑定**。
- 如果 Pod 被调度到**另一个节点**，它无法访问原节点上的数据（除非配置了节点亲和性让 Pod 回到原节点）。
- **单节点 k3s**：完全没问题，数据就在本机。
- **多节点 k3s**：需要额外考虑。要么用 `nodeAffinity` 把 Pod 钉在原节点，要么改用支持跨节点的存储（如 Longhorn、NFS、Ceph 等）。

### 4. Kafka / Pulsar 用 PVC 的实际配置长什么样？

以 Kafka 为例，Helm Chart 里通常有类似这样的配置：

```yaml
persistence:
  enabled: true
  storageClass: "local-path"   # k3s 默认
  size: 20Gi