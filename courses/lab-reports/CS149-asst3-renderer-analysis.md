# CS149 Assignment3 Renderer 实现与验证范围

最终cb85cc53d10adc4a2b8bf8144b4a6cd9e14f4496与远端HEAD一致，[run43589891366](https://github.com/edidada/cs149-asst3/actions/runs/43589891366) completed/success，原应用和自定义检查入口均构建成功；device skipped，实际执行0次。首版run43589839445也编译success。

独立edidada/renderer自43bf47221f471ecd9e947ad26c6c658ecd2a2130建立。核心约束既包括无写冲突，也包括按原圆ID顺序进行alpha混色；原来的每圆线程并发更新图像不满足这两条。

改为每16×16 block拥有一个tile，每线程独占一个像素。在每批256圆中，线程并行执行原附带保守圆/box测试，用原附带sharedMemExclusiveScan产生稳定偏移，压缩出递增ID候选表。每像素逐个候选调用未修改的shadePixel，颜色保留在线程局部变量并最终写回一次。批间也按ID递增，保留原混色顺序，像素之间天然并行。所有线程都参加barrier，包括边缘tile无效像素；候选表在全block读完之后才覆盖。每次render重做候选，使用当前动画位置。

固定shared数组容量256，不存在全局候选列表溢出。每tile需要扫描全部圆，密集/超大圆场景仍有较多候选与同步成本；当前没有性能测量，不能称达到原参考20%范围。CUDA启动/同步错误抛出。保持原shadePixel、动画、scan/box辅助、接口、Makefile、main、checker不变。

设备工作流准备42次CPU原比较（7场景×1/15/16/17/31/65），另准备72帧独立非方形/动画参考和重复渲染bitwise检查（6场景×4尺寸×3帧）。独立RGB采用原0.1容差但不忽略任何错误像素，alpha仅检查有限值；原比较仍按课程原规则。独立尺寸含15×17、17×31、65×33，静态及动画均每次清图后比较，并在不推进动画时再渲染验证确定性。两类设备检查都要求compute-sanitizer memcheck，再跑原8场景checker，并明确断言每份正确性日志含成功，避免把checker正常退出误作正确性。

当前无注册GPU runner，因此device job跳过，42次/72帧/原8场景实际执行均为0。自动push只做CUDA编译；编译不证明混色正确、无竞争或性能合格。真实设备后应进一步运行racecheck/synccheck并分析参考性能，课程指定T4G机器结果仍需单独记录。本地无编译运行，无新增Python源文件；整作业及全课程目标未完成。
