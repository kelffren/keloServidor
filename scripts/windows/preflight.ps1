$ErrorActionPreference = 'Stop'
$node = Get-Command node -ErrorAction SilentlyContinue
$npm = Get-Command npm.cmd -ErrorAction SilentlyContinue
if (-not $node -or -not $npm) { throw 'Install supported Node.js LTS from https://nodejs.org/ first.' }
node --version
npm.cmd --version
Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,OSArchitecture
Write-Output 'Preflight complete. No settings changed.'
