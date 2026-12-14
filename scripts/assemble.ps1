#requires -Version 7.0
<#
.SYNOPSIS
    把本仓的校园时间层（ECNU 校历插件 + course-prep 技能）接进一个 EduWork 检出。

.DESCRIPTION
    只做三件事，全部可逆：
      1. 复制 packages/ecnu-calendar 到 <RepoPath>/edition/plugins/ecnu-calendar（已存在则先备份）；
      2. 在 <RepoPath> 写出 calendar-assembly.json，内容为要追加到装配配置的 plugins / skills 片段；
      3. 打印下一步。
    不修改 distribution.json、不联网、不安装依赖、不执行构建。

.PARAMETER RepoPath
    上游 EduWork 或 EduWork-ECNU 检出的根目录。

.EXAMPLE
    pwsh ./scripts/assemble.ps1 -RepoPath ..\EduWork-ECNU
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$RepoPath
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

function Write-Step($text) { Write-Host "==> $text" -ForegroundColor Cyan }
function Write-Warn2($text) { Write-Host "    ! $text" -ForegroundColor Yellow }

# ---------- 1. 校验目标仓库 ----------
$repo = (Resolve-Path -LiteralPath $RepoPath).Path
$markers = @(
    (Join-Path $repo 'config/distributions/generic.json'),
    (Join-Path $repo 'edition/distribution.json')
)
$found = $markers | Where-Object { Test-Path -LiteralPath $_ }
if (-not $found) {
    throw "目标目录不像 EduWork 检出（找不到 config/distributions/generic.json 或 edition/distribution.json）：$repo"
}
Write-Step "目标仓库：$repo"
foreach ($m in $found) { Write-Host "    找到 $([System.IO.Path]::GetRelativePath($repo, $m))" }

# ---------- 2. 复制机构层插件 ----------
$source = Join-Path $here 'packages/ecnu-calendar'
if (-not (Test-Path -LiteralPath (Join-Path $source 'lib/index.js'))) {
    throw "本仓缺少 packages/ecnu-calendar/lib/index.js：$source"
}
$targetDir = Join-Path $repo 'edition/plugins/ecnu-calendar'
if (Test-Path -LiteralPath $targetDir) {
    $backup = "$targetDir.bak-$(Get-Date -Format 'yyyyMMddHHmmss')"
    Write-Step "目标已存在，备份到 $(Split-Path -Leaf $backup)"
    Copy-Item -LiteralPath $targetDir -Destination $backup -Recurse -Force
    Remove-Item -LiteralPath $targetDir -Recurse -Force
}
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $targetDir) | Out-Null
Copy-Item -LiteralPath $source -Destination $targetDir -Recurse -Force
Write-Step "已复制机构层插件 -> edition/plugins/ecnu-calendar"

# ---------- 3. 写出装配片段 ----------
$template = Get-Content -LiteralPath (Join-Path $here 'assembly/plugins.json') -Raw | ConvertFrom-Json
$skillSource = Join-Path $here 'skills/course-prep'

$payload = [ordered]@{
    '$comment' = '由 eduwork-campus-time/scripts/assemble.ps1 生成。把 plugins 与 skills 追加到你的开发装配配置；本文件不自动生效。'
    generatedAt = (Get-Date).ToString('s')
    source = 'eduwork-campus-time'
    plugins = $template.plugins
    skills = @($template.skills | ForEach-Object {
        if ($_.name -eq 'course-prep') {
            # 跨仓库引用技能目录：用绝对路径，避免相对路径在装配时解析失败
            [ordered]@{ name = 'course-prep'; source = $skillSource; defaultEnabled = $true }
        } else { $_ }
    })
}
$outFile = Join-Path $repo 'calendar-assembly.json'
$payload | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $outFile -Encoding utf8
Write-Step "已写出 $([System.IO.Path]::GetRelativePath($repo, $outFile))"

# ---------- 4. 下一步 ----------
Write-Host ''
Write-Step '下一步（需人工执行，脚本不做）'
Write-Host @"
    1) 打开你的开发装配配置（机构版走 edition/calendar/development.json 的路子），
       把 calendar-assembly.json 里的 plugins、skills 数组条目追加进去。
    2) 若要出现在默认发行里，还要把同样的条目并进相应的 distribution 配置——
       这会改变发行内容，建议按仓库既有流程走 PR 评审。
    3) 按仓库文档安装依赖并启动，打开「日历」面板，选择「ECNU 2026-2027 本科校历」。

    未验证范围：本脚本到「面板真的出现」这一段没有在干净机器上端到端跑过。
    跑通后请把命令、截图与结论补进 assembly/README.md 的状态表。
"@ -ForegroundColor Gray
