# commonsCli

```java
import org.apache.commons.cli.*;

public class CommandLineParserTest {
    public static void main(String[] args) throws ParseException {
        Options options = new Options();
        options.addOption("open", true, "-open DBPath");
        options.addOption("create", true, "-create DBPath");
        options.addOption("mem", true, "-mem 64MB");
        CommandLineParser parser = new DefaultParser();
        CommandLine cmd = parser.parse(options,args);

        if(cmd.hasOption("open")) {
            System.out.println(cmd.getOptionValue("open"));
            System.out.println(cmd.getOptionValue("mem"));
            return;
        }
    }
}
```

入参：-open /tmp/mydb
输出：
/tmp/mydb
null

## 按照年份的更新历史 年份 版本 功能点

Commons CLI 1.x 保持稳定小步维护：基线从 Java 5/7 过渡到 Java 8，重点为解析行为修复与依赖现代化；CLI 2 工作保留在 Commons Sandbox，从未发布。

### 2021
- 1.5.0（2021-10）：Java 7 基线的功能与修复版。

### 2023
- 1.6.0（2023-10）：转向 Java 8 基线，以 SpotBugs 等代码质量修复为主。

### 2024
- 1.7.0（2024-04）/ 1.8.0（2024-05，测试迁移到 JUnit 5）/ 1.9.0（2024-08）：修复多参数 Properties（值分隔符）与文本日期值解析等问题。

### 2025
- 1.10.0（2025-07）、1.11.0（2025-11）：功能与维护发布。

## 版本 知识点 论文

论文情况：Commons CLI 为小型工具库，没有学术论文支持；其领域最经典的参照文献是 POSIX getopt 与 GNU getopt 设计文档（规范/手册，非会议论文）。

- 知识点：Options/Option 模型与 DefaultParser -> 声明式定义短选项、长选项、参数个数与必需值，DefaultParser（统一了已废弃的 GnuParser/PosixParser）解析出 CommandLine -> POSIX 标准中的 getopt 定义（IEEE Std 1003.1 Shell & Utilities 章节，1992 起历年修订）与 GNU Coreutils 文档（非论文）。
- 知识点：HelpFormatter 自动生成 -> 按选项列表与列宽折叠排版 usage 与帮助文本 -> 无对应论文，属纯工程实现。
- 知识点：Properties 型选项（-Dkey=value） -> 通过 getOptionProperties 一次性提取键值对集合 -> 无对应论文。

总结：围绕 1.x 线的演进很少改变语义，核心价值在于选项模型和帮助文本生成的稳定 API。
