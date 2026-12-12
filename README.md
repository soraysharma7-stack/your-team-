<div align="center">

<img src="public/your-team-logo.jpg" alt="Your Team logo" width="140" style="border-radius: 28px;">

# Your Team

**An AI-powered multi-agent workforce platform.**

Assign objectives to a Manager who plans work and coordinates specialist AI agents — locally on your desktop or in your browser.

</div>

---

## Quick Install

Requires **Node.js 24+**.

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/soraysharma7-stack/your-team-/main/install.ps1 | iex
```

### macOS / Linux (Terminal)

```bash
curl -fsSL https://raw.githubusercontent.com/soraysharma7-stack/your-team-/main/install.sh | bash
```

---

## Run the App

Open a new terminal and run:

```bash
your-team
```

- **CLI mode:** `your-team cli`
- **Browser mode (lighter on RAM):** inside the installed folder, run `pnpm dev:server` in one terminal and `pnpm dev` in another, then open the local URL in your browser.

---

## 1. What is Your Team?

Your Team is a coordinated AI workforce rather than a single chatbot. You give an objective to a **Manager**, and the Manager plans the work, delegates tasks to specialist agents, and coordinates execution. Each agent can have its own runtime, model, conversation history, tools, workspace context, and optional computer access.

---

## 2. AI Workforce Roles

- **Manager:** Understands your objective, breaks down the plan, assigns specialists, and coordinates delivery.
- **Developer:** Writes, debugs, refactors, and tests code across your workspace.
- **Researcher:** Gathers technical information, inspects files/sources, and synthesizes findings.
- **Designer:** Plans UI/UX flows, layout structure, and interface specifications.
- **Tester:** Runs test suites, identifies bugs, and verifies fixes.

---

## 3. Key Features

- **Home & My Team:** Create, configure, and manage your AI agents and workspaces.
- **1-on-1 & Team Chat:** Stream replies and watch live tool activity as agents collaborate.
- **Tasks & Projects:** Track execution status, organize project context, and manage deliverables.
- **Routines:** Schedule recurring automated tasks and review their activity logs.
- **AI Providers & Connections:** Connect API keys or supported local/CLI model providers in **Settings → API keys** or the model picker.
- **MCP Integrations:** Connect Model Context Protocol (MCP) servers for external tools and data sources under configurable approval rules.
- **Connect PC (Opt-In):** Grant controlled local file, screen, browser, or shell access only after explicit setup and permission approval.
- **Desktop or Browser:** Run as an Electron desktop app or directly in any modern web browser.

---

## 4. Architecture & Security

- **Frontend:** React 19, TypeScript, Tailwind CSS, and Vite.
- **Backend:** Express-compatible Node.js server (`server/`) with local persistence for state, tasks, conversations, and credentials.
- **Desktop Shell:** Electron with `contextIsolation`, disabled renderer Node integration, validated IPC via a preload bridge, and native file dialogs.

---

## 5. Manual Setup (From Source)

Requirements: **Node.js 24+** and **pnpm 10.33.0** (`corepack enable`).

```bash
git clone https://github.com/soraysharma7-stack/your-team-.git
cd your-team-
corepack enable
pnpm install --frozen-lockfile
pnpm electron:dev
```

### Useful Scripts

| Command | Description |
| --- | --- |
| `pnpm electron:dev` | Start Electron desktop app + backend server |
| `pnpm dev:server` | Start backend server only |
| `pnpm dev` | Start Vite web UI only |
| `pnpm build` | Type-check and build frontend + server |
| `pnpm test` | Run test suites |
| `pnpm package:win` | Build Windows `.exe` installer |
| `pnpm package:linux` | Build Linux `.AppImage`, `.deb`, and `.rpm` |

---

## License

See [LICENSE](LICENSE).
