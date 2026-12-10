# CS571 S26 HW8 Badger News 实现与验收状态

starter `5cd10d1097453d3696a2016593a073885faf4250`，分支 `edidada/cs571-hw8`，当前实现 `bd8f5cb30b6d3591e7375b1dd3c41405315073f8`。

已实现五项原要求：React Navigation News/Preferences底部标签与嵌套Native Stack；API摘要图片标题卡片以id作key；详情使用fullArticleId获取作者/日期/全部正文段落，只显示Article层header；loading文本与700ms原生淡入；动态去重tags生成受控Switch，默认全部开启，任一禁用标签会排除文章，全过滤显示空状态；Linking.openURL打开完整文章。

useFocusEffect每次详情聚焦重置数据及opacity、重新获取并启动动画，离开时停止动画并禁止迟到响应更新。原依赖与锁文件不改，未安装额外UI包。正文段落按API顺序呈现，使用独立context共享偏好，偏好切换不重复获取摘要。

[远程Actions 48604713041](https://github.com/edidada/cs571-s26-hw8/actions/runs/48604713041) 对最新提交启动，尚未终态验收，不计已完成。工作流先对原入口npm ci及Android生产export，再临时切换独立validation入口，在Android API35 / Expo Go54运行相同生产组件。API摘要/延迟详情是明确fixture，原生UI测试及动画start/completion日志、外部浏览器activity共同验证导航、内容、三次进入动画、动态偏好与链接；图片使用原README给出的公开rovers.jpg资源，未经真实BadgerID/API验证。

没有以浏览器或组件单测代替Android要求。本地只编辑/静态审计，全部课程构建和运行在GitHub Actions。真实API/BadgerID、Canvas/Kaltura均未验收；演示录屏产出也不代表正式提交。最终结论须以最新远端HEAD的completed-success和实际截图/录屏/日志为准。

参考原README及[React Navigation嵌套导航](https://reactnavigation.org/docs/nesting-navigators/)、[React Native Animated](https://reactnative.dev/docs/animated)、[受控Switch](https://reactnative.dev/docs/switch)官方文档。

历史诊断：c97c0ab / 48602706405 与832f642 / 48602869361均通过原生产Android导出并执行详情加载，但独立验证包装器将Linking.openURL作为无receiver函数调用，触发_validateURL of undefined，外部浏览器断言失败，未计验收成功。4528b5d改为realOpenURL.call(Linking,url)，保留原方法receiver。318621e增加浏览器handler/activity诊断并使用google_apis_playstore系统镜像，其旧验证运行48604077862已请求取消；最新复验以48604713041为准。

截图检查发现默认标签图标占位未加载，41d9ea3隐藏图标区域，保留文字标签；bd8f5cb仅统计700ms正文淡入完成事件，避免导航过渡被计为正文动画。该最新提交复验中。
