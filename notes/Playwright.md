# Playwright

https://playwright.dev/

Playwright 是由一群在谷歌开发 Puppeteer 的家伙跑路到微软开发的一个同类型但是功能更强大的工具，不仅支持 Chromium，还支持 Firefox 和 webkit。
Playwright工具可以与多种浏览器进行配合使用，包括Chromium（chrome、edge）、Firefox、WebKit（Safari）等。通过与浏览器的结合，Playwright可以实现对网页的自动化测试、截图、录制视频等操作。
使用Playwright进行自动化测试时，需要编写对应的测试脚本，一般采用JavaScript语言。Playwright提供了丰富的事件库，可以方便地模拟用户在浏览器中的各种操作，如点击、输入、表单提交等。通过调用这些事件库，可以实现对网页的自动化测试。
除了自动化测试，Playwright还可以用于网页的截图和录制视频。通过使用Playwright提供的相关API，可以轻松地获取网页的静态截图或者录制网页的视频。
总之，Playwright是一个功能强大的工具，可以帮助开发者进行网页的自动化测试、截图、录制视频等操作，提高开发效率和质量。

Playwright 是微软开源的一个 Web 自动化框架，核心用途是端到端测试，但也能用于编写自动化脚本和驱动 AI 代理操作浏览器。

### 核心用途
*   端到端测试：模拟真实用户操作（点击、填表），自动验证 Web 应用功能是否正常。支持 Chromium、Firefox 和 WebKit 三大浏览器引擎。
*   自动化脚本：用于爬虫、重复性网页操作或后台任务自动化。
*   AI 代理控制：近年新增的能力，通过 MCP 服务器或专用 CLI，让 AI 编码助手（如 Claude Code、Copilot）能高效地操作浏览器。

### 主要特点
*   自动等待：操作前自动等待元素可交互，断言会自动重试，大幅减少因页面加载慢导致的测试失败（Flaky tests）。
*   测试隔离：每个测试在独立的浏览器上下文中运行，互不干扰，且能复用登录状态。
*   强大工具链：自带代码生成器（录制操作生成代码）、跟踪查看器（回放执行过程排查问题）以及 VS Code 扩展。

它支持 TypeScript/JavaScript、Python、.NET 和 Java。