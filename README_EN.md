# Campus Time for EduWork

[简体中文](README.md) | **English**

> Public repository: <https://github.com/Zewang0217/eduwork-campus-time>
> Upstream base: <https://github.com/Zewang0217/EduWork/tree/fix/calendar-ui-325-fullcalendar>

Gives EduWork a "campus time" layer: the school's official academic calendar, your class timetable and your personal schedule in one panel — and an Agent that can act on it: remind you before class, adjust your schedule, and prepare what each class needs before you get there.

> This is not another timetable viewer. The timetable is only the data entry; the real problem is that the school timetable and your own calendar live in two places, and every plan requires comparing two screens.

## Status (honest)

| Layer | Capability | Status |
|---|---|---|
| ① One panel | Month/week/year overview (FullCalendar), teaching-class colors, inline remark/note editing, ICS import/export, multi-source filter, calendar switcher, class reminders with desktop notification and click-to-locate | **Implemented**; first version merged upstream, UI iteration on `fix/calendar-ui-325-fullcalendar` |
| ② Agent manages the schedule | 19 agent tools (11 calendar, 5 subscription, 3 academic) with permission gates on writes | **Implemented**, merged upstream |
| ③ Timetable-driven tasks | Nightly preview material before each calculus class; vocabulary list before each English class | **Prompt-only** (scheduled task + the bundled skill); needs self-testing before demo |
| ④ Course/material binding | "Bring a calculator to this class" noted on that occurrence, surfaced in the reminder | **Partial** |
| ⑤ After class | Recording → transcript → course notes; study plan generated from progress and imported into the calendar | **Roadmap** |

## Split with upstream

This work = **upstream EduWork calendar / subscriptions / academic-calendar capability (merged as PR #248)** + **this repository's school data layer, assembly, skill and documentation**.

Why a separate repository: upstream merged the code, but neither distribution config mounts these three plugins — a stock EduWork install shows no calendar panel. This repository closes the gap from "merged" to "runnable".

## Quick start

```powershell
git clone https://github.com/Zewang0217/EduWork.git EduWork
cd EduWork; git checkout fix/calendar-ui-325-fullcalendar; pnpm install
# first version only: git clone https://github.com/ECNU/EduWork.git && git checkout 6101c32
pwsh <this-repo>/scripts/assemble.ps1 -CorePath ..\EduWork
```

Not yet verified end to end on a clean machine; run it yourself before any demo.

## Documentation

[作品说明 (Chinese)](docs/作品说明.md) · [Architecture](docs/架构.md) · [Data contract and API](docs/数据契约与API.md) · [Boundaries](docs/边界与不做.md) · [Demo script](docs/演示剧本.md) · [Contribution scope](docs/贡献范围.md)

## License

New contributions under Mulan PSL v2 ([LICENSE](LICENSE)); historical MIT portions keep their license ([LICENSING.md](LICENSING.md)). Upstream EduWork code is referenced, not copied.
