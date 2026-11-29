param([Parameter(Mandatory=$true)][ValidatePattern('^[0-9]+\.[0-9]+\.[0-9]+$')][string]$Version)
$ErrorActionPreference = 'Stop'
& "$PSScriptRoot/preflight.ps1"
$root = Join-Path $env:LOCALAPPDATA 'KeloRemote'
New-Item -ItemType Directory -Force -Path $root | Out-Null
Push-Location $root
try {
 if (-not (Test-Path package.json)) { npm.cmd init -y; if ($LASTEXITCODE -ne 0) { throw 'npm init failed' } }
 npm.cmd install --save-exact "meshcentral@$Version"
 if ($LASTEXITCODE -ne 0) { throw 'Installation failed' }
 Write-Output 'Engine installed. Configure and verify private HTTPS and authentication before starting or enrolling agents.'
} finally { Pop-Location }
