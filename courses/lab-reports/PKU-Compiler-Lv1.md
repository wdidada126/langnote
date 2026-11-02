# 北大编译实践 Lv1 验收

[实验报告](https://github.com/edidada/pku-sysy-rust/blob/edidada/lv1-main/reports/lv1-main.md) · [成功Actions](https://github.com/edidada/pku-sysy-rust/actions/runs/41455541555)

提交d9d9d40，官方maxxing/compiler-dev的Koopa Lv1测试7/7；另通过Rust单元测试、4096整数三种进制交叉核对和真实CLI测试。旧模板忽略输入始终返回0，现以词法/AST解析实际常量生成IR。官方autotest可能在失败后返回0，工作流额外核对非空PASSED(N/N)。未提交校内OJ，其他等级未完成。
