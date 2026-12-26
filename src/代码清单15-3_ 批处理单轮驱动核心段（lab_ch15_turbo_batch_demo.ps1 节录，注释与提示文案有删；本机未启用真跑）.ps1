if (-not (Test-Path (Join-Path $RepoRoot '.git'))) { exit 2 }   # 副本根缺 .git 即中止
if (-not (Test-Path $PromptFile)) { exit 2 }                     # 提示词件缺失即中止

& $agy usage 1> (Join-Path $outDir 'usage-pre.txt') 2> $null     # 跑前额度读数（零额度族）

$prompt = Get-Content $PromptFile -Raw -Encoding utf8
$sw = [System.Diagnostics.Stopwatch]::StartNew()
Push-Location $RepoRoot
& $agy -p $prompt --dangerously-skip-permissions --print-timeout "$($TimeoutSec)s" `
    1> (Join-Path $outDir 'stdout.txt') 2> (Join-Path $outDir 'stderr.txt')
$exit = $LASTEXITCODE
Pop-Location
$sw.Stop()

$outBytes = (Get-Item (Join-Path $outDir 'stdout.txt')).Length
$errBytes = (Get-Item (Join-Path $outDir 'stderr.txt')).Length
$interceptSuspect = ($outBytes -eq 0 -and $errBytes -gt 0)       # 被拦形态嫌疑（第 12 章口径）

& $agy usage 1> (Join-Path $outDir 'usage-post.txt') 2> $null    # 跑后额度读数
& $agy conversations list --limit 3 1> (Join-Path $outDir 'conversations-post.txt') 2> $null