#Requires -Version 5.1
<#
  Build markdown/ → site/, then zip site/ for Hostinger FTP upload.
  Output: w_update/packages/tinn-r-ug-YYYY-MM-DD.zip
  The zip contains the site tree at the root (index.html, assets/, news/),
  plus a small .htaccess and README-DEPLOY.txt. It does not commit.
#>
param(
  [switch]$SkipBuild
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$Site = Join-Path $Root 'site'
$PkgDir = Join-Path $Root 'w_update\packages'
$Stamp = Get-Date -Format 'yyyy-MM-dd'
$ZipName = "tinn-r-ug-$Stamp.zip"
$ZipPath = Join-Path $PkgDir $ZipName
$Staging = Join-Path $env:TEMP ("tinn-r-ug-pack-" + [guid]::NewGuid().ToString('N'))

if (-not $SkipBuild) {
  & (Join-Path $PSScriptRoot 'build.ps1')
}

if (-not (Test-Path (Join-Path $Site 'index.html'))) {
  throw "site/index.html is missing. Run .\scripts\build.ps1 first."
}

if (-not (Test-Path $PkgDir)) {
  New-Item -ItemType Directory -Path $PkgDir | Out-Null
}

if (Test-Path $Staging) {
  Remove-Item $Staging -Recurse -Force
}
New-Item -ItemType Directory -Path $Staging | Out-Null

Copy-Item -Path (Join-Path $Site '*') -Destination $Staging -Recurse -Force

$htaccess = @"
# Tinn-R User Guide — static HTML. Not a Joomla component.
DirectoryIndex index.html
<IfModule mod_rewrite.c>
  RewriteEngine Off
</IfModule>
"@
$utf8 = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText((Join-Path $Staging '.htaccess'), $htaccess, $utf8)

$readme = @"
Tinn-R User Guide — static package
Date: $Stamp
Public URL: https://tinn-r.org/en/ug/
Physical folder on the server: public_html/ug/

Upload the CONTENTS of this zip into that folder (index.html must sit
directly in ug/, not in ug/site/ or ug/tinn-r-ug-.../).

Do not upload markdown/, latex/, w_todo/, scripts/, or .git.

Ops manual: w_update/LEC-update-UG.txt in the Tinn-R-doc repository.
"@
[System.IO.File]::WriteAllText((Join-Path $Staging 'README-DEPLOY.txt'), $readme, $utf8)

if (Test-Path $ZipPath) {
  $bakName = "tinn-r-ug-$Stamp-replaced-$(Get-Date -Format 'HHmmss').zip"
  $bakPath = Join-Path $PkgDir $bakName
  Move-Item -Path $ZipPath -Destination $bakPath
  Write-Host "previous zip kept as $bakName"
}

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
# Forward slashes in entry names so Hostinger/Linux unzip creates directories.
$zip = [System.IO.Compression.ZipFile]::Open($ZipPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
  $root = (Resolve-Path $Staging).Path.TrimEnd('\')
  Get-ChildItem -Path $Staging -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring($root.Length + 1).Replace('\', '/')
    [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
      $zip,
      $_.FullName,
      $rel,
      [System.IO.Compression.CompressionLevel]::Optimal
    )
  }
}
finally {
  $zip.Dispose()
}

Remove-Item $Staging -Recurse -Force

Write-Host "OK → $ZipPath"
Write-Host 'Upload the zip CONTENTS into public_html/ug/  (see w_update/LEC-update-UG.txt)'
