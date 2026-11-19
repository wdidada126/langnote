# CS 2800（康奈尔大学）课程讲义存档

> 把 Cornell CS 2800 的网页讲义保存为**单文件 MHTML**（`.mhtml`，Chrome / Edge 可直接打开；CSS、MathJax 公式、SVG 图全部内嵌，不再依赖 `*_files/` 附属目录）。

## 一、2026 最新讲义：查证结论

| 项 | 结果 |
| --- | --- |
| 2026 秋季（FA26）课程 | **存在**，课程名已改为 `CS 2800: Mathematical Foundations of Computing` |
| 开课时间 | 2026-08-24 ~ 2026-12-07（MWF 9:05，Uris Hall G01） |
| 教师 | Anke van Zuylen (avz2)、Erasmo Tani (et484)；Course Admin: Corey Torres |
| 课程网站 | `https://canvas.cornell.edu/courses/90265` —— **Canvas 登录墙**，讲义/作业不公开 |
| 公开讲义 | **无**。CourseHero 上有零星 FA26 PDF（Lec 5/6/7 等），需付费且不全 |
| 官网路径探测 | `cs.cornell.edu/courses/cs2800/2021fa` ~ `2026fa` 均 403 或跳转 Canvas |

**结论：2026 最新讲义无法公开获取。** 按次优解（最近 + 最全）取下面两套。

## 二、次优解：最近 + 最全

| 目录 | 学期 | 讲次 | MHTML 数 | 说明 |
| --- | --- | --- | --- | --- |
| [2017fa/](2017fa/) | **Fall 2017**（最近） | 39 | **37** | 官网最后一个公开完整的 HTML 讲义集；Michael George 主讲 |
| [2017sp/](2017sp/) | Spring 2017（最全） | 41 | **39** | 独立完整讲义，含 2017fa 缺少的图论、染色、命题逻辑、可靠性、哥德尔等 |
| 合计 | | | **76** | |

- 课程主页：`https://www.cs.cornell.edu/courses/cs2800/2017fa/`
- 教材：*Mathematics for Computer Science*（Lehman / Meyer / Leighton，MCS）
- 2017fa 的 schedule 明确写着 "consult last semester's lecture notes"，并把 lec26–lec33 直接链到 `../2017sp/lectures/`，所以两套本来就是配套使用。
- 2018fa 起迁到 `courses.cs.cornell.edu/.../wiki`（现已 404），2020fa 起全部迁到 Canvas，因此 **2017fa / 2017sp 是最后的公开完整版**。
- 2016fa / 2016sp 更早且多为 PDF 幻灯片，2019fa 页面为空。

### 关于 lec02 / lec03（2 个缺口）

`lec02-sudoku.html`（Modeling problems）与 `lec03-proofs.html`（Proofs）在 **2017fa 与 2017sp 的官方 index 里都是死链（404）**；2016fa / 2016sp / 2017fa / 2017sp / 2021+ 各路径逐一探测均无，Wayback 在本环境不可达。故这两个讲次没有生成 MHTML，**不伪造内容**。相关主题可在 2017sp 的 `lec09-constructions`、`lec18-proofs` 等讲次中找到。

## 三、文件清单

### 2017fa/（37 个 MHTML）

| 文件 | 主题 | 来源 |
| --- | --- | --- |
| lec01-intro.mhtml | Introduction | 2017fa 链接失效，用 2017sp 同名讲义补齐 |
| lec04-probability.mhtml | Probability | 2017fa |
| lec05-conditional.mhtml | Conditional probability | 2017fa |
| lec06-indep.mhtml | Independence | 2017fa |
| lec07-proofs.mhtml | Proofs | 2017fa |
| lec08-rv.mhtml | Random variables | 2017fa |
| lec09-expect.mhtml | Expectation | 2017fa |
| lec10-inequalities.mhtml | Inequalities | 2017fa |
| lec11-counting.mhtml | Counting | 2017fa |
| lec12-jectivity.mhtml | Injectivity / surjectivity | 2017fa |
| lec13-inverses.mhtml | Inverses | 2017fa |
| lec14-cardinality.mhtml | Cardinality | 2017fa |
| lec15-uncountable.mhtml | Uncountability | 2017fa |
| lec16-combinatorics.mhtml | Combinatorics | 2017fa |
| lec17-induction.mhtml | Induction | 2017fa |
| lec18-relations.mhtml | Relations | 2017fa |
| lec19-equivalence.mhtml | Equivalence relations | 2017fa |
| lec20-ind-defns.mhtml | Inductive definitions / BNF | 2017fa |
| lec21-dfa.mhtml | DFA | 2017fa |
| lec22-constructions.mhtml | Automata constructions | 2017fa |
| lec23-union.mhtml | Union / closure | 2017fa |
| lec24-pumping.mhtml | Pumping lemma | 2017fa |
| lec25-nfa.mhtml | NFA | 2017fa |
| lec26-re.mhtml | Regular expressions | 2017sp（fa schedule 直接链接） |
| lec27-kleene.mhtml | Kleene's theorem | 2017sp |
| lec28-turing.mhtml | Turing machines / 不可计算性 | 2017sp |
| lec29-division.mhtml | Division algorithm | 2017sp |
| lec30-strongind.mhtml | Strong induction | 2017sp |
| lec31-gcd.mhtml | GCD | 2017sp |
| lec32-modular.mhtml | Modular arithmetic | 2017sp |
| lec33-euler.mhtml | Euler's theorem | 2017sp |
| lec34-gcd.mhtml | GCD（fa 版） | 2017fa |
| lec35-rsa.mhtml | RSA | 2017fa |
| lec36-logic.mhtml | Propositional logic | 2017fa |
| lec37-proofs.mhtml | Proofs / FOL | 2017fa |
| lec38-sound.mhtml | Soundness | 2017fa |
| lec39-complete.mhtml | Completeness / Gödel | 2017fa |

### 2017sp/（39 个 MHTML）

lec01-intro、lec04-functions、lec05-counting、lec06-relations、lec07-equivalence、lec08-combinatorics、lec09-constructions、lec10-induction、lec11-permutations、lec12-probability、lec13-conditioning、lec14-variables、lec15-combining、lec16-variance、lec17-chebychev、lec18-proofs、lec19-counting、lec20-ind-defns、lec21-structural、lec22-dfa、lec23-constructions、lec24-pumping、lec25-nondet、lec26-re、lec27-kleene、lec28-turing、lec29-division、lec30-strongind、lec31-gcd、lec32-modular、lec33-euler、lec34-rsa、lec35-graphs、lec36-graphs2、lec37-coloring、lec38-prop、lec39-proofs、lec40-sound、lec41-godel。

> 同为 lec20-ind-defns 等重名讲次，2017fa 与 2017sp 是**不同学期、不同内容**的讲义（例如 fa 版绿色样式、sp 版红色样式），两个目录各自独立完整，不互相覆盖。

## 四、原有 HTML 文件

目录里原有的 `2017fa/lec20-ind-defns.html`、`2017fa/lec21-dfa.html` 及各自 `*_files/` 是浏览器「另存为网页（全部）」的旧格式，**保留未删**。同名的 `.mhtml` 是单文件版本，内容相同但可离线独立打开。

## 五、生成与校验方式

1. 用 Chrome DevTools Protocol `Page.captureSnapshot({format:'mhtml'})` 逐页联网加载后快照，MathJax / CSS / SVG 自动内嵌（比手工抓 `*_files/` 更完整，能正确处理 `../style.css`、跨学期相对路径、CDN 脚本）。
2. Chrome headless 截图抽检（lec20 / lec17 / lec30 / lec35）确认公式、配色、插图正常。
3. 全部 76 个文件解码 quoted-printable 校验：MIME 头合法、含真实 lecture 正文、**0 个 404 内容**。

## 六、官方归档入口

- `https://www.cs.cornell.edu/courses/cs2800/2017fa/`
- `https://www.cs.cornell.edu/courses/cs2800/2017sp/`
- `https://www.cs.cornell.edu/courses/cs2800/2016fa/`（更早，PDF 为主）
- `https://classes.ssit.cucloud.net/browse/roster/FA26/class/CS/2800`（FA26 课程目录，仅课表）
