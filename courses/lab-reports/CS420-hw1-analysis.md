# CS420 KECC HW1：C AST输出器

独立教学分支edidada/cs420-labs，starter 1aa18bc，最终提交 `5848a23706228a873e2c40b205ffb0b498d9fb6b`。[Actions47650217379](https://github.com/edidada/kaist-kecc/actions/runs/47650217379) completed/success。仅远程编译运行；本地只执行rustfmt与Git静态检查。

实现框架AssertSupported允许的C AST输出：全局声明、typedef/结构体、指针/数组/函数声明符、初始化列表、常量后缀、表达式结合关系、if/循环/switch/return等。表达式使用括号保持AST结构，声明符保留嵌套结构。按仓库rust-toolchain固定Rust1.85.0，原test_examples.rs保持starter原样，test_examples_write_c遍历全部examples/c样例，重新解析输出并比较AST。

独立16组输入另放tests/printer_independent.rs，覆盖结合关系、条件运算、指针限定符、函数指针、多维数组、结构体成员、循环/switch、十六进制浮点、字符转义和逗号表达式。逐组比较AST，再由远程系统C编译器编译原程序与输出程序，核对退出值。原样例及独立测试全部通过；测试转义夹具曾错误写入真实换行，已修复为保留C转义的原始字符串，未降低覆盖。

run元数据、原始日志与测试产物位于CS420-hw1-evidence/47650217379，audit.json记录SHA256。IR生成、优化各阶段、RISC-V汇编及全流水线仍未实现/验收，CS420和全部仓库清单保持未完成。未声明正式课程评分或完整编译器通过。

## 完整课程脚本检查与固定种子 fuzz（2026-12-07）

最新提交 `af72f800299e1660aa920226f420a23496d4ddb4`，[Actions47840702899](https://github.com/edidada/kaist-kecc/actions/runs/47840702899) completed/success。独立HW1分支补齐全仓fmt、Clippy及Release原始printer测试，保留此前Debug原样例和独立16组原生C/AST对照；未改动原始测试与fuzz脚本。编译和运行全部远程，本地只做编辑/Git静态检查。

按 `scripts/grade-write_c.sh` 的参数运行原 `tests/fuzz.py --print -n80 --seed 22`。先显式 `cargo build --locked --release --features=build-bin --bin fuzz --bin kecc`，再用 `--skip-build` 避免重复构建。Csmith固定官方2.3.0标签对应提交 `30dccd73b78652c4719f36572994778a5b233a4e`，在CI中编译安装并记录版本；CPATH补充该版本头文件目录。没有使用easy模式或修改生成器选项。

原脚本使用 `i > num_iter` 结束，因此 `-n80` 实际完成81例（日志编号0至80），跳过0例；这与脚本原样执行一致，未把重试/跳过算通过。fuzz检查重新解析输出后的AST等价，独立16组另提供原生C执行对照，二者覆盖口径分开。设置15分钟外层超时，超时会令CI失败。

证据 `CS420-hw1-evidence/47840702899` 保留完整Actions日志、run元数据、9份步骤日志，以及最后一份生成C/预处理C输入；audit.json记录13个文件的SHA256和fuzz计数。仅保留最后输入，不宣称逐例源文件全部归档；固定工具版本与随机种子用于复现。上一run保留为历史。该分支完成公开HW1脚本要求，CS420其余阶段和总清单继续。
