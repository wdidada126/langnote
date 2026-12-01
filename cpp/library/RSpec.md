# RSpec
# Ruby RSpec：数据库 DB Shell 自动化测试

RSpec 是 Ruby 生态中一个开源的行为驱动开发（BDD，Behavior-Driven Development）测试框架。

它不仅可以测试 Ruby 程序，还可以通过调用外部可执行程序，测试 C、C++、Rust、Go、Java 编写的数据库、命令行工具和服务器。

对于自研数据库项目，RSpec 非常适合承担 DB Shell 黑盒测试、SQL 功能测试、集成测试和回归测试。

## 一、RSpec 基本信息

| 属性     | 说明                                                                   |
| ------ | -------------------------------------------------------------------- |
| 项目名称   | RSpec                                                                |
| 开发语言   | Ruby                                                                 |
| 测试方式   | BDD、单元测试、集成测试                                                        |
| 开源协议   | MIT                                                                  |
| 官方网站   | [rspec.info](https://rspec.info/?utm_source=chatgpt.com)             |
| GitHub | [rspec/rspec](https://github.com/rspec/rspec?utm_source=chatgpt.com) |
| 类似框架   | JUnit、pytest、GoogleTest、Jest                                         |
| 被测试程序  | 不限编程语言，可通过进程或网络接口测试                                                  |

RSpec 主要由以下组件组成：

| 组件                 | 作用             |
| ------------------ | -------------- |
| rspec-core         | 测试组织、执行、生命周期管理 |
| rspec-expectations | 断言、结果验证        |
| rspec-mocks        | Mock、Stub、测试替身 |
| rspec-support      | 公共基础设施         |
| rspec-rails        | Rails 应用测试扩展   |

测试数据库 Shell 主要使用 `rspec-core` 和 `rspec-expectations`。

## 二、RSpec 如何测试自研数据库

### RSpec 测试框架（Ruby）

测试用例 · 断言 · 生命周期 · 测试报告

输入 SQL / Shell 命令

### Ruby Open3 / Process

启动进程 · stdin · stdout · stderr · exit code

### DB Shell（C / C++ / Rust / Go）

SQL 命令行交互接口

### Database Engine

SQL Parser

Query Executor

Transaction Manager

Buffer Pool

B+ Tree Index

WAL / Recovery

Database File / WAL File

RSpec 不需要直接调用数据库内部的 C/C++ 函数，而是模拟用户操作：

1. 启动数据库 Shell 进程。
2. 通过标准输入发送 SQL。
3. 获取标准输出、错误输出和退出状态。
4. 对实际结果和预期结果进行比较。
5. 生成测试报告。

这种方式属于黑盒测试，与数据库内部实现语言无关。

## 三、安装 RSpec

Windows 可以通过 [RubyInstaller](https://rubyinstaller.org/?utm_source=chatgpt.com) 安装 Ruby。

Ubuntu：

```
sudo apt install ruby-full
```

安装 RSpec：

```
gem install rspec
```

检查版本：

```
ruby --version
rspec --version
```

初始化项目：

```
rspec --init
```

生成：

```
.rspec
spec/
└── spec_helper.rb
```

## 四、RSpec 基本语法

创建 `spec/basic_spec.rb`：

```
RSpec.describe "Basic Test" do

  it "adds two numbers" do
    result = 1 + 2

    expect(result).to eq(3)
  end

  it "checks a string" do
    expect("database").to include("data")
  end

  it "checks an array" do
    expect([1, 2, 3]).to include(2)
  end

end
```

执行：

```
rspec --format documentation
```

预期输出：

```
Basic Test
  adds two numbers
  checks a string
  checks an array

3 examples, 0 failures
```

常用语法：

| 语法         | 作用        |
| ---------- | --------- |
| `describe` | 描述测试对象    |
| `context`  | 描述不同测试场景  |
| `it`       | 定义一个测试用例  |
| `expect`   | 声明实际结果    |
| `to`       | 正向断言      |
| `not_to`   | 反向断言      |
| `before`   | 测试前初始化    |
| `after`    | 测试后清理     |
| `let`      | 延迟初始化测试变量 |
| `around`   | 包装测试执行过程  |

## 五、实战：测试 C 语言数据库 Shell

经典的数据库开发教程 [Let's Build a Simple Database](https://cstack.github.io/db_tutorial/?utm_source=chatgpt.com) 就采用 Ruby RSpec 测试 C 语言编写的数据库。

GitHub 源码：

[https://github.com/cstack/db_tutorial](https://github.com/cstack/db_tutorial?utm_source=chatgpt.com)

其数据库 Shell 类似：

```
db > insert 1 alice alice@example.com
Executed.

db > insert 2 bob bob@example.com
Executed.

db > select
(1, alice, alice@example.com)
(2, bob, bob@example.com)
Executed.

db > .exit
```

注意，这是该教学数据库的简化命令语法，不是标准 SQL。

### 5.1 项目目录

```
mini-db/
├── src/
│   ├── main.c
│   ├── pager.c
│   ├── btree.c
│   ├── table.c
│   └── executor.c
├── include/
├── internal/
├── build/
│   └── db
├── spec/
│   ├── spec_helper.rb
│   ├── support/
│   │   └── db_runner.rb
│   └── db_spec.rb
├── Gemfile
├── .rspec
└── CMakeLists.txt
```

### 5.2 Gemfile

```
source "https://rubygems.org"

gem "rspec", "~> 3.13"
```

安装依赖：

```
gem install bundler
bundle install
```

### 5.3 封装 DB Shell 调用

`spec/support/db_runner.rb`

```
require "open3"

module DbRunner

  def run_db(commands)
    executable = ENV.fetch(
      "DB_BIN",
      File.expand_path(
        "../../build/db",
        __dir__
      )
    )

    input = commands.join("\n") + "\n"

    stdout, stderr, status = Open3.capture3(
      executable,
      @db_file,
      stdin_data: input
    )

    {
      stdout: stdout,
      stderr: stderr,
      status: status.exitstatus,
      lines: stdout.lines.map(&:chomp)
    }
  end

end
```

这里使用 Ruby 标准库 `Open3`，统一封装数据库进程调用。

| 接口               | 作用       |
| ---------------- | -------- |
| `Open3.capture3` | 执行外部程序   |
| `stdin_data`     | 向数据库发送命令 |
| `stdout`         | 获取正常输出   |
| `stderr`         | 获取错误输出   |
| `status`         | 获取进程退出状态 |

### 5.4 测试初始化和清理

`spec/spec_helper.rb`

```
require "tmpdir"
require_relative "support/db_runner"

RSpec.configure do |config|

  config.include DbRunner

  config.around(:each) do |example|

    Dir.mktmpdir("mini-db-test") do |dir|

      @db_file = File.join(dir, "test.db")

      example.run

    end

  end

end
```

每个测试用例使用独立的临时数据库文件，执行结束后自动清理，避免不同测试之间产生数据污染。

### 5.5 编写数据库测试用例

`spec/db_spec.rb`

```
require_relative "spec_helper"

RSpec.describe "Mini Database" do

  describe "Insert and Select" do

    it "inserts and retrieves a row" do

      result = run_db([
        "insert 1 alice alice@example.com",
        "select",
        ".exit"
      ])

      expect(result[:stdout]).to include(
        "(1, alice, alice@example.com)"
      )

      expect(result[:status]).to eq(0)

    end

    it "inserts multiple rows" do

      result = run_db([
        "insert 1 alice alice@example.com",
        "insert 2 bob bob@example.com",
        "select",
        ".exit"
      ])

      expect(result[:stdout]).to include(
        "(1, alice, alice@example.com)",
        "(2, bob, bob@example.com)"
      )

    end

  end

  describe "Persistence" do

    it "preserves data after restart" do

      run_db([
        "insert 1 alice alice@example.com",
        ".exit"
      ])

      result = run_db([
        "select",
        ".exit"
      ])

      expect(result[:stdout]).to include(
        "(1, alice, alice@example.com)"
      )

    end

  end

  describe "Primary Key" do

    it "rejects duplicate primary keys" do

      result = run_db([
        "insert 1 alice alice@example.com",
        "insert 1 bob bob@example.com",
        ".exit"
      ])

      expect(result[:stdout]).to include(
        "Error: Duplicate key."
      )

    end

  end

end
```

### 5.6 执行测试

Linux：

```
bundle exec rspec --format documentation
```

Windows PowerShell：

```
$env:DB_BIN = "D:\mini-db\build\Debug\db.exe"

bundle exec rspec --format documentation
```

如果数据库实现符合预期，输出类似：

Mini Database\
&#x20; Insert and Select

&#x20;   inserts and retrieves a row\
&#x20;   inserts multiple rows

&#x20; Persistence

&#x20;   preserves data after restart

&#x20; Primary Key

&#x20;   rejects duplicate primary keys

4 examples, 0 failures

上述示例假设数据库支持对应命令和错误提示，并未针对实际数据库可执行文件运行验证。

## 六、RSpec 数据库测试功能覆盖

如果开发一个完整的数据库，而不仅是教学版 SQLite，可以将测试划分为以下模块。

| 测试模块        | 测试功能点                   |
| ----------- | ----------------------- |
| SQL Parser  | 语法解析、非法 SQL、关键字         |
| DDL         | CREATE、DROP、ALTER TABLE |
| DML         | INSERT、UPDATE、DELETE    |
| DQL         | SELECT、WHERE、ORDER BY   |
| Aggregation | COUNT、SUM、AVG、GROUP BY  |
| Join        | INNER JOIN、LEFT JOIN    |
| Data Type   | INT、VARCHAR、FLOAT、NULL  |
| Constraint  | 主键、唯一键、外键               |
| B+ Tree     | 节点分裂、合并、范围查询            |
| Index       | 索引创建、删除、查询              |
| Persistence | 重启后数据完整性                |
| Transaction | BEGIN、COMMIT、ROLLBACK   |
| MVCC        | 版本可见性、快照读               |
| Lock        | 行锁、表锁、死锁                |
| WAL         | 日志写入、日志重放               |
| Recovery    | 崩溃恢复、事务恢复               |
| Replication | 主从复制、数据一致性              |
| Optimizer   | 执行计划、索引选择               |
| Network     | 客户端连接、协议处理              |
| Concurrency | 多连接并发读写                 |
| Boundary    | 空表、大字段、容量边界             |

### 推荐测试工程目录

```
spec/
├── spec_helper.rb
├── support/
│   ├── db_runner.rb
│   ├── server_manager.rb
│   ├── sql_client.rb
│   └── fault_injector.rb
├── sql/
│   ├── parser_spec.rb
│   ├── ddl_spec.rb
│   ├── dml_spec.rb
│   ├── join_spec.rb
│   └── aggregate_spec.rb
├── storage/
│   ├── pager_spec.rb
│   ├── btree_spec.rb
│   ├── index_spec.rb
│   └── persistence_spec.rb
├── transaction/
│   ├── commit_spec.rb
│   ├── rollback_spec.rb
│   ├── isolation_spec.rb
│   └── deadlock_spec.rb
├── recovery/
│   ├── wal_spec.rb
│   └── crash_recovery_spec.rb
├── distributed/
│   ├── replication_spec.rb
│   └── failover_spec.rb
└── regression/
    └── bug_0001_spec.rb
```

其中，存储引擎内部状态、节点分裂等无法通过 Shell 直接观察的功能，需要额外提供诊断接口或使用原生单元测试。

## 七、RSpec 常用断言

| 断言                                   | 用途     |
| ------------------------------------ | ------ |
| `expect(a).to eq(b)`                 | 相等     |
| `expect(a).not_to eq(b)`             | 不相等    |
| `expect(a).to include(b)`            | 包含     |
| `expect(a).to match(/regex/)`        | 正则匹配   |
| `expect(a).to be_empty`              | 为空     |
| `expect(a).to be_nil`                | 空值     |
| `expect(a).to be > 100`              | 数值比较   |
| `expect(a).to start_with(b)`         | 前缀匹配   |
| `expect(a).to end_with(b)`           | 后缀匹配   |
| `expect(a).to contain_exactly(1, 2)` | 无序集合匹配 |
| `expect { code }.to raise_error`     | 异常检查   |

## 八、RSpec 与其他数据库测试工具比较

| 工具             | 语言       | 主要应用            |
| -------------- | -------- | --------------- |
| RSpec          | Ruby     | Shell 黑盒测试、行为测试 |
| pytest         | Python   | 数据库集成测试、自动化测试   |
| GoogleTest     | C++      | 数据库内核单元测试       |
| CMocka         | C        | C 语言函数级测试       |
| JUnit          | Java     | Java 数据库及服务测试   |
| SQLLogicTest   | SQL 测试脚本 | SQL 查询结果正确性     |
| SQLancer       | Java     | 自动发现数据库逻辑错误     |
| Jepsen         | Clojure  | 分布式数据库一致性验证     |
| sysbench       | Lua/C    | 数据库性能压测         |
| pg_regress     | C/SQL    | PostgreSQL 回归测试 |
| mysql-test-run | Perl     | MySQL 功能回归测试    |

## 九、成熟数据库的测试框架源码

| 项目              | 源码地址                                                                                                                |
| --------------- | ------------------------------------------------------------------------------------------------------------------- |
| RSpec           | [rspec/rspec](https://github.com/rspec/rspec?utm_source=chatgpt.com)                                                |
| C 教学数据库         | [cstack/db_tutorial](https://github.com/cstack/db_tutorial?utm_source=chatgpt.com)                                  |
| GoogleTest      | [google/googletest](https://github.com/google/googletest?utm_source=chatgpt.com)                                    |
| SQLLogicTest    | [SQLite SQLLogicTest](https://www.sqlite.org/sqllogictest/doc/trunk/about.wiki?utm_source=chatgpt.com)              |
| SQLancer        | [sqlancer/sqlancer](https://github.com/sqlancer/sqlancer?utm_source=chatgpt.com)                                    |
| Jepsen          | [jepsen-io/jepsen](https://github.com/jepsen-io/jepsen?utm_source=chatgpt.com)                                      |
| MySQL 测试框架      | [mysql/mysql-server/mysql-test](https://github.com/mysql/mysql-server/tree/trunk/mysql-test?utm_source=chatgpt.com) |
| PostgreSQL 回归测试 | [postgres/postgres/src/test](https://github.com/postgres/postgres/tree/master/src/test?utm_source=chatgpt.com)      |
| DuckDB 测试       | [duckdb/duckdb/test](https://github.com/duckdb/duckdb/tree/main/test?utm_source=chatgpt.com)                        |

## 十、自研数据库工业级测试体系

数据库测试金字塔（建议架构，非固定测试比例）

如果是从零开发 C/C++ 数据库，我建议采用以下组合：

- GoogleTest / CMocka：测试 Pager、Buffer Pool、B+ Tree、WAL 等内部模块。
- RSpec：测试 DB Shell、SQL 命令、数据持久化、重启恢复。
- SQLLogicTest：大规模验证 SQL 执行结果。
- SQLancer：自动发现查询优化器和执行器的逻辑错误。
- Jepsen：验证多机复制、事务及分布式一致性。
- sysbench / TPC-C / TPC-H：性能测试与基准测试。

RSpec 的核心价值在于：将数据库程序作为独立进程进行测试，实现测试代码与数据库内核代码解耦。 即使将数据库内核从 C 重写为 C++、Rust 或 Go，只要 Shell 接口和输出契约保持不变，原有 RSpec 测试用例就可以继续使用。
