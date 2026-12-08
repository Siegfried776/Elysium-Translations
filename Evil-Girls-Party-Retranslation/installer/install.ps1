. (Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'common.ps1')
Write-Host "$($M.title) $($M.version) installer" -ForegroundColor Cyan
if (-not $Game) {
    if ($InZip) {
        Write-Host "It looks like install.bat was run from inside the zip file." -ForegroundColor Red
        Write-Host "Extract the zip first (right-click > Extract All), move the '$($M.folder)' folder into the game folder, then run install.bat from there." -ForegroundColor Yellow
    } else {
        Write-Host "Can't find the game ('$($M.marker)')." -ForegroundColor Red
        Write-Host "Put the '$($M.folder)' folder inside the game folder (the one with '$($M.marker)') and run install.bat again." -ForegroundColor Yellow
        Write-Host "Folders checked:"; $Looked | ForEach-Object { Write-Host "  $_" }
    }
    exit 1
}
Write-Host "Game folder: $Game"

# 1. Check every file first. Nothing is changed unless all of them are the expected originals
#    (or already patched, or backed up by an earlier run). Added files must not exist yet (or be ours).
Write-Host 'Checking game files (this takes a moment)...'
$plan = @(); $bad = @(); $merges = @()
foreach ($f in $M.files) {
    $cur = Game-Path $f.path; $bak = Backup-Path $f.path
    if ($f.merge) {
        # Merged, not replaced: any version of the file is fine as long as it has the usual layout.
        if (-not (Test-Path -LiteralPath $cur)) { $bad += "$($f.path) (missing)"; continue }
        try { $null = Read-MvPlugins $cur } catch { $bad += "$($f.path) ($($_.Exception.Message))"; continue }
        $merges += $f; continue
    }
    $curSha = if (Test-Path -LiteralPath $cur) { Get-Sha $cur } else { '' }
    if ($curSha -eq $f.new) { continue }
    if (-not $f.base) {
        if ($curSha -eq '') { $plan += ,@($f, 'add'); continue }
        $bad += "$($f.path) (already exists)"; continue
    }
    if ($curSha -eq $f.base) { $plan += ,@($f, 'orig'); continue }
    if ((Test-Path -LiteralPath $bak) -and (Get-Sha $bak) -eq $f.base) { $plan += ,@($f, 'backup'); continue }
    $bad += $f.path
}
if ($bad.Count) {
    Write-Host "These files don't match the game version this patch was made for ($($M.game_version)):" -ForegroundColor Red
    $bad | ForEach-Object { Write-Host "  $_" }
    Write-Host "If the game was updated, or another mod changed these files, restore the original files and try again." -ForegroundColor Yellow
    Write-Host 'Nothing was changed.' -ForegroundColor Red; exit 1
}

# 2. Patch (originals are copied to backup\ first).
$i = 0
foreach ($step in $plan) {
    $f = $step[0]; $i++
    $cur = Game-Path $f.path; $bak = Backup-Path $f.path
    Write-Progress -Activity 'Patching game files' -Status $f.path -PercentComplete (100 * $i / $plan.Count)
    if ($step[1] -eq 'add') {
        Ensure-Dir $cur; Copy-Item -LiteralPath (Join-Path $Root $f.patch) -Destination $cur
        if ((Get-Sha $cur) -ne $f.new) { throw "Added file $($f.path) failed its check." }
        continue
    }
    if ($step[1] -eq 'orig' -and -not (Test-Path -LiteralPath $bak)) { Ensure-Dir $bak; Copy-Item -LiteralPath $cur -Destination $bak }
    Invoke-XDelta $bak (Join-Path $Root $f.patch) $cur $f.new
}
Write-Progress -Activity 'Patching game files' -Completed
if (Test-Path -LiteralPath $Work) { Remove-Item -LiteralPath $Work -Recurse -Force }
# 3. Merged files last, so the game never lists a plugin whose files aren't there yet.
$merged = 0
foreach ($f in $merges) {
    $cur = Game-Path $f.path
    $before = Get-Sha $cur
    New-Item -ItemType Directory -Force -Path $Backup | Out-Null
    [void](Merge-MvPlugins $cur (Join-Path $Root $f.patch) $MergeState)
    if ((Get-Sha $cur) -ne $before) { $merged++ }
}
$changed = $plan.Count + $merged
Write-Host "  $changed game files patched ($($M.files.Count - $changed) already up to date)." -ForegroundColor Green
Write-Host 'English patch installed. Run uninstall.bat to restore the original game.' -ForegroundColor Cyan
