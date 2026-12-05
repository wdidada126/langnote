# CS242 Fall2019 Assignment6：公开自学验收

最终提交 `8c2d59899a14694629a4344553bc112c70266a89`，独立分支 `edidada/cs242-assign6`。[Actions 47550999345](https://github.com/edidada/cs242-f19-assignments/actions/runs/47550999345) completed/success且headSha一致。编译与课程执行仅在远程Actions。

原始6个OCaml断言、3个JS运行测试；65个嵌套拼接模块通过原版及独立所有权/边界分配器检查。Rust原始8测试及2个独立测试通过，覆盖1024子集的插入、lower_bound与单次调整。书面题最终两页PDF无Overfull，逐页检查通过；依据Wadler作者原文完成四个线性项分析。

早期47550324765曾因tee掩盖Node导入失败而假绿，明确不验收。最终工作流启用bash pipefail，加载原allocator附带glue后重新通过；summary.json与wasm.log确认实际PASS。历史证据accepted=false。

线性检查消费变量并拒绝泄漏、重复使用及未消费覆盖；Concat支持空串、嵌套及运行时变量名冲突。Rust调整按官方定义仅执行一次，不克隆T。结果限2019公开自学范围，私有grader、正式提交、无限递归、OOM及Unicode扩展未验收。证据与逐文件SHA256位于CS242-assign6-evidence/47550999345/audit.json。
