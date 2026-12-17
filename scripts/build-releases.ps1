$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$RepoRoot = Split-Path -Parent $PSScriptRoot
$OutDir = Join-Path $RepoRoot 'dist-releases'
if (Test-Path $OutDir) { Remove-Item -Recurse -Force $OutDir }
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null

$StageLite = Join-Path $OutDir '_stage_lite'
$StagePro = Join-Path $OutDir '_stage_pro'

$CommonFiles = @(
    'LICENSE',
    'NOTICE.md',
    'README.md',
    'README_EN.md',
    'AI_AUTO_DEPLOY.md',
    '一键安装环境.bat',
    '.gitignore'
)

$LiteSkills = @('ppt-master', 'pptx-anthropic', 'baoyu-slide-deck', 'baoyu-infographic', 'baoyu-image-gen')
$ProSkills = $LiteSkills + @('marp')

function Build-Edition {
    param(
        [string]$StageDir,
        [string[]]$SkillList,
        [string[]]$McpList,
        [string[]]$ConfigFiles,
        [string]$ZipName
    )
    New-Item -ItemType Directory -Path "$StageDir\skills", "$StageDir\mcp-servers", "$StageDir\configs", "$StageDir\scripts" -Force | Out-Null
    foreach ($f in $CommonFiles) { Copy-Item -Force (Join-Path $RepoRoot $f) (Join-Path $StageDir $f) }
    Copy-Item -Force (Join-Path $RepoRoot 'scripts\setup-env.ps1') (Join-Path $StageDir 'scripts\setup-env.ps1')
    foreach ($cf in $ConfigFiles) { Copy-Item -Force (Join-Path $RepoRoot "configs\$cf") (Join-Path $StageDir "configs\$cf") }
    foreach ($sk in $SkillList) { Copy-Item -Recurse -Force (Join-Path $RepoRoot "skills\$sk") (Join-Path $StageDir "skills\$sk") }
    foreach ($mc in $McpList) { Copy-Item -Recurse -Force (Join-Path $RepoRoot "mcp-servers\$mc") (Join-Path $StageDir "mcp-servers\$mc") }

    # Clean any accidental cache or venv inside staged tree
    Get-ChildItem -Path $StageDir -Recurse -Force | Where-Object {
        $_.Name -match '^(__pycache__|\.venv|\.env|\.git|node_modules)$' -or $_.Extension -eq '.pyc'
    } | Remove-Item -Recurse -Force

    $ZipPath = Join-Path $OutDir $ZipName
    python -c "import os, zipfile; root=r'$StageDir'; zp=r'$ZipPath';
with zipfile.ZipFile(zp, 'w', zipfile.ZIP_DEFLATED) as zf:
    for dp, dns, fns in os.walk(root):
        for fn in fns:
            fp = os.path.join(dp, fn)
            arc = os.path.relpath(fp, root)
            zf.write(fp, arc)
print('Built:', zp, round(os.path.getsize(zp)/1048576, 2), 'MB')"
    if ($LASTEXITCODE -ne 0) { throw "Zip creation failed for $ZipName" }
    Remove-Item -Recurse -Force $StageDir
}

Build-Edition -StageDir $StageLite -SkillList $LiteSkills -McpList @('ppt-mcp') -ConfigFiles @('mcp.lite.json.template', 'codex.lite.toml.template') -ZipName 'PPT 技能与本地化 MCP 操作包（轻量精锐版）.zip'
Build-Edition -StageDir $StagePro -SkillList $ProSkills -McpList @('ppt-mcp', 'marp-mcp', 'next-ai-draw-io-mcp') -ConfigFiles @('mcp.pro.json.template', 'codex.pro.toml.template') -ZipName 'PPT 技能与本地化 MCP 操作包（全能扩展版）.zip'
