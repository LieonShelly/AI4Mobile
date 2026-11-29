# 客户端仓约束（ExampleApp）

> 本目录是演示客户端仓。与根仓库约束冲突时，以根 `AGENTS.md` 与本文件更具体者为准。

## 1. 技术栈

- SwiftUI，iOS 18.0+，Swift 5 语言模式；不引第三方依赖。
- 工程由 XcodeGen 生成；`project.yml` 是唯一工程配置真源，`*.xcodeproj` 不入库。

## 2. 构建与验证

```bash
xcodegen generate   # 生成 ExampleApp.xcodeproj
<BUILD_COMMAND>     # 接入真实构建通道后填写，接入前保留占位
```

- 命令在工作目录 `codes/ExampleApp` 执行。
- 构建通道未接入前不得编造命令；缺失即保留 `<BUILD_COMMAND>` 并上报。

## 3. 检索规则

- 先查索引再读文件；跨仓检索必须显式指定 `projectPath`，不依赖默认项目。
- 完整条款见工作台 `mobile-workbench/.agents/rules/codegraph-code-retrieval.md`。
- 索引缺失时用内置检索兜底，并在结论中注明「降级」。

## 4. 硬约束

- 脱敏：品牌名 → `<APP_NAME>`，密钥 → `<API_KEY>`，地址 → `<HOST>`；不得出现真实品牌、密钥、内网地址。
- 契约：接口字段与错误码以 `mobile-workbench/docs/contracts/` 为唯一权威；客户端只做映射。
- 会话：`SessionService` 是登录态唯一真源；视图不得各自持有 token。
- 文案：产品化 UI 文案通用化；错误提示面向用户，不泄露服务端内部信息。
- 生成物：`*.xcodeproj`、`DerivedData/`、`build/`、`.codegraph/`、`.superpowers/`、证据截图与日志不入库；`docs/superpowers/evidence/report.md` 可入库。

## 5. 失败处理

- 生成失败：修 `project.yml` 或源目录，不手改 `.xcodeproj`。
- 构建通道缺失：保留占位并上报，不猜测命令。
