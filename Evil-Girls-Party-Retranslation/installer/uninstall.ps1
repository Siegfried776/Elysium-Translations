. (Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'common.ps1')
Write-Host "$($M.title) $($M.version) uninstaller" -ForegroundColor Cyan
if (-not $Game) {
    Write-Host "Can't find the game ('$($M.marker)') near this patch folder. Folders checked:" -ForegroundColor Red
    $Looked | ForEach-Object { Write-Host "  $_" }
    exit 1
}
$restored = 0; $removed = 0; $skipped = 0
# Merged files first: take our entries out before the files they point to go away.
foreach ($f in $M.files) {
    if (-not $f.merge) { continue }
    $cur = Game-Path $f.path
    if (-not (Test-Path -LiteralPath $cur)) { $skipped++; continue }
    try {
        $n = Remove-MvPlugins $cur (Join-Path $Root $f.patch) $MergeState
        if ($n -gt 0) { $restored++ }
    } catch { Write-Host "$($f.path): $($_.Exception.Message)" -ForegroundColor Yellow; $skipped++ }
}
foreach ($f in $M.files) {
    if ($f.merge) { continue }
    $cur = Game-Path $f.path; $bak = Backup-Path $f.path
    if (-not $f.base) {
        # a file the patch added: remove it only if it is still ours
        if ((Test-Path -LiteralPath $cur) -and (Get-Sha $cur) -eq $f.new) { Remove-Item -LiteralPath $cur -Force; $removed++ }
        continue
    }
    if (-not (Test-Path -LiteralPath $bak)) { $skipped++; continue }
    if ((Get-Sha $bak) -ne $f.base) { Write-Host "$($f.path): backup doesn't match the original, left as is." -ForegroundColor Yellow; $skipped++; continue }
    Copy-Item -LiteralPath $bak -Destination $cur -Force; $restored++
}
Write-Host "  $restored game files restored, $removed added files removed." -ForegroundColor Green
if ($skipped) { Write-Host "  $skipped files had no backup (never patched) and were left as they are." -ForegroundColor Yellow }
Write-Host 'Done. The game is back to the original.' -ForegroundColor Cyan
