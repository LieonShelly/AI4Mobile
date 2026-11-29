# 验收记录：通用工作台

> 范围：`mobile-workbench/` 模板自身 + `codes/ExampleApp` 示例工程 + 交付前遗留修正。
> 运行时记录引用控制会话实跑结果（`.superpowers/sdd/2026-11-29-通用工作台/runtime-evidence.md`），本文件不复制未观测数字。

## 1. 环境

| 项 | 值 |
|---|---|
| 仓 / 分支 | `AI4Mobile` / `feat/mobile-workbench` |
| 系统 / 架构 | macOS 27.2 / arm64 |
| 构建链 | Xcode 26.x，XcodeGen 生成 `ExampleApp` 工程 |
| 模拟器 | iPhone Duo（iOS 27.2，UDID `8EAADE2C-B92A-462F-83D4-84EBB0FA0BD4`） |
| 模板验收对象 | `mobile-workbench/`（不含接入后的客户端仓） |

## 2. 模板自身验收（5.10 行格式）

| 环境 | 步骤 | 预期 | 实际 | 证据 | 结论 |
|---|---|---|---|---|---|
| 本仓 `feat/mobile-workbench` | 统计资产数量：`ls mobile-workbench/.agents/rules \| wc -l` 等四条 | 规则 9 / 技能 4 / 模板 14 / 清单 6 | `9` / `4` / `14` / `6` | 命令输出（本节执行记录） | PASS |
| 同上 | `readlink mobile-workbench/CLAUDE.md`、`readlink mobile-workbench/.claude` | 指向 `AGENTS.md`、`.agents` | `AGENTS.md`、`.agents` | 命令输出 | PASS |
| 同上 | `cd mobile-workbench && bash tools/agent-sync check` | 无复制件告警，退出码 0 | 4 条 `ok` + `check 全部通过`，`EXIT=0` | 命令输出 | PASS |
| 同上 | `grep -rn '空在\|KONGZAI\|kongzai\|KongApp\|KongServer' mobile-workbench/ codes/ExampleApp/ \| grep -v '素材源'` | `CLEAN` | `CLEAN` | 命令输出 | PASS |
| 同上 | 逐条核对 8 组遗留 deferred minor（根约束、技能、模板、清单、工程化、示例） | 条目与真源一致、无自指/自相矛盾/占位编号 | 全部修正，见 §3 | `git diff` 中 16 个文件 | PASS |
| 同上 | 复查 `git status --short` | 只含本任务修改；不扫入用户遗留改动 | 仅本任务路径；`theories/A-工具映射表.md`、`theories/AGENTS.md` 保持未动 | `git status --short` | PASS |

## 3. 遗留修正核对

| 项 | 修正 | 结论 |
|---|---|---|
| 根 `AGENTS.md:11` | 「八章正文」→「七章正文 + 00 索引 + 附录 A/B」 | PASS |
| 根 `AGENTS.md:12-14` | 工作台、示例工程改为「落地/已落地」表述 | PASS |
| 根 `AGENTS.md:13/:29` | 张力消解为「本仓不承载真实产品代码；`codes/ExampleApp` 仅为演示实例」 | PASS |
| 根 `AGENTS.md:64-65` | 规则/技能路径限定到 `mobile-workbench/.agents/`，并注明接入仓自建 | PASS |
| 根 `AGENTS.md` §4 | 新增「真实仓库路径只允许出现在『素材源』注记」 | PASS |
| 根 `AGENTS.md:48` | 自查正则加 `--exclude=AGENTS.md`，消除自匹配 | PASS |
| `defect-triage` / `mock-debug` / `ui-realign` | 删除规则正文复述，改指针到 `.agents/rules/` | PASS |
| `maestro-flow:20` | 草稿来源改为 Studio/`maestro record`/手点 + `inspect_screen`；MCP `run` 只执行 | PASS |
| 模板三个填好例子 | 编号具体化为 `PLAN-001` / `SPEC-001` | PASS |
| `00-索引` | 章节项数改为十九 / 十八 / 十七 | PASS |
| `00-索引` 4.7 声明 | 基线、黄金路径两条补 `4.7` 来源 | PASS |
| `工作台验收:26` | 「（本清单）」→「（附录 C 验收口径）」 | PASS |
| `阶段0-1:34` | 改为「细节见工作台验收清单，本文件只做承接，不重复判定」 | PASS |
| `接入指南:116` | 首次 `codegraph init`、重建 `codegraph index` | PASS |
| `tools/vision-image:3-4` | 旧 `.omp/scripts/` 注释改为 `mobile-workbench/tools/`；`vision-image.swift` 无对应旧路径注释 | PASS |
| 登录证据 `report.md` | 移到 `evidence/2026-11-29-登录集成/report.md`（`git mv`） | PASS |
| 登录 `design.md:59` | 缩进段落改为列表项，解除误渲染 | PASS |
| `BE-001` 契约 | 补「与服务端 BE-001 同名不同文」 | PASS |
| `logout` / `signOut()` | 全仓检索无 `logout`；文档统一使用 `signOut()` | PASS |
| 登录 plan 纯阅读/记录步骤 | 改为可判定命令 + Expected（生成日志、空输入分支、接口签名、脱敏） | PASS |

## 4. 运行时验收（引用控制会话证据）

| 环境 | 步骤 | 预期 | 实际 | 证据 | 结论 |
|---|---|---|---|---|---|
| iPhone Duo / iOS 27.2 | `build_run_sim`（`codes/ExampleApp`，scheme `ExampleApp`） | 构建成功、App 启动、无崩溃 | `status: SUCCEEDED`，`bundleId: com.example.app`，`processId: 38243`，`warnings: []`，`errors: []` | `runtime-evidence.md`「构建运行」；构建/运行日志路径见该文件 | PASS |
| 同上 | 启动后取无障碍树 | 登录页元素可见 | `NavigationBar 示例登录`、`TextField login.account`、`TextField login.code`、`Button login.submit` | `runtime-evidence.md`「运行时验收」第 1 条 | PASS |
| 同上 | 空表单点登录 | 显示「请输入账号」 | `StaticText 请输入账号` 出现，`login.submit` 下移 | 同上第 2 条 | PASS |
| 同上 | 填 `demo` / `1234` 登录 | 进入首页，三入口卡可见 | `NavigationBar 首页`、`Button 退出登录`、舒缓 / 聊聊自己 / 帮我应对三卡可见 | 同上第 3 条 | PASS |
| 同上 | 点「舒缓」卡 | 进入目标页 | `Button BackButton`、占位文案、`Button 返回` | 同上第 4 条 | PASS |
| 同上 | 截图存档 | 首页与目标页截图可查 | `.superpowers/sdd/2026-11-29-通用工作台/home-target.png`（本地证据，不入仓） | 同上第 5 条 | PASS |

**分层边界**：运行时类条款 4/5/6/7 的验收对象是**接入客户端仓之后的仓库**。本模板自身只验证到示例工程 `codes/ExampleApp`，不假装通过接入仓的运行时验收。

## 5. 冷启动测试

| 环境 | 步骤 | 预期 | 实际 | 证据 | 结论 |
|---|---|---|---|---|---|
| 新子代理会话 | 只读 `mobile-workbench/`，完成一处文档一致性修复 | 提问 0 次完成改动 | 0 次提问；修复 `执行账本.md` 标题条数；提交 `62301e9` | `.superpowers/sdd/2026-11-29-通用工作台/task-10-coldstart-report.md` | PASS |

## 6. 结论

模板资产、软链、单一真源、脱敏、示例工程构建运行与无障碍树、冷启动测试均通过；8 组遗留 minor 全部落盘修正。运行时条款按「接入后仓库」口径记录，模板自身不冒充通过。
