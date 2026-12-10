# CS571 S26 HW7 Badger Mart Native 实现与验收状态

starter `433f8b498013c49347b74b22c9ff52af43787d0a`，任务分支 `edidada/cs571-hw7`，当前实现 `94b373bd382bf5611aaec2d3d4c7afa2a9da9dfb`。

已实现五项原要求：获取商品及图片/名称/价格/上限；Previous/Next 边界禁用；按商品名称保存购物篮数量并限制0到upperLimit；汇总件数与两位小数总价；空篮禁止下单，Alert确认后清空购物篮并返回第一件商品。不使用ScrollView，不硬编码生产商品，不增加npm依赖。原App/入口/依赖与锁文件保留。

[远程Actions 48598755570](https://github.com/edidada/cs571-s26-hw7/actions/runs/48598755570) 已启动，尚未验收成功，不能计完成。工作流先使用原入口执行npm ci和Android生产export，再临时切换到独立validation入口，用明确模拟数据运行相同生产组件；Android API35模拟器、Expo Go SDK54、原生UIAutomator断言、截图和录屏用于验证移动端要求。本地不编译或启动课程应用。

原README要求在Android/iOS测试，浏览器或组件单测不能替代。模拟器断言覆盖所有商品导航、前后边界、加减边界、跨商品保留、总价、两种下单与重置。真实Badger ID/API未验证；录屏产出不等于Canvas/Kaltura正式提交。最终结论须以最新HEAD完整成功run与实际产物为准。
