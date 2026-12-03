# CS168 Routing 实现与验证进度

当前提交510c241，分支edidada/cs168-labs；原实时时钟的综合模拟器复验尚待结果，未验收完成。

来源为[官方2024起点](https://github.com/berkeley-cs168/cs168-sp24-routing-student/tree/805f5ff89e349f7e87719698feb1e23860ba41c8)。只在dv_router.py原阶段标记内实现静态路由、转发、通告/学习、超时、水平分割、毒性反转、无穷度量、过期毒化、链路增删与增量更新历史。原框架及原单元/综合测试文件保持不变。

初始c480296的[run47217471311](https://github.com/edidada/cs168-routing/actions/runs/47217471311) success，原11组共62项全部通过。原脚本可能在失败时仍退出0，工作流直接运行原测试类并断言失败/错误/跳过数为零，避免假绿。

动态综合测试尚未通过。依次定位了旧NetworkX在Python3.10中导入collections.Mapping失败、默认两个路由器线形拓扑没有合法随机增删动作、原virtual_time属性缺少_get_time_virtual实现。分别选择Python3.8/Ubuntu22.04、五路由器线形拓扑、恢复原实时时钟。未修改测试器或实现替代时钟；当前每拓扑最多300秒，线形/方形/环形各要求原测试器10次SUCCESS，并检查错误日志。原综合测试是无限循环，仅在10轮完整成功后由外部停止，不将有界验证称为无限轮通过。

初始结果及各次失败原工件、哈希保留于CS168-routing-evidence。当前只证明阶段单元测试成功，未证明动态收敛或整体课程完成。课程程序全部在Actions执行，本地只静态审计及工件阅读。
