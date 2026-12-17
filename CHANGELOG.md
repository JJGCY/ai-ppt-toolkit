# 更新日志 / Changelog

## [v1.0.0] - 2026-12-17

### 首次开源整合发布 / Initial Release
- **整合者**：`JJGCY`（以开源社区整合者身份发布，本 Git 仓库仅含整合层代码与文档，核心能力全部源自上游开源项目，详见 `NOTICE.md`）。
- **推出两个按需下载的发行版本**：
  - **轻量精锐版（Lite）**：整合 `hugohe3/ppt-master` (v7.2.0, MIT)、`ykuwai/ppt-mcp` (v3.6.1, MIT)、`JimLiu/baoyu-skills` 精选 3 项（`baoyu-slide-deck`、`baoyu-infographic`、`baoyu-image-gen`, MIT）与 `anthropics/skills` 的 `skills/pptx` (Apache-2.0)。
  - **全能扩展版（Pro）**：在轻量版基础上新增 `DayuanJiang/next-ai-draw-io` 的 `@next-ai-drawio/mcp-server` (v0.4.15, Apache-2.0) 与 `masaki39/marp-mcp` (v1.7.1, MIT)。
- **多 Agent 通用部署能力**：
  - 提供内置自举说明 `AI_AUTO_DEPLOY.md`，支持 WorkBuddy、OpenAI Codex、MiniMax Code / 桌面端、Claude Code / Desktop、Cursor 等客户端全自动安装与配置合并；
  - 提供 Windows 一键环境准备脚本 `一键安装环境.bat` + `scripts/setup-env.ps1` 及可复现打包脚本 `scripts/build-releases.ps1`；
  - 提供完整的简体中文（`README.md`）与英文（`README_EN.md`）双语说明文档、完整 `NOTICE.md` 归属台账及 GitHub Issue/PR 模板。
