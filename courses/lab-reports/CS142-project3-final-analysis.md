# CS142 Project3 最终验收

官方 [Project3要求](https://web.stanford.edu/class/cs142/project3.html) 仍标 Spring2023，采用既有官方ZIP镜像；不是2026新版，也不是官方Git fork。实现与中文原理说明：[reports/project3.md](https://github.com/edidada/cs142-s23-starters/blob/a2a732b38c1dec69cc07117aadf26349ddc8d692/reports/project3.md)。该报告编写时的“待运行”已由本次最终验收记录覆盖。

分支 edidada/project3，最终提交 a2a732b38c1dec69cc07117aadf26349ddc8d692。[独立工作流45818016192](https://github.com/edidada/cs142-s23-starters/actions/runs/45818016192) completed/success，API headSha一致，watch退出0。原npm ci及原ESLint零warning，未改变官方两份HTML、package/lock或ESLint配置（与导入基线5599afe逐文件diff为空）。原npm test只提示手工打开页面，不作为功能证据。

真实Chromium验证72个月：1900/2000/2009/2024/2026/2100全部12个月，以独立UTC日期oracle核对每格日期、禁用状态和周行数；闰日回调对象、禁用补位格、跨年导航与两个实例独立均通过。三张官方示例表逐格与同页参考表相同；未知列保持正文、缺属性变空、替换值以纯文本呈现，不创建HTML元素。浏览器零pageerror。

两张工件图片已实际打开查看：日历标题、导航、七列和补位灰色日期清楚，无文字溢出；表格处理结果与参考一致，未选择的列保留占位符符合原示例。测试追加的安全性表显示字面`<b>safe</b>`而非粗体HTML。

![日历实际截图](CS142-project3-evidence/run-45818016192/datepicker.png)
![表格实际截图](CS142-project3-evidence/run-45818016192/tables.png)

原始checks.json与截图及本地SHA256记录保存在同目录，Actions工件名cs142-project3-browser-results。公开自学功能范围已完成；不代表校内私有评分或整门CS142完成。本地没有执行课程代码，浏览器与lint均在Actions运行。
