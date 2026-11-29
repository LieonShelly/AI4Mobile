# Feature：首页三入口导航

> 声明：示例格式演示，脱敏提炼自真实历史，非真实取证记录。
> 素材源：KongApp 首页改版历史（spec / plan / 设计提取）。
> 关联：`SPEC-002` / `PLAN-002`

| 字段 | 内容 |
|---|---|
| 入口 | 登录成功后由 `RootView` 直接进入 `HomeView`；未登录不展示首页。 |
| 主路径 | 1. 完成登录，进入首页<br>2. 看到标题与三张入口卡<br>3. 点击任一入口卡<br>4. push 到对应占位目标页<br>5. 点击「返回」或系统返回回到首页 |
| 不做 | 不做三入口的真实业务实现；不做数据持久化与埋点；不做入口排序、搜索与个性化；不覆盖未登录态。 |
| 验收 | - `cd <client-repo> && xcodegen generate && echo GEN-OK` 输出 `GEN-OK`<br>- `grep -q 'launchApp' .maestro/home-deck-smoke.yaml && echo FLOW-OK` 输出 `FLOW-OK`<br>- 运行 App：登录后首页显示标题与「舒缓 / 聊聊自己 / 帮我应对」三张卡<br>- 点击「舒缓」进入目标页并显示对应文案，返回后回到首页 |
| 数据与埋点 | 读：`SessionService.isLoggedIn`（仅用于根视图分流）<br>写：无<br>事件：本期无埋点 |
| 风险与依赖 | 契约：无网络接口；入口文案集中在 `HomeCopy`<br>权限：需登录，无系统权限<br>迁移：无<br>依赖：无第三方依赖<br>回滚：删除 `navigationDestination` 与入口卡，恢复首页占位；代码可逆，无数据迁移 |
