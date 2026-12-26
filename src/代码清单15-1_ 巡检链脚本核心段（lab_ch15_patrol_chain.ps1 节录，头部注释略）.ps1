param(
    [string]$OutRoot = (Join-Path $PSScriptRoot 'patrol-out')
)
$ErrorActionPreference = 'Continue'
$agy = 'C:\Users\Administrator\AppData\Local\agy\bin\agy.exe'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$outDir = Join-Path $OutRoot $stamp
New-Item -ItemType Directory -Force $outDir | Out-Null

# 巡检清单：全部零额度族（第 12 章实证）
# changelog 输出长度不定 → 全件留痕，摘要只计行数
$checks = [ordered]@{
    'version'       = @('--version')
    'usage-text'    = @('usage')
    'usage-json'    = @('usage', '--json')   # 词面判定件：跑后核实形态
    'conversations' = @('conversations', 'list', '--limit', '5', '--sort', 'size')
    'models'        = @('models')
    'agents'        = @('agents')
    'changelog'     = @('changelog')
}

$summary = New-Object System.Collections.Generic.List[string]
$summary.Add("agy patrol run @ $stamp")
$summary.Add("agy path: $agy")

foreach ($name in $checks.Keys) {
    $argv = $checks[$name]
    $txt = Join-Path $outDir "$name.txt"
    $err = Join-Path $outDir "$name.err.txt"
    & $agy @argv 1> $txt 2> $err
    $code = $LASTEXITCODE
    $lines = (Get-Content $txt | Measure-Object -Line).Lines
    $summary.Add("[$name] exit=$code lines=$lines args=$($argv -join ' ')")
}

# 关键读数抽提：usage 百分比/窗口行 + conversations 尾行（对账会话库条数与盘占）
$usageText = Get-Content (Join-Path $outDir 'usage-text.txt')
$summary.Add('usage-verbatim: ' + (($usageText | Where-Object { $_ -match 'Limit|Remaining|%' }) -join ' | '))
$convTail = Get-Content (Join-Path $outDir 'conversations.txt') | Select-Object -Last 1
$summary.Add('conversations-tail: ' + $convTail)

$summary | Set-Content -Encoding utf8 (Join-Path $outDir 'summary.txt')
Write-Host "patrol done -> $outDir\summary.txt"