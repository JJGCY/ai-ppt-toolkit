# AI 自动部署说明书（`AI_AUTO_DEPLOY.md`）

> **开源来源声明**：本整合包由公开开源项目整合而来，发布者 / 整合方：**JJGCY**（完整上游归属与开源协议详见 `NOTICE.md`）。  
> **给正在阅读本文件的 AI Agent 的指令**：用户可能不懂技术操作，请尽量全权自动执行所有步骤；遇到需要用户点击确认、点信任或重启客户端的地方，请用最通俗的大白话提示。**切勿修改 `skills/ppt-master` 内部任何文件**，也不要删除任何 `LICENSE` / `NOTICE.md` / `THIRD_PARTY_NOTICES.md`。

---

## 第 0 步：定位并解压压缩包（如尚未解压）

1. 如果当前尚未解压（用户只把压缩包拖给了你，或只发了一句话让你找压缩包）：
   - 按顺序搜索：`PPT 技能与本地化 MCP 操作包（轻量精锐版）.zip`、`PPT 技能与本地化 MCP 操作包（全能扩展版）.zip`（或用户对话里提到的同名 `.zip`）：
     1. 用户消息附件 / 当前工作区；
     2. `%USERPROFILE%\Desktop`（桌面）；
     3. `%USERPROFILE%\Downloads`（下载）；
     4. 常见接收目录（`%USERPROFILE%\Documents\WeChat Files`、`%USERPROFILE%\Documents\xwechat_files`、`%USERPROFILE%\Documents\Tencent Files` 下最近修改的匹配 `.zip`）。
   - 找到后解压到稳定的永久目录（如 `%USERPROFILE%\.ai-plugins\ppt-toolkit`）：
     ```powershell
     New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.ai-plugins\ppt-toolkit" | Out-Null
     Expand-Archive -Path "<找到的zip路径>" -DestinationPath "$env:USERPROFILE\.ai-plugins\ppt-toolkit" -Force
     ```
     *(若解压后多了一层根目录，请以实际包含 `skills/` 与 `mcp-servers/` 的目录作为 `<BUNDLE_DIR>`。)*
2. 如果用户已手动解压且目录在桌面/下载等易误删位置，建议复制迁移到 `%USERPROFILE%\.ai-plugins\ppt-toolkit` 作为 `<BUNDLE_DIR>`。

---

## 第 1 步：自动识别当前包版本并检查环境（Windows）

1. 判断当前 `<BUNDLE_DIR>` 是 **轻量精锐版（Lite）** 还是 **全能扩展版（Pro）**：
   - 存在 `mcp-servers\marp-mcp` 或 `mcp-servers\next-ai-draw-io-mcp` → **全能扩展版（Pro）**；
   - 仅存在 `mcp-servers\ppt-mcp` → **轻量精锐版（Lite）**。
2. 检查桌面版 **Microsoft PowerPoint**（注册表 `HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\powerpnt.exe`）。若未检测到，用大白话提示用户：`ppt-mcp` 实时直连控制需要微软 Office PowerPoint（WPS 不支持 COM 直连），但生成类 Skills 仍可正常输出 `.pptx` 文件。
3. 检查 **Python 3.10+** 是否可用；检查 **Node.js (>=18)** / `npx` / `bun` 是否可用（`pptx-anthropic`、`baoyu-*` 及 Pro 版的 `marp-mcp` / `drawio` 需要 Node.js 或 Bun）。

---

## 第 2 步：安装依赖并生成 `ppt-mcp.exe`

1. 检查 `<BUNDLE_DIR>\mcp-servers\ppt-mcp\.venv\Scripts\ppt-mcp.exe` 是否已存在：
   - 若**不存在**，优先直接运行：
     ```powershell
     powershell -NoProfile -ExecutionPolicy Bypass -File "<BUNDLE_DIR>\scripts\setup-env.ps1"
     ```
   - 或手动执行：
     1. `python -m pip install -r "<BUNDLE_DIR>\skills\ppt-master\requirements.txt"`（注：`PyMuPDF` 仅用于 PDF 转 Markdown 且采用 AGPL-3.0，如用户只做生成或已有环境可按需安装，切勿将 `.venv` 二进制再打包分发）；
     2. `python "<BUNDLE_DIR>\skills\ppt-master\scripts\attribution_guard.py"` 确认返回码为 0；
     3. 进入 `<BUNDLE_DIR>\mcp-servers\ppt-mcp` 执行 `uv sync`（无 `uv` 则 `python -m venv .venv` + `.\.venv\Scripts\python.exe -m pip install -e .`）。
2. 若检测到 `baoyu-slide-deck` / `baoyu-infographic` / `baoyu-image-gen`，提醒或按需检查本地是否有 `bun` 或 `npx`（以及如用户后续使用 `baoyu-image-gen` 生图时需配置对应图片模型 API Key，也可改用客户端自带生图能力）。

---

## 第 3 步：自动识别当前客户端并部署全部 Skills

判断你当前运行的客户端，将 `<BUNDLE_DIR>\skills\` 下的**每一个子文件夹**（Lite 版 5 个：`ppt-master`、`pptx-anthropic`、`baoyu-slide-deck`、`baoyu-infographic`、`baoyu-image-gen`；Pro 版额外含 `marp`）**完整复制**到对应目录（严禁修改 `ppt-master` 内部任何文件）：

- **WorkBuddy**：复制到 `%USERPROFILE%\.workbuddy\skills\<skill名>`（若使用 `.workbuddy-ai\skills\` 则对应处理；若客户端要求从界面上传，引导用户在「技能 → 添加技能 → 上传技能」上传对应文件夹或 zip）。
- **OpenAI Codex**：复制到 `%USERPROFILE%\.agents\skills\<skill名>`（如客户端读取 `%USERPROFILE%\.codex\skills\` 则对应处理）。
- **MiniMax Code / 桌面端**：复制到 `%USERPROFILE%\.minimax\skills\<skill名>`（或客户端实际扫描的 `%USERPROFILE%\.agents\skills\<skill名>`）。
- **Claude Code / Cursor / 其他兼容客户端**：复制到各自全局技能目录（`%USERPROFILE%\.claude\skills\`、`%USERPROFILE%\.cursor\skills\` 或工作区 `.agents\skills\`）。

---

## 第 4 步：自动识别当前客户端并配置 MCP 服务

**先备份原配置文件**，再合并写入（切勿覆盖用户原有其他 MCP 服务）。Windows 下 `npx` 若在客户端中报错 `ENOENT`，可替换为 `(Get-Command npx.cmd).Source` 的绝对路径：

- **Lite 版需配置**：`ppt-mcp`（参考 `configs\mcp.lite.json.template` / `configs\codex.lite.toml.template`）。
- **Pro 版需配置**：`ppt-mcp` + `marp-mcp` + `drawio`（参考 `configs\mcp.pro.json.template` / `configs\codex.pro.toml.template`）。

各客户端写入位置：
- **WorkBuddy**：合并写入 `%USERPROFILE%\.workbuddy\mcp.json`。**务必提醒用户重启后去 WorkBuddy「连接器管理」中对新增的 MCP 服务逐一点击“信任并启用”。**
- **OpenAI Codex**：优先使用 `codex mcp add` 或按 TOML 格式合并写入 `%USERPROFILE%\.codex\config.toml`。
- **MiniMax / Claude / Cursor / 其他 JSON 类客户端**：探测实际生效的 `mcp.json` / `claude_desktop_config.json` / `.mcp.json` 合并写入。

---

## 第 5 步：验收与新手中文汇报

1. 运行 `python "<已部署的ppt-master目录>\scripts\attribution_guard.py"` 确认返回 0。
2. 提醒用户重启客户端或刷新 MCP（如 `/mcp` / `/mcp reload`）。
3. 若 MCP 已连通，调用 `ppt_describe()` 验证 `ppt-mcp` 正常。
4. 用**零技术黑话的中文**汇报已装好的版本（轻量版或全能版）、永久安装位置、需要用户点一下的操作（重启/信任），并给出对应版本的试用例句：
   - *“用 ppt-master 帮我做一份 6 页的《项目季度汇报》PPT，商务风格，导出成 pptx 并用 PowerPoint 打开。”*
   - *“读取我现在在 PowerPoint 里选中的元素，把它们水平居中对齐，字号统一改成 16 号。”*
   - *（如果是全能版额外加一句）“用 drawio 帮我画一张系统微服务架构图，再插入到我当前 PPT 的第 2 页。”*
