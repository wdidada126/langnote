# CS148 Fall2026 HW5 实施与验收范围

依据[当期官方手册](https://web.stanford.edu/class/cs148/hws/hw5/cs148-hw5.pdf)第3–11页；手册完整字节及SHA256见[记录](CS148-hw5-handout-20261123.json)。本次只读源码和整理要求，未运行Blender或完成实验。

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
