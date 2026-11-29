# 验收记录：首页三入口

> 声明：**格式演示，非真实取证记录**。下表为模板格式示例，环境、时间与结论均为占位，不代表任何一次真实执行。

| 时间 | 环境 | 前置 | 步骤 | 预期 | 实际 | 证据 | 结论 |
|---|---|---|---|---|---|---|---|
| `<YYYY-MM-DD HH:MM>` | `模拟器 / iOS 18.x / build <BUILD_NUMBER>` | 未登录，Mock 登录开启 | 打开 App → 输入账号与验证码 → 点「登录」 | 进入首页，显示标题与三张入口卡 | `<填写实际观察>` | `screens/01-home.png` | 待执行 |
| `<YYYY-MM-DD HH:MM>` | 同上 | 已登录 | 首页点「舒缓」 | push 到目标页，显示「舒缓」一句占位文案 | `<填写实际观察>` | `screens/02-home-calm.png` | 待执行 |
| `<YYYY-MM-DD HH:MM>` | 同上 | 已登录，停留在目标页 | 点「返回」 | 回到首页，入口卡仍可见 | `<填写实际观察>` | `screens/03-home-back.png` | 待执行 |
| `<YYYY-MM-DD HH:MM>` | 同上 | 已登录 | 首页点「退出登录」 | 回到登录页，登录态清空 | `<填写实际观察>` | `screens/04-login-after-signout.png` | 待执行 |
| `<YYYY-MM-DD HH:MM>` | 同上 | 已登录，测试数据由 env 注入 | 运行 `.maestro/home-deck-smoke.yaml` | 流程通过，目标页文案可见 | `<填写实际观察>` | `logs/maestro.log` | 待执行 |

## 附：命令证据格式

```text
# 工程生成
$ cd codes/ExampleApp && xcodegen generate && echo GEN-OK
GEN-OK

# 流程文件含启动步骤
$ grep -q 'launchApp' .maestro/home-deck-smoke.yaml && echo FLOW-OK
FLOW-OK

# 脱敏自查（占位符按实际品牌与仓库名替换）
$ grep -rniE '<真实品牌>|<真实仓库名>|<真实服务名>' . || echo CLEAN
CLEAN
```

以上命令行为格式示例；真实执行输出以本地日志为准。截图、录屏与日志仅本地留档，不入仓；证据中不出现账号、`actorId` 与令牌明文。
