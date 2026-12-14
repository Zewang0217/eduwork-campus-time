# 测试

## 现有测试

`calendar-pilot.test.mjs` 覆盖：

1. **数据集逐字段核对**：18 条全校事项、学期与阶段边界、短学期独立编号。
2. **校验器反例**：首日非周一、周号与日期不符、假期重叠、非法日期都应报错。
3. **注解投影**：周次、单周/双周、考试周、假期与短学期的区间与色调。
4. **事件投影**：全校事项成为普通全天日程，来源唯一，日期范围正确。

## 运行前提（重要）

该测试是**集成测试**，需要两样东西：

```powershell
$env:EDUWORK_CORE_ROOT = '<上游 EduWork 检出>'
$env:EDUWORK_TEST_RUNTIME = '<该检出构建产物中的 product/d>'
node --test tests/calendar-pilot.test.mjs
```

- 测试文件从 `EDUWORK_CORE_ROOT` 解析核心脚本，从 `EDUWORK_TEST_RUNTIME` 解析运行时依赖。
- 公共教育插件不在所选核心/运行时时，教育集成用例会**被跳过**（不是失败）。
- 本仓未附带运行时；请先把上游检出准备好。

## 状态

- 该文件是从机构仓 `edition/test/calendar-pilot.test.mjs` 复制而来，**尚未在本仓独立运行验证**。
- 跑通后请把命令、环境与结果补到本文件，并在 README 的"状态与未验证范围"里更新。
