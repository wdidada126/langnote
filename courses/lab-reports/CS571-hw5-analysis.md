# CS571 S26 HW5 Badger Buddies 进行中

当前实现 `95ce10cbb2955f845bf3b5e7c31176c7dcf9d9a8`，分支 `edidada/cs571-hw5`。starter `264f607707ee0c23f35a62dc7619f4ad7ae4d241`。

已实现原十项功能：Available Cats/Basket/未知页路由、context 数据的复用卡片、响应式网格、详情展开/收起、sessionStorage 保存与移除、篮子仅显示已保存项、收养后从两页移除、两种空状态、详情模式 Carousel 和收起后的单图。猫及照片都有 key，所有猫图片有描述 alt，图片方形 cover。

新 useSessionCats hook 同时更新 React state 与 savedCatIds/adoptedCatIds；无需手动刷新即可更新当前页。切页/刷新时读取 sessionStorage，收养记录无撤销入口。原 BadgerBuds 数据 context 与 fetch 未修改，页面和卡片不新增 fetch。

[Actions 47935789062](https://github.com/edidada/cs571-s26-hw5/actions/runs/47935789062) 正在执行。浏览器计划验证 fixture 的保存/取消/收养提示、即时变化、context 无重复获取、刷新保留、空状态、轮播、响应式和未知页。使用 Vite preview 的 SPA fallback 验证 BrowserRouter 刷新；尚未取得通过结论。

所有构建和运行在 GitHub Actions，本地仅静态审计。数据与图片是显式 fixture，测试不对真实机构发起收养，也不写外部 provider。真实 Badger ID/API、.badgerid、Gradescope、Canvas 均未验收。
