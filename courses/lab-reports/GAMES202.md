# GAMES202 官方实验材料导入

已从官方论坛发布的直链下载HW0-HW5，原始ZIP总计114198108字节，每份URL与SHA256保存在[镜像SOURCE.json](https://github.com/edidada/games202-official-starters/blob/main/SOURCE.json)。按HTTP Content-Range与分段长度校验完整下载，随后用zipfile读取全部归档成员校验CRC。归档内的15条嵌套.git元数据明确排除，学生代码和素材保留；原始归档哈希不受过滤影响。

资料原始发布年份为2021，2026-11-03完成导入，不称为2026新版。仓库为官方发行包镜像而非GitHub fork。本地目录D:/develops/git/github/js/games202-official-starters，分支edidada/games202-official-starters-labs。HW5还包含C++部分，课程归类以主要WebGL/JavaScript框架为准。

本次只完成材料准备，未实现实验、未运行渲染，未声明评分通过。后续每份实验单独分支、yml和报告。HW0旧框架缺少PhongMaterial与EmissiveMaterial，仍需实现并真实浏览器验收，不能以已提供shader文本当作本人完成。

## HW0验收

`1885d5f`，[最终HEAD Actions成功](https://github.com/edidada/games202-official-starters/actions/runs/41642263255)，[实验报告](https://github.com/edidada/games202-official-starters/blob/edidada/hw0/reports/hw0.md)。实际完整Mary两子网格渲染，已人工复核artifact帧缓冲截图；9945有色像素，GL/JS零错误。shader三种条件像素119/69/35与独立Blinn-Phong计算吻合。使用SwiftShader软件GPU，不是硬件性能测试。

原首个绿色运行只显示文字子网格且GUI像素混入，已弃用；现统计WebGL帧缓冲并要求>=2子网格、>5000有色像素。修复异步纹理加载后最终HEAD通过。HW1-HW5仍未实现。
