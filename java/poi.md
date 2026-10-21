# poi

`java.text.ParseException: Unparseable date: "0.6187152777777778"`

The Apache POI Project's mission is to create and maintain Java APIs for manipulating various file formats based upon the Office Open XML standards (OOXML) and Microsoft's OLE 2 Compound Document format (OLE2). In short, you can read and write MS Excel files using Java. In addition, you can read and write MS Word and MS PowerPoint files using Java. Apache POI is your Java Excel solution (for Excel 97-2008). We have a complete API for porting other OOXML and OLE2 formats and welcome others to participate.

https://github.com/apache/poi/tree/REL_5_2_5

## 按照年份的更新历史 年份 版本 功能点

POI 5.x 的主线是：确立 Java 8 基线、日志框架由旧 POILogger 迁到 SLF4J（5.0.0）再直连 log4j-api（5.1.0）、OOXML schema 依赖瘦身（ooxml-schemas 改名 poi-ooxml-full、poi-ooxml-schemas 改名 poi-ooxml-lite），以及大量兼容性修复与 oss-fuzz 安全加固；6.0 已在开发中。

### 2021
- 5.0.0（2021-01）：Java 8 基线；上述 schema 包改名；日志改用 SLF4J，移除内置 log4j 依赖。
- 5.1.0（2021-11）：日志直接依赖 log4j-api 2.x（可自由挂接后端）。

### 2022
- 5.2.0（2022-01）/ 5.2.1 / 5.2.2（2022-03）：修复可分配超大 byte 数组、文件删除策略等问题。
- 5.2.3（2022-09）：Bug 修复版。

### 2023
- 5.2.4（2023-09）/ 5.2.5（2023-11）：以 Bug 修复为主，5.2.5 为长期广泛使用的稳定版（本笔记参考仓库即 REL_5_2_5）。

### 2024
- 5.3.0（2024-07）：依赖升级（如 log4j-api 2.23.1）与多项渲染、公式修复。

### 2025
- 5.4.0（2025-01）/ 5.4.1（2025-04）：纳入 oss-fuzz 模糊测试发现的多项修复，并提示 JDK 24 locale 变化。
- 5.5.0（2025-11）：新增 XLSB（二进制工作簿）读取 API；5.5.1（2025-11-30）跟进依赖升级。
- 状态：6.0.0（TBD，开发中）内部日志将改用 Log4j 2，构建升级到 Gradle 9.7.1。

## 版本 知识点 论文

论文情况：POI 是文件格式工程库，没有学术论文；正确的权威参照是微软/ECMA 文件格式规范而非学术文献。

- 知识点：OLE2 复合文档（POIFS/HSSF） -> 旧式 .xls 使用 CFB 容器存储工作薄，内部流由 FAT 链管理 -> 《[MS-CFB] Compound File Binary Format Specification》（Microsoft 官方规范，1992 年提出、2008 年起整理发布）。
- 知识点：OOXML 解析（XSSF/XWPF/XSLF） -> 新式 Office 文件为 OPC Zip 包内含 XML part，POI 经 XMLBeans 把 schema 绑定为强类型对象 API -> 《ECMA-376 Office Open XML Part 1: Fundamentals and Markup Language Reference》（ECMA International，2006 初版、2008 第二版）。
- 知识点：SXSSF 流式写入 -> 对大表导出采用滑动窗口，仅保留窗口中的行，其余行及时落盘临时文件 -> 无对应论文，见 POI 官方 SXSSF 用户指南。
- 知识点：公式求值引擎 FormulaEvaluator -> 将 Excel 公式解析为 AST 并按 Excel 语义求值（含 IEEE 754 舍入与日期系统细节） -> 无对应论文，语义参照 Excel 官方运算说明与各版本修复。

总结：POI 的演进完全围绕格式规范与内存/安全工程优化，学术上则是"标准规范驱动库"的典型案例。
