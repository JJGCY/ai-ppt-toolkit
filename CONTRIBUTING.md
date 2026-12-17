# 贡献指南 / Contributing Guide

欢迎大家一起完善这套多 Agent 通用 PPT 整合包！由于本仓库定位于**开源项目整合与一键部署适配**，提交 Issue 或 PR 时请共同遵守以下社区原则：

## 1. 欢迎贡献的内容
- 适配更多 AI 客户端（如新的桌面端 / CLI Agent）的 MCP 配置模板与部署说明；
- 优化 `scripts/setup-env.ps1`、`AI_AUTO_DEPLOY.md` 的跨环境兼容性与排错提示；
- 完善中英文文档、FAQ 与使用示例；
- 推荐能力互补的优质开源 PPT Skill 或 MCP 项目。

## 2. 严格的开源协议红线（必读）
为了保护整合包与所有下游用户的合规安全，本仓库**仅收录**以下宽松开源协议的项目：
- ✅ `MIT`、`Apache-2.0`、`BSD-2-Clause` / `BSD-3-Clause`、`ISC`、`CC0`、`CC BY 4.0`（须保留署名）
- ❌ **不收录** `GPL`、`AGPL`、`CC BY-NC`、无 `LICENSE` 文件的项目，以及逆向第三方商业服务的非官方项目；
- ❌ **严禁**提交 `.venv`、`node_modules`、`PyMuPDF` 二进制、`.env` 或包含个人路径的文件；
- ❌ **严禁**删除或篡改任何上游项目的 `LICENSE`、`NOTICE`、`SPONSORS.md` 或 `ppt-master` 的 `attribution_guard.py`。

## 3. 上游功能 Bug 反馈说明
如果是上游引擎本身的 Bug（而非本整合包的安装/配置问题），建议直接前往对应的上游官方仓库提交 Issue，详见 [NOTICE.md](NOTICE.md)。
