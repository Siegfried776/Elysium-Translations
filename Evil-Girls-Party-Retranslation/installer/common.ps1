# English patch: shared helpers for install.ps1 / uninstall.ps1 (Tools\releasekit).
# ASCII only on purpose. Game-specific values come from manifest.json.
$ErrorActionPreference = 'Stop'
$Root   = Split-Path -Parent $MyInvocation.MyCommand.Path
$M      = Get-Content -LiteralPath (Join-Path $Root 'manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json

# Find the game folder: the first folder (this one or up to 3 levels above) that contains the marker.
# Handles "Extract All" adding an extra folder level (game\Patch_1.0\Patch Folder\).
$Game = $null; $probe = $Root; $Looked = @()
for ($lvl = 0; $lvl -le 3 -and $probe; $lvl++) {
    $Looked += $probe
    if (Test-Path -LiteralPath (Join-Path $probe $M.marker)) { $Game = $probe; break }
    $probe = Split-Path -Parent $probe
}
# Running straight from inside a zip: Windows extracts to a temp folder, so the game can't be found.
$InZip  = ($Root -match '\\Temp\d+_[^\\]*\.zip(\\|$)')
$Backup = Join-Path $Root 'backup'
$Work   = Join-Path $Root 'work'
$XD     = Join-Path $Root 'xdelta3.exe'
# Optional: RPG Maker MV/MZ plugins.js merge (files with "merge" in the manifest). Its state file sits in backup\.
$MergePs    = Join-Path $Root 'mv_plugins_merge.ps1'
$MergeState = Join-Path $Backup 'mv_plugins_state.tsv'
if (Test-Path -LiteralPath $MergePs) { . $MergePs }

# SHA-256 through .NET, not Get-FileHash: Windows PowerShell started from PowerShell 7 inherits 7's module
# path and can't load Get-FileHash.
function Get-Sha([string]$Path) {
    $s = [System.IO.File]::OpenRead($Path)
    try { ([System.BitConverter]::ToString([System.Security.Cryptography.SHA256]::Create().ComputeHash($s))) -replace '-', '' }
    finally { $s.Dispose() }
}
function Game-Path([string]$Rel)   { Join-Path $Game   ($Rel -replace '/', '\') }
function Backup-Path([string]$Rel) { Join-Path $Backup ($Rel -replace '/', '\') }
function Ensure-Dir([string]$File) { New-Item -ItemType Directory -Force -Path (Split-Path -Parent $File) | Out-Null }

# xdelta3 opens files through the ANSI API, so it runs on short ASCII names inside $Work:
# Japanese or unusual folder and user names never reach it.
function Invoke-XDelta([string]$Source, [string]$Patch, [string]$Target, [string]$ExpectSha) {
    New-Item -ItemType Directory -Force -Path $Work | Out-Null
    Copy-Item -LiteralPath $Source -Destination (Join-Path $Work 'src.bin') -Force
    Copy-Item -LiteralPath $Patch  -Destination (Join-Path $Work 'p.xdelta') -Force
    $out = Join-Path $Work 'out.bin'
    if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
    $cwd = [Environment]::CurrentDirectory
    Push-Location -LiteralPath $Work
    [Environment]::CurrentDirectory = $Work
    try { & $XD -d -f -s src.bin p.xdelta out.bin; $code = $LASTEXITCODE }
    finally { Pop-Location; [Environment]::CurrentDirectory = $cwd }
    if ($code -ne 0 -or -not (Test-Path -LiteralPath $out)) { throw "xdelta3 failed on $Target" }
    if ((Get-Sha $out) -ne $ExpectSha) { throw "Patched $Target failed its check. Nothing was overwritten." }
    Ensure-Dir $Target
    Move-Item -LiteralPath $out -Destination $Target -Force
}
