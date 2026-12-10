# CS571 S26 HW8 Badger News 实现与验收状态

starter `5cd10d1097453d3696a2016593a073885faf4250`，分支 `edidada/cs571-hw8`，当前实现 `832f6425a0e02bf3f0b88cb5a94113b65b3c2bce`。

已实现五项原要求：React Navigation News/Preferences底部标签与嵌套Native Stack；API摘要图片标题卡片以id作key；详情使用fullArticleId获取作者/日期/全部正文段落，只显示Article层header；loading文本与700ms原生淡入；动态去重tags生成受控Switch，默认全部开启，任一禁用标签会排除文章，全过滤显示空状态；Linking.openURL打开完整文章。

useFocusEffect每次详情聚焦重置数据及opacity、重新获取并启动动画，离开时停止动画并禁止迟到响应更新。原依赖与锁文件不改，未安装额外UI包。正文段落按API顺序呈现，使用独立context共享偏好，偏好切换不重复获取摘要。

[远程Actions 48602869361](https://github.com/edidada/cs571-s26-hw8/actions/runs/48602869361) 对最新提交启动，尚未终态验收，不计已完成。工作流先对原入口npm ci及Android生产export，再临时切换独立validation入口，在Android API35 / Expo Go54运行相同生产组件。API摘要/延迟详情是明确fixture，原生UI测试及动画start/completion日志、外部浏览器activity共同验证导航、内容、三次进入动画、动态偏好与链接；图片使用原README给出的公开rovers.jpg资源，未经真实BadgerID/API验证。

没有以浏览器或组件单测代替Android要求。本地只编辑/静态审计，全部课程构建和运行在GitHub Actions。真实API/BadgerID、Canvas/Kaltura均未验收；演示录屏产出也不代表正式提交。最终结论须以最新远端HEAD的completed-success和实际截图/录屏/日志为准。

参考原README及[React Navigation嵌套导航](https://reactnavigation.org/docs/nesting-navigators/)、[React Native Animated](https://reactnative.dev/docs/animated)、[受控Switch](https://reactnative.dev/docs/switch)官方文档。
