param(
  [string]$Owner = "heynatu",
  [string]$Repository = "DreamLab"
)

$ErrorActionPreference = "Stop"
Set-Location -LiteralPath $PSScriptRoot

function Must-Succeed([string]$Description) {
  if ($LASTEXITCODE -ne 0) {
    throw "$Description failed (exit $LASTEXITCODE). No push was performed."
  }
}

Write-Host "DreamLab Release 1.0.0 - prepare a completely new GitHub repository" -ForegroundColor Cyan
foreach ($path in @("package.json", "package-lock.json", "src/main.tsx", "src/App.tsx", "scripts/check-source.mjs", ".github/workflows/ci.yml", "vercel.json")) {
  if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
    throw "Required project file is missing: $path. Extract the complete ZIP first."
  }
}

& node.exe -v
Must-Succeed "Node check"
$nodeVersion = (& node.exe -v)
if ($nodeVersion -notmatch '^v24\.') { throw "Node.js 24.x required; found $nodeVersion" }

& node.exe scripts/check-source.mjs
Must-Succeed "Repository structure check"
& npm.cmd ci
Must-Succeed "npm ci"
& npm.cmd test
Must-Succeed "Automated tests"
& npm.cmd run build
Must-Succeed "Production build"

if (-not (Test-Path -LiteralPath '.git')) {
  & git.exe init -b main
  Must-Succeed "Git initialization"
} else {
  $branch = (& git.exe branch --show-current)
  Must-Succeed "Git branch lookup"
  if ($branch -ne 'main') { throw "Expected main branch, current: $branch" }
}

& git.exe add -A
Must-Succeed "Git add"
foreach ($path in @("src/main.tsx", "src/App.tsx", "scripts/check-source.mjs", ".github/workflows/ci.yml", "package.json", "package-lock.json", "vercel.json")) {
  & git.exe ls-files --error-unmatch -- $path 1>$null 2>$null
  Must-Succeed "Tracking $path"
}

$trackedSources = @(& git.exe ls-files -- src | Where-Object { $_ -match '\.(ts|tsx)$' })
Must-Succeed "List tracked source"
if ($trackedSources.Count -lt 69) { throw "Only $($trackedSources.Count) TypeScript files are Git-tracked, expected at least 69." }
Write-Host "Git tracks $($trackedSources.Count) TypeScript/TSX files." -ForegroundColor Green

$dirty = (& git.exe status --porcelain)
Must-Succeed "Git status"
if ($dirty) {
  & git.exe commit -m "Release 1: DreamLab 1.0.0"
  Must-Succeed "Git commit"
}

$url = "https://github.com/$Owner/$Repository.git"
& git.exe remote get-url origin 1>$null 2>$null
if ($LASTEXITCODE -eq 0) {
  $actual = (& git.exe remote get-url origin).Trim()
  Must-Succeed "Git remote lookup"
  if ($actual -ne $url) { throw "Remote origin is $actual, expected $url. Refusing to push to a different repository." }
} else {
  & git.exe remote add origin $url
  Must-Succeed "Set Git remote"
}

Write-Host "Pushing to $url" -ForegroundColor Cyan
& git.exe push -u origin main
Must-Succeed "Git push"

$localCommit = (& git.exe rev-parse HEAD).Trim()
Must-Succeed "Local commit lookup"
$remoteLine = (& git.exe ls-remote origin refs/heads/main)
Must-Succeed "Remote commit lookup"
$remoteCommit = ($remoteLine -split '\s+')[0]
if ($localCommit -ne $remoteCommit) {
  throw "Remote commit differs from local HEAD. Check GitHub before Vercel import."
}
Write-Host "DREAMLAB VERIFIED: local and GitHub main commit match ($localCommit)" -ForegroundColor Green
Write-Host "Next: GitHub Actions > confirm green, then import DreamLab repository into Vercel." -ForegroundColor Green
