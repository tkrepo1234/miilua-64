<#
Builds the package of this repository from the pushed state of miilua.

The package is the content of the miilua repository at one commit (git archive, no .git folder), packed with 7-Zip
at level ultra (-mx=9) under the folder miilua\, and written as Base64 text with 76 characters per line
(miilua.7z.b64). README.md holds a block with the commit, the sizes and the SHA-256 of the archive.

Usage (from any folder, Windows PowerShell 5.1 or PowerShell 7):
    powershell -File build.ps1                  build the package and update its block in README.md
    powershell -File build.ps1 -Commit          also commit the package in this repository
    powershell -File build.ps1 -Commit -Push    also push it
    powershell -File build.ps1 -Check           exit 1 when the package is older than miilua origin/main
    -Source <path>                              the miilua repository (default: ..\miilua beside this one)
#>
param(
    [switch]$Check,
    [switch]$Commit,
    [switch]$Push,
    [string]$Source
)

$ErrorActionPreference = 'Stop'
$Here = $PSScriptRoot
$Name = 'miilua'
$Package = 'miilua.7z.b64'
$Readme = 'README.md'
$BlockStart = '<!-- package:start -->'
$BlockEnd = '<!-- package:end -->'
if (-not $Source) { $Source = Join-Path (Split-Path $Here -Parent) $Name }
$Source = (Resolve-Path $Source).Path

function Fail([string]$Message) {
    [Console]::Error.WriteLine('build.ps1: ' + $Message)
    exit 1
}

function Invoke-Git([string]$Repo, [string[]]$GitArgs) {
    # Windows PowerShell 5.1 turns native stderr lines into errors; they must not stop the script
    $ErrorActionPreference = 'Continue'
    $output = & git -C $Repo @GitArgs 2>&1
    if ($LASTEXITCODE -ne 0) { Fail ('git ' + ($GitArgs -join ' ') + ' failed in ' + $Repo + ': ' + ($output -join ' ')) }
    return (($output | ForEach-Object { "$_" }) -join "`n").Trim()
}

function Find-SevenZip {
    $command = Get-Command 7z -ErrorAction SilentlyContinue
    if ($command) { return $command.Source }
    foreach ($candidate in @("$env:ProgramFiles\7-Zip\7z.exe", "${env:ProgramFiles(x86)}\7-Zip\7z.exe")) {
        if ($candidate -and (Test-Path -LiteralPath $candidate)) { return $candidate }
    }
    Fail '7-Zip (7z.exe) not found'
}

function Get-PackagedCommit {
    $path = Join-Path $Here $Readme
    if (-not (Test-Path -LiteralPath $path)) { return $null }
    $text = [IO.File]::ReadAllText($path)
    $start = $text.IndexOf($BlockStart)
    if ($start -lt 0) { return $null }
    $match = [regex]::Match($text.Substring($start), 'Source commit: `([0-9a-f]{40})`')
    if ($match.Success) { return $match.Groups[1].Value }
    return $null
}

if ($Check) {
    Invoke-Git $Source @('fetch', '-q', 'origin') | Out-Null
    $head = Invoke-Git $Source @('rev-parse', 'origin/main')
    $packaged = Get-PackagedCommit
    if ($packaged -eq $head) {
        Write-Output ('current: package is miilua ' + $head.Substring(0, 7))
        exit 0
    }
    $was = if ($packaged) { $packaged.Substring(0, 7) } else { 'missing' }
    Write-Output ('outdated: package is ' + $was + ', miilua origin/main is ' + $head.Substring(0, 7) +
        '; run build.ps1 -Commit -Push')
    exit 1
}

if (Invoke-Git $Here @('status', '--porcelain')) { Fail ($Here + ' has uncommitted changes; commit or revert them first') }
if (Invoke-Git $Source @('status', '--porcelain', '--untracked-files=no')) {
    Fail ($Source + ' has uncommitted changes; package only a committed and pushed state')
}
Invoke-Git $Source @('fetch', '-q', 'origin') | Out-Null
$head = Invoke-Git $Source @('rev-parse', 'HEAD')
$upstream = Invoke-Git $Source @('rev-parse', 'origin/main')
if ($head -ne $upstream) {
    Fail ($Source + ' HEAD ' + $head.Substring(0, 7) + ' is not origin/main ' + $upstream.Substring(0, 7) + '; push or pull first')
}

$sevenZip = Find-SevenZip
$work = Join-Path ([IO.Path]::GetTempPath()) ('miilua-64-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $work | Out-Null
try {
    $tar = Join-Path $work 'tree.tar'
    $tree = Join-Path $work 'tree'
    # core.autocrlf=false: the files as the repository stores them (its own .gitattributes still apply)
    & git -C $Source -c core.autocrlf=false archive --format=tar ('--prefix=' + $Name + '/') -o $tar $head
    if ($LASTEXITCODE -ne 0) { Fail 'git archive failed' }
    & $sevenZip x -bd -bso0 -bsp0 ('-o' + $tree) $tar | Out-Null
    if ($LASTEXITCODE -ne 0) { Fail '7-Zip could not unpack the archive' }
    $target = Join-Path $work ($Name + '.7z')
    Push-Location $tree
    try {
        & $sevenZip a -t7z -mx=9 -bd -bso0 -bsp0 $target $Name | Out-Null
        if ($LASTEXITCODE -ne 0) { Fail '7-Zip failed' }
    }
    finally { Pop-Location }
    $packed = [IO.File]::ReadAllBytes($target)
}
finally {
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
}

$text = [Convert]::ToBase64String($packed, [Base64FormattingOptions]::InsertLineBreaks).Replace("`r`n", "`n") + "`n"
$textBytes = [Text.Encoding]::ASCII.GetBytes($text)
[IO.File]::WriteAllBytes((Join-Path $Here $Package), $textBytes)
$lineCount = ([regex]::Matches($text, "`n")).Count

$sha = [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($packed)).Replace('-', '').ToLowerInvariant()
$subject = (Invoke-Git $Source @('log', '-1', '--format=%s', $head)).Replace('|', '\|')
$date = Invoke-Git $Source @('log', '-1', '--format=%cI', $head)
$tags = @((Invoke-Git $Source @('tag', '--points-at', $head)) -split "`n" | Where-Object { $_ } | Sort-Object)
$tagText = if ($tags.Count) { ($tags | ForEach-Object { '`' + $_ + '`' }) -join ', ' } else { 'none' }
$culture = [Globalization.CultureInfo]::InvariantCulture
$block = @(
    $BlockStart,
    '| | |',
    '|---|---|',
    ('| Source commit: `' + $head + '` | ' + $subject + ' |'),
    ('| Commit date | ' + $date + ' |'),
    ('| Tags on the commit | ' + $tagText + ' |'),
    ('| `' + $Name + '.7z` | ' + $packed.Length.ToString('N0', $culture) + ' bytes, SHA-256 `' + $sha + '` |'),
    ('| `' + $Package + '` | ' + $textBytes.Length.ToString('N0', $culture) + ' bytes, ' + $lineCount + ' lines |'),
    $BlockEnd
) -join "`n"

$readmePath = Join-Path $Here $Readme
$readmeText = [IO.File]::ReadAllText($readmePath)
$start = $readmeText.IndexOf($BlockStart)
$end = $readmeText.IndexOf($BlockEnd)
if ($start -lt 0 -or $end -lt 0) { Fail ($Readme + ' has no package block') }
$readmeText = $readmeText.Substring(0, $start) + $block + $readmeText.Substring($end + $BlockEnd.Length)
[IO.File]::WriteAllText($readmePath, $readmeText, (New-Object Text.UTF8Encoding($false)))

Write-Output ('built ' + $Package + ' from miilua ' + $head.Substring(0, 7) + ': ' +
    $packed.Length.ToString('N0', $culture) + ' bytes 7z, ' + $textBytes.Length.ToString('N0', $culture) + ' bytes Base64')

if ($Commit) {
    Invoke-Git $Here @('add', '--', $Package, $Readme) | Out-Null
    if (-not (Invoke-Git $Here @('status', '--porcelain', '--', $Package, $Readme))) {
        Write-Output 'unchanged, nothing to commit'
    }
    else {
        Invoke-Git $Here @('commit', '-q', '-m', ('Package of miilua ' + $head.Substring(0, 7)), '--', $Package, $Readme) | Out-Null
        Write-Output ('committed ' + (Invoke-Git $Here @('rev-parse', '--short', 'HEAD')))
    }
    if ($Push) {
        Invoke-Git $Here @('push', '-q', 'origin', 'main') | Out-Null
        Write-Output 'pushed'
    }
}
