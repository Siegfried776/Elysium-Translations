# RPG Maker MV/MZ: merge a patch's plugin entries into the player's CURRENT js/plugins.js, or take them out again.
# Prototype (2026-12-08). ASCII only on purpose (Windows PowerShell 5.1 reads scripts as ANSI).
#
# Why: MV loads plugins only through js/plugins.js, so a runtime patch must change that file. An xdelta needs one
# exact base, so any developer update to plugins.js blocks the install. Merging only adds our entries (and the
# status switches we ask for) and leaves every other line byte-identical, whatever version the player has.
#
# Entries file (UTF-8, one item per line, tab-separated, '#' lines ignored):
#   first<TAB>{"name":"X",...}          before the first plugin
#   last<TAB>{"name":"X",...}           after the last plugin
#   after:Name<TAB>{...}                right after plugin Name   (add ",last" or ",first" as a fallback when
#   before:Name<TAB>{...}               right before plugin Name   Name is missing, e.g. "after:Foo,last")
#   status<TAB>Name<TAB>true|false      switch a GAME plugin on/off (the old value goes into the state file)
# Entries of the same position keep file order. Our plugin names must not clash with game plugin names.
#
# Use:  . .\mv_plugins_merge.ps1   then   Merge-MvPlugins $pluginsJs $entriesFile $stateFile
#                                          Remove-MvPlugins $pluginsJs $entriesFile $stateFile
# or from the command line: mv_plugins_merge.ps1 -Action merge|unmerge|check -PluginsJs P -Entries E [-State S]
# Both refuse (throw, file untouched) on an unexpected layout, a missing anchor without fallback, or bad JSON.
param([string]$Action = '', [string]$PluginsJs = '', [string]$Entries = '', [string]$State = '')

$ErrorActionPreference = 'Stop'
$script:Utf8Strict = New-Object System.Text.UTF8Encoding($false, $true)
$script:NameRx = '^\{"name":"((?:[^"\\]|\\.)*)"'

function Read-MvPlugins([string]$Path) {
    $bytes = [System.IO.File]::ReadAllBytes($Path)
    $bom = ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF)
    $off = 0; if ($bom) { $off = 3 }
    $text = $script:Utf8Strict.GetString($bytes, $off, $bytes.Length - $off)
    $nl = "`n"; if ($text.Contains("`r`n")) { $nl = "`r`n" }
    $lines = $text -split [regex]::Escape($nl), -1
    $open = -1; $close = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($open -lt 0 -and $lines[$i] -match '^\s*\[\s*$' -and $i -gt 0 -and $lines[$i - 1] -match '^\s*var \$plugins\s*=\s*$') { $open = $i; continue }
        if ($open -ge 0 -and $lines[$i] -match '^\s*\];?\s*$') { $close = $i; break }
    }
    if ($open -lt 0 -or $close -lt 0) { throw "plugins.js has an unexpected layout (no 'var `$plugins =' / '[' / '];'). Nothing was changed." }
    $list = New-Object System.Collections.ArrayList
    for ($i = $open + 1; $i -lt $close; $i++) {
        $l = $lines[$i]
        $last = ($i -eq $close - 1)
        if ($last) { $json = $l } else {
            if (-not $l.EndsWith(',')) { throw "plugins.js line $($i + 1) has an unexpected layout. Nothing was changed." }
            $json = $l.Substring(0, $l.Length - 1)
        }
        if ($json -notmatch $script:NameRx -or -not $json.EndsWith('}')) { throw "plugins.js line $($i + 1) is not one plugin entry. Nothing was changed." }
        [void]$list.Add(@{ Name = $Matches[1]; Json = $json })
    }
    return @{ Bom = $bom; Nl = $nl; Head = $lines[0..$open]; Tail = $lines[$close..($lines.Count - 1)]; Items = $list }
}

function Write-MvPlugins([string]$Path, $Doc) {
    $body = @()
    for ($i = 0; $i -lt $Doc.Items.Count; $i++) {
        $j = $Doc.Items[$i].Json
        if ($i -lt $Doc.Items.Count - 1) { $j += ',' }
        $body += $j
    }
    $all = @($Doc.Head) + $body + @($Doc.Tail)
    $text = [string]::Join($Doc.Nl, $all)
    Test-MvPluginsJson $Doc.Items 'the merged plugins.js'
    $data = $script:Utf8Strict.GetBytes($text)
    if ($Doc.Bom) { $data = [byte[]](0xEF, 0xBB, 0xBF) + $data }
    $old = [System.IO.File]::ReadAllBytes($Path)
    if ($old.Length -eq $data.Length -and [System.Linq.Enumerable]::SequenceEqual($old, [byte[]]$data)) { return }  # unchanged: don't touch it
    $tmp = "$Path.merge_tmp"
    [System.IO.File]::WriteAllBytes($tmp, $data)
    Move-Item -LiteralPath $tmp -Destination $Path -Force
}

function Test-MvPluginsJson($Items, [string]$What) {
    $arr = '[' + [string]::Join(',', @($Items | ForEach-Object { $_.Json })) + ']'
    try { $null = $arr | ConvertFrom-Json } catch { throw "$What is not valid JSON: $($_.Exception.Message)" }
}

function Read-MvEntries([string]$Path) {
    $text = $script:Utf8Strict.GetString([System.IO.File]::ReadAllBytes($Path)).TrimStart([char]0xFEFF)
    $adds = New-Object System.Collections.ArrayList; $sw = New-Object System.Collections.ArrayList
    foreach ($raw in ($text -split "`r?`n")) {
        if ($raw -eq '' -or $raw.StartsWith('#')) { continue }
        $p = $raw.Split("`t")
        if ($p[0] -eq 'status') {
            if ($p.Count -ne 3 -or ($p[2] -ne 'true' -and $p[2] -ne 'false')) { throw "Bad status line in entries: $raw" }
            [void]$sw.Add(@{ Name = $p[1]; Value = $p[2] }); continue
        }
        if ($p.Count -ne 2 -or $p[1] -notmatch $script:NameRx) { throw "Bad entry line: $raw" }
        [void]$adds.Add(@{ Pos = $p[0]; Name = $Matches[1]; Json = $p[1] })
    }
    Test-MvPluginsJson $adds 'The entries file'
    return @{ Adds = $adds; Switches = $sw }
}

function Find-MvIndex($Items, [string]$Name) {
    for ($i = 0; $i -lt $Items.Count; $i++) { if ($Items[$i].Name -eq $Name) { return $i } }
    return -1
}

function Set-MvStatus($Item, [string]$Value) {
    $rx = '^(\{"name":"(?:[^"\\]|\\.)*","status":)(true|false)'
    if ($Item.Json -notmatch $rx) { throw "Plugin $($Item.Name): can't find its status field. Nothing was changed." }
    $old = $Matches[2]
    $Item.Json = [regex]::Replace($Item.Json, $rx, ('${1}' + $Value))
    return $old
}

# Takes our entries out (and undoes our status switches). Returns the number of entries removed.
# An entry counts as ours only if the state file says we added that name, or its text is exactly one of our
# entries: a game plugin that happens to share a name is never removed (the merge then refuses the clash).
function Remove-MvEntriesFromDoc($Doc, $E, $St) {
    $exact = @{}; foreach ($a in $E.Adds) { $exact[$a.Json] = $true }
    $added = @{}; if ($St) { foreach ($k in $St.Added) { $added[$k] = $true } }
    $n = 0
    for ($i = $Doc.Items.Count - 1; $i -ge 0; $i--) {
        $it = $Doc.Items[$i]
        if ($added.ContainsKey($it.Name) -or $exact.ContainsKey($it.Json)) { $Doc.Items.RemoveAt($i); $n++ }
    }
    if ($St) {
        $St = $St.Status
        foreach ($k in $St.Keys) {
            $idx = Find-MvIndex $Doc.Items $k
            $want = $null; foreach ($s in $E.Switches) { if ($s.Name -eq $k) { $want = $s.Value } }
            # Restore only if the value is still the one we set (a later change by the developer wins).
            if ($idx -ge 0 -and $want -and $Doc.Items[$idx].Json -match ('","status":' + $want + ',')) { [void](Set-MvStatus $Doc.Items[$idx] $St[$k]) }
        }
    }
    return $n
}

function Merge-MvPlugins([string]$PluginsJs, [string]$EntriesFile, [string]$StateFile) {
    $doc = Read-MvPlugins $PluginsJs
    $e = Read-MvEntries $EntriesFile
    $st = $null
    if ($StateFile -and (Test-Path -LiteralPath $StateFile)) { $st = Read-MvState $StateFile }
    # Re-run safe: take any earlier copy of our entries out first.
    [void](Remove-MvEntriesFromDoc $doc $e $st)
    foreach ($a in $e.Adds) {
        if ((Find-MvIndex $doc.Items $a.Name) -ge 0) { throw "plugins.js already has a plugin named $($a.Name) that this patch didn't add (another mod, or an earlier version of this patch: uninstall that first). Nothing was changed." }
    }
    $firsts = @($e.Adds | Where-Object { $_.Pos -eq 'first' })
    for ($k = $firsts.Count - 1; $k -ge 0; $k--) { $doc.Items.Insert(0, @{ Name = $firsts[$k].Name; Json = $firsts[$k].Json }) }
    $prevAnchor = @{}
    foreach ($a in $e.Adds) {
        if ($a.Pos -eq 'first') { continue }
        $item = @{ Name = $a.Name; Json = $a.Json }
        $placed = $false
        foreach ($alt in $a.Pos.Split(',')) {
            if ($alt -eq 'last') { [void]$doc.Items.Add($item); $placed = $true; break }
            if ($alt -eq 'first') { $doc.Items.Insert(0, $item); $placed = $true; break }
            if ($alt -match '^(after|before):(.+)$') {
                $kind = $Matches[1]; $anchor = $Matches[2]
                $idx = Find-MvIndex $doc.Items $anchor
                if ($idx -lt 0) { continue }
                if ($kind -eq 'after') {
                    # Several entries after the same anchor keep file order.
                    $key = "after:$anchor"; if ($prevAnchor.ContainsKey($key)) { $idx = Find-MvIndex $doc.Items $prevAnchor[$key] }
                    $doc.Items.Insert($idx + 1, $item); $prevAnchor[$key] = $a.Name
                } else { $doc.Items.Insert($idx, $item) }
                $placed = $true; break
            }
            throw "Bad position '$($a.Pos)' for $($a.Name)."
        }
        if (-not $placed) { throw "Plugin $($a.Name) goes next to a plugin this game version doesn't have ($($a.Pos)). Nothing was changed." }
    }
    $newState = @{}
    foreach ($s in $e.Switches) {
        $idx = Find-MvIndex $doc.Items $s.Name
        if ($idx -lt 0) { continue }  # plugin gone in this game version: nothing to switch
        $old = Set-MvStatus $doc.Items[$idx] $s.Value
        if ($st -and $st.Status.ContainsKey($s.Name)) { $old = $st.Status[$s.Name] }  # keep the first install's original value
        $newState[$s.Name] = $old
    }
    Write-MvPlugins $PluginsJs $doc
    if ($StateFile) { Write-MvState $StateFile @{ Status = $newState; Added = @($e.Adds | ForEach-Object { $_.Name }) } }
    return $e.Adds.Count
}

function Remove-MvPlugins([string]$PluginsJs, [string]$EntriesFile, [string]$StateFile) {
    $doc = Read-MvPlugins $PluginsJs
    $e = Read-MvEntries $EntriesFile
    $st = $null
    if ($StateFile -and (Test-Path -LiteralPath $StateFile)) { $st = Read-MvState $StateFile }
    $n = Remove-MvEntriesFromDoc $doc $e $st
    Write-MvPlugins $PluginsJs $doc
    if ($StateFile -and (Test-Path -LiteralPath $StateFile)) { Remove-Item -LiteralPath $StateFile -Force }
    return $n
}

# State file: "added<TAB>name" and "status<TAB>name<TAB>old value" lines, so no JSON round trip is needed.
# Keep it outside the game's own folders (the patch folder): a Steam Verify must not delete it.
function Read-MvState([string]$Path) {
    $h = @{ Status = @{}; Added = @() }
    foreach ($l in [System.IO.File]::ReadAllLines($Path, $script:Utf8Strict)) {
        if ($l -eq '') { continue }
        $p = $l.Split("`t")
        if ($p[0] -eq 'added') { $h.Added += $p[1] } elseif ($p[0] -eq 'status') { $h.Status[$p[1]] = $p[2] }
    }
    return $h
}
function Write-MvState([string]$Path, $H) {
    $lines = @($H.Added | ForEach-Object { "added`t$_" }) + @($H.Status.Keys | Sort-Object | ForEach-Object { "status`t$_`t$($H.Status[$_])" })
    [System.IO.File]::WriteAllLines($Path, [string[]]$lines, $script:Utf8Strict)
}

if ($Action) {
    switch ($Action) {
        'merge'   { $n = Merge-MvPlugins $PluginsJs $Entries $State; Write-Host "merged $n entries" }
        'unmerge' { $n = Remove-MvPlugins $PluginsJs $Entries $State; Write-Host "removed $n entries" }
        'check'   { $d = Read-MvPlugins $PluginsJs; Test-MvPluginsJson $d.Items 'plugins.js'; Write-Host "ok: $($d.Items.Count) plugins" }
        default   { throw "Unknown action $Action" }
    }
}
