$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$RepoRoot = Split-Path -Parent $PSScriptRoot
$ManifestPath = Join-Path $RepoRoot 'manifests\upstream.json'
$Manifest = Get-Content -Path $ManifestPath -Raw -Encoding UTF8 | ConvertFrom-Json

$TmpDir = Join-Path $RepoRoot '.tmp-upstream'
if (Test-Path $TmpDir) { Remove-Item -Recurse -Force $TmpDir }
New-Item -ItemType Directory -Path "$TmpDir\zips", "$TmpDir\extracted" -Force | Out-Null

$SkillsRoot = Join-Path $RepoRoot 'skills'
$McpRoot = Join-Path $RepoRoot 'mcp-servers'
if (Test-Path $SkillsRoot) { Remove-Item -Recurse -Force $SkillsRoot }
if (Test-Path $McpRoot) { Remove-Item -Recurse -Force $McpRoot }
New-Item -ItemType Directory -Path $SkillsRoot, $McpRoot -Force | Out-Null

Write-Host '==============================================================' -ForegroundColor Cyan
Write-Host '  正在从各上游官方 GitHub 仓库实时拉取开源项目...' -ForegroundColor Cyan
Write-Host '==============================================================' -ForegroundColor Cyan

foreach ($proj in $Manifest.upstreamProjects) {
    $zipFile = Join-Path "$TmpDir\zips" ($proj.id + '.zip')
    Write-Host ("[下载] $($proj.name) ($($proj.license)) <- $($proj.repo)") -ForegroundColor Cyan
    curl.exe -fSL --retry 3 --retry-delay 2 -o $zipFile $proj.archiveUrl
    if ($LASTEXITCODE -ne 0) { throw "Failed to download $($proj.id)" }

    python -c "import zipfile; zipfile.ZipFile(r'$zipFile', 'r').extractall(r'$TmpDir\extracted')"
    if ($LASTEXITCODE -ne 0) { throw "Failed to extract $($proj.id)" }

    foreach ($m in $proj.extractMap) {
        $srcPath = Join-Path "$TmpDir\extracted" ($m.from.Replace('/', '\'))
        $dstPath = Join-Path $RepoRoot ($m.to.Replace('/', '\'))
        New-Item -ItemType Directory -Path (Split-Path -Parent $dstPath) -Force | Out-Null
        Copy-Item -Recurse -Force $srcPath $dstPath
        if ($m.copyRootLicense) {
            $licSrc = Join-Path "$TmpDir\extracted" ($m.copyRootLicense.Replace('/', '\'))
            Copy-Item -Force $licSrc (Join-Path $dstPath 'LICENSE')
        }
    }
}

Remove-Item -Recurse -Force $TmpDir

$GuardScript = Join-Path $RepoRoot 'skills\ppt-master\scripts\attribution_guard.py'
python $GuardScript
if ($LASTEXITCODE -ne 0) { throw 'ppt-master attribution_guard failed!' }

Write-Host ''
Write-Host '[OK] 全部上游项目已拉取并校验通过！接下来可运行 .\scripts\build-releases.ps1 打包。' -ForegroundColor Green
