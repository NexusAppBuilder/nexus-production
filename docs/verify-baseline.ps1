# verify-baseline.ps1 — compare committed Rev B against Rev A without the UTF-16 problem
# Usage:  powershell -ExecutionPolicy Bypass -File .\docs\verify-baseline.ps1
# Read-only. Writes nothing into the repository. Safe to run repeatedly.

$ErrorActionPreference = 'Stop'
$root = (git rev-parse --show-toplevel).Trim()
Set-Location $root

$revB = Join-Path $env:TEMP 'revB-utf8.md'
$revA = Join-Path $root 'NEXUS-BASELINE-v2.0-RevA.md'

if (-not (Test-Path $revA)) { throw "RevA file not found at $revA" }

# PowerShell's '>' writes UTF-16, which makes git treat the file as binary.
# Re-extract as UTF-8 without BOM instead.
$text = git show 'HEAD:NEXUS-BASELINE-v2.0.md'
[IO.File]::WriteAllText($revB, ($text -join "`r`n"), (New-Object System.Text.UTF8Encoding($false)))

Write-Host "`n=== sizes (bytes) ===" -ForegroundColor Cyan
Get-Item $revB, $revA | Select-Object Name, Length | Format-Table -AutoSize

Write-Host "=== line counts ===" -ForegroundColor Cyan
foreach ($f in @($revB, $revA)) {
    "{0,-28} {1,6}" -f (Split-Path $f -Leaf), (Get-Content $f).Count
}

Write-Host "`n=== diff stat ===" -ForegroundColor Cyan
git --no-pager diff --no-index --stat $revB $revA

Write-Host "`n=== Rev B headings (first 45) ===" -ForegroundColor Cyan
git show 'HEAD:NEXUS-BASELINE-v2.0.md' |
    Select-String -Pattern '^#{1,2} ' |
    ForEach-Object { $_.Line } | Select-Object -First 45

Write-Host "`n=== Rev A headings (first 45) ===" -ForegroundColor Cyan
Select-String -Path $revA -Pattern '^#{1,2} ' |
    ForEach-Object { $_.Line } | Select-Object -First 45

Write-Host "`n=== BLOCKING MARKERS in Rev B ===" -ForegroundColor Yellow
$pattern = 'users\.phone|phone column|/auth/otp|SMS provider|HMAC\(account_id|FROZEN|recorded test|test sheet|T-0[1-9]|T-1[0-9]'
$hits = git show 'HEAD:NEXUS-BASELINE-v2.0.md' | Select-String -Pattern $pattern
if ($hits) {
    $hits | ForEach-Object { "L{0}: {1}" -f $_.LineNumber, $_.Line.Trim() } | Select-Object -First 30
} else {
    "none"
}

Write-Host "`n=== STATE WORD FREQUENCY ===" -ForegroundColor Cyan
foreach ($w in @('APPROVED','PROPOSED','PENDING','OPEN','\[GAP\]','\[H\]','FROZEN','DRAFT')) {
    $n = (git show 'HEAD:NEXUS-BASELINE-v2.0.md' | Select-String -Pattern $w -AllMatches).Count
    "{0,-12} {1,4}" -f $w, $n
}

Write-Host "`n=== VERDICT RULE ===" -ForegroundColor Green
Write-Host "If BLOCKING MARKERS contains any of: users.phone / phone column / /auth/otp / SMS provider / HMAC(account_id  -> Path B (Rev B is a regression)"
Write-Host "If BLOCKING MARKERS is 'none' but FROZEN appears without a signed section 15                                   -> Path B"
Write-Host "If BLOCKING MARKERS is 'none' and Rev B's headings are a superset of Rev A's                                   -> Path A (Rev B becomes Rev C)"
Write-Host "Anything else                                                                                                 -> Path C (stop, decide manually)"
