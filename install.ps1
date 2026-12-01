# Tetha installer for Windows: irm https://tetha.dev/install.ps1 | iex
$ErrorActionPreference = 'Stop'
$version = '0.1.0'
$url = "https://tetha.dev/tetha-cli-$version.tgz"
if (-not (Get-Command node -ErrorAction SilentlyContinue)) { Write-Host 'Tetha needs Node.js 18.17 or newer. Install it from https://nodejs.org, then run this again.'; return }
$major = [int](node -p "process.versions.node.split('.')[0]")
if ($major -lt 18) { Write-Host "Tetha needs Node.js 18.17 or newer (you have $(node -v))."; return }
Write-Host "Installing Tetha $version..."
npm install -g $url | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Host 'npm install failed. Try running PowerShell as Administrator.'; return }
Write-Host ""
Write-Host "Tetha $(tetha --version) installed."
Write-Host 'Next:  cd your-project; tetha init; tetha doctor; tetha install'
Write-Host 'Docs:  https://tetha.dev/#docs'
