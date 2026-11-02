# omnipp 构建与运行排错记录

记录日期：2026-11-01。仓库：[edidada/omnipp](https://github.com/edidada/omnipp)，分支：`ci`。

## 1. 结论与验证范围

本次失败发生在 **编译成功之后的 CLI 运行测试**。`ogrep` 创建第一个工作线程时抛出 `Invalid argument`，导致测试找不到预期的结构体定义。

关键修复是把读取文件使用的 **10 MiB、2 MiB 对齐的静态线程局部数组**改为每个线程按需在堆上分配的缓冲区，避免超大的静态 TLS 影响线程创建。

最终提交：[`b4b58f9c785e37608b3116b291598ce41dd8ec91`](https://github.com/edidada/omnipp/commit/b4b58f9c785e37608b3116b291598ce41dd8ec91)。对应 [Actions 41284787319](https://github.com/edidada/omnipp/actions/runs/41284787319) 已完成且结论为 `success`，构建、CLI 测试及产物上传均通过。

验证范围是 Ubuntu 26.04、GCC 16、Debug、`OMNIPP_STATIC=OFF` 的构建和现有 CLI 冒烟测试；不能据此声称静态链接、Release、其他操作系统、性能或所有命令功能均已验证。本次未在 Windows 本地编译，运行验证来自 GitHub Actions。

## 2. 构建方式

工程使用 CMake，依赖包含 Vectorscan、RE2、mimalloc、liburing 和 tree-sitter 等。源码使用 C++26 特性及契约相关编译选项，因此应复用本次 CI 的工具链，不能直接按普通 C++17 工程处理。

以下命令对应本次成功的 Linux CI 配置：

```bash
sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  cmake ninja-build gcc-16 g++-16 make pkg-config bison flex \
  ragel file python3 libssl-dev zlib1g-dev

cmake -B build -G "Ninja Multi-Config" \
  -DCMAKE_C_COMPILER=gcc-16 \
  -DCMAKE_CXX_COMPILER=g++-16 \
  -DOMNIPP_STATIC=OFF

cmake --build build --config Debug

sudo prlimit --nofile=1048576:1048576 --pid $$ || true
sudo env PATH="$PWD/build/src/Debug:$PATH" bash ./scripts/test_cli.sh
```

`Ninja Multi-Config` 通过 `--config Debug` 选择配置，产物位于 `build/src/Debug/`。同一程序复制为 `omnipp`、`ogrep` 和 `ocat`，入口根据可执行文件名分派命令。

现有 CI 保留了提高文件描述符限制和使用 sudo 执行测试的设置；这次线程修复并未证明它们对所有运行场景都必需。测试成功也不等于普通用户权限场景已验证。

## 3. 先分清编译失败与运行失败

先用 gh 查看实际失败步骤：

```powershell
gh run list --branch ci --limit 8
gh run view 41278427638 --log-failed
gh run view 41278427638 --json status,conclusion,jobs
```

初始失败运行：[41278427638](https://github.com/edidada/omnipp/actions/runs/41278427638)。日志显示链接已成功，之后才出现：

```text
DEBUG hardware_concurrency = 4
DEBUG thread create failed at 0: Invalid argument
FAIL: did not find 'struct foo'
FAIL: did not find 'struct point'
```

因此，应优先调查线程创建路径，而不是把第三方库编译警告当作本次失败根因。`struct foo` 和 `struct point` 匹配失败是上游运行错误的结果。

## 4. 用对照实验缩小范围

已有 CI 加入了独立的 `std::thread`、`std::jthread` 测试，两者在普通用户和 sudo 下都成功：

```text
std::thread OK
std::jthread OK
```

这个对照说明 runner 并非普遍不能创建线程。调查重点转向 `ogrep` 自身的静态数据、TLS、链接配置和初始化逻辑。独立测试成功不能直接证明应用链接正确，但足以避免只围绕 runner 权限反复尝试。

此前改为动态链接后问题仍存在，也说明“静态 glibc 二进制不能创建线程”并不能解释本次观测结果。最终保留动态构建，但没有把它当作根因修复。

## 5. 修正诊断工具，再解释日志

原诊断使用：

```bash
strace -f -e trace=clone,clone3,clone2 ogrep ...
```

runner 上的 strace 返回：

```text
strace: invalid system call 'clone2'
```

此时没有得到应用的线程系统调用证据，不能把这份输出解释为程序调用 clone 失败。诊断提交 [`16a7c98f`](https://github.com/edidada/omnipp/commit/16a7c98f) 改成：

```bash
strace -f \
  -e trace=clone,clone3,mmap,mprotect,rt_sigaction,rt_sigprocmask \
  ogrep '^\s*struct\s+[a-z_]+\s*{' /tmp/sample 2>strace.log
```

[诊断运行 41284381788](https://github.com/edidada/omnipp/actions/runs/41284381788) 显示，线程初始化相关信号设置之后即报 `Invalid argument`，失败前没有实际发起 `clone` 或 `clone3` 调用。

这把排查方向指向线程库在用户态进行的参数、内存布局等检查，而不是内核明确拒绝了 clone。仅凭“没有 clone”仍不能唯一确定 TLS 根因，需要继续对照源码和修复结果。

## 6. 根因：超大的静态 TLS 缓冲区

`src/source/read_file.h` 原有代码：

```cpp
constexpr auto max_size = 10zu * 1024zu * 1024zu;
constexpr auto huge_page_alignment = 2u * 1024u * 1024u;
alignas(huge_page_alignment) thread_local auto static_buffer =
    std::array<std::byte, max_size>{};
```

这里的函数内 `thread_local` 数组依然会形成大型 TLS 存储需求，并不会因为“只有调用读取函数才使用”就变成普通堆内存。

glibc 创建线程时需要为线程栈、线程描述信息及静态 TLS 安排空间。10 MiB 数组加上很大的对齐需求，会与常见的默认线程栈大小产生冲突，使线程创建在进入 clone 之前就可能返回 `EINVAL`。这也解释了为什么不包含该数组的独立线程程序能运行。

注意两点：

- `alignas(2 MiB)` 只要求地址对齐，并不等于已经启用了操作系统大页。
- 本次没有单独测量 runner 的默认栈大小，也未用调试器逐行定位 glibc 内部的返回点；根因判断基于源码、系统调用边界以及修改后的完整 CI 成功结果。

修复后：

```cpp
thread_local auto static_buffer =
    std::make_unique_for_overwrite<std::byte[]>(max_size);

const auto read_this_iter =
    ::pread(fd, static_buffer.get(), max_size, read_amount);

auto processed = next(std::span(static_buffer.get(), read_this_iter));
```

这样 TLS 中只保留管理缓冲区的对象，10 MiB 数据在各线程首次读取时分配到堆上，仍然保持线程间缓冲区隔离。读取接口不要求原来的 2 MiB 对齐，因此一并移除该要求。

堆缓冲区仍有每个实际读取线程约 10 MiB 的内存成本。该函数现有 `noexcept` 签名也意味着分配失败可能终止程序；本次未扩展为内存不足恢复方案。

## 7. 同步修复和清理

- **空参数调用**：原 `convert_raw_args` 的 `pre(argc > 1)` 与测试中的空调用冲突。调整为 `argc > 0`，并在入口对 `argc == 1` 直接输出 `omnipp`，避免进入后续流程。
- **测试不能掩盖空调用错误**：去掉捕获 banner 时的 `|| true`，把 banner 不符合预期从警告改为失败。
- **线程数边界**：工作线程循环从 `i = 1` 开始并判断 `i < hc`，避免 `hardware_concurrency()` 返回 0 时，原 `hc - 1zu` 无符号下溢；调用线程自身始终承担一个 worker。
- **清理诊断配置**：移除临时 strace、独立线程探针和 `-z,norelro` 链接设置，保留真正的 CLI 测试。
- **忽略 macOS 文件**：补充 `.DS_Store`、`._*`。

这些修改与 TLS 修复位于同一个最终提交，因此成功运行不是严格的单变量实验；不过直接改变线程创建内存需求的改动就是大型 TLS 缓冲区迁移。

## 8. 最终验收

```powershell
gh run view 41284787319 --json status,conclusion,headSha,url
gh run view 41284787319 --log
```

确认 `status=completed`、`conclusion=success`，且 `headSha` 等于实际推送的最终提交。不能把排队中、运行中、旧提交成功或上传产物成功单独当成修复完成。

最终测试输出：

```text
PASS: found 'struct foo'
PASS: found 'struct point'
PASS: correctly ignored 'class bar'
ALL TESTS PASSED
```

## 9. 可复用的排错顺序

1. 读取真实失败步骤和首个应用错误，区分配置、编译、链接和运行阶段。
2. 建立最小对照程序，区分环境普遍故障和应用特有故障。
3. 检查诊断工具本身是否成功执行，不把工具报错当成应用证据。
4. 用系统调用日志确定失败边界，再检查相关资源和数据布局。
5. 搜索大型 `thread_local`、过度对齐、线程栈设置及链接选项，提出能解释全部现象的假设。
6. 修改直接原因，移除临时绕行措施，并保留能够暴露失败的测试。
7. 验证最终提交对应的完整远程结果，并明确哪些构建模式和运行场景尚未覆盖。
