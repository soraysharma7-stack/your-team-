$ErrorActionPreference = "Stop"

$Repo = if ($env:YOUR_TEAM_REPO) { $env:YOUR_TEAM_REPO } else { "soraysharma7-stack/your-team-" }
$Branch = if ($env:YOUR_TEAM_BRANCH) { $env:YOUR_TEAM_BRANCH } else { "main" }
$InstallDir = if ($env:YOUR_TEAM_DIR) { $env:YOUR_TEAM_DIR } else { Join-Path $env:LOCALAPPDATA "YourTeam\app" }
$BinDir = Join-Path $env:LOCALAPPDATA "YourTeam\bin"

if ($Repo -eq "YOUR_GITHUB_USER/YOUR_REPO") {
  Write-Host "Set YOUR_TEAM_REPO or replace YOUR_GITHUB_USER/YOUR_REPO in install.ps1 before publishing." -ForegroundColor Yellow
  exit 1
}

$nodeCmd = Get-Command node -ErrorAction SilentlyContinue
if (-not $nodeCmd) {
  Write-Host "Node.js 24+ is required. Install it from https://nodejs.org/ and re-run this script." -ForegroundColor Red
  exit 1
}

$nodeMajor = [int]((node -v).TrimStart("v").Split(".")[0])
if ($nodeMajor -lt 24) {
  Write-Host "Node.js 24+ is required (found $(node -v)). Update Node.js and re-run." -ForegroundColor Red
  exit 1
}

New-Item -ItemType Directory -Force -Path (Split-Path $InstallDir -Parent) | Out-Null
New-Item -ItemType Directory -Force -Path $BinDir | Out-Null

$gitCmd = Get-Command git -ErrorAction SilentlyContinue
if ($gitCmd) {
  if (Test-Path (Join-Path $InstallDir ".git")) {
    Write-Host "Updating Your Team in $InstallDir..."
    git -C $InstallDir pull --ff-only
  } else {
    if (Test-Path $InstallDir) { Remove-Item -Recurse -Force $InstallDir }
    Write-Host "Cloning $Repo ($Branch) into $InstallDir..."
    git clone --depth 1 --branch $Branch "https://github.com/$Repo.git" $InstallDir
  }
} else {
  $zipPath = Join-Path $env:TEMP "your-team-$Branch.zip"
  $extractRoot = Join-Path $env:TEMP "your-team-extract"
  Write-Host "Downloading $Repo ($Branch)..."
  Invoke-WebRequest -Uri "https://github.com/$Repo/archive/refs/heads/$Branch.zip" -OutFile $zipPath
  if (Test-Path $extractRoot) { Remove-Item -Recurse -Force $extractRoot }
  Expand-Archive -Path $zipPath -DestinationPath $extractRoot -Force
  $innerDir = Get-ChildItem -Path $extractRoot -Directory | Select-Object -First 1
  if (-not $innerDir) { throw "Downloaded archive was empty." }
  if (Test-Path $InstallDir) { Remove-Item -Recurse -Force $InstallDir }
  Move-Item -Path $innerDir.FullName -Destination $InstallDir
  Remove-Item -Force $zipPath -ErrorAction SilentlyContinue
  Remove-Item -Recurse -Force $extractRoot -ErrorAction SilentlyContinue
}

if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
  Write-Host "Installing pnpm@10.33.0..."
  npm install -g pnpm@10.33.0
}

Write-Host "Installing dependencies..."
Push-Location $InstallDir
try {
  pnpm install --frozen-lockfile
} catch {
  pnpm install
} finally {
  Pop-Location
}

$launcherPath = Join-Path $BinDir "your-team.cmd"
$launcherContent = @"
@echo off
setlocal
if "%~1"=="cli" (
  shift
  pnpm --dir "$InstallDir" omb %*
) else (
  pnpm --dir "$InstallDir" electron:dev %*
)
"@
Set-Content -Path $launcherPath -Value $launcherContent -Encoding ASCII

$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not $userPath) { $userPath = "" }
if (($userPath -split ";") -notcontains $BinDir) {
  $newPath = if ($userPath) { "$userPath;$BinDir" } else { $BinDir }
  [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
  $env:Path = "$env:Path;$BinDir"
}

Write-Host ""
Write-Host "Installed Your Team to $InstallDir" -ForegroundColor Green
Write-Host "Run 'your-team' in a new terminal to launch the app (or '$launcherPath' right now)."
