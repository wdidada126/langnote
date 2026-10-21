# maven
## vs ant


Ant、Maven 和 Gradle 都是 Java 项目中常用的构建工具，它们在功能、使用方式、适用场景等方面存在一定的差异，以下是对这三者的详细比较：

### 1. 发展历程
- Ant：诞生于 2000 年左右，是 Apache 软件基金会的一个项目。它是早期 Java 项目构建的主流工具，以其灵活性和简单性受到开发者喜爱。
- Maven：2004 年左右推出，旨在解决 Ant 项目中依赖管理和项目结构规范的问题。它引入了约定优于配置的理念，大大简化了项目的构建和依赖管理。
- Gradle：2012 年左右逐渐流行起来，结合了 Ant 的灵活性和 Maven 的依赖管理功能，同时采用了 Groovy 或 Kotlin 作为脚本语言，提供了更强大的构建能力。

### 2. 构建脚本
- Ant
    - 脚本语言：使用 XML 编写构建脚本（`build.xml`）。
    - 特点：语法详细且冗长，需要手动定义每个构建步骤，如编译、打包、测试等。灵活性高，可以根据项目需求自定义各种构建任务，但缺乏约定，项目之间的构建脚本差异较大。
    - 示例：
```xml
<project name="MyProject" default="compile" basedir=".">
    <target name="compile">
        <javac srcdir="src" destdir="bin"/>
    </target>
    <target name="jar" depends="compile">
        <jar destfile="myproject.jar" basedir="bin"/>
    </target>
</project>
```
- Maven
    - 脚本语言：使用 XML 编写项目对象模型（POM，`pom.xml`）。
    - 特点：采用约定优于配置的原则，有标准的项目目录结构和生命周期。通过在 POM 文件中声明依赖和插件，Maven 可以自动完成项目的构建、依赖管理和发布等任务。但 XML 配置文件相对繁琐，修改和维护成本较高。
    - 示例：
```xml
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.example</groupId>
    <artifactId>myproject</artifactId>
    <version>1.0-SNAPSHOT</version>

    <dependencies>
        <dependency>
            <groupId>junit</groupId>
            <artifactId>junit</artifactId>
            <version>4.13.2</version>
            <scope>test</scope>
        </dependency>
    </dependencies>
</project>
```
- Gradle
    - 脚本语言：支持 Groovy 或 Kotlin 编写构建脚本（`build.gradle`）。
    - 特点：融合了 Ant 的灵活性和 Maven 的依赖管理，同时具有简洁的语法和强大的扩展性。可以根据项目需求自定义构建逻辑，也可以使用插件来实现常见的构建任务。支持多项目构建，并且在处理大型项目时性能表现出色。
    - 示例：
```groovy
plugins {
    id 'java'
}

group 'com.example'
version '1.0-SNAPSHOT'

repositories {
    mavenCentral()
}

dependencies {
    testImplementation 'junit:junit:4.13.2'
}
```

### 3. 依赖管理
- Ant：本身不提供依赖管理功能，需要手动下载和管理项目的依赖库，将其复制到项目的指定目录中。这种方式容易导致依赖冲突和版本不一致的问题。
- Maven：具有强大的依赖管理功能，通过在 POM 文件中声明依赖，Maven 会自动从中央仓库或其他远程仓库下载所需的依赖库，并处理依赖的传递性。同时，Maven 会对依赖进行版本管理，避免依赖冲突。
- Gradle：同样支持强大的依赖管理，并且在 Maven 的基础上进行了改进。Gradle 可以从 Maven 仓库、Ivy 仓库等多种仓库中获取依赖，还支持动态版本和依赖排除等高级功能。此外，Gradle 的依赖缓存机制可以提高构建速度。

### 4. 构建速度
- Ant：由于需要手动定义每个构建步骤，并且缺乏依赖管理和增量构建的支持，Ant 的构建速度相对较慢，尤其是在大型项目中。
- Maven：Maven 具有一定的增量构建功能，可以只重新构建发生变化的部分，但在处理复杂项目和大量依赖时，构建速度可能会受到影响。
- Gradle：Gradle 采用了增量构建和并行构建技术，能够智能地识别哪些任务需要重新执行，从而大大提高了构建速度。在大型项目中，Gradle 的构建速度优势更为明显。

### 5. 适用场景
- Ant：适用于对构建过程有高度定制化需求的项目，或者是一些小型项目，开发者可以根据自己的需求灵活定义构建步骤。
- Maven：适用于遵循标准项目结构和开发流程的项目，尤其是企业级项目。Maven 的约定优于配置原则可以提高项目的可维护性和团队协作效率。
- Gradle：适用于大型项目和多模块项目，以及对构建速度和灵活性有较高要求的项目。Gradle 的强大扩展性和性能优势使其在 Android 开发、微服务架构等领域得到广泛应用。

综上所述，Ant 灵活性高但缺乏依赖管理和构建速度优势；Maven 以约定优于配置的方式简化了项目构建和依赖管理；Gradle 则结合了两者的优点，在性能和扩展性方面表现出色。开发者可以根据项目的具体需求选择合适的构建工具。 

## doc

Maven的流行始于2005年，该年发布了Maven 2.0版本，引入了POM（Project Object Model）和传递性依赖管理功能，显著提升了依赖管理和构建效率。
流行原因
Maven 2.0解决了Maven 1.x版本中配置复杂、构建速度慢等问题，通过标准化项目结构和依赖管理功能，降低了Java项目构建的门槛。随着Java生态的快速发展，Maven逐渐成为Java开发者的首选工具。
后续发展
2010年Maven 3.0发布，进一步优化性能和API，巩固了其在Java构建领域的地位。至今，Maven与Gradle共同主导Java项目构建工具市场。

在 Maven 的 `pom.xml` 文件中，依赖（`<dependencies>`）的声明顺序本身不会直接影响依赖解析的优先级，但某些场景下声明顺序可能会间接影响项目行为。以下是需要注意的几点：

### 1. 依赖调解（Dependency Mediation）
Maven 通过 "最近定义优先"（nearest definition wins） 的规则解决版本冲突。如果同一依赖的多个版本出现在依赖树中，直接声明在项目中的依赖优先级最高，其次是父POM中的声明，最后是传递性依赖。

#### 示例：
```xml
<dependencies>
    <!-- 直接声明的依赖 A，版本 1.0.0 -->
    <dependency>
        <groupId>com.example</groupId>
        <artifactId>A</artifactId>
        <version>1.0.0</version>
    </dependency>

    <!-- 直接声明的依赖 B，引入传递性依赖 A-2.0.0 -->
    <dependency>
        <groupId>com.example</groupId>
        <artifactId>B</artifactId>
        <version>1.0.0</version>
    </dependency>
</dependencies>
```
- 最终会使用 A-1.0.0（直接声明的版本），而非 B 传递的 A-2.0.0。

#### 关键点：
- 直接声明的依赖优先级最高，与声明顺序无关。
- 若两个依赖声明在同一层级（如同为直接依赖），则 先声明的依赖版本可能被后声明的覆盖（取决于 Maven 解析顺序，但不可靠）。

### 2. 类路径顺序（Classpath Order）
Maven 生成的类路径（Classpath）顺序 可能影响运行时行为（如资源加载、静态代码块执行顺序等）。类路径顺序通常由以下因素决定：
- 依赖的声明顺序：某些构建工具（如 Maven 默认插件）会按声明顺序生成类路径。
- 依赖的作用域（scope）：`compile` > `runtime` > `test`。

#### 示例：
如果两个 JAR 包包含同名资源文件（如 `META-INF/services/...`），类路径中先出现的 JAR 文件会覆盖后出现的。

### 3. 可读性与维护性
虽然技术上无严格要求，但合理的依赖顺序能提升代码可读性：
- 按逻辑分组：如框架依赖（Spring、JUnit）、工具库（Guava、Lombok）、项目内部模块等。
- 按作用域排序：`compile` → `runtime` → `test`。
- 统一团队规范：约定声明顺序（如按字母顺序或按功能模块）。

### 4. 依赖管理（`<dependencyManagement>`）
在父 POM 或 BOM（Bill of Materials）中使用 `<dependencyManagement>` 可以 统一版本号，避免因声明顺序导致的版本冲突：
```xml
<dependencyManagement>
    <dependencies>
        <!-- 统一管理依赖版本 -->
        <dependency>
            <groupId>com.example</groupId>
            <artifactId>A</artifactId>
            <version>2.0.0</version>
        </dependency>
    </dependencies>
</dependencyManagement>

<dependencies>
    <!-- 子模块中无需指定版本 -->
    <dependency>
        <groupId>com.example</groupId>
        <artifactId>A</artifactId>
    </dependency>
</dependencies>
```

### 5. 特殊场景
- 可选依赖（`<optional>true</optional>`）：声明顺序不影响是否包含可选依赖。
- 排除依赖（`<exclusions>`）：需显式排除不需要的传递性依赖，与声明顺序无关。

### 总结
1. 依赖调解规则：直接声明的依赖优先级最高，与顺序无关。
2. 类路径顺序：可能受声明顺序影响，需关注资源覆盖问题。
3. 最佳实践：
   - 使用 `<dependencyManagement>` 统一版本。
   - 按逻辑分组声明依赖，提升可读性。
   - 通过 `mvn dependency:tree` 检查实际依赖树。

在 Maven 的构建过程中，Maven 解析和构建项目的依赖关系时，使用的是深度优先遍历（Depth-First Search, DFS）策略。

具体来说，Maven 会递归地遍历依赖树，先尽可能深地遍历到叶节点（即没有依赖的模块或库），然后再回溯到上一层继续遍历。这种深度优先的策略有几个优点：

尽早发现循环依赖：由于 Maven 在深度遍历时会尽早遇到已经访问过的节点，因此可以更早地发现和处理循环依赖问题。
更自然的构建顺序：对于具有层次结构的项目（例如多模块项目），深度优先遍历可以确保底层模块先被构建，上层模块依赖于底层模块的结果。
例如，假设有以下依赖关系：

A -> B -> C
A -> D -> C
Maven 会首先遍历到 B，然后是 B 依赖的 C。在 B 和 C 构建完成后，再回溯到 A，继续遍历 D，此时 D 依赖的 C 已经被构建过了。

这种深度优先策略有助于 Maven 有效地管理和构建复杂的依赖关系树。

## mail list

sandisks555 gmail 已经订阅

## maven install

必须在有pom.xml的文件夹下面，不然找不到install的插件吗？

```powershell
mvn install:install-file -DgroupId="cn.com.yitong" -DartifactId=ares-fusing-hystrix -Dversion="6.0.5" -Dpackaging=jar -Dfile="ares-fusing-hystrix-6.0.5.jar"
```

```powershell
mvn install:install-file -DgroupId="cn.com.yitong.mail" -DartifactId=sendmail-sdk -Dversion="1.0.1" -Dpackaging=jar -D
file="sendmail-sdk-1.0.1.jar"
```


```powershell
mvn install:install-file -DgroupId="com.gexin.platform" -DartifactId=gexin-rp-sdk-http -Dversion="4.1.0.1" -Dpackaging=jar -D file="gexin-rp-sdk-http-4.1.0.1.jar"
```


```powershell
mvn install:install-file -DgroupId="com.gexin.platform" -DartifactId=gexin-rp-sdk-template -Dversion="4.0.0.20" -Dpackaging=jar -D file="gexin-rp-sdk-template-4.0.0.20.jar"
```


```powershell
mvn install:install-file -DgroupId="com.gexin.platform" -DartifactId=gexin-rp-sdk-base -Dversion="4.0.0.26" -Dpackaging=jar -D file="gexin-rp-sdk-base-4.0.0.26.jar"
```


```powershell
mvn install:install-file -DgroupId="com.gexin.platform" -DartifactId=gexin-rp-fastjson -Dversion="1.0.0.1" -Dpackaging=jar -D file="gexin-rp-fastjson-1.0.0.1.jar"
```

https://maven.apache.org/plugins/index.html

直接点击clean 等maven二级命令
https://maven.apache.org/plugins/maven-resources-plugin/

goal
resources:resources
resources:testResources
resources:copy-resources

默认值
src/main/resources
修改
pom.xml
```xml
<project>
 ...
 <build>
   ...
   <resources>
     <resource>
       <directory>[your folder here]</directory>
     </resource>
   </resources>
   ...
 </build>
 ...
</project>
```


```xml
<project>
   ...
   <resources>
     <resource>
       <directory>resource1</directory>
     </resource>
     <resource>
       <directory>resource2</directory>
     </resource>
     <resource>
       <directory>resource3</directory>
     </resource>
   </resources>
   ...
</project>
```

clean plugin

project.build.directory, project.build.outputDirectory, project.build.testOutputDirectory, and project.reporting.outputDirectory.

mvn -B package --file pom.xml
`mvn -B,--batch-mode` 是 Maven 命令行工具的一个选项，用于在非交互模式下运行 Maven。

具体来说，`-B` 或 `--batch-mode` 参数告诉 Maven 以批处理模式运行，这意味着它不会与用户进行交互，而是以静默方式执行操作。在这种模式下，Maven 将输出结果以纯文本形式显示，不包含任何颜色或其他格式。

使用 `mvn -B,--batch-mode` 可以加快构建过程，因为它不需要等待用户输入或处理交互式提示。这对于自动化构建、持续集成和批量处理任务非常有用。

-f,--file <arg>                        Force the use of an alternate POM file (or directory with pom.xml)

## maven pom的信息，如何跟java其他构建工具共享
gradle组织spring代码，编译后如何存到本地的maven仓库文件夹下？


要将Gradle组织Spring代码编译后存储到本地的Maven仓库文件夹下，可以按照以下步骤操作：

1. 在项目的`build.gradle`文件中添加Maven插件和仓库配置：

```groovy
apply plugin: 'java'
apply plugin: 'maven'

group = 'com.example'
version = '1.0.0'

repositories {
    mavenLocal()
}
```

2. 使用`publishing`任务发布项目到本地Maven仓库：

```groovy
publishing {
    publications {
        mavenJava(MavenPublication) {
            from components.java
            groupId = group
            artifactId = 'spring-demo'
            version = version
        }
    }
    repositories {
        maven {
            url "file://${System.getProperty('user.home')}/.m2/repository"
        }
    }
}
```

3. 执行`publish`任务，将项目发布到本地Maven仓库：

```bash
./gradlew publish
```

执行完以上步骤后，你的Spring代码将被编译并存储到本地Maven仓库文件夹下。


Core Classloader (Core Extensions)
the Project Classloader (Build Extensions)
Maven 是一个用于软件项目构建和依赖管理的工具，它使用不同的类加载器来加载不同的组件和扩展。在 Maven 中，有两个主要的类加载器：核心类加载器（Core Classloader）和项目类加载器（Project Classloader），它们有不同的作用和职责。

1. 核心类加载器（Core Classloader）：
   核心类加载器是负责加载 Maven 核心组件和插件的类加载器。这个类加载器加载的是 Maven 自身的类和扩展，包括 Maven 的核心插件和构建生命周期的实现。核心类加载器位于 Maven 运行时环境中，通常由 Maven 的启动类加载器负责加载。核心类加载器的类路径包含了 Maven 安装目录下的 lib 目录中的 JAR 文件。

   核心类加载器的主要作用是提供 Maven 的基本功能和核心插件，如编译、测试、打包等。它是 Maven 运行时环境的一部分，不受项目的影响，无法被项目的依赖所修改。

2. 项目类加载器（Project Classloader）：
   项目类加载器是负责加载项目依赖和自定义插件的类加载器。每个 Maven 项目都有自己的项目类加载器，用于加载项目中的类和依赖。项目类加载器的类路径由项目的依赖配置决定，通常包括项目的编译依赖、测试依赖等。项目类加载器在构建过程中动态创建，并且会根据项目的依赖关系进行相应的加载。

   项目类加载器的主要作用是提供项目特定的类和依赖，使其可在项目构建过程中使用。它可以加载项目的插件、构建扩展和其他依赖项。项目类加载器是针对每个项目的独立实例，不会干扰其他项目的类加载器。

区别：
- 职责：核心类加载器负责加载 Maven 自身的核心组件和插件，提供基本功能和核心插件；项目类加载器负责加载项目的类和依赖，提供项目特定的类和插件。
- 类路径：核心类加载器的类路径由 Maven 安装目录下的 lib 目录中的 JAR 文件组成；项目类加载器的类路径由项目的依赖配置决定，包括项目的编译依赖、测试依赖等。
- 影响范围：核心类加载器是 Maven 运行时环境的一部分，不受项目的影响；项目类加载器是针对每个项目的独立实例，不会干扰其他项目的类加载器。

通过核心类加载器和项目类加载器的区分，Maven 可以实现对核心功能和项目定制功能的隔离和管理。核心类加载器提供了 Maven 的基本功能和核心插件，而项目类加载器提供了项目特定的类和插件，使得 Maven 可以根据项目的需求进行灵活的构建和扩展。


## maven 扩展extension
```xml
    <build>
        <extensions>
            <extension>
                <groupId>org.apache.maven.wagon</groupId>
                <artifactId>wagon-ftp</artifactId>
                <version>2.10</version>
            </extension>
        </extensions>
        <plugins>
            <plugin>
                <groupId>org.apache.felix</groupId>
                <artifactId>maven-bundle-plugin</artifactId>
                <extensions>true</extensions>
                <configuration>
                </configuration>
            </plugin>
        </plugins>
    </build>
```

这个Maven扩展的作用是添加Apache Maven Wagon库的FTP传输支持。Wagon是一个用于实现各种传输协议（如HTTP、FTP等）的Java库，它允许Maven在构建过程中与远程服务器进行通信。在这个例子中，wagon-ftp扩展提供了FTP传输的支持，版本为2.10。

```xml
            <plugin>
                <groupId>kr.motd.maven</groupId>
                <artifactId>os-maven-plugin</artifactId>
                <version>1.4.1.Final</version>
            </plugin>
```

os.detected.name: windows
os.detected.arch: x86_64
os.detected.classifier: windows-x86_64

${os.detected.classifier}

Tomcat插件：这个插件为基于Maven开发的Web项目提供一个内置的Tomcat服务器支持，开发阶段可以不依赖外部的Tomcat来运行Web项目。
Cobertura插件：用于生成代码覆盖率报告，帮助开发者评估测试的完整性。
FindBugs插件：用于静态代码分析，帮助开发者发现可能的问题。

cmake是如何支持多profile的

CMake支持多profile的方式是通过配置文件（如CMakeLists.txt）中的条件判断语句来实现的。

例如，假设有test、dev、uat和prod四个环境，每个环境中都有不同的变量设置。可以在CMakeLists.txt文件中使用if语句来判断当前所处的环境，然后设置相应的变量值。

以下是一个示例：

```cmake
# 判断当前环境
if(ENV{ENV_TYPE} STREQUAL "test")
    # 设置test环境的变量值
    set(VAR1 "value1")
    set(VAR2 "value2")
elseif(ENV{ENV_TYPE} STREQUAL "dev")
    # 设置dev环境的变量值
    set(VAR1 "value3")
    set(VAR2 "value4")
elseif(ENV{ENV_TYPE} STREQUAL "uat")
    # 设置uat环境的变量值
    set(VAR1 "value5")
    set(VAR2 "value6")
elseif(ENV{ENV_TYPE} STREQUAL "prod")
    # 设置prod环境的变量值
    set(VAR1 "value7")
    set(VAR2 "value8")
else()
    # 如果环境类型不是test、dev、uat或prod，则输出错误信息并退出
    message(FATAL_ERROR "Invalid environment type: ${ENV{ENV_TYPE}}")
endif()
```

在执行CMake时，可以通过设置`ENV{ENV_TYPE}`环境变量来指定当前所处的环境。例如，如果要使用test环境，可以执行以下命令：

```bash
export ENV_TYPE=test && cmake ..
```

cmake脚本判断不同的c++编译器版本，os版本

在CMakeLists.txt文件中，可以使用`CMAKE_CXX_COMPILER_VERSION`变量来获取当前使用的C++编译器版本。同时，可以使用`CMAKE_SYSTEM_NAME`和`CMAKE_SYSTEM_VERSION`变量来获取操作系统的名称和版本。

以下是一个示例：

```cmake
cmake_minimum_required(VERSION 3.10)
project(MyProject)

# 获取C++编译器版本
if(CMAKE_CXX_COMPILER_ID MATCHES "GNU")
    message("使用GCC编译器")
elseif(CMAKE_CXX_COMPILER_ID MATCHES "Clang")
    message("使用Clang编译器")
else()
    message("使用其他编译器")
endif()

# 获取操作系统名称和版本
message("操作系统： ${CMAKE_SYSTEM_NAME}")
message("操作系统版本： ${CMAKE_SYSTEM_VERSION}")
```

这个脚本首先检查C++编译器的类型，然后输出相应的信息。接下来，它输出操作系统的名称和版本。

Maven Profile和Spring Profile都是用于配置管理的工具，但它们的作用和使用场景有所不同。
Maven Profile主要用于管理Maven项目在不同环境下的构建配置。这种配置可以涉及到代码编译版本、依赖库版本、构建环境等等。通过定义不同的profile，我们可以为不同环境生成不同的构建结果，例如开发环境、测试环境和生产环境等。在POM.xml文件中，我们可以定义多个profile以及各自的属性。
而Spring Profile则主要用于管理Spring应用程序在不同环境下的运行配置。它主要关心的是应用启动时的参数配置，如数据源、事务管理器、日志级别等。这些配置通常保存在application.yml或者application-{profile}.yml文件中，并通过spring.profiles.active属性指定当前使用哪个配置文件。
尽管Maven Profile和Spring Profile可以独立使用，但在实际开发中，我们往往会结合两者一起使用。在pom.xml中定义多个profile及自己的属性，然后通过resource filtering来控制jar中包含的资源文件，并允许@XX@的变量替换。这样我们就可以根据不同的环境和需求，灵活地切换应用的配置了。

maven 打包一堆jar文件
jar文件可以看做是class文件的集合

parent pom，多个jar的集合，这些jar的依赖可以是同一个版本

grpc库 一堆库文件，一堆可执行文件
对应java 一堆main函数，一个maven parent，core、 lang（php csharp python等）、proto、compiler

maven官网插件列表
https://maven.apache.org/plugins/index.html

Maven Assembly插件是Apache Maven的一个功能，它允许开发人员将项目的输出组合成一个单一的可分发的存档。这个存档不仅包含依赖项、模块、站点文档和其他文件，还支持使用预构建的组装描述符轻松构建分发“组装”。 为了使用此插件，您需要在项目的pom.xml文件中引入并配置maven-assembly-plugin。

https://maven.apache.org/plugins/maven-assembly-plugin/assembly

assembly
装配

## 打包独立部署到服务器

https://gitee.com/edidada/testmavenplugin

maven-assembly-plugin这个插件

### spring boot插件配置

```xml
    <plugin>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-maven-plugin</artifactId>
        <configuration>
            <addResources>true</addResources>
            <skip>true</skip>
        </configuration>
    </plugin>
```

D:\apache-maven-3.6.1\lib\maven-model-builder-3.6.1.jar
里面
pom-4.0.0.xml

```xml
  <build>
    <directory>${project.basedir}/target</directory>
    <outputDirectory>${project.build.directory}/classes</outputDirectory>
    <finalName>${project.artifactId}-${project.version}</finalName>
    <testOutputDirectory>${project.build.directory}/test-classes</testOutputDirectory>
    <sourceDirectory>${project.basedir}/src/main/java</sourceDirectory>
    <scriptSourceDirectory>${project.basedir}/src/main/scripts</scriptSourceDirectory>
    <testSourceDirectory>${project.basedir}/src/test/java</testSourceDirectory>
    <resources>
      <resource>
        <directory>${project.basedir}/src/main/resources</directory>
      </resource>
    </resources>
    <testResources>
      <testResource>
        <directory>${project.basedir}/src/test/resources</directory>
      </testResource>
    </testResources>
```


```shell
mvn clean package -P test -Dmaven.test.skip=true
```

-P 的作用是在 Maven 命令中指定一个或多个 profile，这些 profile 定义了构建过程中的一些配置选项。在这个例子中，`-P test` 表示激活名为 "test" 的 profile，而 `-Dmaven.test.skip=true` 表示跳过测试阶段。

https://mavenlibs.com/

https://www.findjar.com/
根据类名找jar
search.maven.org 找pom依赖，不用

https://mvnrepository.com/

mvn查看源码
mvn dependency:sources

maven parent

Maven Parent POM解决了多模块项目中公共依赖和配置的问题。
在多模块项目中，往往有很多模块的pom文件中存在相同的引用。如果声明一个父pom文件，将公用的依赖提取到父pom文件中，可以大大减少其他pom文件中的依赖的配置。
使用Maven Parent POM，可以帮助项目组织和管理标准化。通过将公共的配置和依赖项放在Parent项目中，可以确保所有子项目都遵循相同的构建规范，减少了配置错误和维护成本。
Parent项目还可以提供一些常用的插件配置，以及一些通用的构建和测试脚本，使得子项目的开发更加高效和一致。
另一个重要的作用是，Parent项目可以管理和控制子项目的版本依赖。通过在Parent项目中定义依赖项的版本，所有子项目都可以共享这些版本，避免了每个子项目独立管理版本的问题。当需要更新或升级某个依赖项时，只需要在Parent项目中修改对应的版本号，所有子项目都会自动继承并使用最新的版本。这样可以避免每个子项目都需要去更新版本号的麻烦，简化了维护和升级的过程。

parent-relativePath

relativePath给出父项目相对于子项目的路径，这样在构件子项目时首先从该相对路径查找父项目，如果没有才会从本地库或进而远程库中查找父项目

https://www.runoob.com/maven/maven-pom.html

http://maven.apache.org/ref/3.0.4/maven-model-builder/super-pom.html

Maven的pom.xml文件结构之基本配置parent和继承结构
https://blog.csdn.net/taiyangdao/article/details/52357300

http://maven.apache.org/ref/3.6.3/

所有maven有默认有parent

os.detected.classifier  环境变量
${os.detected.classifier}

https://www.oschina.net/p/os-maven-plugin

https://github.com/trustin/os-maven-plugin 说明书

nacos打包zip文件
mvn -Prelease-nacos -Dmaven.test.skip=true install -U

mvn deploy -Dmaven.test.skip -Dautoconfig.skip -pl app-api -am -Dskip.test=true -DaltDeploymentRepository=snapshots::default::http://xxx/content/repositories/snapshots/

Maven的-pl -am -amd参数学习
https://www.cnblogs.com/hiver/p/7850954.html


### 打包成tar.gz

https://gitee.com/edidada/testmavenplugin

assembly

```xml
    <build>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-assembly-plugin</artifactId>
                <version>3.3.0</version>
                <configuration>
                    <descriptorRefs>
                        <descriptorRef>tar.gz</descriptorRef>
                    </descriptorRefs>
                    <archive>
                        <manifest>
                            <addClasspath>true</addClasspath>
                            <mainClass>com.example.Main</mainClass>
                        </manifest>
                    </archive>
                    <finalName>my-project</finalName>
                    <appendAssemblyId>false</appendAssemblyId>
                </configuration>
                <executions>
                    <execution>
                        <id>make-assembly</id>
                        <phase>package</phase>
                        <goals>
                            <goal>single</goal>
                        </goals>
                    </execution>
                </executions>
            </plugin>
        </plugins>
    </build>
```

```shell
/Library/Java/JavaVirtualMachines/jdk1.8.0_211.jdk/Contents/Home/bin/java -Dmaven.multiModuleProjectDirectory=/Users/ibqo/development/IdeaProjects/springmvccurl -Dmaven.home=/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven3 -Dclassworlds.conf=/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven3/bin/m2.conf -Dmaven.ext.class.path=/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven-event-listener.jar -javaagent:/Applications/IntelliJ IDEA.app/Contents/lib/idea_rt.jar=53261:/Applications/IntelliJ IDEA.app/Contents/bin -Dfile.encoding=UTF-8 -classpath /Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven3/boot/plexus-classworlds.license:/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven3/boot/plexus-classworlds-2.6.0.jar org.codehaus.classworlds.Launcher -Didea.version=2021.2.3 org.apache.maven.plugins:maven-dependency-plugin:3.2.0:copy
```

Maven 依赖的遍历方式是深度优先遍历
mvn dependency:tree -Dverbose

比如：A 依赖了 B，同时 B 又依赖了 A。这种循环依赖可能不会直接显现，但是可能会在一个很长的调用关系显现出来，也可能是模块架构的设计不合理。
我们可以使用 mvn dependency:tree -Dverbose | grep cycle 来判断项目中是否存在「循环依赖」。


mvn dependency:tree -Dverbose


maven搜索
https://mvnrepository.com/  这个好用
https://central.sonatype.com/
搜索语法
g:
a:

高级搜索技术


命令行执行某个程序
java -agent xxx -classpath yyy com.zzz.Main


D:\Java\jdk1.8.0_231\bin\java.exe -Dfile.encoding=UTF-8 -classpath D:\Java\jdk1.8.0_231\jre\lib\charsets.jar;D:\Java\jdk1.8.0_231\jre\lib\deploy.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\access-bridge-64.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\cldrdata.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\dnsns.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\jaccess.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\jfxrt.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\localedata.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\nashorn.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\sunec.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\sunjce_provider.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\sunmscapi.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\sunpkcs11.jar;D:\Java\jdk1.8.0_231\jre\lib\ext\zipfs.jar;D:\Java\jdk1.8.0_231\jre\lib\javaws.jar;D:\Java\jdk1.8.0_231\jre\lib\jce.jar;D:\Java\jdk1.8.0_231\jre\lib\jfr.jar;D:\Java\jdk1.8.0_231\jre\lib\jfxswt.jar;D:\Java\jdk1.8.0_231\jre\lib\jsse.jar;D:\Java\jdk1.8.0_231\jre\lib\management-agent.jar;D:\Java\jdk1.8.0_231\jre\lib\plugin.jar;D:\Java\jdk1.8.0_231\jre\lib\resources.jar;D:\Java\jdk1.8.0_231\jre\lib\rt.jar;E:\git\testoracle\testoraclemybatis\target\classes;D:\mavenrepository\201904\com\oracle\ojdbc7\12.1.0.2.0\ojdbc7-12.1.0.2.0.jar;D:\mavenrepository\201904\org\mybatis\mybatis\3.4.6\mybatis-3.4.6.jar;D:\mavenrepository\201904\mysql\mysql-connector-java\5.1.42\mysql-connector-java-5.1.42.jar cn.wdidada.test.testoraclemybatis.TestMyBatis



### mvnw

https://maven.apache.org/archetype/maven-archetype-plugin/usage.html



https://github.com/edidada/testmaven


mvn -h

usage: mvn [options] [<goal(s)>] [<phase(s)>]

Options:
 -am,--also-make                        If project list is specified, also
                                        build projects required by the
                                        list
 -amd,--also-make-dependents            If project list is specified, also
                                        build projects that depend on
                                        projects on the list
 -B,--batch-mode                        Run in non-interactive (batch)
                                        mode (disables output color)
 -b,--builder <arg>                     The id of the build strategy to
                                        use
 -C,--strict-checksums                  Fail the build if checksums don't
                                        match
 -c,--lax-checksums                     Warn if checksums don't match
 -cpu,--check-plugin-updates            Ineffective, only kept for
                                        backward compatibility
 -D,--define <arg>                      Define a system property
 -e,--errors                            Produce execution error messages
 -emp,--encrypt-master-password <arg>   Encrypt master security password
 -ep,--encrypt-password <arg>           Encrypt server password
 -f,--file <arg>                        Force the use of an alternate POM
                                        file (or directory with pom.xml)
 -fae,--fail-at-end                     Only fail the build afterwards;
                                        allow all non-impacted builds to
                                        continue
 -ff,--fail-fast                        Stop at first failure in
                                        reactorized builds
 -fn,--fail-never                       NEVER fail the build, regardless
                                        of project result
 -gs,--global-settings <arg>            Alternate path for the global
                                        settings file
 -gt,--global-toolchains <arg>          Alternate path for the global
                                        toolchains file
 -h,--help                              Display help information
 -l,--log-file <arg>                    Log file where all build output
                                        will go (disables output color)
 -llr,--legacy-local-repository         Use Maven 2 Legacy Local
                                        Repository behaviour, ie no use of
                                        _remote.repositories. Can also be
                                        activated by using
                                        -Dmaven.legacyLocalRepo=true
 -N,--non-recursive                     Do not recurse into sub-projects
 -npr,--no-plugin-registry              Ineffective, only kept for
                                        backward compatibility
 -npu,--no-plugin-updates               Ineffective, only kept for
                                        backward compatibility
 -nsu,--no-snapshot-updates             Suppress SNAPSHOT updates
 -ntp,--no-transfer-progress            Do not display transfer progress
                                        when downloading or uploading
 -o,--offline                           Work offline
 -P,--activate-profiles <arg>           Comma-delimited list of profiles
                                        to activate
 -pl,--projects <arg>                   Comma-delimited list of specified
                                        reactor projects to build instead
                                        of all projects. A project can be
                                        specified by [groupId]:artifactId
                                        or by its relative path
 -q,--quiet                             Quiet output - only show errors
 -rf,--resume-from <arg>                Resume reactor from specified
                                        project
 -s,--settings <arg>                    Alternate path for the user
                                        settings file
 -t,--toolchains <arg>                  Alternate path for the user
                                        toolchains file
 -T,--threads <arg>                     Thread count, for instance 2.0C
                                        where C is core multiplied
 -U,--update-snapshots                  Forces a check for missing
                                        releases and updated snapshots on
                                        remote repositories
 -up,--update-plugins                   Ineffective, only kept for
                                        backward compatibility
 -v,--version                           Display version information
 -V,--show-version                      Display version information
                                        WITHOUT stopping build
 -X,--debug                             Produce execution debug output

D:\git\github\testmaven> mvn -v
Apache Maven 3.6.1 (d66c9c0b3152b2e69ee9bac180bb8fcc8e6af555; 2019-04-05T03:00:29+08:00)
Maven home: D:\apache-maven-3.6.1\bin\..
Java version: 11.0.4, vendor: Oracle Corporation, runtime: D:\Java\jdk-11.0.4
Default locale: zh_CN, platform encoding: GBK
OS name: "windows 10", version: "10.0", arch: "amd64", family: "windows"

mvn goals pharses


maven仓库
org/apache/maven/plugins子文件夹

比如说clean的这个
https://github.com/apache/maven-clean-plugin/tree/master/src/main/java/org/apache/maven/plugins/clean


Plugin  
- Core plugins  
- Packaging types/tools 
- Reporting plugins 


maven内置plugin
https://maven.apache.org/plugins/maven-install-plugin/plugins.html


在idea的图形界面上
maven plugin有各个插件的指令

### Archetype
In short, Archetype is a Maven project templating toolki
https://maven.apache.org/archetype/index.html


`mvn archetype:generate`

https://maven.apache.org/archetype/maven-archetype-plugin/index.html

mvn命令行设置项
https://maven.apache.org/configure.html

支持的IDE
Apache NetBeans
Eclipse IDE
JetBrains IntelliJ IDEA

下面是执行 mvn clean install 产生的执行日志，通过日志可以看到每个步骤都显示 plugin 名称，版本号，生命周期阶段，执行操作等。

 Maven 默认插件
已知 Maven 使用 plugin 来执行实际操作的，在默认情况下，Maven 会绑定以下几个插件来完成基本操作。

plugin  function    life cycle phase
maven-clean-plugin  清理上一次执行创建的目标文件  clean
maven-resources-plugin  清理上一次执行创建的目标文件  resources,testResources
maven-compiler-plugin   编译源文件和测试源文件 compile,testCompile
maven-surefire-plugin   执行测试文件  test
maven-jar-plugin    创建 jar  jar
maven-install-plugin    安装 jar，将创建生成的 jar 拷贝到 .m2/repository 下面 install
maven-deploy-plugin 发布 jar  deploy


maven-clean-plugin:2.5:clean (default-clean)
maven-resources-plugin:2.6:resources (default-resources)
maven-compiler-plugin:3.1:compile (default-compile)
maven-resources-plugin:2.6:testResources (default-testResources)
maven-compiler-plugin:3.1:testCompile (default-testCompile)
maven-surefire-plugin:2.12.4:test (default-test)
maven-jar-plugin:2.4:jar (default-jar)
maven-install-plugin:2.4:install (default-install)


mvn archetype:generate
mvn org.apache.maven.plugins:maven-archetype-plugin:2.2:generate

1、本地存在的公共模板查看
mvn archetype:generate 或 mvn org.apache.maven.plugins:maven-archetype-plugin:2.2:generate
2、本地不存在的公共模板使用
mvn archetype:generate \
 -DgroupId=com.alibaba.webx \
 -DartifactId=tutorial1 \
 -Dversion=1.0-SNAPSHOT \
 -Dpackage=com.alibaba.webx.tutorial1 \
 -DarchetypeArtifactId=archetype-webx-quickstart \
 -DarchetypeGroupId=com.alibaba.citrus.sample \
 -DarchetypeVersion=1.8 \
 -DinteractiveMode=false
3、查看本地私有模板
`mvn archetype:generate -DarchetypeCatalog=local`


4、制作私有模板
复制代码
1、进入需要制作成模板的项目的根目录下
 　　mvn archetype:create-from-project  生成模板信息
2、将生成target/generated-sources/archetype的信息，可进行调整
　　 mvn clean install –DskipTests     安装模板到maven
3、本地使用私有模板
　　 mvn archetype:generate -DarchetypeCatalog=local
注意：
mvn eclipse:eclipse 将代码转化为eclipse项目
mvn eclipse:clean 清除eclipse相关信息
复制代码

5、maven常用命令，红色跳过是固定的
复制代码
mvn clean        　　　　　　　　清除生成文件
mvn compile      　　　　　　　　编译代码
mvn test-compile 　　　　　　　　编译测试代码
mvn test         　　　　　　　　运行测试mvn package -DskipTests 　　　　项目打包并不执行测试代码，生成target目录，编译、测试代码，生成测试报告，生成jar/war文件
mvn install 　　　　　　　　　　 将项目打包并将生成的jar包安装到maven本地库中
mvn install -Dmaven.test.skip=true  安装跳过测试
mvn jar:jar 　　　　　　　　　　 只打jar包，其余的插件不执行
mvn -version/-v               显示版本信息
mvn archetype:generate        创建mvn项目
mvn jetty:run                 运行项目于jetty上
mvn tomcat:run                运行项目于tomcat上
mvn clean install　　　　　　　 删除再编译
mvn install -X　　　　　　　　  想要查看完整的依赖踪迹，包含那些因为冲突或者其它原因而被拒绝引入的构件，打开 Maven 的调试标记运行


mvn install文档
https://maven.apache.org/guides/mini/guide-3rd-party-jars-local.html

maven构建生命周期 build lifecycle
https://maven.apache.org/guides/introduction/introduction-to-the-lifecycle.html
7 个

- validate - validate the project is correct and all necessary information is available
- compile - compile the source code of the project
- test - test the compiled source code using a suitable unit testing framework. These tests should not require the code be packaged or deployed
- package - take the compiled code and package it in its distributable format, such as a JAR.
- verify - run any checks on results of integration tests to ensure quality criteria are met
- install - install the package into the local repository, for use as a dependency in other projects locally
- deploy - done in the build environment, copies the final package to the remote repository for sharing with other developers and projects.

`mvn install:install-file -DgroupId=com.abc -DartifactId=mavenTest -Dversion=1.0.0 -Dpackaging=jar -Dfile=C:\myfile\test.jar`

`mvn install:install-file -DgroupId=QRCode -DartifactId=QRCode -Dversion=3.0 -Dpackaging=jar -Dfile=QRCode.jar`


mvn参考 yum apt，联网下载库文件
分发库文件

下载依赖库源码
`
mvn dependency:resolve -Dclassifier=sources
`

`mvn dependency:tree`

下载源码 maven
idea windows下载jar包源码失败


`mvn clean install -s settings.xml -U -DskipTests -Dmaven.repo.local=/tmp/repo`


 mirror就是镜像，主要提供一个方便地切换远程仓库地址的途径。比如，上班的时候在公司，用电信的网络，连的是电信的仓库。回到家后，是网通的网络，我想连网通的仓库，就可以通过mirror配置，统一把我工程里的仓库地址都改成联通的，而不用到具体工程配置文件里一个一个地改地址。
mirror的配置在.m2/settings.xml里。如：

  <mirrors>
    <mirror>
      <id>UK</id>
      <name>UK Central</name>
      <url>http://uk.maven.org/maven2</url>
      <mirrorOf>central</mirrorOf>
    </mirror>
  </mirrors>

这样的话，就会给上面id为central的远程仓库做了个镜像。以后向central这个仓库发的请求都会发到http://uk.maven.org/maven2而不是http://repo1.maven.org/maven2了。
<mirrorOf>central</mirrorOf>里是要替代的仓库的id。如果填*，就会替代所有仓库。
    

### verify settings.xml

`mvn help:effective-settings`

### docker maven

```xml
            <plugin>
                <groupId>com.spotify</groupId>
                <artifactId>docker-maven-plugin</artifactId>
                <version>1.2.0</version>
                <configuration>
                    <!-- 镜像名称 -->
                    <imageName>${docker.image.prefix}/spring-cloud-eureka</imageName>
                    <!-- 依赖java镜像 -->
                    <baseImage>java</baseImage>
                    <imageTags>
                        <imageTag>${project.version}</imageTag>
                        <imageTag>latest</imageTag>
                    </imageTags>
                    <entryPoint>["java", "-jar", "/${project.build.finalName}.jar"]</entryPoint>
                    <dockerHost>http://127.0.0.1:2375</dockerHost>
                    <!--<dockerCertPath>C:\Users\edidada\.docker\machine\machines\default</dockerCertPath>-->
                    <resources>
                        <resource>
                            <targetPath>/</targetPath>
                            <directory>${project.build.directory}</directory>
                            <include>${project.build.finalName}.jar</include>
                        </resource>
                    </resources>
                </configuration>
            </plugin>
```

complie是默认值，表示在build,test,runtime阶段的classpath下都有依赖关系。
test表示只在test阶段有依赖关系，例如junit
provided表示在build,test阶段都有依赖，在runtime时并不输出依赖关系而是由容器提供，例如web war包都不包括servlet-api.jar，而是由tomcat等容器来提供
runtime表示在构建编译阶段不需要，只在test和runtime需要。
https://blog.csdn.net/pengpengzhou/article/details/81743567


`mvn dependency:tree -Dverbose -Dincludes=groupId:artifactIdw`

https://maven.apache.org/pom.html

scope=compile的情况（默认scope)

scope:
This element refers to the classpath of the task at hand (compiling and runtime, testing, etc.) as well as how to limit the transitivity of a dependency. There are five scopes available:
compile - this is the default scope, used if none is specified. Compile dependencies are available in all classpaths. Furthermore, those dependencies are propagated to dependent projects.
provided - this is much like compile, but indicates you expect the JDK or a container to provide it at runtime. It is only available on the compilation and test classpath, and is not transitive.
runtime - this scope indicates that the dependency is not required for compilation, but is for execution. It is in the runtime and test classpaths, but not the compile classpath.
test - this scope indicates that the dependency is not required for normal use of the application, and is only available for the test compilation and execution phases. It is not transitive.
system - this scope is similar to provided except that you have to provide the JAR which contains it explicitly. The artifact is always available and is not looked up in a repository.


Maven实战-maven中的可选依赖（optional）
https://blog.csdn.net/lovejj1994/article/details/80283240

optional:
Marks a dependency optional when this project itself is a dependency. For example, imagine a project A that depends upon project B to compile a portion of code that may not be used at runtime, then we may have no need for project B for all project. So if project X adds project A as its own dependency, then Maven does not need to install project B at all. Symbolically, if => represents a required dependency, and --> represents optional, although A=>B may be the case when building A X=>A-->B would be the case when building X.
In the shortest terms, optional lets other projects know that, when you use this project, you do not require this dependency in order to work correctly.


maven_plugin.md

settings.xml
和pom.xml设置jdk版本
两种方式
https://www.cnblogs.com/jiefu/p/10968447.html

```shell
    <resources>
        <resource>
            <filtering>true</filtering>
            <directory>src/main/resources</directory>
        </resource>
        <resource>
            <directory>profiles/${profile.active}</directory>
            <filtering>true</filtering>
        </resource>
    </resources>
    <testResources>
        <testResource>
            <directory>src/test/resources</directory>
            <filtering>true</filtering>
        </testResource>
    </testResources>
    </build>
</project>
```

mvn dependency:copy-dependencies -DoutputDirectory=/path/to/dependencies
mvn dependency:copy-dependencies -DoutputDirectory=./libs
mvn dependency:copy-dependencies
拷贝项目依赖的jar包到编译目录的lib下面
<plugin>
       <groupId>org.apache.maven.plugins</groupId>
       <artifactId>maven-dependency-plugin</artifactId>
       <version>2.9</version>
       <configuration>
           <outputDirectory>${project.build.directory}/lib</outputDirectory>
           <includeScope>runtime</includeScope>
       </configuration>
</plugin>

mvn dependency:copy-dependencies
maven把依赖包拷贝到lib下


标准web工程在eclipse中利用m2eclipse插件添加依赖管理后，在部署过程中没有将依赖的jar包自动拷贝到/WEB-INF/lib中。
参考了一些朋友的做法手动执行
mvn dependency:copy-dependencies -DoutputDirectory=src/main/webapp/WEB-INF/lib  -DincludeScope=runtime   
命令将jar包拷贝到/WEB-INF/lib目录下。

project节点，设置远程仓库地址
  <repositories>
    <repository>
      <id>repo-mirror</id>
      <url>http://repository.jboss.org/nexus/content/groups/public/</url>
    </repository>
  </repositories>

```shell

[设置Maven的默认jdk编译版本](https://blog.csdn.net/jxchallenger/article/details/90247471)

```
/Library/Java/JavaVirtualMachines/jdk1.8.0_211.jdk/Contents/Home/bin/java -Dmaven.multiModuleProjectDirectory=/private/var/folders/ns/qm0ch94j5fbcgfykhrhw4x580000gn/T/archetype1tmp "-Dmaven.home=/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven3" "-Dclassworlds.conf=/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven3/bin/m2.conf" "-Dmaven.ext.class.path=/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven-event-listener.jar" -Dfile.encoding=UTF-8 -classpath "/Applications/IntelliJ IDEA.app/Contents/plugins/maven/lib/maven3/boot/plexus-classworlds-2.6.0.jar" org.codehaus.classworlds.Launcher -Didea.version2019.2.4 -DinteractiveMode=false -DgroupId=cn.wdidada.test -DartifactId=testshorturl-web -Dversion=1.0-SNAPSHOT -DarchetypeGroupId=org.apache.maven.archetypes -DarchetypeArtifactId=maven-archetype-webapp -DarchetypeVersion=RELEASE org.apache.maven.plugins:maven-archetype-plugin:RELEASE:generate
```



问题:maven如何在命令行运行子mudule的main方法？



[使用Maven运行Java main的3种方式](https://www.cnblogs.com/hukaiyang/p/Maven.html)





`mvn exec:java` 不会自动编译



`mvn compile`



`mvn exec:java -Dexec.mainClass="org.apache.shardingsphere.example.orchestration.spring.namespace.ExampleMain"`





```
 Unknown lifecycle phase ".mainClass=org.apache.shardingsphere.example.orchestration.spring.namespace.ExampleMain". You must specify a valid lifecycle phase or a goal in the format <plugin-prefix>:<goal> or <plugin-group-id>:<plugin-artifact-id>[:<plugin-version>]:<goal>. Available lifecycle phases are: validate, initialize, generate-sources, process-sources, generate-resources, process-resources, compile, process-classes, generate-test-sources, process-test-sources, generate-test-resources, process-test-resources, test-compile, process-test-classes, test, prepare-package, package, pre-integration-test, integration-test, post-integration-test, verify, install, deploy, pre-clean, clean, post-clean, pre-site, site, post-site, site-deploy. -> [Help 1]
```





[上述报错是因为在powershell中运行，在cmd中可以运行](https://stackoverflow.com/questions/7576265/maven-exec-plugin-throws-exception-for-no-apparent-reason)



https://stackoverflow.com/questions/19850956/maven-java-the-parameters-mainclass-for-goal-org-codehaus-mojoexec-maven-p



https://www.cnblogs.com/oxspirt/p/7807739.html



pom.xml

project是根节点

```
xmlns="http://maven.apache.org/POM/4.0.0"
xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
```



### maven setting



- exec-maven-plugin



mirror

mirrorOf 在根据模板创建webapp项目时有用，注释掉会报错







maven是一个程序

它有下列功能：

提供maven resposity，存储jar包信息和描述信息

jar文件的下载，本地maven resposity的管理



打包jar

maven plugin

mybatis maven plugin

grpc maven plugin

spring boot plugin



以前执行一个程序

java --agent --classpath mainclass 之类的

现在

maven run？



以前thrift生成java代码，执行命令行文件

现在，用thrift maven插件，绑定mavenbuild生命周期，一键搞定



maven环境变量

设置jdk版本，文件编码，依赖关系



idea控制台乱码解决方案
https://www.cnblogs.com/jingping/p/10949414.html

-DFile.encode=GB2312


<type>maven-plugin</type>

<dependency>
  <groupId>org.apache.thrift.tools</groupId>
  <artifactId>maven-thrift-plugin</artifactId>
  <version>0.1.11</version>
  <type>maven-plugin</type>
</dependency>

os-maven-plugin在pom.xml中的位置



maven plugin

extension



```
<build>
        <extensions>
            <extension>
                <groupId>kr.motd.maven</groupId>
                <artifactId>os-maven-plugin</artifactId>
                <version>1.4.1.Final</version>
            </extension>
        </extensions>
        <plugins>
            <plugin>
            </plugin>
        </plugins>
</build>
```



常用Maven插件介https://cloud.tencent.com/developer/article/1429928



Maven wrapper

The Maven Wrapper is an easy way to ensure a user of your Maven build has everything necessary to run your Maven build.

Gradle
Gradw



maven常用插件总结
https://github.com/takari/maven-wrapper

https://www.cnblogs.com/pixy/p/4977550.html

`mvn clean install -e -X  -DconfigurePath=hello`

```

	<plugin>
		<groupId>org.springframework.boot</groupId>
		<artifactId>spring-boot-maven-plugin</artifactId>
	</plugin>

```

新开发框架是不是考虑兼容mvaen这种代码管理工具

`mvn help:describe -Dplugin=org.apache.maven.plugins:maven-eclipse-plugin:2.10`

[maven 插件细节](https://blog.csdn.net/tterminator/article/details/81609172)

```

[INFO] org.apache.maven.plugins:maven-install-plugin:2.4

Name: Maven Install Plugin
Description: Copies the project artifacts to the user's local repository.
Group Id: org.apache.maven.plugins
Artifact Id: maven-install-plugin
Version: 2.4
Goal Prefix: install

This plugin has 3 goals:

install:help
  Description: Display help information on maven-install-plugin.
    Call mvn install:help -Ddetail=true -Dgoal=<goal-name> to display parameter
    details.

install:install
  Description: Installs the project's main artifact, and any other artifacts
    attached by other plugins in the lifecycle, to the local repository.

install:install-file
  Description: Installs a file in the local repository.

For more information, run 'mvn help:describe [...] -Ddetail'

```

[maven插件 maven-git-commit-id-plugin](https://blog.csdn.net/shog808/article/details/79404009)

[healthCheck.html变量替换原理](https://segmentfault.com/a/1190000012193745)

如何校验应用存在多版本jar包冲突隐患?
maven plugin
maven-enforcer
http://maven.apache.org/enforcer/enforcer-rules/index.html

`mvn -U clean validate`

```

<plugin>
	<groupId>org.apache.maven.plugins</groupId>
	<artifactId>maven-enforcer-plugin</artifactId>
	<version>3.0.0-M2</version>
	<executions>
		<execution>
			<id>default-cli</id>
			<configuration>
				<rules>
				<dependencyConvergence/>
				</rules>
			</configuration>
			<goals>
				<goal>enforce</goal>
			</goals>
		</execution>
	</executions>
</plugin>

```

[maven-resources-plugin](https://maven.apache.org/plugins/maven-resources-plugin/index.html)


[Maven 内置变量](https://www.cnblogs.com/zz0412/p/3783470.html)

Maven内置变量说明：

${basedir} 项目根目录(即pom.xml文件所在目录)
${project.build.directory} 构建目录，缺省为target目录
${project.build.outputDirectory} 构建过程输出目录，缺省为target/classes
${project.build.finalName} 产出物名称，缺省为${project.artifactId}-${project.version}
${project.packaging} 打包类型，缺省为jar
${project.xxx} 当前pom文件的任意节点的内容
${env.xxx} 获取系统环境变量。例如,"env.PATH"指代了$path环境变量（在Windows上是%PATH%）。
${settings.xxx} 指代了settings.xml中对应元素的值。例如：<settings><offline>false</offline></settings>通过 ${settings.offline}获得offline的值。
Java System Properties: 所有可通过java.lang.System.getProperties()访问的属性都能在POM中使用，例如 ${JAVA_HOME}。

··· 

[INFO] --- autoconfig-maven-plugin:1.2:autoconfig (default) @ isomerization-proxy-web ---
[INFO] -------------------------------------------------
[INFO] Detected system charset encoding: GBK
[INFO] If your can't read the following text, specify correct one like this:
[INFO]
[INFO]   mvn -Dautoconfig.charset=yourcharset
[INFO]
[INFO] Configuring D:\gitlab\isomerization-proxy\target\isomerization-proxy.war, interactiveMode=auto, strict=true
[INFO] -------------------------------------------------
Loading file:/C:/Users/edidada/antx.properties
User-defined properties: file:/C:/Users/edidada/antx.properties

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/archaius.properties.vm [UTF-8] => WEB-INF/classes/META-INF/conf/config.properties [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/dubbo.properties.vm [UTF-8] => WEB-INF/classes/properties/dubbo.properties [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/jdbc.properties.vm [UTF-8] => WEB-INF/classes/properties/jdbc.properties [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/log4j2.xml.vm [UTF-8] => WEB-INF/classes/log4j2.xml [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/micro-service-auth-provider.properties.vm [UTF-8] => WEB-INF/classes/properties/micro-service-auth-provider.properties [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/redis-cache.properties.vm [UTF-8] => WEB-INF/classes/properties/redis-cache.properties [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/redis-sentinel.properties.vm [UTF-8] => WEB-INF/classes/properties/redis-sentinel.properties [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating META-INF/autoconf/redis.properties.vm [UTF-8] => WEB-INF/classes/properties/redis.properties [UTF-8]

<jar:file:/D:/gitlab/isomerization-proxy/target/isomerization-proxy.war!/>
    Generating log file: META-INF/autoconf/auto-config.xml.log

···


`“mvn eclipse:eclipse`

`mvn idea:idea`

`mvn -Dverbose dependency:tree`

···
<build>
        <pluginManagement>
            <plugins>
                <plugin>
                    <!--protobuf 插件默认的 Phase 为 GenerateCode-->
                    <groupId>org.xolstice.maven.plugins</groupId>
                    <artifactId>protobuf-maven-plugin</artifactId>
                    <version>0.5.1</version>
                    <executions>
                        <execution>
                            <!--把 Compile mojo和 test compile mojo 绑定到 GenerateCode 阶段。
                            这样，在 GenerateCode 阶段，会执行此插件的两个 mojo。否则，在Maven 默认的 Compile 或 Test 阶段
                            ，不会执行编译动作。-->
                            <goals>
                                <goal>compile</goal>
                                <goal>test-compile</goal>
                            </goals>
                        </execution>
                    </executions>
                </plugin>
            </plugins>
        </pluginManagement>
        <plugins>
            <plugin>
                <groupId>org.xolstice.maven.plugins</groupId>
                <artifactId>protobuf-maven-plugin</artifactId>
            </plugin>
        </plugins>
    </build>	
···

os-maven-plugin

https://github.com/trustin/os-maven-plugin

maven之pom.xml配置文件详解
https://www.jianshu.com/p/0e3a1f9c9ce7

maven-checkstyle-plugin（执行mvn checkstyle:checkstyle根据规则检查代码）和maven-jxr-plugin （展示错误）插件

maven3超级POM	

Failed to execute goal org.apache.maven.plugins:maven-deploy-plugin:2.7:deploy (default-deploy) on project short-url: Deployment failed: repository element was not specified in the POM inside dis
tributionManagement element or in -DaltDeploymentRepository=id::layout::url parameter -> [Help 1]

[maven跳过单元测试-maven.test.skip和skipTests的区别](https://blog.csdn.net/arkblue/article/details/50974957)
-DskipTests，不执行测试用例，但编译测试用例类生成相应的class文件至target/test-classes下。

-Dmaven.test.skip=true，不执行测试用例，也不编译测试用例类。 报错

mvn package -Dmaven.test.skip=true

​```java

                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-surefire-plugin</artifactId>
                <version>2.5</version>

```

https://maven.apache.org/surefire/maven-surefire-plugin/

Goals Overview
The Surefire Plugin has only one goal:

surefire:test runs the unit tests of an application.

生成文件
file:///D:/github/testresilience4j/resilience4j-web/target/surefire-reports/index.html

maven pom.xml配置plugins
···

            <!--配置生成Javadoc包-->
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-javadoc-plugin</artifactId>
                <version>2.10.4</version>
                <configuration>
                    <encoding>UTF-8</encoding>
                    <aggregate>true</aggregate>
                    <charset>UTF-8</charset>
                    <docencoding>UTF-8</docencoding>
                </configuration>
                <executions>
                    <execution>
                        <id>attach-javadocs</id>
                        <goals>
                            <goal>jar</goal>
                        </goals>
                    </execution>
                </executions>
            </plugin>
            <!--配置生成源码包-->
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-source-plugin</artifactId>
                <version>3.0.1</version>
                <executions>
                    <execution>
                        <id>attach-sources</id>
                        <goals>
                            <goal>jar</goal>
                        </goals>
                    </execution>
                </executions>
            </plugin>
···		


```java



```

这样，Maven搜索jar包依赖的顺序就是：
1）搜索本地仓库，没有找到，就去第2步，否则退出
2）搜索中央仓库【配置镜像】，没有找到，就去第3步，否则退出
3）去java.net远程仓库获取，没有找到，就报错，否则退出

[maven仓库调用顺序](https://blog.csdn.net/win7system/article/details/51272367)



maven jar包重复依赖时，引用的顺序

树的深度有限遍历



## 私服上传jar包
可以考虑上传jar包到maven官方镜像

如果有搭建自己公司的maven私服，公司内部会把自己的公司的公共jar包上传到maven私服中。
如果私服配置了上传权限，servers标签需要给出授权信息。

使用方法
1.在maven的工程中，pom中使用ditributionManagement标签私服地址。

<distributionManagement>
    <repository>
        <id>release-repository</id>
        <name>Release Repository</name>
        <url>http://www.myrepository.com/repositories/releases</url>
    </repository>
    <snapshotRepository>
        <id>snapshot-repository</id>
        <name>Snapshot Repository</name>
        <url>http://www.myrepository.com/repositories/snapshots</url>
    </snapshotRepository></distributionManagement>
上面的例子，我们公司的私服地址是http://www.myrepository.com，配置了SNAPSHOT包的上传路径和RELEASE包的上传路径。

2.在maven的settings.xml中配置servers。

```
<servers>
    <server>
        <id>snapshot-repository</id>
        <username>snapshot</username>
        <password>123456</password>
    </server>
    <server>
        <id>release-repository</id>
        <username>release</username>
        <password>123456</password>
    </server>
</servers>
```

需要注意的是两处的id需要相互匹配。
帐号的权限都是私服配置的。上传到SNAPSHOT还是RELEASE是由项目的version决定的。
也可以使用ssh key的方式配置servers。

Maven对settings.xml配置的官方说明文档。http://maven.apache.org/settings.html#Servers
Maven对password进行加密配置的说明文档。http://maven.apache.org/guides/mini/guide-encryption.html

[maven跳过单元测试-maven.test.skip和skipTests的区别](https://blog.csdn.net/arkblue/article/details/50974957)


## plugin

- maven-source-plugin

[maven-source-plugin](https://maven.apache.org/plugins/maven-source-plugin/)

[Maven之（七）pom.xml配置文件详解](https://blog.csdn.net/u012152619/article/details/51485297)

maven modules项目打包，直接在主目录mvn install就行，不用在子module进行打包


maven 安装jar到电脑磁盘上

```shell

mvn install:install-file -DgroupId=org.csource -DartifactId=fastdfs-client-java -Dversion=1.25 -Dpackaging=jar -Dfile=D:/x/fastdfs_client.jar 
```

```shell
mvn install:install-file -DgroupId=io.spring.gradle -DartifactId=gradle-enterprise-conventions -Dversion=0.0.3 -Dpackaging=jar -Dfile=C:/Users/admin/Documents/GitHub/gradle-enterprise-conventions/build/libs/gradle-enterprise-conventions-plugin-0.0.3.jar
```

https://blog.csdn.net/chengxuya/article/details/107706682

```shell
mvn install:install-file "-DgroupId=io.spring.gradle" "-DartifactId=gradle-enterprise-conventions" "-Dversion=0.0.3" "-Dpackaging=jar" "-Dfile=C:/Users/admin/Documents/GitHub/gradle-enterprise-conventions/build/libs/gradle-enterprise-conventions-plugin-0.0.3.jar"
```

设置war文件名称projectName.war
默认是${artifactId}-${version}

```
    <build>
        <finalName>projectName</finalName>
    </build>

<build>
  <defaultGoal>install</defaultGoal>
  <directory>${basedir}/target</directory>
  <finalName>${artifactId}-${version}</finalName>
  <filters>
    <filter>filters/filter1.properties</filter>
  </filters>
  ...
</build>

```


http://maven.apache.org/pom.html#BaseBuild_Element


[maven jdk配置](http://www.blogjava.net/fancydeepin/archive/2015/06/23/maven-jdk.html)

设置jdk8
```shell
    <build>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-compiler-plugin</artifactId>
                <configuration>
                    <source>1.8</source>
                    <target>1.8</target>
                </configuration>
            </plugin>
        </plugins>
    </build>
```



[maven version RELEASE](https://codeday.me/bug/20170313/1432.html)

```shell
	<dependency>
		<groupId>junit</groupId>
		<artifactId>junit</artifactId>
		<version>RELEASE</version>
		<scope>test</scope>
	</dependency>
```

[maven-source-plugin](https://maven.apache.org/plugins/maven-source-plugin/)


maven plugin

增加指令

[Maven的Java插件开发指南](http://ifeve.com/maven-java-pluging/)



<packaging>pom</packaging> //不会打jar包
默认值是jar
http://maven.apache.org/pom.html#Maven_Coordinates


IDEA 插件 maven runner

[maven github](https://github.com/apache/maven)
maven是jiava开发的

[Maven实战](https://book.douban.com/subject/5345682/)


Maven权威指南 电纸书

[Maven权威指南](https://book.douban.com/subject/5345682/)


[maven指令](https://blog.csdn.net/moshenglv/article/details/52027106)

nexus Maven私服开源软件

## 配置maven

M2_HOME
编辑PATH变量，添加Maven bin文件夹到PATH的最后，如：%M2_HOME%\bin，这样就可以在命令中的任何目录下运行Maven命令了

`C:\Users\edidada\.m2`

[maven新建多module](https://blog.csdn.net/ruanjian1111ban/article/details/80890539)


[maven dependency机制 官方文档](https://maven.apache.org/guides/introduction/introduction-to-dependency-mechanism.html)


dependencies与dependencyManagement的区别
dependencies即使在子项目中不写该依赖项，那么子项目仍然会从父项目中继承该依赖项（全部继承）
dependencyManagement里只是声明依赖，并不实现引入，因此子项目需要显示的声明需要用的依赖。如果不在子项目中声明依赖，是不会从父项目中继承下来的；只有在子项目中写了该依赖项，并且没有指定具体版本，才会从父项目中继承该项，并且version和scope都读取自父pom;另外如果子项目中指定了版本号，那么会使用子项目中指定的jar版本。

```
maven项目打包成tar.gz格式
```

使用mvn命令行查看maven依赖

`

mvn dependency:tree

`

```shell
Unresolveable build extension: Plugin kr.motd.maven:os-maven-plugin
```

[maven修改版本号](https://www.cnblogs.com/chn58/p/6554742.html)

#### 1 设置新的版本号
`mvn versions:set -DnewVersion=1.1.3`

#### 2 当新版本号设置不正确时可以撤销新版本号的设置
`mvn versions:revert`

#### 3 确认新版本号无误后提交新版本号的设置
`mvn versions:commit`

IDEA
execute maven goal

clean install

[MAVEN-命令行创建工程](https://www.jianshu.com/p/1e2e263da088)

```shell
mvn archetype:generate -DgroupId=com.zetcode -DartifactId=propertyplaceholder -Dversion=1.0-SNAPSHOT -Dpackage=com.zetcode
```

[skip test](https://maven.apache.org/plugins-archives/maven-surefire-plugin-2.12.4/examples/skipping-test.html)

spring-boot 2017年使用的还是maven

https://my.oschina.net/hzchenyh/blog/678369

Maven查看哪些插件生效

mvn tree list

depedenceManager 错

pluginManager

Maven中的DependencyManagement和Dependencies

https://www.iteye.com/blog/liugang594-1687781

Maven parent作用？

maven项目pom.xml中parent标签的使用

使用maven是为了更好的帮项目管理包依赖，maven的核心就是pom.xml。当我们需要引入一个jar包时，在pom文件中加上<dependency></dependency>就可以从仓库中依赖到相应的jar包。

现在有这样一个场景，有两个web项目A、B，一个java项目C，它们都需要用到同一个jar包：common.jar。如果分别在三个项目的pom文件中定义各自对common.jar的依赖，那么当common.jar的版本发生变化时，三个项目的pom文件都要改，项目越多要改的地方就越多，很麻烦。这时候就需要用到parent标签, 我们创建一个parent项目，打包类型为pom，parent项目中不存放任何代码，只是管理多个项目之间公共的依赖。在parent项目的pom文件中定义对common.jar的依赖，ABC三个子项目中只需要定义<parent></parent>，parent标签中写上parent项目的pom坐标就可以引用到common.jar了。

上面的问题解决了，我们在切换一个场景，有一个springmvc.jar，只有AB两个web项目需要，C项目是java项目不需要，那么又要怎么去依赖。如果AB中分别定义对springmvc.jar的依赖，当springmvc.jar版本变化时修改起来又会很麻烦。解决办法是在parent项目的pom文件中使用<dependencyManagement></dependencyManagement>将springmvc.jar管理起来，如果有哪个子项目要用，那么子项目在自己的pom文件中使用

```java
<dependency>
​    <groupId></groupId>
​      <artifactId></artifactId>
</dependency>
```

标签中写上springmvc.jar的坐标，不需要写版本号，可以依赖到这个jar包了。这样springmvc.jar的版本发生变化时只需要修改parent中的版本就可以了。

```shell
maven-compiler-plugin


  <build>
  	<plugins>
  		<plugin>
  			<groupId>org.apache.maven.plugins</groupId>
  			<artifactId>maven-compiler-plugin</artifactId>
  			<configuration>
  				<source>1.8</source>
  				<target>1.8</target>
  				<encoding>UTF-8</encoding>
  			</configuration>
  		</plugin>
  	</plugins>
  </build>
```

maven 安装本地的jar包到本地仓库

[使用maven命令安装jar包到本地仓库](https://www.cnblogs.com/yadongliang/p/9829760.html)

```
安装指定文件到本地仓库命令：mvn install:install-file

-DgroupId=<groupId>       : 设置上传到仓库的包名
-DartifactId=<artifactId> : 设置该包所属的模块名
-Dversion=1.0.0           : 设置该包的版本号
-Dpackaging=jar           : 设置该包的类型(很显然jar包)
-Dfile=<myfile.jar>       : 设置该jar包文件所在的路径与文件名
-Dpackaging             ：指定 Maven 项目的打包方式（例如：jar、war、pom 等）。
-DlocalRepositoryPath=path-to-specific-local-repo
-DpomFile=path-to-pom  如果pom.xml在jar包META-INF文件夹下面，可以省略。JAR was built by Apache Maven，jar包里面就是自带pom.xml

mvn org.apache.maven.plugins:maven-install-plugin:3.1.1:install-file -Dfile=path-to-your-artifact-jar -DpomFile=path-to-pom
官方文档
https://maven.apache.org/plugins/maven-install-plugin/examples/custom-pom-installation.html


fuyao-hr-api.jar\META-INF\maven\com.fuyao.salary\fuyao-salary
有文件：
pom.properties  
pom.xml

其中pom.properties  内容如下
#Created by Apache Maven 3.6.1
version=1.0.1
groupId=com.fuyao.salary
artifactId=fuyao-salary


mvn install:install-file -Dfile=/path/to/my-project.pom -DgroupId=com.example -DartifactId=my-project -Dversion=1.0 -Dpackaging=pom

mvn install:install-file -DgroupId=com.zebra -DartifactId=ZSDK_API -Dversion=v2.12.3782 -Dpackaging=jar -Dfile=E:\perslib\ZSDK_API.jar

mvn install:install-file -DgroupId=com.zebra -DartifactId=ZSDK_CARD_API -Dversion=v2.12.3782 -Dpackaging=jar -Dfile=E:\perslib\ZSDK_CARD_API.jar
```

cmd not pwoershell

`mvn clean install -Dmaven.test.skip=true -Dmaven.javadoc.skip=true -Dcheckstyle.skip=true`

cd D:\git\github\shardingsphere\examples\sharding-jdbc-example\orchestration-example\orchestration-raw-jdbc-example

```shell
mvn install:install-file -DgroupId=org.apache.shardingsphere.example -DartifactId=config-utility -Dversion=5.0.0-RC1-SNAPSHOT -Dpackaging=jar -Dfile=D:\git\github\shardingsphere\examples\example-core\config-utility\target\config-utility-5.0.0-RC1-SNAPSHOT.jar
```

```shell
mvn install:install-file -DgroupId=org.apache.shardingsphere.example -DartifactId=example-spring-mybatis -Dversion=5.0.0-RC1-SNAPSHOT -Dpackaging=jar -Dfile=D:\git\github\shardingsphere\examples\example-core\example-spring-mybatis\target\example-spring-mybatis-5.0.0-RC1-SNAPSHOT.jar
```

```
mvn install:install-file -DgroupId=org.apache.shardingsphere.example -DartifactId=example-raw-jdbc -Dversion=5.0.0-RC1-SNAPSHOT -Dpackaging=jar -Dfile=D:\git\github\shardingsphere\examples\example-core\example-raw-jdbc\target\example-raw-jdbc-5.0.0-RC1-SNAPSHOT.jar
```

```
mvn -f pom.xml compile exec:java -Dexec.classpathScope=compile  -Dexec.mainClass="org.apache.shardingsphere.example.orchestration.spring.namespace.ExampleMain"
```

mvn 设置jvm参数
在系统的环境变量中，设置M2_OPTS，用以存放JVM的参数，具体设置的步骤，参数示例如下：
MAVEN_OPTS=-Xms256m -Xmx768m -XX:PermSize=128m -XX:MaxPermSize=256M

Maven pom.xml中的dependency scope默认值是compile。

## profiles
https://maven.apache.org/pom.html#profiles


<project xmlns="http://maven.apache.org/POM/4.0.0" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
  xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
  ...
  <profiles>
    <profile>
      <id>test</id>
      <activation>...</activation>
      <build>...</build>
      <modules>...</modules>
      <repositories>...</repositories>
      <pluginRepositories>...</pluginRepositories>
      <dependencies>...</dependencies>
      <reporting>...</reporting>
      <dependencyManagement>...</dependencyManagement>
      <distributionManagement>...</distributionManagement>
    </profile>
  </profiles>
</project>


基于Maven的profiles多环境配置
https://blog.csdn.net/weixin_43888891/article/details/130794308

在Maven中，可以使用`${os.name}`和`${os.arch}`来获取当前操作系统的名称和架构信息。

例如，如果你想在pom.xml文件中使用这些变量，可以这样写：

```xml
<project>
  ...
  <properties>
    <os.name>${os.name}</os.name>
    <os.arch>${os.arch}</os.arch>
  </properties>
  ...
</project>
```

然后，你可以在命令行中使用`mvn help:evaluate -Dexpression=os.name`和`mvn help:evaluate -Dexpression=os.arch`来获取当前操作系统的名称和架构信息。

powershell
mvn help:evaluate -Dexpression='os.name'
mvn help:evaluate -Dexpression='os.arch'
mvn help:evaluate -Dexpression='os.family'
mvn help:evaluate -Dexpression='os.version'


`mvn help:evaluate` 是 Maven 提供的一个命令行工具，用于计算表达式的值。

该命令可以用于在 Maven 项目中动态地获取一些属性值、系统属性值或其他表达式的值。通过使用 `-Dexpression` 参数指定要计算的表达式，Maven 会在运行时计算该表达式的值并将其输出到控制台。

例如，可以使用以下命令来获取当前操作系统的名称：

```shell
mvn help:evaluate -Dexpression=os.name
```

该命令将输出类似以下内容的结果：

```
Windows 10
```

除了 `os.name`，还可以使用其他预定义的属性和表达式，如 `java.version`、`project.groupId` 等。此外，也可以编写自定义的表达式来计算任意值。


判断jdk版本
os版本
之前testjdk8版本，windows系统上好好的，mac系统上不行

## 按照年份的更新历史 年份 版本 功能点

近六年演进主线：3.8.x 系列以供应链安全收紧为主（3.8.1 起默认封禁外部 HTTP 仓库，防仓库投毒）；3.9.x（2023 起）切换到 Maven Resolver 原生 HTTP 传输并引入共享/拆分/链式本地仓库等特性；4.0 线自 2022 年底进入 alpha，逐步要求 Java 17、改造 POM 模型，截至 2026-09 仍处于 rc 阶段（4.0.0-rc-7，2026-09-24），未发布 GA。3.9.x 与新增的 3.10.x 是当前维护线。

### 2020—2021
- Maven 3.6.3（2019-11）为 3.8 之前的上一代主线。
- Maven 3.8.1（2021-04）：默认禁止访问外部 http:// 仓库与镜像，修复 CVE-2021-26291 等仓库劫持注入风险。
- Maven 3.8.2—3.8.4（2021-08 至 2021-11）：修复构建插件与依赖解析回归，改进错误提示。

### 2022
- Maven 3.8.5/3.8.6/3.8.7（2022-03/06/12）：以修复为主的常规维护版本。
- 4.0.0-alpha-2（2022-10）：Maven 4 线启动，探索 POM 模型改造。

### 2023
- Maven 3.9.0（2023-01-31）：最低要求 Java 8；Resolver 传输由 Wagon 切换为原生 HTTP；新增共享/拆分/链式本地仓库、BF 收集器（并行下载 POM）、trustedChecksums 可信校验和、MAVEN_ARGS 环境变量；对弃用插件/参数给出告警。
- Maven 3.9.1—3.9.6（2023-03 至 2023-12）：回归修复与依赖升级，3.8.8 同期发布。

### 2024—2026
- Maven 3.9.7—3.9.16（2024-05 至 2026-05）：持续维护，3.8.9（2025-06）为 3.8 系列末版。
- Maven 4.0.0：alpha/beta（2022-12 至 2024-10）、rc-1（2024-11）至 rc-7（2026-09-24）；要求运行时 Java 17，引入 Resolver 2.x、新 artifact 类型（classpath-jar/modular-jar 等）、Build POM 与 Consumer POM 分离。
- 新增 3.10.x 维护线（首个版本 2026-10 上线归档）。

## 版本 知识点 论文

论文情况：Maven 是 Apache 基金会的工程构建工具，官方没有自研顶会论文，其设计思想主要记录在官方文档、《Maven: The Definitive Guide》等资料中；学术界对其的讨论集中于构建系统与软件供应链研究，可引用的对应经典如下。
- POM 与 Super POM（约定优于配置）-> 项目用 XML 模型声明坐标与依赖，继承 Super POM 获得标准目录结构与默认生命周期 -> Feldman《Make — A Program for Maintaining Computer Programs》（Software: Practice and Experience，1979，声明式构建工具开山之作）。
- 依赖调解与传递依赖 -> 依赖树按"最短路径优先"选版本，dependencyManagement 统一钉版本 -> Peyton Jones 等《Build Systems à la Carte》（ICFP/Haskell Symposium，2018，用类型化 Task/Repository 抽象统一建模构建系统的依赖调度）。
- 生命周期与插件绑定 -> validate 到 deploy 的固定阶段，Mojo 绑定在阶段上执行 -> 同上《Build Systems à la Carte》（ICFP 2018）。
- 仓库体系与供应链安全 -> 本地/远程/镜像仓库与校验和校验，3.8.1 起封禁明文 HTTP 仓库对抗中间人投毒 -> Ohm 等《Backstabber's Packet Collection: A Review of Open Source Software Supply Chain Attacks》（DIMVA，2020）。
- Maven Wrapper -> 通过脚本与网络按项目固定 mvn 版本，保证构建可复现 -> 通用经典同 Feldman《Make》（1979）的"可重复构建"思想。
总结：Maven 的学术映射以声明式构建（Make、Build Systems à la Carte）和软件供应链安全（DIMVA 2020）两条经典线索为宜，工具本身无自研论文。
