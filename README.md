<div align="center">

# 🎨 PPT 技能与本地化 MCP 一键整合包（多 Agent 通用版）

**简体中文** | [English](README_EN.md)

[![License: MIT](https://img.shields.io/badge/Integration%20License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11-0078d4.svg)](#环境要求)
[![Agents](https://img.shields.io/badge/Agents-WorkBuddy%20%7C%20Codex%20%7C%20MiniMax%20%7C%20Claude%20%7C%20Cursor-blueviolet.svg)](#支持的-ai-客户端)
[![Editions](https://img.shields.io/badge/Editions-Lite%20%26%20Pro-orange.svg)](#两个发行版本怎么选)

*将社区最优秀的开源 PPT 生成 Skills 与本地 Microsoft PowerPoint 直连 MCP 整合为一站式工具包，支持按需下载与 AI 一键自动部署。*

</div>

---

## 📢 整合者声明（致每一位访客与上游作者）

> **大家好！本人（`JJGCY`）只是一位喜欢使用和折腾 AI 工具的普通大学生。**
>
> 平时为了方便自己做课程汇报、答辩和日常 PPT，我发现开源社区里优秀的 PPT 生成技能、排版工作流和本地 PowerPoint 控制 MCP 非常多，但它们分散在不同的仓库、使用不同的依赖和配置格式，每次给不同的 AI 客户端配置起来都很折腾，对不太懂技术的同学和朋友来说门槛更高。
>
> 因此，我**仅仅作为一名整合者**，编写了一套跨客户端自动化整合脚本、上游拉取清单、多端配置模板与傻瓜式中文/英文部署说明（本 Git 仓库**仅包含** `scripts/`、`manifests/`、`configs/`、`AI_AUTO_DEPLOY.md` 与文档，**不把上游项目源码复制到本仓库 Git 历史中**），并在 Releases 提供可直接按需下载的整合包，方便自己，也分享给有同样需要的朋友。
>
> **郑重声明**：
> 1. **本人绝非以下任何核心 PPT 技能、转换引擎或 MCP 服务端的作者**，本整合包的核心能力**100% 源自下方列出的优秀开源项目**；
> 2. **衷心感谢每一位上游开源作者的无私分享！** 没有他们卓越的原创工作，就没有这个整合包；
> 3. 本仓库严格遵守上游各项目的 **MIT / Apache-2.0** 开源协议，完整保留了原作者版权声明、原 `LICENSE`、`NOTICE`、`SPONSORS.md` 及第三方归属声明，不修改核心归属校验逻辑；
> 4. **如果这个整合包帮到了你，请务必点击下方链接，优先前往各位原作者的 GitHub 仓库点亮 ⭐ Star，支持真正的创作者！**
> 5. 如任何上游作者对本整合包的收录方式、署名展示或目录结构有任何建议或异议，请随时提交 Issue，本人将在看到后第一时间配合修改或下架。

---

## 🌟 致谢上游开源项目（本整合包仅整合了以下资源）

| 组件 | 上游项目与作者 | 版本 | 开源协议 | 核心作用 |
|---|---|---|---|---|
| **PPT Master** | [hugohe3/ppt-master](https://github.com/hugohe3/ppt-master) · **Hugo He** | v7.2.0 | MIT | 文档 / 主题 / 图片 → SVG → **原生可编辑 DrawingML `.pptx`** |
| **ppt-mcp** | [ykuwai/ppt-mcp](https://github.com/ykuwai/ppt-mcp) · **ykuwai** | v3.6.1 | MIT | 160 个工具通过 COM / Apple Events **实时直连控制本机 Microsoft PowerPoint** |
| **Baoyu Skills（精选 3 项）** | [JimLiu/baoyu-skills](https://github.com/JimLiu/baoyu-skills) · **Jim Liu（宝玉）** | v1.117.4 / v2.2.0 | MIT | `baoyu-slide-deck`（视觉向幻灯片组图）+ `baoyu-infographic`（专业信息图）+ `baoyu-image-gen` |
| **Anthropic PPTX Skill** | [anthropics/skills](https://github.com/anthropics/skills)（`skills/pptx`）· **Anthropic** | — | Apache-2.0 | 基于 `pptxgenjs` 与原生 OOXML 拆包，擅长**直接改写现有企业 `.pptx` 模板** |
| **Next AI Draw.io MCP** *(全能扩展版)* | [DayuanJiang/next-ai-draw-io](https://github.com/DayuanJiang/next-ai-draw-io) · **DayuanJiang** | v0.4.15 | Apache-2.0 | AI 对话实时绘制 **draw.io 架构图、流程图、技术拓扑图** |
| **Marp MCP** *(全能扩展版)* | [masaki39/marp-mcp](https://github.com/masaki39/marp-mcp) · **masaki39** | v1.7.1 | MIT | Markdown **1 分钟极速生成结构化幻灯片** |

> 完整的版权归属、目录修改说明与子依赖（如 `PyMuPDF`、图标/音效第三方素材）披露详见 [NOTICE.md](NOTICE.md)。

---

## ✨ 整合包特色

- **多引擎互补，覆盖 PPT 全链路**：既能从零生成高精度可编辑原生 `.pptx`（`ppt-master`），也能改写现成公司模板（`pptx-anthropic`）、制作高颜值视觉信息图（`baoyu-*`）、画架构流程图（`drawio`）、Markdown 极速出片（`marp`），最后还能直接连上本机 PowerPoint 窗口实时微调选中元素（`ppt-mcp`）。
- **多 Agent 通用适配**：内置 JSON（WorkBuddy / MiniMax / Claude / Cursor 等）与 TOML（Codex）双格式配置模板，一份包通用主流桌面端与命令行 Agent。
- **AI 自举傻瓜式部署**：包内自带 `AI_AUTO_DEPLOY.md`，不懂技术的朋友甚至**不用手动解压**，把压缩包和一句话发给 AI，由 AI 全权完成环境检查、依赖安装与配置文件合并。
- **严谨的开源合规**：所有纳入组件均为 MIT / Apache-2.0，主动剔除 GPL/AGPL 强传染源码与逆向工具，不预打包 `.venv` 或 `PyMuPDF` 二进制。

---

## 📦 两个发行版本怎么选？

在 GitHub **Releases** 页面按需下载即可：

| 对比维度 | 🪶 轻量精锐版（Lite）— 新手 / 日常汇报首选 | 🚀 全能扩展版（Pro）— 程序员 / 方案 / 科研进阶 |
|---|---|---|
| **压缩包文件名** | `PPT 技能与本地化 MCP 操作包（轻量精锐版）.zip` | `PPT 技能与本地化 MCP 操作包（全能扩展版）.zip` |
| **包含 Skills** | `ppt-master`、`pptx-anthropic`、`baoyu-slide-deck`、`baoyu-infographic`、`baoyu-image-gen` | 轻量版全部 + `marp` |
| **包含 MCP 服务** | `ppt-mcp`（直连本机微软 PowerPoint） | `ppt-mcp` + `marp-mcp` + `drawio` |
| **适合场景** | 课程汇报、述职总结、改现成模板、一键精修 PPT | 在轻量版基础上，额外需要画系统架构图、流程图或 Markdown 极速做片 |

---

## 💻 环境要求

- **操作系统**：Windows 10 / 11（`ppt-mcp` 也支持 macOS Apple Events，本仓库一键脚本目前主要针对 Windows 优化）
- **PowerPoint 软件**：桌面版 **Microsoft PowerPoint**（`ppt-mcp` 实时直连依赖微软 Office COM 接口；WPS 暂不支持 COM 直连，但生成类 Skills 仍可正常输出 `.pptx` 文件）
- **Python**：Python **3.10+**（建议同时安装 [uv](https://docs.astral.sh/uv/)，未安装时脚本会自动使用 `venv + pip` 兜底）
- **Node.js / Bun**：Node.js **>= 18**（使用 `pptx-anthropic`、`baoyu-*` 及全能版 `marp-mcp` / `drawio` 时需要）

### 支持的 AI 客户端

支持任何具备 **第三方 `SKILL.md` 加载 + 本地命令执行 + 标准 MCP 客户端** 能力的 AI 工具，包括但不限于：
- **WorkBuddy**（腾讯云桌面端）
- **OpenAI Codex**（CLI / App）
- **MiniMax Code / MiniMax 桌面端**
- **Claude Code / Claude Desktop**
- **Cursor / OpenCode / Antigravity** 等

---

## 🚀 快速开始（3 分钟上手）

### 方式一：最省事懒人法（推荐，直接交给 AI 全自动安装）

1. 前往本仓库 **Releases** 下载你需要的版本（轻量版或全能版），把压缩包放在桌面、下载目录或直接留在接收文件夹里（**不用自己解压**）。
2. 打开你常用的 AI 软件（WorkBuddy / Codex / MiniMax / Claude / Cursor），能拖压缩包进对话框就拖进去，拖不进去也没关系。
3. 把下面这段指令完整复制发给 AI，途中遇到安全确认弹窗点 **允许**，最后按 AI 提示重启客户端即可：

```text
请帮我自动部署我收到的 PPT 工具包：
1. 如果我还没有解压，请先在我当前发给你的附件、工作区、桌面、下载目录或微信/QQ接收文件夹里找到对应的 PPT 工具压缩包（如 `PPT 技能与本地化 MCP 操作包（轻量精锐版）.zip` 或 `PPT 技能与本地化 MCP 操作包（全能扩展版）.zip`），把它解压到永久目录 `%USERPROFILE%\.ai-plugins\ppt-toolkit`；
2. 读取包里的 `AI_AUTO_DEPLOY.md`，严格按其中步骤自动完成：识别当前属于轻量版还是全能版 -> 检查本机微软 PowerPoint、Python 与 Node.js 环境 -> 运行 `scripts\setup-env.ps1` -> 自动识别你当前属于哪个 AI 客户端（WorkBuddy / Codex / MiniMax / Claude / Cursor 等）-> 部署包内所有 Skills（严禁改动 `ppt-master` 内部文件）-> 备份原配置后合并写入对应 MCP 服务 -> 运行 `attribution_guard.py` 与 `ppt_describe()` 验收；
3. 我不太懂电脑操作，过程中凡是需要我点确认弹窗、点信任或重启客户端的地方，请直接用最通俗的大白话告诉我点哪里，完成后给我几个可以直接试用的示例指令。
```

### 方式二：手动预处理（适合喜欢自己掌控步骤的用户）

1. 将下载的压缩包解压到一个固定纯英文目录（例如 `D:\AI-PPT-Plugins`）。
2. 双击运行根目录的 **`一键安装环境.bat`**，脚本会自动检测当前版本、安装依赖、校验 `ppt-master` 完整性、构建 `ppt-mcp.exe`，并生成一份填好本机真实路径的 **`本机已生成的MCP配置.txt`**（同时包含 JSON 与 Codex TOML 格式）。
3. 将 `skills/` 下的子文件夹复制到你客户端的 Skills 目录，并将 `本机已生成的MCP配置.txt` 里的内容合并到客户端的 MCP 配置文件中，重启生效。

---

## 📂 仓库目录结构（纯整合代码架构）

本 Git 仓库**只存放整合编排代码与文档**，不提交任何上游项目源码；上游项目由 `scripts/fetch-upstream.ps1` 实时从官方仓库拉取，成品包直接发布在 GitHub **Releases**：

```text
.
├── .github/                         # Issue / PR 模板（含上游原作者反馈专属通道）
├── LICENSE                          # MIT 协议（仅覆盖整合方 JJGCY 编写的脚本与文档）
├── NOTICE.md                        # 完整整合者声明与第三方开源归属清单
├── README.md                        # 简体中文完整说明（本文件）
├── README_EN.md                     # English Documentation
├── CONTRIBUTING.md                  # 贡献指南与开源协议红线
├── CHANGELOG.md                     # 版本更新日志
├── AI_AUTO_DEPLOY.md                # 内置 AI 自举全自动部署说明书
├── 一键安装环境.bat                  # Windows 双击环境准备入口
├── manifests/
│   └── upstream.json                # 6 个上游开源项目的官方仓库清单与协议元数据
├── configs/                         # 多端 MCP 配置模板（JSON + Codex TOML，分 Lite / Pro）
└── scripts/
    ├── fetch-upstream.ps1           # 实时从各上游官方 GitHub 拉取源码并校验完整性
    ├── setup-env.ps1                # Windows 自动化环境检查与依赖安装脚本
    └── build-releases.ps1           # 一键复现打包 Lite / Pro 两个发行版 zip
```

---

## 🛠️ 从源码复现构建两个发行版

如果你克隆了本仓库并想自己在本地实时拉取最新上游源码、生成「轻量精锐版」和「全能扩展版」两个 `.zip`，只需在仓库根目录依次执行：

```powershell
# 1. 从各上游官方 GitHub 实时拉取源码并校验 ppt-master 完整性
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\fetch-upstream.ps1

# 2. 打包生成轻量精锐版与全能扩展版 zip（输出到 dist-releases/）
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\build-releases.ps1
```

---

## ❓ 常见问题（FAQ）

- **Q1：我电脑只装了 WPS，没有微软 PowerPoint 能用吗？**
  - 生成类技能（`ppt-master`、`pptx-anthropic`、`baoyu-*`、`marp`）可以正常生成原生 `.pptx` 文件供 WPS 打开；但 **`ppt-mcp` 的实时直连控制** 依赖微软 Office COM 接口，需要桌面版 Microsoft PowerPoint。
- **Q2：WorkBuddy 配置好之后为什么没看到工具？**
  - WorkBuddy 在修改 `%USERPROFILE%\.workbuddy\mcp.json` 并重启后，需要打开软件里的 **「连接器管理」**，对新增的 MCP 服务点击一次 **“信任并启用”**。
- **Q3：为什么仓库里没有预装好 `.venv`？**
  - 一方面 `.venv` 包含本机绝对路径无法跨电脑运行；另一方面 `ppt-master` 的可选 PDF 解析依赖 `PyMuPDF` 采用 **AGPL-3.0** 协议，不预打包二进制可避免开源协议传染风险，由用户在本地运行安装脚本时按需安装。
- **Q4：使用 `baoyu-slide-deck` / `baoyu-infographic` 生成配图时需要什么？**
  - 如果你的 AI 客户端自带生图能力（如 Codex `imagegen`、Cursor `GenerateImage`），会自动调用；否则可通过包内自带的 `baoyu-image-gen` 按指引配置对应生图模型 API Key。

---

## ⚖️ 开源协议与社区伦理

- 本仓库根目录的 [LICENSE](LICENSE)（MIT）**仅适用于整合方 `JJGCY` 编写的整合脚本、配置模板与说明文档**。
- 所有上游开源项目的版权、协议与第三方声明完全保持原样，详见 [NOTICE.md](NOTICE.md)。
- 再次向 **Hugo He、ykuwai、Jim Liu（宝玉）、Anthropic、DayuanJiang、masaki39** 及所有开源贡献者致敬！
