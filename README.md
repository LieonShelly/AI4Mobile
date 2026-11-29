# AI4Mobile

面向移动端团队的 **AI 开发方法论 + 可克隆工作台模板**。理论是教材，工作台是可直接复制使用的活模板，示例工程演示从契约到验收的完整产物链。

> 解决的问题：大家都在用 AI 写移动端代码，但工具、上下文、验收口径不统一。本仓把「怎么让 AI 稳定干活」写成可执行的约束、规则、技能、模板与检查清单，而不是一篇篇心得。

## 仓库内容

```text
.
├── AGENTS.md                  # 仓库级约束（语言、定位、检索、脱敏、编号）
├── theories/                  # 教材：七章正文 + 索引 + 附录 A/B
│   ├── 00-索引.md
│   ├── 01-总览.md … 07-委派与并行.md
│   ├── A-工具映射表.md
│   └── B-规则文件模板-代码检索.md
└── mobile-workbench/          # 模板工作台：整体复制即为你的工作台根
    ├── AGENTS.md              # 唯一约束真源（CLAUDE.md 为其软链）
    ├── .agents/rules/         # 9 条五段式专题规则
    ├── .agents/skills/        # 4 个四段式操作技能
    ├── .mcp.json              # 六件套 MCP 注册
    ├── docs/templates/        # 14 份产物模板
    ├── docs/checklists/       # 6 份阶段门检查清单
    ├── docs/contracts/        # 跨端契约（示例：登录接口契约）
    ├── tools/                 # agent-sync（软链同步）、vision-image（本机 OCR）
    ├── 接入指南.md            # 五步接入 + 客户端仓接入
    └── codes/                 # 目标工程区：接入的客户端仓放这里
        └── ExampleApp/        # 示例实例：SwiftUI 登录 + 首页
```

## 快速开始

```mermaid
flowchart LR
    A[读教材 theories/] --> B[复制 mobile-workbench/]
    B --> C[按 接入指南.md 五步接入]
    C --> D[放客户端仓到 codes/]
    D --> E[建索引 → 定契约 → Feature 链]
    E --> F[按检查清单逐门验收]
```

1. **先读方法论**：从 [`theories/00-索引.md`](theories/00-索引.md) 开始，至少读 01（总览）、02（工作台搭建）、05（设计与实现）。
2. **复制工作台**：把 `mobile-workbench/` 整体复制到你的仓库或独立目录，它随即成为你的工作台根；`AGENTS.md` 是唯一约束实体。
3. **接入客户端仓**：按 [`mobile-workbench/接入指南.md`](mobile-workbench/接入指南.md) 完成五步——填构建命令、注册 MCP、落第一条规则、跑冷启动测试；客户端仓克隆到 `codes/<CLIENT_REPO>`。
4. **按检查清单干活**：规格、计划、执行、证据、调试、验收各阶段都有对应门，全在 `mobile-workbench/docs/checklists/`。

**接入完成的判定**：新会话只读工作台、不提问，就能开始一处小改动。这是模板的验收标准，也是每次复制后的自检。

## 工作台里有什么

| 资产 | 内容 | 用法 |
|---|---|---|
| 规则（9） | 代码检索、上下文预算、长任务后台化、图像识别、UI 调试、缺陷与回归、委派与并行、存量改造约束、脱敏 | 命中即读，五段式可判定 |
| 技能（4） | `mock-debug`、`maestro-flow`、`ui-realign`、`defect-triage` | 操作手册，技能命中先加载 |
| 模板（14） | 任务上下文包、交接单、Feature 卡、PRD、澄清决策表、Spec、计划格式、影响面矩阵、证据 report、缺陷包、fix、执行账本、派单模板、基线记录 | 直接复制填字段 |
| 清单（6） | 阶段 0–1、2–5、6、7 四套门 + 工作台验收 | 阶段门逐项勾选 |
| 契约 | `docs/contracts/`，示例为登录接口契约（标注「示例契约，非真实接口」） | 跨端对齐唯一权威 |
| 能力注册 | `.mcp.json`：codegraph、mobilebuildmcp、mobile-mcp、maestro、figma、playwright | 未挂载能力须注明「降级」 |

**单一真源**：`CLAUDE.md -> AGENTS.md`、`.claude -> .agents`，全部是软链；只改实体。`tools/agent-sync check` 可体检软链与复制件。

## 示例工程 ExampleApp

`mobile-workbench/codes/ExampleApp` 是一个小型 SwiftUI App（iOS 18+，XcodeGen 生成工程），演示两个 Feature 的完整链路：

- **登录**：契约（BE-001）→ AuthService（Mock）→ SessionService（`@Observable`）→ RootView 登录态分流；产物含 Feature 卡、PRD、Spec、计划、证据报告。
- **首页**：三入口卡（舒缓 / 聊聊自己 / 帮我应对）→ 目标页；附 Maestro 冒烟流程（`smoke` 标签，断言只写用户可见结果）。

```bash
cd mobile-workbench/codes/ExampleApp
xcodegen generate        # 生成 ExampleApp.xcodeproj（不入库）
```

示例产物统一标注「示例格式演示，脱敏提炼自真实历史，非真实取证记录」；不伪造数字与证据。

## 教材目录

| 章 | 主题 |
|---|---|
| [01 总览](theories/01-总览.md) | 四个不统一、四层结构、八阶段 SOP、能力与工具 |
| [02 工作台搭建](theories/02-工作台搭建.md) | 仓库拓扑、四类资产、约束真源、规则、MCP、技能、接入五步 |
| [03 上下文工程](theories/03-上下文工程.md) | 上下文三层、任务包、会话衰减与压缩、交接单 |
| [04 存量工程](theories/04-存量工程.md) | 阶段 0/1 门、项目地图、影响面四层、测试基线、七条约束 |
| [05 设计与实现](theories/05-设计与实现.md) | Feature 卡、Spec 驱动主流程、计划格式、Loop、证据留存、界面还原 |
| [06 调试与验收](theories/06-调试与验收.md) | 缺陷复现、修复证明、流程固化、执行留档 |
| [07 委派与并行](theories/07-委派与并行.md) | 两类并行、worktree、派单契约、模型分档、审查闭环、账本 |
| [A 工具映射表](theories/A-工具映射表.md) | 能力 → 首选工具（实名只在此处） |
| [B 规则文件模板](theories/B-规则文件模板-代码检索.md) | 代码检索规则的现成模板 |

## 编写约定

- **中文优先**：正文、标题、表格、提交信息用中文；专有名词、API、路径、命令保留英文。
- **编号**：`SPEC-<NNN>`、`PLAN-<NNN>`、`HANDOFF-<名>`；规则与技能以文件名编号；契约为 `BE-<NNN>`；编号不复用。
- **规则五段式**：目标 / 必须 / 禁止 / 例外 / 失败处理；**技能四段式**：前置 / 步骤 / 失败分支 / 边界。
- **脱敏红线**：品牌名 → `<APP_NAME>`；密钥 / Token → `<API_KEY>`；内网地址 → `<HOST>`；截图不引真图，报告只写占位文件名。真实仓库名只允许出现在「素材源」注记。
- **生成物不入库**：`.codegraph/`、DerivedData、`*.xcodeproj`、构建与覆盖率产物、临时日志。

## 维护

```bash
bash mobile-workbench/tools/agent-sync check   # 软链与单一真源体检
python3 -m json.tool mobile-workbench/.mcp.json   # MCP 配置合法性
```

改约束只改 `AGENTS.md` 或 `.agents/` 实体，不另写副本；新增规则先问「这是不是最近两周重复踩的同一个坑」，一次只收一条。
