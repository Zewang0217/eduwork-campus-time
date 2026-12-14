# 截图索引与出处

> **2026-12-14 版本提醒**：`01`–`11` 拍摄于 2026-11-15 前，是旧界面；`12`–`16` 是 2026-11-16 新界面（FullCalendar、学年总览、教学班配色、详情内编辑）。作品说明与 PPT 已改用 `12`–`16`，旧图只作历史对照。

全部截图为真实运行界面，**课程、人名、地点均为合成数据**（示例校区 / 教学楼101 / 示例课程名），不含真实学生信息。
中英文文档共用同一批图片。

## 清单

| 文件 | 展示什么 | 出处 | 用在哪 |
|---|---|---|---|
| `01-calendar-timetable.png` | 机构版周视图：`2026-2027 秋季学期 · 第 7 周 · 单周`副标题；校历下拉；三项来源筛选（校历 / 课表订阅（合成）/ 个人日程）；全天事项"校运动会""校园主题活动日"画在日期表头；5 门课程块带教室与笔记；个人日程"验收"独立配色 | 上游 `ECNU/EduWork` `docs/images/calendar-phase2/` | 作品说明 3.1；PPT P3 |
| `02-exam-winter.png` | 月视图 2027-01：周次列`第 16 周 单双周`/`第 17 周 考试周`/`第 18 周 考试周`；顶部图例含秋季学期、期末考试、寒假三条阶段色带；元旦（1/1）与春节（2/6）为全天事项 | 同上 | 作品说明 4.4；PPT P8 |
| `03-summer-term.png` | 暑期短学期独立编号与安静色调带 | 同上 | 作品说明 4.4 |
| `04-moved-note.png` | 单次改期后私人笔记保留 | 同上 | 作品说明 3.4；PPT P4 |
| `05-native-dsh.png` | 在原生 DSH（非 EduWork 桌面）中同样可用 | 同上 | 架构说明 |
| `06-notification-target.png` | 提醒通知与点击定位 | 同上 | 作品说明 3.1；PPT P3 |
| `07-reminders-read.png` | 提醒记录页 | 同上 | 演示剧本兜底 |
| `08-public-week-view.png` | **公版**周视图（2026-10-05–11）：小时轴 06:00–23:00；课程块`数据结构 08:00–09:35 理科楼305`、`编译原理 10:00–11:35 理科楼401`；同一时段重叠的日程并排分列（周四 13:00 社团招新 / 14:00 学术讲座）；"假期（连休三天）""校运动会"画在日期表头 | 上游 `ECNU/EduWork` `docs/images/calendar-week.png` | PPT P3（通用能力）、P8 |
| `09-agent-permission.png` | 对话里说"下周一 10 月 12 日上午 10:00 加一条组会复盘"，模型先核对当前日期与星期，再调 `calendar_create_event`，底部**等待审批**：`允许一次` / `拒绝` | 上游 `ECNU/EduWork` `docs/images/calendar-agent.png` | 作品说明 3.2；PPT P4（权限闸门的关键证据） |
| `10-edition-workspace.png` | 机构版工作区：对话、资料与右侧成果预览 | 本仓 `docs/images/workspace.png` | PPT P1/P2（产品全景） |
| `11-edition-model-service.png` | 模型设置：华东师范大学 AI 服务已连接并显示学校模型目录 | 本仓 `docs/images/school-services.png` | PPT P1（说明运行在学校机构版里） |
| `12-month-overview.png` | 新界面月视图：左侧完整工作区、月/周/学年切换、`学年总览`入口；月历带周次列与考试/寒假色带；右侧当日安排与详情；教学班颜色跨视图一致 | 本仓 `EduWork-calendar-325/dist/dev-checks/calendar-325/timetable-prototype-light-month.png`（2026-11-16） | 作品说明 1；PPT P3/P9 |
| `13-week-overview.png` | 新界面周视图：第 16–18 周、考试周与寒假阶段色带；课程块带教室与颜色 | 同上 `calendar-week.png`（2026-11-15） | 作品说明 3.3；PPT P8 |
| `14-year-overview.png` | 学年总览：学期/考试/假期阶段卡，按阶段跳到对应月份 | 同上 `calendar-year.png`（2026-11-15） | 作品说明 3.1；PPT P8 |
| `15-detail-notes.png` | 详情侧栏：备注与私人笔记就地编辑，`只这一次 / 整条`；深色主题 | 同上 `timetable-prototype-dark-detail-notes.png`（2026-11-16） | 作品说明 3.1；PPT P4 |
| `16-detail-dialog.png` | 日程详情弹窗：改时间/地点、写笔记、更多设置 | 同上 `dialog-detail.png`（2026-11-15） | 作品说明 3.4；PPT P6 |

## 使用时注意

- `12`–`16` 是当前界面，优先使用；`01`–`11` 只作历史对照，不要再放进新 PPT。
- `08` 的课程名是**通用示例课程**（数据结构、编译原理），比机构版截图更适合讲通用能力；`12` 用来讲校历、来源、教学班配色与详情。
- 引用时保留"合成数据"说明，避免评委误认为真实学生数据。
- 不要把真实课表截图混进来；如需新增，先脱敏，并在本表补一行出处。

## 更新记录

- 2026-11-15：从上游 `docs/images/` 收集 `calendar-week.png`、`calendar-agent.png`，从机构仓 `docs/images/` 收集 `workspace.png`、`school-services.png`，按 `08`–`11` 编号入库。
- 2026-12-14：从 `EduWork-calendar-325/dist/dev-checks/calendar-325/` 收入 2026-11-15/16 新界面截图，按 `12`–`16` 编号；作品说明与 PPT 改用新图。
