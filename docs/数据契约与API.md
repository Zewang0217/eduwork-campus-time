# 数据契约与 API

本页是给两类人看的：**接别的学校的人**（看数据契约）和**写技能/调工具的人**（看工具表）。

## 1. 校历数据集（`schemaVersion: 2`）

文件：`packages/ecnu-calendar/data/2026-2027.json`

```jsonc
{
  "schemaVersion": 2,
  "academicYear": "2026-2027",
  "revision": 2026102801,              // 可选，正整数；用于版本保护
  "source": {
    "publisher": "华东师范大学本科生院",
    "publishedAt": "2026-06-24",
    "url": "https://bksy.ecnu.edu.cn/...",          // 通知页
    "documentURL": "https://bksy.ecnu.edu.cn/...pdf",// 原件
    "documentSHA256": "fd361a4a..."                  // 原件指纹，可核对
  },
  "coverage": "…这段数据覆盖什么、不覆盖什么…",
  "weekNumbering": "…周次怎么算…",
  "terms": [
    {
      "id": "2026-autumn",
      "name": "秋季学期",
      "firstDay": "2026-09-14",        // 必须是周一
      "lastDay": "2027-01-17",
      "weekCount": 18,
      "shortTerm": false,              // 可选；暑期短学期用安静色调带
      "phases": [
        { "kind": "teaching",   "name": "教学",     "firstDay": "2026-09-14", "lastDay": "2027-01-01", "weeks": [1, 16] },
        { "kind": "examination","name": "期末考试", "firstDay": "2027-01-04", "lastDay": "2027-01-15", "weeks": [17, 18] }
      ]
    }
  ],
  "breaks": [ { "name": "寒假", "firstDay": "2027-01-18", "lastDay": "2027-02-20" } ],
  "events": [
    { "uid": "sports-meet-2026", "title": "校运动会", "date": "2026-10-27", "lastDay": "2026-10-28", "note": "停课" },
    { "uid": "new-year-2027", "title": "元旦", "date": "2027-01-01", "note": "放假安排以学校通知为准" }
  ]
}
```

### 校验规则（不满足就在加载时失败，不静默降级）

| 规则 | 原因 |
|---|---|
| `schemaVersion === 2` | 版本不符不猜兼容 |
| `academicYear` 非空字符串 | 用于来源标签与选择器 |
| `revision` 若存在必须是正整数 | 版本保护的前提 |
| 学期与假期**拼满一年且互不重叠** | 否则同一天会有两套背景 |
| 学期 `id` 唯一、`name` 非空 | 面板与工具都靠 id 定位 |
| 学期 `firstDay` 必须是**周一** | 周号要能对上可显示的周行 |
| `weekCount` = 覆盖天数 ÷ 7 向上取整 | 防止手写周数与日期矛盾 |
| 阶段 `kind` ∈ {`teaching`, `examination`} | 未知类型会让色带语义失效 |
| `events` 日期合法、`uid` 唯一 | 事件身份与去重 |

### 周次语义

- 第 n 周 = `firstDay + (n-1)*7` 起的 7 天；学期最后一周可被 `lastDay` 截短。
- 节假日**不改变**周号；官方未标明周次的期间不推断。
- 暑期短学期独立编号第 1–4 周，不与长学期混算。

### 注解契约（载体层 ← 语义层）

`resolve(from, to, { group?, includeOriginalSpan? })` 返回 `{ weeks, spans }`：

- `group: "academic-calendar"` 只取当前选中的校历提供方。
- `includeOriginalSpan: true` 时，`spans[].firstDay/lastDay` 使用校历公示的原始日期，供月视图色带与学年总览显示；被查询范围裁剪时，用可选的 `originalFirstDay` / `originalLastDay` 保留真实端点。
- 默认（`false`）按整周归类，供教学周查询与周视图副标题使用。
- 提供方超时（3 秒）或返回格式不符时，该次回答被丢弃，不影响其他提供方与日程读取。

## 2. 课表快照（`schemaVersion: 1`）

```jsonc
{
  "schemaVersion": 1,
  "term": "2026-autumn",
  "timeZone": "Asia/Shanghai",
  "courses": [
    {
      "teachingClassCode": "MATH101-01",
      "title": "高等数学",
      "meetings": [
        { "id": "m-20261012-1",        // 可选：学校给的稳定单次课编号
          "start": "2026-10-12T08:00", // 该时区的本地时间
          "end":   "2026-10-12T09:35",
          "teacher": "张老师", "campus": "闵行", "room": "教学楼101" }
      ]
    }
  ]
}
```

### 校验规则

| 规则 | 说明 |
|---|---|
| `start`/`end` 形如 `YYYY-MM-DDTHH:mm` 且为真实时刻 | 拒绝非法本地时间 |
| `end > start` | — |
| `timeZone` 必须是有效 IANA 时区 | 跨时区导出不串 |
| `teachingClassCode` 在同一快照内唯一 | 教学班是课程分组键 |
| 单次课身份不重复（`id` 或起止时间） | 防止同一节课写两遍 |
| 课程 ≤ 200、单课次 ≤ 2000 | 上限保护 |

### 快照语义

- 每次提交必须包含**该机构 + 账号 + 学期当前有效的全部课程**；空列表 = 明确清空。
- 校验失败**不替换**旧数据。
- 事件携带 `extensions['eduwork.academic']`：机构、学期、教学班、时区、可选单次课编号。

## 3. 订阅格式（两种）

| 格式 | 响应 | 用途 |
|---|---|---|
| `academic-calendar` | 完整校历 JSON（同第 1 节） | 学校每学期推一份新校历 |
| `academic-timetable` | `{ "institution": "…", "dataset": { …课表快照… } }` | 学校或第三方推课表 |

另有标准 ICS：`calendar_subscribe({ url, format: "ics" })`。
账号身份从 Host 当前身份取得，**响应不能提供或更换账号**。

## 4. Agent 工具（19 个）

### 教育组（3）

| 工具 | 类型 | 关键参数 | 用途 |
|---|---|---|---|
| `academic_calendar_query` | 读 | `id?`、`from`(YYYY-MM-DD)、`to?`（含当天，最多 366 天） | 查学期、教学周、单双周、考试与假期 |
| `academic_courses` | 读 | `institution?`、`account?`、`term?` | 读教学班与完整课次列表 |
| `academic_import_timetable` | 写 | `institution`、`account`、`data`（JSON 字符串，见第 2 节） | 导入已核对的完整课表快照 |

`academic_import_timetable` 的权限行为：无关联会话直接拒绝；非"完全放行"权限时先询问，理由为"导入完整课表快照，替换该学校、账号和学期的课程安排；个人内容保留"。

### 日历组（11）

| 工具 | 类型 | 用途 |
|---|---|---|
| `calendar_list_events` | 读 | 按日期读日程，返回来源与身份（后续操作要用） |
| `calendar_create_event` / `calendar_update_event` | 写 | 新建 / 修改整条日程及备注 |
| `calendar_delete_event` | 写 | 删除整条日程 |
| `calendar_occurrence` | 写 | 对**某一次**改期、撤销、取消、恢复 |
| `calendar_notes` | 读 | 读笔记，也可查已失联但保留的笔记 |
| `calendar_put_note` / `calendar_remove_note` | 写 | 保存 / 清空整条或某一次的私人笔记 |
| `calendar_read_personal` / `calendar_personal_settings` | 读 / 写 | 读个人设置；按字段修改或恢复默认 |
| `calendar_import_source` | 写 | 用稳定编号按来源批量导入或更新 |

约定：操作导入日程时必须沿用读取结果里的 `source` 与 `uid`；针对"某一次"的设置要使用 `originalStart`（不能用改期后的时间）。

### 订阅组（5）

| 工具 | 类型 | 用途 |
|---|---|---|
| `calendar_subscriptions` | 读 | 列出订阅与状态 |
| `calendar_subscribe` | 写 | 新增订阅（url、format、label、间隔） |
| `calendar_update_subscription` | 写 | 改标签、间隔、暂停/恢复 |
| `calendar_unsubscribe` | 写 | 退订 |
| `calendar_refresh_subscriptions` | 写 | 立即刷新单条或全部 |

写操作统一走会话权限确认；无会话时拒绝并给出原因。

## 5. 服务接口（插件间，非 Agent 工具）

```js
// 机构 → 语义
const handle = await ctx.academicCalendar.registerDataset({ id, label, dataset, source })
handle.dispose()

// 语义 → 载体
ctx.calendar.registerAnnotations({ id, label, resolve(from, to) })  // 周次/阶段
ctx.calendar.registerSource({ id, label, ... })                     // 事项/课程事件

// 查询
ctx.academicCalendar.query({ id?, from, to? })
ctx.academicCalendar.courses({ institution?, account?, term? })
ctx.academicCalendar.importTimetable({ institution, account, dataset })
```

## 6. 会看到的错误

| 错误 | 含义 |
|---|---|
| `stale_revision` | 新数据版本低于已存版本，拒绝回退 |
| `revision_conflict` | 相同 revision 但内容变了，拒绝写入 |
| 校验异常（中文描述） | 数据集不合法，指出具体字段与原因 |
| 权限拒绝（`deny`） | 无关联会话，或用户拒绝了写操作 |
| 来源失败但保留旧数据 | 返回状态而非抛错，模型据此告知用户"旧数据仍在" |
