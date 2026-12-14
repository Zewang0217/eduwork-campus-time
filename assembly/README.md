# 装配说明

上游已经把代码合进 `ECNU/EduWork` 主线（commit `6101c32`），但**两份发行配置都没有挂载**这三个插件：

- `config/distributions/generic.json`（公版）的 `plugins` / `skills` 里没有任何 calendar 条目；
- `edition/distribution.json`（机构版）里只有校历**资源文件**（`calendar/guide.md`、`calendar/2026-2027.json`），没有插件与技能。

所以直接装 EduWork 是看不到日历面板的。本目录补的就是这一段：把插件与技能登记进去。

## 两条装配路线

### 路线 A：装在机构版上（推荐，和你现在验收的环境一致）

目标仓库：`ECNU/EduWork-ECNU`（或你自己的 fork）。

```powershell
pwsh ./scripts/assemble.ps1 -RepoPath ..\EduWork-ECNU
```

脚本会：
1. 把本仓 `packages/ecnu-calendar` 复制到 `<RepoPath>/edition/plugins/ecnu-calendar`（已存在则先备份）；
2. 在 `<RepoPath>/calendar-assembly.json` 写出要追加的 `plugins` / `skills` 片段（内容来自本目录 `plugins.json`，`course-prep` 的 source 改成复制后的绝对相对路径）；
3. 打印下一步：把片段并入你的开发装配配置，然后按仓库文档构建/启动。

**它不会做**：改你的 `distribution.json`、跑构建、装依赖、联网。这三件事按仓库既有流程做。

### 路线 B：装在公版上（最小验证）

目标仓库：`ECNU/EduWork`（pin `6101c32`），把 `packages/ecnu-calendar` 放到 `edition/plugins/ecnu-calendar` 后，用同样的 `plugins.json` 片段登记四个插件。差别只在 `root` 取值：一边是 `core`，机构层那一条按公版的根目录规则调整。

## 状态

| 项 | 状态 |
|---|---|
| 片段内容（插件名、源码路径、技能路径） | **已核对**：与上游 `package.json` 的 `name` 和 `skills/` 目录一致 |
| 脚本的文件操作 | **已核对**：只做复制与写出，不删不改已有配置 |
| 端到端跑通（装配 → 构建 → 面板出现） | **未验证**，演示前必须自己跑一遍并记录结果 |

跑通后请把结果补进本表，并把命令与截图放进 `screenshots/`。

## 为什么不用 npm 装配

三个包目前都是 `private` + `-dev` 版本，未发布到 npm。到 npm 发布与版本锁定由上游维护者负责；发布后这里应改成"装包 + 登记"，不再复制源码。
