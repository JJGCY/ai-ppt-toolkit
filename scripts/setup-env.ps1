$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$BundleDir = Split-Path -Parent $PSScriptRoot
$SkillDir = Join-Path $BundleDir 'skills\ppt-master'
$PptMcpDir = Join-Path $BundleDir 'mcp-servers\ppt-mcp'
$ReqFile = Join-Path $SkillDir 'requirements.txt'
$GuardScript = Join-Path $SkillDir 'scripts\attribution_guard.py'

$IsPro = (Test-Path (Join-Path $BundleDir 'mcp-servers\marp-mcp')) -or (Test-Path (Join-Path $BundleDir 'mcp-servers\next-ai-draw-io-mcp'))
$EditionLabel = if ($IsPro) { '全能扩展版 (Pro)' } else { '轻量精锐版 (Lite)' }

Write-Host '==============================================================' -ForegroundColor Cyan
Write-Host ('  PPT 技能与本地化 MCP 整合包一键环境准备 - ' + $EditionLabel) -ForegroundColor Cyan
Write-Host '  开源发布者: JJGCY | 归属详情见 NOTICE.md' -ForegroundColor Cyan
Write-Host '==============================================================' -ForegroundColor Cyan
Write-Host ''
Write-Host ('当前插件目录: ' + $BundleDir)

# 1. 检查 Microsoft PowerPoint
$pptFound = $false
foreach ($rp in @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\powerpnt.exe',
    'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\powerpnt.exe'
)) {
    if (Test-Path $rp) { $pptFound = $true }
}
if ($pptFound) {
    Write-Host '[OK] 已检测到本机 Microsoft PowerPoint。' -ForegroundColor Green
} else {
    Write-Host '[提示] 未在注册表检测到桌面版 Microsoft PowerPoint（WPS 暂不支持 ppt-mcp COM 直连）。' -ForegroundColor Yellow
}

# 2. 检查 Node.js / npx
$NpxCmd = Get-Command npx.cmd -ErrorAction SilentlyContinue
if (-not $NpxCmd) { $NpxCmd = Get-Command npx -ErrorAction SilentlyContinue }
if ($NpxCmd) {
    Write-Host ('[OK] 已检测到 Node.js npx: ' + $NpxCmd.Source) -ForegroundColor Green
} else {
    Write-Host '[提示] 未检测到 Node.js (npx)。建议安装 Node.js >= 18，以支持 pptx-anthropic、baoyu-* 及 Pro 版的 marp-mcp / drawio。' -ForegroundColor Yellow
}

# 3. 查找 Python 3.10+
$PyCmd = $null
if (Get-Command python -ErrorAction SilentlyContinue) {
    $verOut = & python -c 'import sys; print(f"{sys.version_info[0]}.{sys.version_info[1]}")' 2>$null
    if ($LASTEXITCODE -eq 0 -and $verOut) {
        $parts = $verOut.Trim().Split('.')
        if ([int]$parts[0] -gt 3 -or ([int]$parts[0] -eq 3 -and [int]$parts[1] -ge 10)) { $PyCmd = 'python' }
    }
}
if (-not $PyCmd -and (Get-Command py -ErrorAction SilentlyContinue)) {
    $verOut = & py -3 -c 'import sys; print(f"{sys.version_info[0]}.{sys.version_info[1]}")' 2>$null
    if ($LASTEXITCODE -eq 0 -and $verOut) {
        $parts = $verOut.Trim().Split('.')
        if ([int]$parts[0] -gt 3 -or ([int]$parts[0] -eq 3 -and [int]$parts[1] -ge 10)) { $PyCmd = 'py -3' }
    }
}
if (-not $PyCmd) {
    Write-Host '[错误] 未检测到 Python 3.10 或更高版本。请先安装 Python 3.10+（勾选 Add Python to PATH）后再重试。' -ForegroundColor Red
    exit 1
}
Write-Host ('[OK] 检测到可用 Python: ' + $PyCmd) -ForegroundColor Green

# 4. 安装 ppt-master 依赖并校验完整性
$UvCmd = Get-Command uv -ErrorAction SilentlyContinue
Write-Host ''
Write-Host '[步骤 1/3] 正在安装 ppt-master Python 依赖...' -ForegroundColor Cyan
if ($PyCmd -eq 'py -3') {
    & py -3 -m pip install -r $ReqFile
} else {
    & python -m pip install -r $ReqFile
}
if ($LASTEXITCODE -ne 0 -and $UvCmd) {
    Write-Host '[提示] pip 安装失败，尝试使用 uv pip install...' -ForegroundColor Yellow
    & uv pip install --system -r $ReqFile
}

Write-Host '[步骤 2/3] 正在校验 ppt-master 归属与完整性...' -ForegroundColor Cyan
if ($PyCmd -eq 'py -3') {
    & py -3 $GuardScript
} else {
    & python $GuardScript
}
if ($LASTEXITCODE -ne 0) {
    Write-Host '[错误] ppt-master 完整性校验失败，请勿修改 skills\ppt-master 内部文件。' -ForegroundColor Red
    exit 1
}
Write-Host '[OK] ppt-master 校验通过。' -ForegroundColor Green

# 5. 搭建 ppt-mcp 虚拟环境
Write-Host ''
Write-Host '[步骤 3/3] 正在搭建 ppt-mcp 运行环境...' -ForegroundColor Cyan
Push-Location $PptMcpDir
try {
    if ($UvCmd) {
        & uv sync
        if ($LASTEXITCODE -ne 0) { throw 'uv sync failed' }
    } else {
        Write-Host '[提示] 未检测到 uv，使用 python -m venv + pip 搭建环境...' -ForegroundColor Yellow
        if ($PyCmd -eq 'py -3') { & py -3 -m venv .venv } else { & python -m venv .venv }
        if ($LASTEXITCODE -ne 0) { throw 'venv creation failed' }
        & '.\.venv\Scripts\python.exe' -m pip install -e .
        if ($LASTEXITCODE -ne 0) { throw 'pip install -e . failed' }
    }
} finally {
    Pop-Location
}

$ExePath = Join-Path $PptMcpDir '.venv\Scripts\ppt-mcp.exe'
if (-not (Test-Path $ExePath)) {
    Write-Host ('[错误] 未找到生成的 ' + $ExePath) -ForegroundColor Red
    exit 1
}
Write-Host ('[OK] ppt-mcp 已就绪: ' + $ExePath) -ForegroundColor Green

# 6. 生成本机专属 MCP 配置参考文件
$JsonEscaped = $ExePath.Replace('\', '\\')
$NpxExe = if ($NpxCmd) { $NpxCmd.Source.Replace('\', '\\') } else { 'npx' }
$OutCfg = Join-Path $BundleDir '本机已生成的MCP配置.txt'

if ($IsPro) {
$CfgText = @"
================ JSON 格式（WorkBuddy / MiniMax / Claude / Cursor — 全能扩展版） ================
{
  "mcpServers": {
    "ppt-mcp": {
      "command": "$JsonEscaped",
      "args": [],
      "env": {
        "PPT_TOOL_MODE": "catalog",
        "PPT_DOWNLOAD_TIMEOUT": "15",
        "PPT_AUTO_DISMISS_DIALOG": "false"
      }
    },
    "marp-mcp": {
      "command": "$NpxExe",
      "args": ["-y", "@masaki39/marp-mcp@latest"]
    },
    "drawio": {
      "command": "$NpxExe",
      "args": ["-y", "@next-ai-drawio/mcp-server@latest"]
    }
  }
}

================ TOML 格式（OpenAI Codex: %USERPROFILE%\.codex\config.toml — 全能扩展版） ================
[mcp_servers.ppt-mcp]
command = "$JsonEscaped"
args = []

[mcp_servers.ppt-mcp.env]
PPT_TOOL_MODE = "catalog"
PPT_DOWNLOAD_TIMEOUT = "15"
PPT_AUTO_DISMISS_DIALOG = "false"

[mcp_servers.marp-mcp]
command = "$NpxExe"
args = ["-y", "@masaki39/marp-mcp@latest"]

[mcp_servers.drawio]
command = "$NpxExe"
args = ["-y", "@next-ai-drawio/mcp-server@latest"]
"@
} else {
$CfgText = @"
================ JSON 格式（WorkBuddy / MiniMax / Claude / Cursor — 轻量精锐版） ================
{
  "mcpServers": {
    "ppt-mcp": {
      "command": "$JsonEscaped",
      "args": [],
      "env": {
        "PPT_TOOL_MODE": "catalog",
        "PPT_DOWNLOAD_TIMEOUT": "15",
        "PPT_AUTO_DISMISS_DIALOG": "false"
      }
    }
  }
}

================ TOML 格式（OpenAI Codex: %USERPROFILE%\.codex\config.toml — 轻量精锐版） ================
[mcp_servers.ppt-mcp]
command = "$JsonEscaped"
args = []

[mcp_servers.ppt-mcp.env]
PPT_TOOL_MODE = "catalog"
PPT_DOWNLOAD_TIMEOUT = "15"
PPT_AUTO_DISMISS_DIALOG = "false"
"@
}

[System.IO.File]::WriteAllText($OutCfg, $CfgText, [System.Text.UTF8Encoding]::new($false))

Write-Host ''
Write-Host '==============================================================' -ForegroundColor Green
Write-Host ('  环境准备完成！(' + $EditionLabel + ')') -ForegroundColor Green
Write-Host '==============================================================' -ForegroundColor Green
Write-Host ('已生成本机配置参考: ' + $OutCfg)
Write-Host '接下来请把【AI_AUTO_DEPLOY.md】交给你的 AI 工具完成最后一步绑定即可。'
