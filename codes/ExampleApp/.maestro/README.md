# Maestro 流程

本目录存放本仓的可重复回归流程。流程文件与代码同 PR、同评审；截图、录像与运行日志只留本地证据目录，不入仓。

## 运行

**首选 Maestro MCP**：用 `run` 工具执行本目录流程，用 `inspect_screen` 查看当前界面。MCP 是唯一执行通道；不得改用其它工具顶替。

```text
run: 传入 .maestro/home-deck-smoke.yaml（device_id 取本机模拟器或真机）
```

运行前确认模拟器或真机已启动。`home-deck-smoke.yaml` 当前只做语法校验（`maestro check-syntax`），设备实跑待执行；未实跑前不得宣称回归通过。

## 命名与标签

- 文件名：`<feature>-<行为>.yaml`；一个流程一个可判定目标。
- 标签：`smoke`（主路径冒烟）、`regression`（回归覆盖）、`requires-<dep>`（依赖外部服务或开关）。
- 选择器优先用户可见文案或无障碍标识；禁用坐标点击与固定 `sleep`。
- 数据从 `env` 注入，不写死账号；`launchApp` 使用 `clearState: true` 隔离状态。

## 入仓规则

- 入仓：流程 YAML 与本 README。
- 不入仓：截图、录屏、运行日志、`.maestro` 本地缓存与真实本地路径。
- 流程失败先按失败分支处理（换稳定选择器、改断言等待、查状态污染），不为通过删断言或改固定等待。

完整方法见 `<workbench>/.agents/skills/maestro-flow/SKILL.md`。
