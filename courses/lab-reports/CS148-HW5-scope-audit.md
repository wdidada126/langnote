# CS148 Fall2026 HW5 实施与验收范围

依据[当期官方手册](https://web.stanford.edu/class/cs148/hws/hw5/cs148-hw5.pdf)第3–11页；手册完整字节及SHA256见[记录](CS148-hw5-handout-20261123.json)。初次审计仅只读源码；后续真实Blender环境与数值检查已在Actions执行，完整渲染尚待最终验收。

## 必须交付

- 面光源：识别类型，处理朝向、单面发光、均匀圆盘采样和世界坐标；输出480×480、100%分辨率、递归深度3的单样本图。
- 多重采样：读取场景样本数，累计并正确平均；同尺寸/深度输出4样本图。
- 低差异采样：使用给定Corput函数的2/3基序列扰动每个样本的像素射线；保留代码与数值检查。
- 间接漫反射：构建稳定切线基，采样法向半球，正确变换/递归/偏移并按题目规则累计；最终输出480×480、16样本、深度3图。

官方现场问答/演示不属于本地自动化可代替的课程评分；自学报告须区分程序结果与本人未参加的现场考核。禁止只渲染低分辨率smoke图就宣称完成上述交付。

## 已取得源码

两版本工程均已完整下载，原始.blend SHA256见[清单](CS148-hw5-assets-20261123.json)。只读DNA/Text解析得到simpleRT_plugin（现代版260行、旧版259行）、simpleRT_UIpanels（均232行），两版Python语法可解析。现代版插件第64行保留显式面积光源填空；渲染入口仍将samples固定为1，像素累加尚未平均，没有像素Corput偏移或间接漫反射，不能把已有反射/折射逻辑当作HW5完成。

现代版完整内嵌源码见[JSON快照](CS148-hw5-embedded-source-20261123.json)，旧版见[JSON快照](CS148-hw5-before4_4-embedded-source-20261123.json)。JSON的source_sha256针对按LF连接TextLine的UTF-8源码，不是.blend整文件哈希。

## 下一步执行约束

新Python源码放ai_agent_scripts/py并更新README；课程仓库引用固定脚本提交，使用独立edidada/hw5-*分支及HW5 workflow。尚未找到官方GitHub starter，不得将自建实验仓库标记为官方fork。所有Blender/数值实验仅Actions；只读元数据解析与AST检查可本地执行。

需先在远端验证内嵌源码解析与Blender Text.as_string一致，再补全渲染算法、做受控负例及真实场景渲染。记录Blender/依赖/脚本SHA、资产SHA、随机种子、样本/深度/分辨率、原始PNG和数值摘要；失败、超时和缺失产物均不能登记实验完成。

## 最新实施状态

已新建自学仓库edidada/cs148-labs（不是官方fork），本地D:/develops/git/github/py/cs148-labs；独立edidada/hw5-global-illumination分支与hw5-global-illumination.yml。集中脚本6601eca在run45184478608通过真实Blender4.4.0的Text逐字比较、官方插件注册及真实Cornell场景检查。

集中库5ac95c6的run_cs148_hw5.py已接入四项算法、5个破坏负例和四个真实480×480渲染阶段；课程源9b321268f088a7bc52f779e92cd18f040a2d6bfd/run45185146659的数值及5负例已通过、面积光源1/4样本阶段已通过，Corput和16样本间接阶段仍待结果。该状态覆盖上文初始“尚未实现”的描述，不代表完整验收。

集中库是私有库，首次run45184095389无跨库权限而失败。改为发布任务所需脚本的最小ZIP作为workflow输入，仍固定中央提交及逐文件SHA；完整实现工具包[hw5-tools-5ac95c6](https://github.com/edidada/cs148-labs/releases/tag/hw5-tools-5ac95c6) SHA256 c99c45348aa741f3d46037cc66a6a03213b9349e31d8eaf9fbaab94714ac5bff，来源5ac95c6a17181044d6c7395d9cb011079ea500ba。不得向公共workflow传个人GitHub凭据来规避私有库边界。

## 最新完整运行与复验断点

2026-11-23：实现9b321268f088a7bc52f779e92cd18f040a2d6bfd的run45185146659已完整success，数值基线/5项受控负例及四组480x480、深度3规定渲染均通过。四张PNG已下载检查尺寸、SHA256并人工查看，归档CS148-HW5-evidence/full-render-45185146659。间接16样本耗时1872.55秒，11239594次正贡献，仍明显噪声。完整中文实验报告已推送课程仓库67340fb342bfca434c6f4d1c26f7fa48443debaa，最终HEAD复验run45193216207执行中；未完成最终验收登记。以上实测覆盖本文件之前的“待完整渲染”描述。现场问答/演示、其余HW不属于本次已验证结果。

## 最终HEAD自学实现验收

最终报告提交67340fb342bfca434c6f4d1c26f7fa48443debaa/run45193216207完整success。下载最终numerical及四组图像工件，逐项确认提交号、480x480/100%比例/深度3/1、4、4、16样本及PNG尺寸/hash，四张图均与此前人工检查的完整运行图像哈希一致。最终5个受控负例全部detected。原始元数据及四图永久保存CS148-HW5-evidence/final-head-45193216207，audit.json为本次验收记录。HW5自学实现范围验收，现场问答、其他HW与最终项目仍未完成；来源仍是官方直链工程和自建实现库，未新增虚假官方fork。
