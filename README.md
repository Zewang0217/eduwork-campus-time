# 校园时间 · Campus Time for EduWork

**简体中文** | [English](README_EN.md)

> 公开仓库：<https://github.com/Zewang0217/eduwork-campus-time>
> 上游基座：<https://github.com/Zewang0217/EduWork/tree/fix/calendar-ui-325-fullcalendar>

给 EduWork 装上"校园时间"：把学校的官方校历、你的课表和你的个人日程放进同一个面板，并让 Agent 基于这份时间锚点替你提醒、调日程、在课前把该做的事做掉。

> 这不是又一张课表。课表只是数据入口；真正被解决的是"学校课表"和"我的日程"长期分居两地、每次安排都要两个屏幕对照的问题。

## 现在到哪了（诚实版）

| 层 | 能力 | 状态 |
|---|---|---|
| ① 一个面板 | 月/周/学年总览（FullCalendar）、教学班配色、详情内编辑备注/笔记、ICS 导入导出、多来源筛选、校历切换、上课提醒（桌面通知 + 点击定位） | **已实现**；初版已并入主线，界面迭代在 `fix/calendar-ui-325-fullcalendar` |
| ② 日程交给 Agent | 19 个 Agent 工具（日历 11 + 订阅 5 + 教育 3），写操作走权限确认 | **已实现**，已并入主线 |
| ③ 课表驱动任务 | 每节高数课头天晚上生成下一章预习材料、英语课前查单词 | **提示词即可实现**（自动化任务 + 本仓技能）；演示前需自测 |
| ④ 课程与材料绑定 | "这门课要带计算器" 记在那一次课上，课前提醒带出 | **部分实现**（笔记 + 提醒可用；材料摘要推送待补） |
| ⑤ 课后沉淀 | 录音 → 转写 → 课后课程笔记；按进度规划学习安排并导入日程 | **路线图**（零件有，链路未实现） |

> **界面版本说明**：`6101c32` 是上游已合并的初版。2026-11-15/16 的 FullCalendar 重做、学年总览、教学班配色、详情内编辑与主题适配在 `Zewang0217/EduWork` 的 `fix/calendar-ui-325-fullcalendar` 分支（已包含 `2d2bde5`，最新 `c1455ea`）。复现最新界面需 checkout 该分支，不能用 `6101c32` 代替。

## 本仓与上游的分工

这个作品 = **上游 EduWork 的日历/订阅/教育校历能力（已合并 PR #248）** + **本仓的学校数据层、装配、技能与文档**。

- 上游（`ECNU/EduWork`，pin 到 `6101c32`；最新界面在 `fix/calendar-ui-325-fullcalendar`）：日历插件、订阅插件、教育校历包、两个技能。
- 本仓：ECNU 官方校历数据与机构插件、**把它们真正装进一个可运行产品的装配脚本**、`course-prep` 技能、参赛文档与材料。
- 为什么要这个仓：上游把代码合进来了，但两份发行配置（`config/distributions/generic.json`、`edition/distribution.json`）**都没有挂载**这三个插件——直接装 EduWork 是看不到日历面板的。本仓补的就是"从合入到能跑"这一段。

详见 [docs/贡献范围.md](docs/贡献范围.md)。

## 快速开始

前置：Windows 10/11 或 macOS，Node.js ≥ 22，pnpm；一块能登录模型服务的配置。

```powershell
# 1. 取基座（放在与本仓同级目录）；最新界面在 Zewang0217/EduWork 的 fix 分支
git clone https://github.com/Zewang0217/EduWork.git EduWork
cd EduWork; git checkout fix/calendar-ui-325-fullcalendar; pnpm install
# 只看 6101c32 初版：git clone https://github.com/ECNU/EduWork.git && git checkout 6101c32

# 2. 把本仓的学校层与装配片段接进去
pwsh <本仓>/scripts/assemble.ps1 -CorePath ..\EduWork

# 3. 按脚本提示启动
```

脚本做三件事：把 `packages/ecnu-calendar` 复制进上游 `edition/plugins/`、把插件与技能登记进本地装配文件、打印启动命令。
**未在干净机器上端到端验证过**（见[状态与未验证范围](#状态与未验证范围)），演示前必须自己跑一遍。

## 仓库结构

```
docs/                  作品说明、架构、数据契约与 API、边界、演示剧本、贡献范围
packages/ecnu-calendar/  ECNU 2026–2027 校历数据与机构插件（本仓主体代码）
skills/course-prep/     课前准备技能：读下一节课 → 生成预习材料 → 课前推送
assembly/               插件与技能的装配片段
scripts/assemble.ps1    一条命令把本仓接进上游基座
references/             校历数据说明与官方来源
tests/                  数据集与集成测试（需要上游 checkpoint，见文件头注释）
materials/              参赛材料：说明文档素材、PPT 大纲、视频分镜、提交清单
screenshots/            界面截图
```

## 文档索引

| 文档 | 用途 |
|---|---|
| [作品说明](docs/作品说明.md) | 参赛主文档：用途、功能、技术方案、API、部署 |
| [架构](docs/架构.md) | 三层边界与为什么这么切 |
| [数据契约与 API](docs/数据契约与API.md) | 校历 schema、课表 schema、19 个工具 |
| [边界与不做](docs/边界与不做.md) | 不推断调休、不猜测调课等硬规则 |
| [演示剧本](docs/演示剧本.md) | 视频分镜与现场走查 |
| [贡献范围](docs/贡献范围.md) | 哪些是本作品、哪些是上游基座 |

## 状态与未验证范围

- **已验证**：上游 PR #248 已合入 `ECNU/EduWork` 主线（commit `6101c32`，2026-11-15）；机构层 `edition/plugins/ecnu-calendar` 已合入 `ECNU/EduWork-ECNU` 主线；校历数据集有来源 PDF 与 SHA-256 留证。
- **未验证**：本仓装配脚本在干净机器上的端到端运行；第 ③ 层联动任务的完整演示链路；macOS 下装配。
- **不在本仓范围**：教务系统自动取数（byyt 抓取）。公开版本只提供"文档导入 + 订阅格式"两条通路，取数适配器由各校自行接入。

## 许可

本仓原创贡献按 [木兰宽松许可证第 2 版](LICENSE) 提交；历史 MIT 部分保留原授权，见 [LICENSING.md](LICENSING.md)。上游 EduWork 代码按其自身许可使用，不复制进本仓。
