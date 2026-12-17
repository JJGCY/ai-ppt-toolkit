<div align="center">

# 🎨 All-in-One PPT Skills & Local PowerPoint MCP Bundle (Multi-Agent)

[简体中文](README.md) | **English**

[![License: MIT](https://img.shields.io/badge/Integration%20License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11-0078d4.svg)](#prerequisites)
[![Agents](https://img.shields.io/badge/Agents-WorkBuddy%20%7C%20Codex%20%7C%20MiniMax%20%7C%20Claude%20%7C%20Cursor-blueviolet.svg)](#supported-ai-agents)
[![Editions](https://img.shields.io/badge/Editions-Lite%20%26%20Pro-orange.svg)](#choosing-an-edition-lite-vs-pro)

*A curated, one-click open-source integration bundle combining top AI presentation Skills with live local Microsoft PowerPoint MCP control across modern AI Agents.*

</div>

---

## 📢 Integrator Statement & Gratitude to Upstream Authors

> **Hi! I (`JJGCY`) am simply a university student who loves using and exploring AI tools.**
>
> While making presentations for coursework, research reports, and daily projects, I found that many amazing open-source PPT Skills and MCP servers are scattered across different repositories with different setup steps and configuration formats. Configuring them one by one—especially for non-technical friends and classmates—was tedious.
>
> So I created this repository **strictly as an integrator**. This Git repository contains **ONLY my cross-agent setup & upstream-fetch scripts, manifest, configuration templates, and bilingual beginner-friendly guides** (`scripts/`, `manifests/`, `configs/`, `AI_AUTO_DEPLOY.md`, and docs)—**no upstream source code is duplicated into this Git history**—while pre-assembled Lite & Pro archives are provided in **GitHub Releases** for one-click download.
>
> **Important Notice**:
> 1. **I am NOT the author of any core PPT generation engine, Skill, or MCP server included here.** All core capabilities come **100% from the open-source projects listed below**.
> 2. **Heartfelt thanks to all upstream open-source authors and contributors!** This bundle only exists because of their generous open-source work.
> 3. This repository strictly respects every upstream **MIT / Apache-2.0** license, preserving all original copyright notices, `LICENSE` files, `NOTICE` files, `SPONSORS.md`, and third-party attributions untouched.
> 4. **If you find this toolkit helpful, please click the links below and ⭐ Star the original repositories first to support the true creators!**
> 5. If any upstream author has concerns, suggestions, or would like any attribution adjusted or removed, please open an Issue and I will respond and comply immediately.

---

## 🌟 Credits & Upstream Open-Source Projects

This bundle **only integrates** the following publicly available open-source resources:

| Component | Upstream Project & Author | Version | License | What It Does |
|---|---|---|---|---|
| **PPT Master** | [hugohe3/ppt-master](https://github.com/hugohe3/ppt-master) · **Hugo He** | v7.2.0 | MIT | Turns topics, docs, PDFs, or images into **natively editable DrawingML `.pptx`** via SVG |
| **ppt-mcp** | [ykuwai/ppt-mcp](https://github.com/ykuwai/ppt-mcp) · **ykuwai** | v3.6.1 | MIT | 160 tools for **live real-time Microsoft PowerPoint control** via COM / Apple Events |
| **Baoyu Skills (Selected 3)** | [JimLiu/baoyu-skills](https://github.com/JimLiu/baoyu-skills) · **Jim Liu** | v1.117.4 / v2.2.0 | MIT | `baoyu-slide-deck` (visual slide decks) + `baoyu-infographic` (high-density infographics) + `baoyu-image-gen` |
| **Anthropic PPTX Skill** | [anthropics/skills](https://github.com/anthropics/skills) (`skills/pptx`) · **Anthropic** | — | Apache-2.0 | Native OOXML unpacking & `pptxgenjs` workflow, great for **editing existing `.pptx` templates** |
| **Next AI Draw.io MCP** *(Pro only)* | [DayuanJiang/next-ai-draw-io](https://github.com/DayuanJiang/next-ai-draw-io) · **DayuanJiang** | v0.4.15 | Apache-2.0 | Live AI-generated **draw.io architecture diagrams & flowcharts** |
| **Marp MCP** *(Pro only)* | [masaki39/marp-mcp](https://github.com/masaki39/marp-mcp) · **masaki39** | v1.7.1 | MIT | Fast **Markdown-to-slides** workflow via Marp |

> Full attribution, directory notes, and third-party dependency disclosures (including optional `PyMuPDF` AGPL-3.0 and bundled icon/sound notices) are documented in [NOTICE.md](NOTICE.md).

---

## ✨ Highlights

- **Complementary End-to-End PPT Workflow**: Generate editable decks from scratch (`ppt-master`), modify existing corporate templates (`pptx-anthropic`), craft rich infographics (`baoyu-*`), draw technical architecture diagrams (`drawio`), draft quick Markdown slides (`marp`), and live-edit an open PowerPoint window (`ppt-mcp`).
- **Multi-Agent Ready**: Ships with both JSON (`WorkBuddy`, `MiniMax`, `Claude`, `Cursor`) and TOML (`OpenAI Codex`) MCP config templates.
- **AI Self-Bootstrapping Deployment**: Includes `AI_AUTO_DEPLOY.md`—non-technical users don't even have to unzip manually; just hand the archive and one short prompt to their AI Agent.
- **Clean Open-Source Compliance**: Only MIT and Apache-2.0 projects are included; GPL/AGPL repositories and reverse-engineered wrappers are excluded, and no pre-built `.venv` or `PyMuPDF` binaries are bundled.

---

## 📦 Choosing an Edition (Lite vs. Pro)

Download the edition that fits your needs from **GitHub Releases**:

| Feature | 🪶 **Lite Edition** (Recommended for Beginners) | 🚀 **Pro Edition** (For Developers & Power Users) |
|---|---|---|
| **Release Archive** | `PPT 技能与本地化 MCP 操作包（轻量精锐版）.zip` | `PPT 技能与本地化 MCP 操作包（全能扩展版）.zip` |
| **Included Skills** | `ppt-master`, `pptx-anthropic`, `baoyu-slide-deck`, `baoyu-infographic`, `baoyu-image-gen` | All Lite Skills + `marp` |
| **Included MCP Servers** | `ppt-mcp` (Live PowerPoint control) | `ppt-mcp` + `marp-mcp` + `drawio` |
| **Best For** | Class reports, business decks, template editing, live PowerPoint refinement | Everything in Lite + system architecture diagrams & rapid Markdown slides |

---

## 💻 Prerequisites

- **OS**: Windows 10 / 11 (`ppt-mcp` also supports macOS Apple Events; helper scripts here are currently tuned for Windows)
- **Microsoft PowerPoint**: Desktop **Microsoft PowerPoint** is required for `ppt-mcp` live COM control (WPS does not support COM live control, though slide-generation Skills still export `.pptx` files normally)
- **Python**: Python **3.10+** ([uv](https://docs.astral.sh/uv/) recommended; falls back to `python -m venv` + `pip` automatically)
- **Node.js / Bun**: Node.js **>= 18** (needed for `pptx-anthropic`, `baoyu-*`, and Pro's `marp-mcp` / `drawio`)

### Supported AI Agents

Works with any AI Agent supporting **third-party `SKILL.md` loading + local command execution + standard MCP**:
- **WorkBuddy**
- **OpenAI Codex** (CLI / App)
- **MiniMax Code / MiniMax Desktop**
- **Claude Code / Claude Desktop**
- **Cursor / OpenCode / Antigravity**, etc.

---

## 🚀 Quick Start

### Option 1: AI Auto-Deploy (Easiest — No Manual Unzip Needed)

1. Download either the **Lite** or **Pro** `.zip` from Releases and save it anywhere (Desktop, Downloads, etc.).
2. Open your AI Agent (WorkBuddy / Codex / MiniMax / Claude / Cursor). Drag the `.zip` into chat if supported, or simply leave it on Desktop/Downloads.
3. Paste the following prompt to your AI Agent (click **Allow** if prompted to run setup commands, then restart your client when done):

```text
Please automatically deploy the PPT toolkit archive I downloaded:
1. If I haven't extracted it yet, locate the downloaded PPT toolkit `.zip` (in my attachment, workspace, Desktop, Downloads, or chat downloads folder) and extract it to a permanent folder `%USERPROFILE%\.ai-plugins\ppt-toolkit`;
2. Read `AI_AUTO_DEPLOY.md` inside the package and follow all steps: detect Lite vs. Pro edition -> check Microsoft PowerPoint, Python, and Node.js -> run `scripts\setup-env.ps1` -> detect which AI client you are running in (WorkBuddy / Codex / MiniMax / Claude / Cursor, etc.) -> install all included Skills (never modify files inside `skills/ppt-master`) -> back up and merge the MCP server config -> verify with `attribution_guard.py` and `ppt_describe()`;
3. Explain any manual confirmation, trust toggle, or restart step in plain language, and finish with 2 ready-to-try example prompts.
```

### Option 2: Manual Pre-Setup

1. Extract the `.zip` to a permanent ASCII folder (e.g., `D:\AI-PPT-Plugins`).
2. Double-click **`一键安装环境.bat`** to install dependencies, verify `ppt-master`, build `ppt-mcp.exe`, and generate `本机已生成的MCP配置.txt` (both JSON and Codex TOML formats with your exact local paths).
3. Copy the folders inside `skills/` to your client's skills directory, merge the generated MCP config into your client's config file, and restart.

---

## 📂 Repository Structure (Pure Integration Layer)

This Git repository stores **only the integration scripts, templates, manifest, and docs**—no copied upstream source files. Upstream repos are fetched dynamically via `scripts/fetch-upstream.ps1`, and pre-built archives are attached to **GitHub Releases**:

```text
.
├── .github/                         # Issue & PR templates (including Upstream Author Notice)
├── LICENSE                          # MIT License (covers ONLY integration scripts, templates & docs by JJGCY)
├── NOTICE.md                        # Full integrator statement & third-party open-source attribution ledger
├── README.md                        # Simplified Chinese documentation
├── README_EN.md                     # English documentation (this file)
├── CONTRIBUTING.md                  # Contribution guide & license boundaries
├── CHANGELOG.md                     # Release changelog
├── AI_AUTO_DEPLOY.md                # Built-in AI self-bootstrapping deployment guide
├── 一键安装环境.bat                  # Windows double-click environment setup launcher
├── manifests/
│   └── upstream.json                # Machine-readable registry of all 6 upstream GitHub repos
├── configs/                         # Multi-agent MCP config templates (JSON & Codex TOML, Lite & Pro)
└── scripts/
    ├── fetch-upstream.ps1           # Fetches fresh official upstream repos & runs attribution_guard.py
    ├── setup-env.ps1                # Windows environment checker & dependency installer
    └── build-releases.ps1           # Reproducible release packager for Lite & Pro archives
```

---

## 🛠️ Building Release Archives from Source

To fetch fresh official upstream repos and reproduce both the Lite and Pro `.zip` archives locally:

```powershell
# 1. Fetch upstream open-source repos and verify ppt-master integrity
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\fetch-upstream.ps1

# 2. Build Lite & Pro release archives into dist-releases/
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\build-releases.ps1
```

---

## ❓ FAQ

- **Q1: Can I use this with WPS Office instead of Microsoft PowerPoint?**
  - Slide-generation Skills (`ppt-master`, `pptx-anthropic`, `baoyu-*`, `marp`) produce standard `.pptx` files that WPS can open. However, **`ppt-mcp` live control** uses Microsoft PowerPoint's COM API and requires desktop Microsoft PowerPoint.
- **Q2: Why don't the MCP tools appear in WorkBuddy right away?**
  - After updating `%USERPROFILE%\.workbuddy\mcp.json` and restarting WorkBuddy, open **Connector Management (连接器管理)** and click **Trust & Enable** on the newly added MCP servers.
- **Q3: Why isn't `.venv` pre-bundled in the release ZIPs?**
  - Virtual environments contain machine-specific paths and are not portable. Additionally, `ppt-master`'s optional PDF converter uses `PyMuPDF` (**AGPL-3.0**); keeping dependencies installed locally on demand avoids bundling AGPL binaries in the release archive.

---

## ⚖️ License & Open-Source Ethics

- The root [LICENSE](LICENSE) (MIT) applies **only** to the integration scripts, templates, and documentation authored by `JJGCY`.
- Every upstream project under `skills/` and `mcp-servers/` retains its original copyright, license, and third-party notices—see [NOTICE.md](NOTICE.md).
- Huge thanks again to **Hugo He, ykuwai, Jim Liu, Anthropic, DayuanJiang, masaki39**, and all open-source contributors!
