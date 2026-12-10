# CS571 S26 HW7 Badger Mart Native 公开功能验收

starter `433f8b498013c49347b74b22c9ff52af43787d0a`，任务分支 `edidada/cs571-hw7`，当前实现 `1de4f2885679c96d0ca0dbf3f408c559b45ae91c`。

已实现五项原要求：获取商品及图片/名称/价格/上限；Previous/Next 边界禁用；按商品名称保存购物篮数量并限制0到upperLimit；汇总件数与两位小数总价；空篮禁止下单，Alert确认后清空购物篮并返回第一件商品。不使用ScrollView，不硬编码生产商品，不增加npm依赖。原App/入口/依赖与锁文件保留。

[远程Actions 48600173474](https://github.com/edidada/cs571-s26-hw7/actions/runs/48600173474) 在最终HEAD completed-success，已核对远端分支HEAD一致。原npm ci及原入口Android生产export成功；Android API35 x86_64模拟器、Expo Go SDK54运行相同生产组件，33项原生UIAutomator断言通过。原生产导出之后才临时切换到独立validation入口，商品及内嵌PNG为明确fixture，生产组件与原依赖/锁文件不含测试数据。

验收覆盖全部三种动态商品、图片/名称/价格/上限显示、前后导航边界、0和upperLimit加减边界、跨商品数量保留、总件数与两位小数总价、包含最大数量的3件$3.25订单及普通1件$2.10订单、原生Alert精确内容、两次下单后的空篮与第一件商品。初始/最大购物篮/确认/重置共四张原生截图已生成，已查看初始、确认与重置布局；175.001756秒1080×1920 H.264录屏已用ffprobe核对并抽查80/120/150秒画面，确认商品切换、确认弹窗与第二笔订单流程。

`CS571-hw7-evidence/48600173474/`保存四图、演示MP4、原生UI XML、summary/checks、Metro/logcat、原入口生产导出日志、run.json/完整Actions日志、hw7/前缀公开代码ZIP、原文件完整性及SHA256。18个未修改starter文件保持Git blob；仅两个原任务组件改变，新增workflow/validation独立保存。所有课程构建和运行均在GitHub Actions，本地仅静态审计与检查已有图片/视频。

原README要求在Android/iOS测试，浏览器或组件单测不能替代。模拟器断言覆盖所有商品导航、前后边界、加减边界、跨商品保留、总价、两种下单与重置。真实Badger ID/API未验证；录屏产出不等于Canvas/Kaltura正式提交。公开功能证据已验收；真实ID/API、Canvas/Kaltura仍未验收，不能计正式课程提交完成。

历史诊断：48598494199 的原入口Android生产导出成功，但Expo CLI拒绝同时使用--offline和--localhost，Metro未启动；其后UI XML读取失败，不计功能断言通过。94b373b加入内嵌PNG fixture，48598755570在已知相同启动参数错误的旧提交上运行，已请求取消。1de4f28移除互斥参数、强制Expo Go及Metro就绪检查，并在Android启动短暂无窗口时重试XML读取；复验以48600173474为准。
