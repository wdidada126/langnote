## 2026-11-21验收回填

本审计已落地：最终3f69c28/run44919450824 completed/success，官方两模式各14/14，366程序双后端、185编译期折叠、53命名入口、十一单元/CLI及26诊断通过。详见PKU-Compilers-Lv4-analysis.md与results.json。下方保留实施前范围记录；其中“尚未实现/下一分支”已由本条取代，后续转Lv5。

# PKU 编译实践Lv4范围审计（2026-11-21）

[官方Lv4规范](https://github.com/pku-minic/online-doc/blob/master/docs/lv4-const-n-var/README.md)已读取。当前Lv3只支持单main返回表达式，Lv4尚未实现；不能用Lv3绿色记录计入Lv4。

下一分支edidada/lv4-const-n-var应从已完成Lv3的最终HEAD建立，单独lv4-const-n-var.yml，不混入Lv5块作用域及后续控制流。

需要新增平坦BlockItem序列、常量/变量声明（含逗号多定义）、标识符表达式、赋值与return。符号表区分编译期常量和运行期存储，拒绝同块重名、先用后定义和常量赋值；常量表达式只依赖已定义常量，编译期求值。未初始化局部值不纳入确定结果测试；main可作局部标识符。

内存IR增加alloc/load/store，Koopa与RV32后端共同消费，局部槽与临时槽统一布局并维持16字节帧对齐。至少回归Lv1/Lv3，运行官方Lv4两模式，补充声明依赖链、赋值旧值、逗号次序、常量编译期处理、非法声明诊断、名字main、多return后不可达处理及大帧；独立GCC参考用Koopa/LLVM和真实RV32两链完整i32核验。编译运行仅放Actions，新Python源文件只能放集中脚本库。

后续Lv5作用域、Lv6条件、Lv7循环、Lv8函数/全局、Lv9数组仍待，整门课程未完成；Ruby/Java及cs61b-fa26继续跳过。
