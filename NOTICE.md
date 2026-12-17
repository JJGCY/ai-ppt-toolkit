# 整合者声明与第三方开源归属清单（NOTICE）

> **核心声明**：本整合包完全由公开开源项目整合而来。  
> **发布者 / 整合者：`JJGCY`**

### 角色与版权边界说明

1. **本人仅为整合者**：本人（`JJGCY`）只是一位喜欢使用 AI 工具的普通大学生，平时为了方便自己制作 PPT，发现开源社区里的优秀项目比较分散、配置繁琐，因此整理出本整合包方便大家按需一键下载。本人**绝非**以下任何上游 PPT 技能、转换引擎或 MCP 服务端的作者。
2. **本人的原创范围仅限整合层代码**：本 Git 仓库**仅包含**本人编写的跨客户端自动部署与拉取脚本（`scripts/`、`一键安装环境.bat`）、上游清单（`manifests/upstream.json`）、多端配置模板（`configs/`）以及中英文傻瓜式部署引导文档（`README.md`、`README_EN.md`、`AI_AUTO_DEPLOY.md`、`NOTICE.md`），**不包含上游项目源码复制**。根目录 `LICENSE`（MIT）**仅适用于上述整合层代码与文档**。
3. **上游资源归属与致谢**：`skills/` 与 `mcp-servers/` 目录下的所有代码、提示词、图标、音效与配置文件均直接整合自公开开源仓库，版权、荣誉与许可条款完全归属各自原作者。衷心感谢各位原作者的开源贡献！本人绝不宣称对任何上游代码拥有原创版权，且完整保留了上游原始 `LICENSE`、`NOTICE`、`SPONSORS.md` 与第三方声明。
4. **如有任何原作者对本整合包的收录方式存在异议或希望移除/调整署名**：请直接在本仓库提交 Issue，本人将在看到后第一时间配合修改或下架。

---

## 一、上游开源项目清单

| 本地目录 | 项目名称 | 原作者 / 组织 | GitHub 原仓库 | 版本 | 开源协议 | 整合修改说明 |
|---|---|---|---|---|---|---|
| `skills/ppt-master/` | **PPT Master** | Hugo He | <https://github.com/hugohe3/ppt-master> | v7.2.0 | **MIT** | 完整保留原目录与 `LICENSE`、`SPONSORS.md`、`SPONSORS_CN.md`、`attribution_guard.py`，**未修改内部任何文件** |
| `skills/pptx-anthropic/` | **Anthropic PPTX Skill** | Anthropic | <https://github.com/anthropics/skills> (`skills/pptx`) | — | **Apache-2.0** | 完整保留原 `LICENSE.txt` 与脚本，仅将目录从 `skills/pptx` 归类重命名为 `skills/pptx-anthropic` |
| `skills/baoyu-slide-deck/`<br>`skills/baoyu-infographic/`<br>`skills/baoyu-image-gen/` | **Baoyu Skills（精选 PPT/信息图/生图）** | Jim Liu（宝玉） | <https://github.com/JimLiu/baoyu-skills> | v1.117.4 / v2.2.0 | **MIT** | 仅提取上述 3 个相关技能目录并附带原仓库 `LICENSE`，未改动核心逻辑 |
| `mcp-servers/ppt-mcp/` | **ppt-mcp** | ykuwai | <https://github.com/ykuwai/ppt-mcp> | v3.6.1 | **MIT** | 完整保留原源码与 `LICENSE`，移除本地缓存与虚拟环境 |
| `mcp-servers/marp-mcp/`<br>`skills/marp/` *(仅全能扩展版)* | **marp-mcp** | masaki39 | <https://github.com/masaki39/marp-mcp> | v1.7.1 | **MIT** | 完整保留原源码、`skills/marp` 与 `LICENSE` |
| `mcp-servers/next-ai-draw-io-mcp/` *(仅全能扩展版)* | **Next AI Draw.io MCP Server** | DayuanJiang | <https://github.com/DayuanJiang/next-ai-draw-io> (`packages/mcp-server`) | v0.4.15 | **Apache-2.0** | 提取官方独立 `packages/mcp-server` 子包并附带原仓库根目录 `LICENSE`，未改动源码 |

---

## 二、下游再分发与子依赖特别提示（合规必读）

1. **`PyMuPDF`（AGPL-3.0）依赖说明**：
   - `skills/ppt-master/requirements.txt` 中包含可选依赖 `PyMuPDF>=1.23.0`（仅用于 `pdf_to_md.py` 将 PDF 转为 Markdown），该库采用 **AGPL-3.0** 协议（Artifex 另提供商业许可）。
   - 本仓库及发行压缩包**不预打包**任何 `.venv` 或 `PyMuPDF` 二进制文件；用户在本地运行安装脚本时按需安装，如需二次打包为含二进制的商业或离线发行版，请自行移除 `PyMuPDF` 或遵守 AGPL-3.0 条款。
2. **`ppt-master` 内置第三方素材协议**：
   - 图标库（见 `skills/ppt-master/templates/icons/THIRD_PARTY_NOTICES.md`）：含 **CC BY 4.0**（`chunk-filled`，Noah Jacobus）、**MIT**（Tabler Icons、Phosphor Icons）与 **CC0 1.0**（`simple-icons`，注：Simple Icons 明确声明不包含各公司品牌商标授权）。
   - 音效库（见 `skills/ppt-master/templates/sounds/THIRD_PARTY_NOTICES.md`）：**CC0 1.0**（Kenney、BigSoundBank）。
   - 几何预设数据（见 `skills/ppt-master/scripts/pptx_shapes/data/NOTICE.md`）：Apache POI（**Apache-2.0**）与 Open-XML-SDK（**MIT**）。
3. **Apache-2.0 声明保留**：
   - 使用或再分发 `skills/pptx-anthropic` 与 `mcp-servers/next-ai-draw-io-mcp` 时，请勿删除其目录中的 `LICENSE` / `LICENSE.txt` 及相关版权声明。
