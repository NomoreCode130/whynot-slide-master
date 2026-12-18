# Team WhyNot Slide Master - one-time setup for Windows
#
# Usage (PowerShell, in the repository folder):
#   powershell -ExecutionPolicy Bypass -File .\setup_whynot.ps1
#   powershell -ExecutionPolicy Bypass -File .\setup_whynot.ps1 -WithPlaywright
#   powershell -ExecutionPolicy Bypass -File .\setup_whynot.ps1 -WithSpaceGrotesk
#
# What it does:
#   1. Finds Python 3.10+ (py launcher, python, python3)
#   2. Creates .venv and installs requirements.txt
#   3. Installs the Team WhyNot fonts for the current user (no admin rights):
#      Pretendard (TTF) and IBM Plex Mono. Space Grotesk is skipped by default
#      (an installed copy can clash with Adobe Fonts); PPTX export still embeds
#      it from assets/fonts/. Pass -WithSpaceGrotesk to install it as well.
#   4. Runs the environment preflight check

param(
    [switch]$WithPlaywright,
    [switch]$WithSpaceGrotesk
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

function Write-Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Cyan }

function Test-PythonCandidate([string[]]$cmd) {
    try {
        $exe = $cmd[0]
        $rest = @()
        if ($cmd.Length -gt 1) { $rest = $cmd[1..($cmd.Length - 1)] }
        $out = & $exe @rest -c "import sys; print('%d.%d' % sys.version_info[:2])" 2>$null
        if ($LASTEXITCODE -ne 0 -or -not $out) { return $null }
        $ver = [version]("$out".Trim())
        if ($ver -ge [version]'3.10') { return $ver }
    } catch { }
    return $null
}

# --- 1. Python -------------------------------------------------------------
Write-Step 'Looking for Python 3.10+'
$candidates = @(@('py'), @('py', '-3'), @('python'), @('python3'))
$python = $null
foreach ($c in $candidates) {
    if (-not (Get-Command $c[0] -ErrorAction SilentlyContinue)) { continue }
    $v = Test-PythonCandidate $c
    if ($v) { $python = $c; Write-Host "Found Python $v via: $($c -join ' ')"; break }
}
if (-not $python) {
    Write-Host 'Python 3.10 or newer was not found.' -ForegroundColor Red
    Write-Host 'Install it from https://www.python.org/downloads/ (check "Add python.exe to PATH"),'
    Write-Host 'or run:  winget install Python.Python.3.12'
    Write-Host 'Then open a new PowerShell window and run this script again.'
    exit 1
}

# --- 2. Virtual environment + packages ------------------------------------
$venvPy = Join-Path $Root '.venv\Scripts\python.exe'
if (-not (Test-Path $venvPy)) {
    Write-Step 'Creating .venv'
    $exe = $python[0]
    $rest = @()
    if ($python.Length -gt 1) { $rest = $python[1..($python.Length - 1)] }
    & $exe @rest -m venv .venv
    if ($LASTEXITCODE -ne 0) { throw 'Failed to create .venv' }
}
Write-Step 'Installing Python packages (a few minutes the first time)'
& $venvPy -m pip install --upgrade pip --quiet
& $venvPy -m pip install -r requirements.txt --quiet
if ($LASTEXITCODE -ne 0) { throw 'pip install failed' }

if ($WithPlaywright) {
    Write-Step 'Installing Playwright + Chromium (optional pixel checks)'
    & $venvPy -m pip install playwright --quiet
    & $venvPy -m playwright install chromium
}

# --- 3. Fonts (per-user, no admin) ----------------------------------------
Write-Step 'Installing Team WhyNot fonts for the current user'
$fontRoot = Join-Path $Root '.claude\skills\ppt-master\assets\fonts'
$fontDirs = @('Pretendard-TTF', 'IBMPlexMono')
if ($WithSpaceGrotesk) {
    $fontDirs += 'SpaceGrotesk'
} else {
    Write-Host '  Space Grotesk not installed (can clash with Adobe Fonts); PPTX export embeds it from assets\fonts. Use -WithSpaceGrotesk to install.' -ForegroundColor DarkGray
}
$userFonts = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts'
$regPath = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
New-Item -ItemType Directory -Force $userFonts | Out-Null
if (-not (Test-Path $regPath)) { New-Item -Path $regPath -Force | Out-Null }
$count = 0
foreach ($d in $fontDirs) {
    Get-ChildItem (Join-Path $fontRoot $d) -Filter *.ttf | ForEach-Object {
        $font = $_
        $dest = Join-Path $userFonts $font.Name
        try {
            Copy-Item $font.FullName $dest -Force -ErrorAction Stop
        } catch {
            Write-Host "  already installed and in use, kept: $($font.Name)" -ForegroundColor DarkGray
        }
        $name = ($font.BaseName -replace '^SpaceGrotesk-', 'Space Grotesk ' -replace '^IBMPlexMono-', 'IBM Plex Mono ' -replace '^Pretendard-', 'Pretendard ') + ' (TrueType)'
        New-ItemProperty -Path $regPath -Name $name -Value $dest -PropertyType String -Force | Out-Null
        $count++
    }
}
Write-Host "Installed/updated $count font files in $userFonts"
Write-Host 'Open apps (PowerPoint, browsers) may need a restart to see the new fonts.'

# --- 4. Preflight ----------------------------------------------------------
Write-Step 'Checking the environment'
& $venvPy -X utf8 .claude\skills\ppt-master\scripts\preflight.py

Write-Host ''
Write-Host 'Setup complete.' -ForegroundColor Green
Write-Host 'Next: open this folder in Claude Code (or Codex), put your source files in projects/,'
Write-Host 'and ask for a deck in chat. Example requests are in README.md, section 2.'
