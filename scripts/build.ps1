#Requires -Version 5.1
<#
  Build markdown/ → site/ with Pandoc.
  CSS is copied; HTML paths are rewritten so nested pages still resolve assets.
#>
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$Md = Join-Path $Root 'markdown'
$Out = Join-Path $Root 'site'
$Template = Join-Path $PSScriptRoot 'template.html'
$CssSrc = Join-Path $Md 'assets\css\guide.css'

function Get-Pandoc {
  $cmd = Get-Command pandoc -ErrorAction SilentlyContinue
  if ($cmd) { return $cmd.Source }
  $guess = @(
    "$env:LOCALAPPDATA\Pandoc\pandoc.exe",
    "$env:ProgramFiles\Pandoc\pandoc.exe"
  )
  foreach ($p in $guess) {
    if (Test-Path $p) { return $p }
  }
  throw 'Pandoc not found. Install with: winget install --id JohnMacFarlane.Pandoc -e'
}

$Pandoc = Get-Pandoc

if (-not (Test-Path $Out)) {
  New-Item -ItemType Directory -Path $Out | Out-Null
}
New-Item -ItemType Directory -Path (Join-Path $Out 'assets\css') -Force | Out-Null
New-Item -ItemType Directory -Path (Join-Path $Out 'assets\img') -Force | Out-Null
New-Item -ItemType Directory -Path (Join-Path $Out 'news') -Force | Out-Null
Copy-Item $CssSrc (Join-Path $Out 'assets\css\guide.css') -Force
$ImgSrc = Join-Path $Md 'assets\img'
if (Test-Path $ImgSrc) {
  Copy-Item (Join-Path $ImgSrc '*') (Join-Path $Out 'assets\img') -Force
}

$pages = @(
  @{ Src = 'index.md';       Dest = 'index.html';       Title = 'Home';              Nav = 'home';     Depth = 0 }
  @{ Src = 'overview.md';    Dest = 'overview.html';    Title = 'Overview';          Nav = 'overview'; Depth = 0 }
  @{ Src = 'basics.md';      Dest = 'basics.html';      Title = 'Basics';            Nav = 'basics';   Depth = 0 }
  @{ Src = 'updater.md';     Dest = 'updater.html';     Title = 'Updater';           Nav = 'updater';  Depth = 0 }
  @{ Src = 'working.md';     Dest = 'working.html';     Title = 'Working with Tinn-R'; Nav = 'working'; Depth = 0 }
  @{ Src = 'differences.md'; Dest = 'differences.html'; Title = 'Differences';       Nav = 'differences'; Depth = 0 }
  @{ Src = 'projects.md';    Dest = 'projects.html';    Title = 'Projects';          Nav = 'projects'; Depth = 0 }
  @{ Src = 'regex.md';       Dest = 'regex.html';       Title = 'Regular expressions'; Nav = 'regex';  Depth = 0 }
  @{ Src = 'spell.md';       Dest = 'spell.html';       Title = 'Spell';             Nav = 'spell';    Depth = 0 }
  @{ Src = 'tips.md';        Dest = 'tips.html';        Title = 'Tips';              Nav = 'tips';     Depth = 0 }
  @{ Src = 'history.md';     Dest = 'history.html';     Title = 'History';           Nav = 'history';  Depth = 0 }
  @{ Src = 'news\index.md';  Dest = 'news\index.html';  Title = 'News';              Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2026.md';   Dest = 'news\2026.html';   Title = 'News 2026';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2024.md';   Dest = 'news\2024.html';   Title = 'News 2024';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2023.md';   Dest = 'news\2023.html';   Title = 'News 2023';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2022.md';   Dest = 'news\2022.html';   Title = 'News 2022';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2021.md';   Dest = 'news\2021.html';   Title = 'News 2021';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2020.md';   Dest = 'news\2020.html';   Title = 'News 2020';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2019.md';   Dest = 'news\2019.html';   Title = 'News 2019';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2018.md';   Dest = 'news\2018.html';   Title = 'News 2018';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2016.md';   Dest = 'news\2016.html';   Title = 'News 2016';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2015.md';   Dest = 'news\2015.html';   Title = 'News 2015';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2014.md';   Dest = 'news\2014.html';   Title = 'News 2014';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2013.md';   Dest = 'news\2013.html';   Title = 'News 2013';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2012.md';   Dest = 'news\2012.html';   Title = 'News 2012';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2010.md';   Dest = 'news\2010.html';   Title = 'News 2010';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2009.md';   Dest = 'news\2009.html';   Title = 'News 2009';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2008.md';   Dest = 'news\2008.html';   Title = 'News 2008';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2007.md';   Dest = 'news\2007.html';   Title = 'News 2007';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2006.md';   Dest = 'news\2006.html';   Title = 'News 2006';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2005.md';   Dest = 'news\2005.html';   Title = 'News 2005';         Nav = 'news';     Depth = 1 }
  @{ Src = 'news\2004.md';   Dest = 'news\2004.html';   Title = 'News 2004';         Nav = 'news';     Depth = 1 }
)

function Rel([int]$depth, [string]$target) {
  if ($depth -eq 0) { return $target }
  return ('../' * $depth) + $target
}

foreach ($p in $pages) {
  $depth = [int]$p.Depth
  $prefix = if ($depth -eq 0) { '' } else { '../' }
  $vars = @(
    "-V", "lang=en-US",
    "-V", "cssrel=$(Rel $depth 'assets/css/guide.css')",
    "-V", "logorel=$(Rel $depth 'assets/img/tinn-r-logo.png')",
    "-V", "home=$(Rel $depth 'index.html')",
    "-V", "p-overview=$(Rel $depth 'overview.html')",
    "-V", "p-basics=$(Rel $depth 'basics.html')",
    "-V", "p-updater=$(Rel $depth 'updater.html')",
    "-V", "p-working=$(Rel $depth 'working.html')",
    "-V", "p-differences=$(Rel $depth 'differences.html')",
    "-V", "p-projects=$(Rel $depth 'projects.html')",
    "-V", "p-regex=$(Rel $depth 'regex.html')",
    "-V", "p-spell=$(Rel $depth 'spell.html')",
    "-V", "p-tips=$(Rel $depth 'tips.html')",
    "-V", "p-history=$(Rel $depth 'history.html')",
    "-V", "p-news=$(Rel $depth 'news/index.html')",
    "-V", "nav-$($p.Nav)=1"
  )
  $src = Join-Path $Md $p.Src
  $dest = Join-Path $Out $p.Dest
  & $Pandoc $src `
    --from markdown `
    --to html5 `
    --standalone `
    --toc `
    --toc-depth=2 `
    --template=$Template `
    --metadata title="$($p.Title)" `
    @vars `
    --output=$dest
  if ($LASTEXITCODE -ne 0) { throw "Pandoc failed on $($p.Src)" }

  # Markdown links *.md → *.html in generated pages
  $utf8 = New-Object System.Text.UTF8Encoding $false
  $html = [System.IO.File]::ReadAllText($dest, $utf8)
  $html = $html -replace '\.md(#[^"]*)?"', '.html$1"'
  [System.IO.File]::WriteAllText($dest, $html, $utf8)
  Write-Host "built $($p.Dest)"
}

Write-Host "OK → $Out"
Write-Host 'Preview:  .\scripts\serve.ps1'
