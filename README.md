<div align="center">

<img src="public/your-team-logo.jpg" alt="Your Team logo" width="128" />

# Your Team

**A Local-First AI Multi-Agent Workforce Platform**

Coordinate a specialized team of autonomous AI agents—led by a dedicated Manager—to plan, build, research, design, and verify complex work directly on your desktop or in your browser.

![Version](https://img.shields.io/badge/version-0.1.194-6366f1?style=flat-square)
![Node](https://img.shields.io/badge/node-%3E%3D24-339933?style=flat-square&logo=node.js&logoColor=white)
![pnpm](https://img.shields.io/badge/pnpm-10.33.0-f69220?style=flat-square&logo=pnpm&logoColor=white)
![License](https://img.shields.io/badge/license-Apache--2.0-38bdf8?style=flat-square)
![Platforms](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-1e293b?style=flat-square)

[Quick Install](#quick-install) · [Run Modes](#run-modes) · [Workforce](#multi-agent-workforce) · [Capabilities](#core-capabilities) · [Architecture](#architecture--security) · [Manual Setup](#manual-setup)

<br />

<img src="public/your-team-banner.jpg" alt="Your Team workspace preview" width="880" />

</div>

---

## Quick Install

> [!NOTE]
> **Prerequisite:** [Node.js 24 or newer](https://nodejs.org/) must be installed on your machine.

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/soraysharma7-stack/your-team-/main/install.ps1 | iex
```

### macOS / Linux (Terminal)

```bash
curl -fsSL https://raw.githubusercontent.com/soraysharma7-stack/your-team-/main/install.sh | bash
```

<details>
<summary>What the one-line installer does</summary>

1. Verifies that **Node.js 24+** is available.
2. Clones or downloads the repository into your local user directory (`%LOCALAPPDATA%\YourTeam\app` on Windows, `~/.local/share/your-team/app` on macOS/Linux) — works even if `git` is not installed.
3. Ensures **pnpm** (`10.33.0`) is installed and installs all dependencies.
4. Registers the `your-team` command in your user `PATH` for one-command launching.

</details>

---

## Run Modes

Open a **new terminal** after installing and run:

```bash
your-team
```

| Mode | Command | Best For |
| --- | --- | --- |
| **Desktop App** | `your-team` | Full Electron desktop experience with local server, native file dialogs, and optional PC control. |
| **CLI Mode** | `your-team cli` | Headless workflows, server management, and terminal-first usage. |
| **Browser Mode** | `pnpm dev:server` &nbsp;+&nbsp; `pnpm dev` | Running in any modern browser with lower memory usage than Electron. |

---

## How It Works

Instead of relying on a single linear chat prompt, **Your Team** structures work like a real engineering and operations team:

```mermaid
flowchart LR
    U["You (Objective)"] --> M["Manager (Plan & Delegate)"]
    M --> D["Developer"]
    M --> R["Researcher"]
    M --> X["Designer"]
    M --> T["Tester"]
    D & R & X & T --> G["Approval Gates & Tools (MCP / Workspace / PC)"]
    G --> O["Verified Deliverable"]
```

1. **Define the goal** in plain language.
2. **The Manager decomposes the objective** into scoped tasks and assigns the right specialist roles.
3. **Specialists execute in parallel or sequence** using their assigned models, workspace context, and approved tools.
4. **You stay in control** with live streaming activity, inspectable tool calls, and explicit permission gates.

---

## Multi-Agent Workforce

| Role | Primary Focus | Typical Deliverables |
| --- | --- | --- |
| **Manager** | Objective analysis, task breakdown, delegation, and synthesis | Execution plans, task routing, progress reviews, final handoffs |
| **Developer** | Feature implementation, refactoring, debugging, and builds | Clean code changes, bug fixes, build/lint verification |
| **Researcher** | Codebase exploration, technical lookup, and synthesis | Architecture briefs, source comparisons, investigation reports |
| **Designer** | User flows, layout structure, and interface specifications | UI/UX specs, component hierarchy, interaction patterns |
| **Tester** | Test authoring, regression checks, and release verification | Unit/integration runs, edge-case coverage, QA reports |

Each agent maintains its own role instructions, model selection, conversation thread, and tool permissions, and can collaborate inside shared team chats.

---

## Core Capabilities

### Workspace & Collaboration
- **Home & My Team:** Manage active projects, launch workspaces, and customize your agent roster and model assignments.
- **1-on-1 & Team Chat:** Real-time streaming responses with inline tool execution logs, attachments, and structured handoffs.
- **Tasks & Projects:** Track task states, ownership, and project-scoped context across repositories and folders.
- **Routines & Activity:** Schedule recurring automated runs and inspect a unified activity log of executions and events.

### Extensibility & Control
- **AI Providers & Model Routing:** Connect API keys or supported CLI/local providers under **Settings → API keys** or the chat model picker, and assign distinct models per role.
- **MCP Integrations:** Attach local (`stdio`) or remote (`HTTP`/`SSE`) Model Context Protocol servers to give agents governed access to external tools and APIs.
- **Connect PC (Opt-In):** Grant controlled access to local files, screen context, browser automation, or shell commands behind explicit approval boundaries.

> [!IMPORTANT]
> Never commit API keys, access tokens, or `.env` files to version control. Configure credentials inside **Settings → API keys** or your local environment store.

---

## Architecture & Security

**Your Team** is engineered as a local-first application where your conversations, tasks, configurations, and files remain under your control:

```text
┌─────────────────────────────────────────────────────────────┐
│  Desktop Shell (Electron) / Browser UI (React 19 + Vite)    │
│  • contextIsolation: true  • nodeIntegration: false         │
│  • Validated Preload IPC Bridge & External-Link Guards      │
└──────────────────────────────┬──────────────────────────────┘
                               │ HTTP / IPC
┌──────────────────────────────▼──────────────────────────────┐
│  Harness Server (Node.js 24 + Express-Compatible Runtime)   │
│  • Multi-Agent Orchestrator  • Routines & Task Scheduler    │
│  • MCP Client & Tool Router  • Local Persistence & Secrets  │
└─────────────────────────────────────────────────────────────┘
```

- **Frontend:** React 19, TypeScript, Tailwind CSS, and Vite.
- **Backend:** Node.js 24+ server (`server/`) managing orchestration, scheduling, providers, and local state persistence.
- **Desktop Security:** Strict Electron isolation (`contextIsolation: true`, `nodeIntegration: false`), native file dialogs, and explicit approval rules for sensitive tool actions.

---

## Manual Setup

If you prefer to clone and run directly from source:

### Prerequisites
- **Node.js** `>= 24.0.0`
- **pnpm** `10.33.0` (`corepack enable`)
- At least one configured AI provider API key or authenticated CLI runtime

### Clone & Launch

```bash
git clone https://github.com/soraysharma7-stack/your-team-.git
cd your-team-
corepack enable
pnpm install --frozen-lockfile
pnpm electron:dev
```

To run in **Browser Mode** (recommended for lower-RAM systems):

```bash
# Terminal 1 — start the backend server
pnpm dev:server

# Terminal 2 — start the web UI
pnpm dev
```

---

## Project Structure

```text
.
├── src/          # React 19 UI, components, state management, and locales
├── server/       # Node.js server, agent orchestrator, routines, and persistence
├── electron/     # Electron main process, preload bridge, and native OS integration
├── shared/       # Shared TypeScript contracts, schemas, and wire types
├── packages/     # Internal workspace packages
├── skills/       # Built-in agent skills and workflow instructions
├── scripts/      # Build, bundling, packaging, and verification utilities
├── public/       # Static assets and application icons
├── build/        # Desktop installer assets and platform hooks
├── install.ps1   # Windows PowerShell 1-line installer
└── install.sh    # macOS / Linux 1-line installer
```

---

## Scripts Reference

| Script | Description |
| --- | --- |
| `pnpm electron:dev` | Start Electron desktop app with Vite and backend server |
| `pnpm dev:server` | Start the backend server in development mode |
| `pnpm dev` | Start the Vite browser UI development server |
| `pnpm build` | Type-check and build frontend and server |
| `pnpm build:desktop` | Build production assets for desktop packaging |
| `pnpm typecheck` | Run TypeScript type-checking across workspaces |
| `pnpm lint` | Run `oxlint` with warnings treated as errors |
| `pnpm test` | Run Vitest, Electron, and packaged-server test suites |
| `pnpm package:win` | Package Windows NSIS installer and portable `.zip` |
| `pnpm package:mac` | Package macOS `.dmg` and `.zip` |
| `pnpm package:linux` | Package Linux `.AppImage`, `.deb`, and `.rpm` |

---

## Troubleshooting

<details>
<summary><strong><code>your-team</code> command not found after installation</strong></summary>

Close and reopen your terminal so the updated `PATH` takes effect. On macOS/Linux, ensure `~/.local/bin` is included in your shell `PATH` (`export PATH="$HOME/.local/bin:$PATH"`).

</details>

<details>
<summary><strong>Node.js version mismatch</strong></summary>

Check your installed version with `node -v`. Your Team requires **Node.js 24.0.0** or newer. Install or upgrade from [nodejs.org](https://nodejs.org/).

</details>

<details>
<summary><strong>High memory usage or stalled local builds on low-RAM machines</strong></summary>

Run **Browser Mode** (`pnpm dev:server` + `pnpm dev`) instead of Electron for day-to-day usage, and use GitHub Actions workflows for heavy packaging builds.

</details>

<details>
<summary><strong>No models available in the model picker</strong></summary>

Open **Settings → API keys** (or **Connections**) and add an API key or sign in to a supported provider before starting a chat.

</details>

---

## License

Licensed under the **Apache License 2.0**. See [LICENSE](LICENSE) for full details.
