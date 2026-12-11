# CS571 S26 HW8 Badger News 实现与验收状态

starter `5cd10d1097453d3696a2016593a073885faf4250`，分支 `edidada/cs571-hw8`，当前实现 `3a77fa4b3a532417382cc6b7952106726c2fb067`。

已实现五项原要求：React Navigation News/Preferences底部标签与嵌套Native Stack；API摘要图片标题卡片以id作key；详情使用fullArticleId获取作者/日期/全部正文段落，只显示Article层header；loading文本与700ms原生淡入；动态去重tags生成受控Switch，默认全部开启，任一禁用标签会排除文章，全过滤显示空状态；Linking.openURL打开完整文章。

useFocusEffect每次详情聚焦重置数据及opacity、重新获取并启动动画，离开时停止动画并禁止迟到响应更新。原依赖与锁文件不改，未安装额外UI包。正文段落按API顺序呈现，使用独立context共享偏好，偏好切换不重复获取摘要。

[远程Actions 48606310471](https://github.com/edidada/cs571-s26-hw8/actions/runs/48606310471) 对最新提交启动，尚未终态验收，不计已完成。工作流先对原入口npm ci及Android生产export，再临时切换独立validation入口，在Android API35 / Expo Go54运行相同生产组件。API摘要/延迟详情是明确fixture，原生UI测试及动画start/completion日志、外部浏览器activity共同验证导航、内容、三次进入动画、动态偏好与链接；图片使用原README给出的公开rovers.jpg资源，未经真实BadgerID/API验证。

没有以浏览器或组件单测代替Android要求。本地只编辑/静态审计，全部课程构建和运行在GitHub Actions。真实API/BadgerID、Canvas/Kaltura均未验收；演示录屏产出也不代表正式提交。最终结论须以最新远端HEAD的completed-success和实际截图/录屏/日志为准。

参考原README及[React Navigation嵌套导航](https://reactnavigation.org/docs/nesting-navigators/)、[React Native Animated](https://reactnative.dev/docs/animated)、[受控Switch](https://reactnative.dev/docs/switch)官方文档。

历史诊断：c97c0ab / 48602706405 与832f642 / 48602869361均通过原生产Android导出并执行详情加载，但独立验证包装器将Linking.openURL作为无receiver函数调用，触发_validateURL of undefined，外部浏览器断言失败，未计验收成功。4528b5d改为realOpenURL.call(Linking,url)，保留原方法receiver。318621e增加浏览器handler/activity诊断并使用google_apis_playstore系统镜像，其旧验证运行48604077862已请求取消；最新复验以48606310471为准。

截图检查发现默认标签图标占位未加载，41d9ea3隐藏图标区域，保留文字标签；bd8f5cb仅统计700ms正文淡入完成事件，避免导航过渡被计为正文动画。该最新提交复验中。

4528b5d / 48604170025已完成成功，但它早于最终界面/动画计数变更，不能替代最终HEAD验收。bd8f5cb / 48604713041原生产导出、三次正文淡入、外部Chrome及双偏好过滤均执行到位；全关检查时界面退到Android启动器，logcat显示大量lowmemorykiller回收及Expo进程退出。3a77fa4配置4096M RAM/512M heap，已验证Chrome活动后释放浏览器内存，并在dump前删除旧XML以避免操作陈旧坐标。复验48606310471已失败，不计HW8最终验收完成。失败产物本地保存在D:/Temp/hw8-final-48604713041，最新证据必须重新获取。

最新诊断：48606310471 的 Expo Go 在17:41:13被信号9终止，失败XML为Android启动器；同时Play Store后台安装及共享服务更新活跃。不能仅凭此断定内存不足。b1a67d90e71c7b0e11aaaf2fff6b704bde6a582e 在独立验证脚本启动时禁用一次性模拟器的com.android.vending，保持所有功能断言。最新Actions 48700415475 已排队，未计最终验收成功。失败产物D:/Temp/hw8-final-48606310471。

2026-12-11 后续复验：b1a67d9 / 48700415475 已失败，失败截图与XML仍在新闻列表，Metro仅有摘要请求而无详情请求。本次未出现前次启动器截图，不能归因同一进程退出。c804424d2bd0c8fb2369e70b75c6d283f7075b9c 增加点击后实际界面检查，只在仍为列表时最多重试三次；模拟详情延迟改为10秒以观测loading，生产请求逻辑不变。最新运行 [48701135346](https://github.com/edidada/cs571-s26-hw8/actions/runs/48701135346) 正在执行，不计验收成功。失败产物 D:/Temp/hw8-final-48700415475。

后续验证记录：c804424 / 48701135346失败：截图为Pixel Launcher未响应系统弹窗遮挡已加载新闻列表。3ac6e97仅关闭明确属于Pixel Launcher的ANR，绝不关闭应用自身ANR，并将一次性模拟器渲染调整为540x960/240dpi。最新48701913442复验中，未计完成。

截图审计拦截：3ac6e97 / 48701913442 completed-success，25项原生UI断言、三次700ms正文动画开始与完成、fullArticleId和外部链接日志通过；源码与远端SHA一致。但下载后实际五图中news被Expo开发菜单遮挡，preferences/empty捕获过渡壁纸，不能据此宣布最终证据充分。MP4为540x960/161.651389秒，仅核对元数据。b0084d0增加仅针对Expo首次开发菜单的关闭、截图前渲染等待、前台包断言及对应XML。新HEAD复验中，不以旧绿灯替代最终证据。此批产物保留D:/Temp/hw8-final-48701913442，尚未归档为最终验收。

b0084d0 / 48702826263未通过；关闭Expo教程用Android返回键后退到启动器，初始第二条新闻检查失败，未进入详情。产物D:/Temp/hw8-failed-48702826263已核对。后续改为仅在教程文字及Continue按钮同时存在时点击Continue，不使用返回键。保留系统Launcher ANR区分、截图前台/渲染等待和原25项完整断言，等待新HEAD复验。

eb47f6d / 48703522254失败于启动：没有摘要业务请求，logcat显示Expo Go原生SIGSEGV，backtrace为scudo deallocate → RawPropsParser::prepare<RNCAndroidDropdownPickerProps>，并非已证明的JS业务缺陷。官方expo-go-releases当前SDK54最新APK仍为54.0.8，无更新版；9b45ac5改用同SDK官方54.0.7做兼容性复验，保留原生产导出及全部原生断言、截图要求。尚未证明修复，失败产物D:/Temp/hw8-failed-48703522254。

9b45ac5 / 48704230231仍失败，news.png及XML明确显示教程Continue之后出现实际Expo开发菜单，遮住新闻卡片。1d2ce33按菜单特有Connected to expo-cli/Reload文字识别，使用原生XML右上角小按钮bounds关闭，不触发Android返回；完整断言保留，新HEAD复验中。
