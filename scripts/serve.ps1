#Requires -Version 5.1
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$Site = Join-Path $Root 'site'
$Port = 8080
$Bind = '127.0.0.1'

if (-not (Test-Path (Join-Path $Site 'index.html'))) {
  Write-Host 'site/ is empty — running build first'
  & (Join-Path $PSScriptRoot 'build.ps1')
}

Write-Host "Tinn-R User Guide  →  http://$Bind`:$Port/"
Set-Location $Site
python -m http.server $Port --bind $Bind
