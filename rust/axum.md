# axum

https://github.com/edidada/axum-web-app

https://github.com/tokio-rs/axum
HTTP routing and request-handling library for Rust that focuses on ergonomics and modularity

## 版本version
axum-v0.8.8 Dec 21, 2025

## doc
https://docs.rs/axum/latest/axum/


## 从 0 搭建一个 axum Web 项目（类比 Spring Boot MVC）

### 1. 目录结构（子文件夹）与 Spring Boot 对照

```
axum-web-app/
├── Cargo.toml
├── .env / .env.dev / .env.prod      # 多环境配置（类比 application.yml + profile）
├── log4rs.yaml                      # 日志配置（类比 logback-spring.xml / log4j2.xml）
├── src/
│   ├── main.rs                      # 启动入口（类比 @SpringBootApplication 的 main 方法）
│   ├── lib.rs                       # 模块聚合 + 数据库初始化
│   ├── config/                      # 配置读取（类比 @ConfigurationProperties）
│   │   └── mod.rs
│   ├── db/                          # 数据库连接（类比 DataSource / EntityManagerFactory）
│   │   └── mod.rs
│   ├── models/                      # 数据模型 / DTO（类比 实体类 / record）
│   │   └── mod.rs
│   ├── dao/                         # 数据访问（类比 @Repository / Mapper）
│   │   └── mod.rs
│   ├── services/                    # 业务逻辑（类比 @Service）
│   │   └── mod.rs
│   └── handlers/                    # 控制器（类比 @RestController）
│       └── mod.rs
└── tests/
```

| Spring Boot | axum (Rust) |
|---|---|
| `@SpringBootApplication` 的 main | `main.rs` + `#[tokio::main]` |
| `@RestController` | `handlers/` 模块 + `axum::Router` |
| `@RequestMapping` / `@GetMapping` | `Router::new().route("/path", get(handler))` |
| `@Service` | `services/` |
| `@Repository` / Mapper | `dao/` |
| `@Entity` | `models/` + rbatis/sqlx 宏 |
| `application.yml` + profile | `.env.<env>` + `dotenv` |
| `logback-spring.xml` (log4j2) | `log4rs.yaml` (log4rs) |
| 自动配置的 `DataSource` | 手动 `RBatis::new()` / `PgPoolOptions` |
| 内嵌 Tomcat | `axum::serve(listener, app)` |

### 2. 初始化与依赖（Cargo.toml）

```toml
[package]
name = "axum-web-app"
version = "0.1.0"
edition = "2021"

[dependencies]
axum = "0.7"
tokio = { version = "1", features = ["full"] }
serde = { version = "1.0", features = ["derive"] }
serde_json = "1.0"
dotenv = "0.15"
log = "0.4"
log4rs = "1.3"
# 数据库（任选其一，类比 MyBatis / ORM）
rbatis = "4.5"            # 自带 MySQL/PG 驱动的 ORM
# 或 sqlx = { version = "0.8", features = ["postgres","runtime-tokio","tls-rustls"] }
```

```bash
cargo new axum-web-app --bin
cd axum-web-app
# 填好 Cargo.toml 后
cargo build
```

### 3. 日志（log4rs，类比 log4j2 / logback）

`log4rs.yaml`（级别 debug，输出到控制台 + 文件，等价于 log4j2 的配置文件）：

```yaml
refresh_rate: 30 seconds
appenders:
  stdout:
    kind: console
    encoder:
      pattern: "{d(%Y-%m-%d %H:%M:%S)} {l} [{t}] {m}{n}"
  file:
    kind: file
    path: logs/app.log
    encoder:
      pattern: "{d(%Y-%m-%d %H:%M:%S)} {l} [{t}] {m}{n}"
root:
  level: debug
  appenders: [stdout, file]
```

`main.rs` 中初始化（类比 Spring 自动装配的日志）：

```rust
log4rs::init_file("log4rs.yaml", Default::default()).unwrap();
log::info!("app start");
```

### 4. 数据库（rbatis，类比 MyBatis / ORM）

`db/mod.rs`：

```rust
use rbatis::RBatis;
use rbdc_mysql::MysqlDriver;

pub async fn init_db() -> RBatis {
    let rb = RBatis::new();
    let url = std::env::var("DATABASE_URL").expect("DATABASE_URL 未设置");
    rb.link(MysqlDriver{}, &url).await.expect("数据库连接失败");
    rb
}
```

模型层用 rbatis / sqlx 的派生宏标注，对应 `@Entity`；`dao/` 里写查询，对应 `@Repository` / Mapper。

### 5. axum API（类比 @RestController）

`handlers/mod.rs`：

```rust
use axum::{routing::get, Router, Json};
use serde_json::Value;

// 一个 handler 函数 == 一个接口方法
pub async fn list() -> Json<Value> {
    Json(serde_json::json!({ "ok": true }))
}

// 路由注册 == @RequestMapping
pub fn routes() -> Router {
    Router::new().route("/api/items", get(list))
}
```

`main.rs` 组装（类比把 Controller 注册进 DispatcherServlet）：

```rust
#[tokio::main]
async fn main() {
    log4rs::init_file("log4rs.yaml", Default::default()).unwrap();
    let rb = db::init_db().await;
    let app = Router::new().merge(handlers::routes()).with_state(rb);
    let listener = tokio::net::TcpListener::bind("127.0.0.1:8080").await.unwrap();
    log::info!("listening on 127.0.0.1:8080");
    axum::serve(listener, app).await.unwrap();
}
```

一个 handler 函数对应一个接口，`Router::new().route(path, get/post/put/delete(handler))` 等价于 `@GetMapping("/api/items")`。带状态的 handler 用 `.with_state(...)` 注入共享资源（数据库句柄），类比 Spring 的依赖注入。

### 6. 运行 / 多环境

```bash
APP_ENV=dev  cargo run   # 读 .env.dev
APP_ENV=prod cargo run   # 读 .env.prod
```

类比 Spring 的 `spring.profiles.active=dev`。

> 可参考的完整示例仓库：https://github.com/edidada/axum-rbatis-app （含跨平台 CI、按环境读取 host/port、log4rs 日志）。
