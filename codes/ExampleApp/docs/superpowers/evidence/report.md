# 验收记录：登录集成

> 声明：**格式演示，非真实取证记录**。下表为模板格式示例，环境、时间与结论均为占位，不代表任何一次真实执行。

| 时间 | 环境 | 前置 | 步骤 | 预期 | 实际 | 证据 | 结论 |
|---|---|---|---|---|---|---|---|
| `<YYYY-MM-DD HH:MM>` | `模拟器 / iOS 18.x / build <BUILD_NUMBER>` | 未登录，Mock 登录开启 | 打开 App → 账号留空 → 点「登录」 | 显示「请输入账号」 | `<填写实际观察>` | `screens/01-login-empty-account.png` | 待执行 |
| `<YYYY-MM-DD HH:MM>` | 同上 | 未登录 | 填账号 → 验证码留空 → 点「登录」 | 显示「请输入验证码」 | `<填写实际观察>` | `screens/02-login-empty-code.png` | 待执行 |
| `<YYYY-MM-DD HH:MM>` | 同上 | 未登录 | 填任意账号与验证码 → 点「登录」 | 进入首页，显示「待首页 Feature 实现」 | `<填写实际观察>` | `screens/03-home.png` | 待执行 |
| `<YYYY-MM-DD HH:MM>` | 同上 | 已登录 | 首页点「退出登录」 | 回到登录页，登录态清空 | `<填写实际观察>` | `screens/04-login-after-signout.png` | 待执行 |

## 附：命令证据格式

```text
# 工程生成
$ cd codes/ExampleApp && xcodegen generate && echo GEN-OK
GEN-OK

# 契约引用
$ grep -q 'BE-001' docs/superpowers/specs/*-design.md && echo REF-OK
REF-OK

# 脱敏自查（占位符按实际品牌与密钥替换）
$ grep -rniE '<真实品牌>|<密钥片段>|<内网地址>' codes/ExampleApp mobile-workbench/docs/contracts || echo CLEAN
CLEAN
```

以上命令行为格式示例；真实执行输出以本地日志为准。截图与日志仅本地留档，不入仓。
