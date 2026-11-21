# Gitee CLI 实战：定位 C/C++ 编译原理实验仓库

> 运行日期：2026-11-19 · 本机 Git Bash · 账号 `edidada`
> 目标：在 Gitee 仓库中找出 **去年下半年** 或 **今年上半年** 有代码提交、且是 **C/C++ 编译原理实验代码** 的 repo
> 结果：核心命中 **9** 个，另有 **3** 个 C/C++ 编译器/LLVM 相关；**10** 个同主题但为 Java/Rust 实现的仓库已排除

## 1. 时间口径与判定标准

| 说法 | 日期区间 |
|---|---|
| 去年下半年 | 2025-07-01 ~ 2025-12-31 |
| 今年上半年（原文「今天上半年」） | 2026-01-01 ~ 2026-06-30 |

**「提交代码」以 commit 的 author date 为准，不能用 `pushed_at`。** 这批 Gitee 仓库大量由 GitHub 镜像/同步而来，`pushed_at` 记的是同步动作时间，会把老仓库误判成新提交：

- 假命中：`a-simple-calculator` 的 `pushed_at=2025-10-26`，但 Gitee 上唯一提交是 `2022-04-01`；`subc_llvm` 的 `pushed_at=2026-04-07`，真实提交止于 `2025-03-13`。
- 漏判：`sysy_compiler` 的 `pushed_at=2026-08-15`（窗口外），窗口内却有 2 条真实提交。

因此下面对每个候选仓库调用 commits 接口核真实提交日期。

**C/C++ 判定**：Gitee OpenAPI V5 **没有** `/repos/{owner}/{repo}/languages` 接口（实测返回 404），且私有仓库在 `repo list` 里的 `language` 字段多为空。改用 `git/trees/{sha}?recursive=1` 拉全量文件路径，按 `.c/.cc/.cpp/.cxx/.h/.hpp/.hh/.hxx/.l/.y/.ll/.yy` 扩展名统计源码构成。

## 2. 本机环境

| 项 | 值 |
|---|---|
| CLI | `@gitee/gitee-cli@0.3.3`（`gitee version` → `v0.3.3`） |
| 可执行文件 | `C:\Users\wdidada\AppData\Roaming\npm\gitee` |
| 配置目录 | `C:\Users\wdidada\.config\gitee\`（`config.yml` / `credentials.yml`） |
| 登录状态 | `gitee auth status` → `Logged in to gitee.com as edidada` |
| API 前缀 | `https://gitee.com/api/v5` |

```bash
gitee version
gitee auth status
gitee --help                 # ai / api / auth / config / issue / pipeline / pr / repo / search ...
gitee repo list --help       # --json 可指定字段，含 pushed_at / updated_at / created_at / language
gitee api --help             # 直接调用任意 V5 端点
```

> 注意：本仓库根目录下 132 个 `*.git` 镜像的 `remote.origin.url` 均为 `git@github.com:edidada/...`，**来自 GitHub 而非 Gitee**，因此不能拿它们的 `git log` 当作 Gitee 提交时间依据。本次查找一律以 gitee CLI 拉取的 Gitee API 数据为准。

## 3. 可复现的查询步骤

```bash
mkdir -p /tmp/gitee_scan && cd /tmp/gitee_scan

# 3.1 分页拉全部仓库（--json 输出干净 JSON 数组，便于脚本处理）
for p in 1 2 3 4 5 6 7 8; do
  gitee repo list --type owner --sort pushed --limit 100 --page $p \
    --json=full_name,description,language,pushed_at,updated_at,created_at,private \
    --no-tui > p$p.json 2>/dev/null
done
# 实测 6 页有效，共 557 个仓库；p7/p8 返回 []

# 3.2 逐仓库核真实提交时间（对编译原理关键词命中的 35 个仓库）
gitee api "/repos/edidada/regex2-nfa2-dfa/commits?per_page=100" --no-tui -p
# 满 100 条须翻页，否则会漏掉更早的提交：
gitee api "/repos/edidada/PlayWithCompiler/commits?per_page=100&page=2" --no-tui
# commits 返回体里 commit.author.date 即提交日期；commit.tree.sha 供下一步使用

# 3.3 用 tree 判定源码语言（分支名可直接作 sha，更稳妥用 commit.tree.sha）
gitee api "/repos/edidada/regex2-nfa2-dfa/git/trees/master?recursive=1" --no-tui -p
# 例：regex2-nfa2-dfa 返回 src/*.cpp、src/*.h、CMakeLists.txt → C++

# 3.4 无 token 的全网搜索接口（备用，非本人仓库）
curl -s "https://gitee.com/api/v5/search/repositories?q=%E7%BC%96%E8%AF%91%E5%8E%9F%E7%90%86&per_page=2"
```

筛选逻辑（合并去重 → 编译原理关键词 → 窗口内提交数 → C/C++ 扩展名）：

```py
# 一键复跑脚本：依赖本机 gitee CLI 已登录
import json, re, os, shutil, subprocess

GITEE = shutil.which("gitee") or "gitee"   # Windows 下解析为 gitee.CMD
OWNER = "edidada"
W1, W2 = ("2025-07-01", "2025-12-31"), ("2026-01-01", "2026-06-30")
KW = re.compile(r"编译|compiler|complier|compile|词法|语法|语义|lex|yacc|bison|parser|"
                r"grammar|nfa|dfa|calculator|calc|pl0|llvm|clang|antlr|四元式|中间代码|"
                r"目标代码|codegen|syntax|semantic|regex|flex|sysy|lexer|ast|interpreter|脚本语言", re.I)
CPP = {".c", ".cc", ".cpp", ".cxx", ".h", ".hpp", ".hh", ".hxx", ".l", ".y", ".ll", ".yy"}

def run(*args):
    # 每个参数加引号交给 shell：cmd.exe 会把裸 & 当命令分隔符（见文末提示）
    cmd = " ".join(['"' + GITEE + '"'] + ['"' + a + '"' for a in args] + ["--no-tui"])
    return json.loads(subprocess.check_output(cmd, shell=True, stderr=subprocess.DEVNULL))

rows = []
for p in range(1, 9):           # 3.1 全量仓库
    batch = run("repo", "list", "--type", "owner", "--sort", "pushed",
                "--limit", "100", "--page", str(p),
                "--json=full_name,description,language,pushed_at,updated_at,created_at,private")
    if not batch:
        break
    rows += batch
meta = {r["full_name"].split("/", 1)[1]: r for r in rows}
cands = [n for n, r in meta.items()
         if re.fullmatch(r"[A-Za-z0-9._-]+", n)          # 仓库名白名单，防命令注入
         and KW.search(n + " " + (r.get("description") or ""))]

for n in sorted(cands):          # 3.2 + 3.3
    cs = run("api", f"/repos/{OWNER}/{n}/commits?per_page=100")
    if len(cs) == 100:          # 满页补拉第 2 页，避免漏掉更早提交
        cs += run("api", f"/repos/{OWNER}/{n}/commits?per_page=100&page=2")
    dates = [(c["commit"]["author"]["date"] or "")[:10] for c in cs]
    hit = [d for d in dates if W1[0] <= d <= W1[1] or W2[0] <= d <= W2[1]]
    if not hit:
        continue
    sha = cs[0]["commit"]["tree"]["sha"] if cs else "master"
    tree = run("api", f"/repos/{OWNER}/{n}/git/trees/{sha}?recursive=1")
    cpp = sum(1 for f in tree.get("tree", []) if f["type"] == "blob"
              and os.path.splitext(f["path"])[1].lower() in CPP)
    print(f"{n:34s} window_commits={len(hit):3d} last={max(dates):10s} cpp_files={cpp}")
```

> Windows 提示：① Git Bash 的 `/tmp` 对应 `%TEMP%`，原生 Windows Python 不认 `/tmp`，需在临时目录内 `cd` 后用相对路径；`print` 写文件会带 `\r\n`（`read` 时要 `r="${r%$'\r'}"`）。② 原生 Windows Python 的 `subprocess` 无法直接执行 npm 生成的无扩展名 `gitee` 脚本（会解析到 `gitee.CMD`），且 cmd.exe 会把 endpoint 里裸 `&` 当命令分隔符——故脚本用 `shutil.which("gitee")` 定位可执行文件、给每个参数加引号后以 `shell=True` 调用（已在本机实测通过）。

## 4. 结果

全量 **557** 个仓库中，编译原理关键词命中 **35** 个；其中 **22** 个在目标时间窗内有真实提交；再按 C/C++ 源码过滤后如下。

### 4.1 核心命中：C/C++ 编译原理实验代码（9 个）

| 仓库 | 时间窗 | 窗口内提交（日期） | C/C++ 文件 | 判定依据 |
|---|---|---|---|---|
| [lexYaccV2Project](https://gitee.com/edidada/lexYaccV2Project) | 2025H2 | 36（11-02~11-22） | 91 | flex/bison + C：`.l`40 `.y`22 `.c`17 `.h`11 |
| [lab2-1-flex](https://gitee.com/edidada/lab2-1-flex) | 2025H2 | 2（11-24） | 6 | 词法分析实验：`.c`5 `.l`1 |
| [lab2-2-flex-cc](https://gitee.com/edidada/lab2-2-flex-cc) | 2025H2 | 4（11-24） | 6 | flex + C：`.c`5 `.l`1 |
| [lab2-3-antlr4](https://gitee.com/edidada/lab2-3-antlr4) | 2025H2 + 2026H1 | 13 + 2（11-23~12-02 / 03-08~03-09） | 19 | 实验 lab2-3：`.cpp`7 `.h`7 `.c`5 `.g4`2 |
| [ex3-1-bison](https://gitee.com/edidada/ex3-1-bison) | 2025H2 | 6（11-23） | 5 | bison 实验：`.c`2 `.h`1 + SysY 用例 `.sy`11 |
| [yacc_bison_practice](https://gitee.com/edidada/yacc_bison_practice) | 2026H1 | 1（03-28） | 23 | yacc/bison 练习：`.l`12 `.y`4 `.h`3 `.cc`2 |
| [regex2-nfa2-dfa](https://gitee.com/edidada/regex2-nfa2-dfa) | 2026H1 | 8（03-11~03-15） | 6 | 描述即「编译原理实验1：正规式→NFA→DFA→最小化」，language=`C++` |
| [sysy-compiler-pku2022-spring](https://gitee.com/edidada/sysy-compiler-pku2022-spring) | 2026H1 | 6（04-07~04-08） | 18 | 北大编译原理课程 lab：`.c`7 `.h`8 `.sysy`15 |
| [mysysy2rv](https://gitee.com/edidada/mysysy2rv) | 2026H1 | 7（04-07~04-08） | 7 | SysY→RISC-V 编译器后端：`.hpp`/`.h`/`.s` |

### 4.2 相关但非「实验」：C/C++ 编译器 / 语言实现（3 个）

| 仓库 | 时间窗 | 窗口内提交 | C/C++ 文件 | 说明 |
|---|---|---|---|---|
| [wis-lang](https://gitee.com/edidada/wis-lang) | 2026H1 | 23（02-20~03-06） | 48 | WIS 脚本语言实现，`.cpp`25 `.h`23，language=`C/C++` |
| [learn-llvm-17_src](https://gitee.com/edidada/learn-llvm-17_src) | 2025H2 + 2026H1 | 12 + 7（11-16~12-01 / 03-22） | 210 | LLVM 17 源码学习，`.h`102 `.cpp`92 `.c`14 |
| [testllvm](https://gitee.com/edidada/testllvm) | 2025H2 | 44（11-14~11-30） | 5 | LLVM 测试/CI 小仓库，仅 `.cpp`5 |

### 4.3 同主题但非 C/C++，已排除（10 个）

时间窗内确有提交，但主体是 Java/Rust，不符合「C/C++」要求：

| 仓库 | 窗口内提交 | 主语言（文件数） | 备注 |
|---|---|---|---|
| [PlayWithCompiler](https://gitee.com/edidada/PlayWithCompiler) | 2025H2 8 | Java（`.java`103） | 极客时间《编译原理之美》，language=`Java`，另含 `.h`174 依赖头 |
| [antlr](https://gitee.com/edidada/antlr) | 2025H2 40 | Java（`.java`337，`.g4`388） | ANTLR 源码镜像 |
| [lexical-analyzer](https://gitee.com/edidada/lexical-analyzer) | 2025H2 1 + 2026H1 4 | Java（`.java`9） | 词法分析器 |
| [test_antlrg4_opensourcelib](https://gitee.com/edidada/test_antlrg4_opensourcelib) | 2026H1 14 | Java（`.java`4，`.g4`3） | ANTLR4 测试 |
| [mycalcbyantlr](https://gitee.com/edidada/mycalcbyantlr) | 2026H1 10 | Java（`.java`12，`.g4`5） | 计算器 |
| [ReToNFA](https://gitee.com/edidada/ReToNFA) | 2026H1 7 | Java（`.java`12） | 正规式转 NFA |
| [compiler-nfa-dfa](https://gitee.com/edidada/compiler-nfa-dfa) | 2026H1 1 | Java（`.java`8） | NFA/DFA |
| [parser_lr2_java](https://gitee.com/edidada/parser_lr2_java) | 2026H1 1 | Java（`.java`9） | LR(2) 分析器 |
| [testmxparser](https://gitee.com/edidada/testmxparser) | 2025H2 4 | Java（`.java`6） | 表达式解析测试 |
| [sysy_compiler](https://gitee.com/edidada/sysy_compiler) | 2026H1 2 | Rust（`.rs`4） | 描述注明「使用 rust 完成北大编译实践课程」 |

### 4.4 `pushed_at` 陷阱示例（按推送时间会误判/漏判）

| 仓库 | `pushed_at` | 真实最后提交 | 结论 |
|---|---|---|---|
| `a-simple-calculator` | 2025-10-26 | 2022-04-01（仅 1 条） | 假命中，窗口内无提交 |
| `subc_llvm` | 2026-04-07 | 2025-03-13 | 假命中 |
| `Lpp` | 2025-07-02 | 2025-02-09 | 假命中 |
| `sysy_compiler` | 2026-08-15 | 2026-08-15 | 推送在窗口外，但 2026H1 有 2 条真实提交（漏判） |

## 5. 口径与局限

- 提交数按 commit 的 `author.date` 统计；`per_page=100`，对满页的 4 个仓库（`compiler_script`、`github_codespaces_compile`、`PlayWithCompiler`、`fast_io`）补拉 `page=2` 后合并统计：`PlayWithCompiler` 在 2025H2 有 8 条提交，其余 3 个窗口内为 0。
- 本次 35 个仓库的 `tree` 均完整返回（`truncated=false`）；`antlr`（约 1.3 MB）、`github_codespaces_compile`（约 988 KB）文件数较多但统计完整。若后续仓库超出上限被截断，扩展名统计会偏低。
- `language` 字段仅作参考：私有仓库多为空，`PlayWithCompiler` 被 Gitee 标为 `Java`，最终以 tree 文件构成为准。
- 编译原理关键词为人工设定的宽匹配，短词按子串匹配会误召回：`ast` 命中 `fast_io`/`testfastjson` 名称里的 "fast"，`Lpp` 因描述含「编译」被召回；这些仓库时间与主题均不符，已剔除。
- 数据为 2026-11-19 本机实跑结果；Gitee 仓库若后续同步/删除，需重跑第 3 节命令。
