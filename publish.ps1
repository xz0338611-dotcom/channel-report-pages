param(
  [string]$Message = "Update channel report data",
  [string]$SourceDir = "..\web-table-poc"
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceRoot = Resolve-Path -Path (Join-Path $repoRoot $SourceDir)

Copy-Item -LiteralPath (Join-Path $sourceRoot "formula.html") -Destination (Join-Path $repoRoot "formula.html") -Force
Copy-Item -LiteralPath (Join-Path $sourceRoot "luckysheet-data.js") -Destination (Join-Path $repoRoot "luckysheet-data.js") -Force

git -C $repoRoot add formula.html luckysheet-data.js README.md index.html .nojekyll publish.ps1
$changes = git -C $repoRoot status --porcelain
if (-not $changes) {
  Write-Host "No changes to publish."
  exit 0
}

git -C $repoRoot commit -m $Message
git -C $repoRoot push
