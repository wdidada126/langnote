# C 盘腾空间方案 E：把 conan2 / xmake 缓存整体搬到 D 盘

> 写于 2026-11-01。本机实测环境：Windows 11 (10.0.26200) x64，用户 `wdidada`。
> C: 总 500 GB，D: 可用 187.92 GB。
> 本文只描述方案，**执行前请先看第 6 节"验证清单"**，每一步都有对应校验。

---

## 1. 为什么搬，搬什么

实测的两个缓存（搬之前的原始体积）：

| 工具 | 路径 | 体积 | 说明 |
|---|---|---|---|
| conan 2.x | `C:\Users\wdidada\.conan2` | 13,305.6 MB / 455,391 files | `p/` 占 13,304.8 MB；`p/cache.sqlite3` 是唯一权威索引 |
| xmake | `C:\Users\wdidada\AppData\Local\.xmake` | 1,412.6 MB | `cache` 806.8 + `packages` 575.0 + `repositories` 30.8 |

`conan2` 内部按角色分解（决定"搬"还是"删"哪个更划算）：

```
p/b/<pkg>/b   编译中间产物   9,317.2 MB   (36 个包目录)
p/<r>/s       recipe 源码树  1,937.5 MB
p/b/<pkg>/p   成品二进制     1,655.5 MB   <- 唯一"删了要重编"的部分
```

方案 A（删 DB 未登记的孤儿 build）+ B（删 xmake cache）已经先做掉了 —— 见第 7 节实测结果。
剩下的才是 E 要搬的量：**已登记、且搬走之后仍然可用**的内容。

E 的定位：A/B/C/D 是"一次性回收"，E 是"结构性解决"。boost、folly 这类在 Windows 上重编一次是小时级，
所以只要还想保留已编译产物，E 比 D（`conan remove --lru`）划算。

---

## 2. 机制（已实测的部分）

- `CONAN_HOME` 决定整个 conan2 缓存根目录。实测：把它指到一个新路径后 `conan config home` 立即返回新值，
  **并且会顺手把目标目录创建出来**（1 MB 骨架：`p/`、`extensions/`、`profiles/`、`remotes.json`、`settings.yml` 等）。
  这不是 bug，但意味着"探测"有副作用 —— 别拿真实目标路径当探针反复试。
- `XMAKE_GLOBALDIR` 决定 xmake 全局目录。实测：xmake 会在它后面**再拼一层 `\.xmake`**，
  且不会自动创建目录。所以 `XMAKE_GLOBALDIR=D:\develops\xmake-global` 时，真正的缓存路径是
  `D:\develops\xmake-global\.xmake\`。
- `conan` 的 `p/cache.sqlite3` 里 `recipes.path` / `packages.path` 存的是**相对于 `p/` 的相对路径**
  （例：`b/boost11239e7a9c408`）。所以整体搬家不会破坏索引 —— 这正是 E 可行的前提。
- 但是：conan 为每个项目生成的 `conan_toolchain.cmake`、`*Config.cmake`、`conanbuildinfo*.txt` 里
  **写死了绝对路径**（指向旧盘）。搬家后所有项目都要重跑一次 `conan install`，见第 4 节。

---

## 3. 步骤：conan2 搬家

### 3.1 前置

```powershell
# 1) 确认没有 conan / 编译器在跑，否则 sqlite3 会被半复制
Get-Process conan,cl,link,msbuild,ninja,cmake -ErrorAction SilentlyContinue

# 2) 读一下当前 home（只读操作）
conan config home
#    期望: C:\Users\wdidada\.conan2

# 3) 记下搬家前的基线，便于事后核对文件数
$pre = @(Get-ChildItem C:\Users\wdidada\.conan2 -Recurse -File -Force).Count
$preMB = [math]::Round(((Get-ChildItem C:\Users\wdidada\.conan2 -Recurse -File -Force | Measure-Object Length -Sum).Sum / 1MB),1)
"before: $pre files, $preMB MB"
```

### 3.2 先复制，后切换（推荐：有回滚窗口）

```powershell
# 目标盘上建一个空壳（此处创建是刻意的，不是探针）
New-Item -ItemType Directory -Path 'D:\develops\conan2' -Force | Out-Null

# 复制。/COPY:DAT 保留数据/属性/时间戳；/R:1 /W:1 避免坏文件把整批卡死；/MT:16 多线程
robocopy 'C:\Users\wdidada\.conan2' 'D:\develops\conan2' /E /COPY:DAT /DCOPY:DAT `
  /R:1 /W:1 /MT:16 /XJ /NFL /NDL /NP /LOG+:D:\develops\conan2_migrate.log
$LASTEXITCODE    # 0-7 都算成功，>=8 才是失败；1 = 复制了文件，正常
```

> 一定要 `/E` 而不是 `/MIR`：`/MIR` 会删除目标端多余内容，若你误把源/目标写反，
> 一条命令就把 13 GB 反向清空了。**先敲 `robocopy` 但不带 `/MOVE`，跑完核对，再切环境变量。**

### 3.3 校验后再切换（关键顺序，别反）

```powershell
# 目标端体积必须与基线一致（见 3.1 的 before 数字）
$post = @(Get-ChildItem D:\develops\conan2 -Recurse -File -Force).Count
"after: $post files"

# 切环境变量（User 级；setx 只影响"新开的窗口"，当前窗口不生效）
[Environment]::SetEnvironmentVariable('CONAN_HOME', 'D:\develops\conan2', 'User')

# 把当前窗口的变量也设上，或干脆另开一个窗口
$env:CONAN_HOME = 'D:\develops\conan2'

conan config home        # 期望: D:\develops\conan2
conan list "*"/latest     # 期望: 能列出 boost/1.85.0、folly/2024.08.12.00 等 reference
```

### 3.4 把旧目录改名，而不是删（保留一次回滚）

```powershell
Rename-Item 'C:\Users\wdidada\.conan2' '.conan2.old'
# 用几天，确认所有项目 conan install / 构建都正常之后再删：
# Remove-Item 'C:\Users\wdidada\.conan2.old' -Recurse -Force
```

> 注意：改名前请确认 `.conan2` 里没有正在被占用的文件（`conan` 进程、IDE 索引）。
> Windows 允许改名已打开的目录（除非有句柄），但为保险起见改名前先关掉 CLion/VS。

---

## 4. 搬家后必须做的一件事：重跑 conan install

已生成的集成文件里的绝对路径是**搬家前**的盘符，不会自动更新。对每个用 conan 的工程：

```powershell
cd <你的工程目录>
rmdir /s /q build          # 或 conan 的 build 子目录名
conan install . --build=missing
conan build .
```

判断是否需要重跑：在工程的 build 目录里 grep 旧路径。

```powershell
Select-String -Path .\build\**\conan_toolchain.cmake -Pattern 'C:\\Users\\wdidada\\\.conan2' -SimpleMatch
# 命中 -> 该工程需要重新 conan install
```

已编译好的**包二进制本身**与路径无关（MSVC 静态库里的路径只出现在调试信息中，不影响链接与运行），
所以搬家不会让你重编 boost —— 这是 E 相对 D 的核心收益。

---

## 5. 步骤：xmake 搬家

xmake 只有一条环境变量，但要记住"多拼一层 `.xmake`"这个坑。

```powershell
# 1) 目标父目录（xmake 不会自动创建，必须自己建到 .xmake 的上一层）
New-Item -ItemType Directory -Path 'D:\develops\xmake-global' -Force | Out-Null

# 2) 先把内容复制过去 —— 注意目标是 ...\xmake-global\.xmake
robocopy 'C:\Users\wdidada\AppData\Local\.xmake' 'D:\develops\xmake-global\.xmake' /E /COPY:DAT /DCOPY:DAT `
  /R:1 /W:1 /MT:8 /XJ /NFL /NDL /NP /LOG+:D:\develops\xmake_migrate.log

# 3) 切变量
[Environment]::SetEnvironmentVariable('XMAKE_GLOBALDIR', 'D:\develops\xmake-global', 'User')
$env:XMAKE_GLOBALDIR = 'D:\develops\xmake-global'

# 4) 校验（用带参数的 lua 一次性求值，别裸跑 `xmake l` —— 无参数会进交互控制台并挂住）
xmake lua "print(os.getenv('XMAKE_GLOBALDIR'))"

# 5) 确认无误后把旧目录改名留档
Rename-Item 'C:\Users\wdidada\AppData\Local\.xmake' '.xmake.old'
```

补充：本机**没有安装 `xrepo.exe`**（xmake 主程序在 `C:\Program Files\xmake`，只有 `xmake.exe`），
所以 xmake 侧没有官方回收命令，"删目录"或"搬家"是仅有的两种手段。

---

## 6. 验证清单（每条都要有命令和输出，别只看"没报错"）

| # | 检查 | 命令 | 通过标准 |
|---|---|---|---|
| 1 | conan home 已切换 | `conan config home` | 输出 `D:\develops\conan2` |
| 2 | 索引完好 | `conan list "*"` | reference 数量与搬家前一致（搬家前 63 recipes / 54 packages，A 步删孤儿后 package 数不变） |
| 3 | sqlite 可读 | `conan list "boost/1.85.0:*"` | 能列出 package id，而不是 "not found" |
| 4 | 命中已编译产物 | `conan install <工程> --build=missing` | 输出里 boost/folly 是 `Cache: Download/OK`，**不是** `Building from source` |
| 5 | xmake global 生效 | `xmake lua "print(os.getenv('XMAKE_GLOBALDIR'))"` | 输出新路径 |
| 6 | C 盘确实腾出来了 | `(Get-PSDrive C).Free / 1GB` | 比搬家前增大，且增量 ≈ 迁移体积（±GB 级其它写入噪声） |
| 7 | 无残留进程占用 | `Get-Process conan,cl,link -ErrorAction SilentlyContinue` | 空 |

第 6 条的一个坑，实测踩过：**`Get-PSDrive C` 的 `.Free` 是动态属性**。
如果你把对象存进变量、之后再取 `.Free` 比较，拿到的是同一个"活"对象，差值恒为 0。
必须在读的那一刻就取数值：`$a = (Get-PSDrive C).Free` 这样才留下一个数。

---

## 7. 本次已执行的 A + B 实测结果

（数字来自 2026-11-01 实际执行日志 `C:\Users\wdidada\AppData\Local\Temp\do_delete_A_B.log`，
逐目录计数与删除后复查都留了输出）

```
C free BEFORE = 42.818 GB
apra400717b80414      rc=2 exists_after=False freed=      5.6 MB
libmy5185f3e200b44    rc=2 exists_after=False freed=  1,034.3 MB
libmy66b5022957243    rc=2 exists_after=False freed=  1,034.3 MB
libmycdef3d64ad877    rc=2 exists_after=False freed=  1,063.6 MB
libmyd9bb2dc9629ae    rc=2 exists_after=False freed=  1,034.3 MB
libmydc3749127914b    rc=2 exists_after=False freed=  1,034.3 MB
mempo043b90ee86400    rc=2 exists_after=False freed=      0.0 MB
mempod6808635891d8    rc=2 exists_after=False freed=      0.2 MB
cache                 rc=2 exists_after=False freed=    806.8 MB

A+B bytes accounted freed = 6,013.5 MB
C free AFTER              = 49.187 GB   (delta 6.368 GB)
conan2 tree now = 8,099.0 MB
xmake  tree now =   605.8 MB
```

- **A：删除 8 个 `p/cache.sqlite3` 里根本没有登记的孤儿 package 目录，共 5,206.7 MB。**
  删除前逐目录证明它们内部**只有 `b/`（编译中间树），没有 `p/`（成品二进制）**；
  `libmy*` 5 个目录最后写入时间 2026-03-31，之后没动过。
  旁证（删后复查）：`conan list '*'` 仍返回 **61** 个 reference，与 DB 里
  `select count(distinct reference) from recipes` = 61 一致；而
  `select count(*) from packages where reference like 'libmysqlclient%'` = **0**
  —— 那 5 个 1 GB 的目录本来就在索引之外，conan 够不着，也不会再用。
  `mempool` 有 2 行 package 记录、磁盘上有 4 个 `mempo*` 目录，我只删了未登记的那 2 个。
  深路径用 `robocopy <空目录> <目标> /MIR` 掏空再 `Remove-Item`，绕开 MAX_PATH（robocopy 的 `rc=2` 在这个用法里是"目标端有额外内容被清掉"，属预期）。
- **B：删除 `C:\Users\wdidada\AppData\Local\.xmake\cache`（806.8 MB / 65,201 files）。**
  里面既有下载归档（`boost-1.87.0-cmake.tar.gz` 128.6 MB、`openssl3/3.3.2/*.7z` 18.5 MB），
  也有解包出来的源码/构建树（`.hpp` 17,676 个 / 152.7 MB、`.html` 文档 54.9 MB）。
  **`.xmake\packages`（575 MB，已安装的二进制包）和 `repositories`（30.8 MB）没动**，
  所以下次构建大多数包不会重编，只有需要重新拉源码时才会走网络。
- 搬家前的新基线：**conan2 = 8,099.0 MB，xmake = 605.8 MB**。

---

## 8. 收益与剩余可搬量

A + B 已回收 **6.0 GB**（C 盘空闲 42.818 → 49.187 GB，实测增量 6.368 GB，含其它写入噪声）。
如果继续做 E，搬家量就是上面那两个新基线：**约 8.1 GB + 0.6 GB ≈ 8.7 GB**。

顺序建议仍然是 **先 A/B → 再决定要不要 D（`conan remove --lru=30d` 还能再挤 7.43 GB，代价是重编 boost/folly）→ 最后 E**，
因为搬家时间正比于要搬的字节数；A/B 已经把"搬过去也永远用不上"的那部分先扔了。

同期还从 NVIDIA 这条线上又拿回 **2,661.6 MB**（Nsight Compute 1,076.9 + Nsight Systems 1,442.6 + 孤儿缓存包 142.1，后者的目录已随卸载一并消失）。
到本轮为止，C 盘上"确认无用"的部分累计清掉 **8,675.1 MB ≈ 8.5 GB**。

---

## 9. 附：本次顺手排查出的其它 C 盘候选（2026-11-01 实测）

| 项 | 体积 | 状态 | 备注 |
|---|---|---|---|
| conan2 孤儿脏 build | 5,206.7 MB | **已删** | DB 未登记，`conan remove` 够不着 |
| xmake `cache` | 806.8 MB | **已删** | 下载归档 + 解包源码树；`packages`/`repositories` 保留 |
| `C:\Program Files\NVIDIA GPU Computing Toolkit` | **0 字节** | **已删** | `v12.8` 只有 3 个空目录、`v13.2` 全空 = 失败安装残骸；删前确认 Machine/User PATH 与注册表 env 键**零引用**，所以不留悬空配置。收益是整洁而不是空间 |
| `C:\Program Files\NVIDIA Corporation`（Nsight Compute 2026.1.0 + Nsight Systems 2025.6.3） | **2,519.5 MB** | **已卸载**（2026-11-01 22:34） | 走的是**官方 MSI 静默卸载**而不是手删目录：两个都是正规 MSI 产品（`{8DACCA31-1D46-4166-9FC3-07E9B85FBF0B}` = Nsight Compute 26.1.0.0、`{98504EE6-E46D-4393-A17F-2D8972FD19A6}` = Nsight Systems 25.6.3.343），`msiexec /x {GUID} /qn /norestart /L*v <日志>` 两次都 **exit 0**；PATH 里那条 Nsight 是 **MSI 自己摘掉的**（Machine PATH 52 → 51 条），我没动注册表 |
| `C:\ProgramData\NVIDIA Corporation`（含孤儿缓存包 `nsight_visual_studio_edition-...msi`） | **142.1 MB** | **已删** | 先证明 **Nsight VSE 从未通过 MSI 注册安装**（卸载表零命中 + `HKLM\SOFTWARE\Classes\Installer\Products` 零命中）才敢删这个缓存包 —— 产品若仍注册，删掉它就断掉了将来的卸载/修复源 |
| `C:\ProgramData\NVIDIA GPU Computing Toolkit`、开始菜单 `NVIDIA Corporation\CUDA Toolkit`、`AppData\Roaming\NVIDIA Corporation` | 0.0 MB（共 6 个文件 / 1,148 B） | **已删** | 空目录 + 几个 `.nvsettings`/`.nvpersist`；删开始菜单那份前先确认里面没有任何 `.lnk` |
| `C:\hiberfil.sys` | **11,390.7 MB** | 未动 | 单个文件就是 11.4 GB。`powercfg /h off` 可释放，但会同时禁用休眠与快速启动，属系统行为变更，要你自己拍板；需管理员 |

### 9.1 NVIDIA 这条线的收尾复查（全实测）

`C:\Program Files\NVIDIA Corporation` **gone**；`Program Files`、`Program Files (x86)`、`ProgramData`、`AppData\Local`、`AppData\Roaming` 五处 `NVIDIA*` 目录**一个都不剩**；卸载表与 Installer 产品库再无 Nsight 条目；`nvcuda.dll` 依旧不存在（这台机器从来没装过 N 卡驱动）。

C 盘空闲轨迹：`42.818`（做 A 之前）→ `49.187`（A+B 后）→ `50.982`（Nsight 卸载后）→ `51.124`（残骸清理后）。
**但别拿空闲值做减法**：A+B 后它一度掉回 47.884，而 `.conan2` 仍 8,099 MB、`.xmake` 仍 605.8 MB（没回涨），说明有别的程序在写盘。要算"回收了多少"就用逐项文件字节数：A+B 6,013.5 MB + Nsight 2,519.5 MB + 142.1 MB ≈ **8,675 MB**。

三个踩过的坑，记下来免得重犯：

- **已开着的终端 / IDE 仍带旧 PATH**。Machine PATH 改了不影响已启动的进程，当前会话里那条 Nsight 还在 `$env:Path` 上，要重启进程才干净。
- **别用 `-match 'Nsight'` 筛 Visual Studio 扩展**。`AppInsights`、`CppBuildInsights` 里就含 `nsight` 子串（App·I**nsight**·s），我一次筛出 67 / 49 个命中全是假阳性；判"装没装"要看卸载表 + `HKLM\SOFTWARE\Classes\Installer\Products` 的 `DisplayName`。
- 服务名 `nvagent`（显示名"网络虚拟服务"）看着像 NVIDIA，其实是 `C:\Windows\system32\svchost.exe -k NetSvcs`，Windows 自己的网络虚拟化服务，与 N 卡无关（`sc qc nvagent` 一眼看穿）。




---

## 10. 如果不想动环境变量：目录联接（junction）

```cmd
:: 以管理员或普通用户均可（mklink /J 不需要提权）
move C:\Users\wdidada\.conan2 D:\develops\conan2
mklink /J C:\Users\wdidada\.conan2 D:\develops\conan2
```

- 好处：对任何工具都"看不见"这次搬家，不需要 `CONAN_HOME`，不依赖每个进程的 env 继承。
- 代价：搬家是隐式的，将来重装/清理时容易误删；某些工具会把 junction 解析成真实路径，
  导致同一份缓存出现两个地址（conan 的 sqlite 相对路径不受影响，但 `conan cache path` 类命令可能回显不一致）。
- 我的建议：**优先用环境变量（第 3、5 节）**，junction 留给那些"读不到 env 的工具链"，
  比如某些 GUI 构建前端不会继承 User 级环境变量。

---

## 11. 风险与不要做的事

- **不要**用 `/MIR` 或 `/MOVE` 做第一次复制 —— 参数写反就是反向清空。
- **不要**在 conan 构建进行中复制 `p/cache.sqlite3`；先确认没有 `conan.exe`/`cl.exe` 在跑。
- **不要**直接删 `.conan2.old`，先改名观察几天（第 3.4 节）。
- 别拿 `RedisService.exe` / 裸 `xmake l` 探 usage —— 两者都会挂住不返回（实测踩过，前者无参数直接卡住）。
- PowerShell 的输出如果被下游管道（如 `sed`）接走，会被整段缓冲，后台任务看起来"没有进度"；
  长任务请 `> log 2>&1` 落文件再读。
- 13 GB 级别的文件数（45 万个）会触发 Defender 实时扫描放大耗时；迁移前可以临时把
  `D:\develops\conan2` 加进排除项，迁完再撤。
