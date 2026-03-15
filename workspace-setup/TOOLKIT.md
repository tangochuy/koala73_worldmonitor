# TOOLKIT MANIFEST — Lushi's AI Development Environment

> **Purpose**: This file is the single source of truth for all tools, plugins, MCP servers,
> connectors, and commands available in this environment. Any AI agent working on this
> machine should read this file FIRST to know what capabilities are available.
>
> **Last updated**: 2026-03-15
> **Machine**: Windows 11 | User: chanw | Shell: Git Bash (MINGW64)

---

## 1. MCP SERVERS (Active)

These are Model Context Protocol servers available to Claude Code. Use them via their capabilities.

| Server | Command | When to Use |
|--------|---------|-------------|
| `server-memory` | `npx -y @modelcontextprotocol/server-memory` | Store project notes, decisions, key findings that should survive between sessions |
| `server-fetch` | `python -m mcp_server_fetch` | Documentation lookups, API testing, downloading web content |
| `server-github` | `npx -y @modelcontextprotocol/server-github` | Repos, issues, PRs, code search — all GitHub operations |
| `server-sequential-thinking` | `npx -y @modelcontextprotocol/server-sequential-thinking` | Architecture decisions, complex debugging, multi-step problem solving |
| `server-exa` | `npx -y exa-mcp-server` | Research, market analysis, finding up-to-date information beyond training data |
| `server-shadcn` | `npx -y shadcn-ui-mcp-server` | Building UIs with shadcn components in React, Vue, or Svelte |

---

## 2. CLI TOOLS AVAILABLE

Pre-approved in Claude Code permissions:

| Tool | Use For |
|------|---------|
| `git` | Version control |
| `gh` | GitHub CLI — PRs, issues, repos |
| `npm` / `npx` | Node.js packages |
| `node` | Run JavaScript |
| `python` / `pip` | Python scripts and packages |
| `curl` | HTTP requests |
| `jq` | JSON processing |
| `cat`, `ls`, `find`, `grep`, `rg` | File operations and search |
| `mkdir`, `cp`, `mv`, `rm` | File management |
| `echo`, `tree` | Output and directory visualization |

---

## 3. DECISION MATRIX — Which Tool for Which Job

| Task | First Choice | Fallback |
|------|-------------|----------|
| **Search the web** | `server-exa` | `server-fetch` + URL |
| **Research a library/framework** | `server-exa` → docs site | `server-fetch` + URL |
| **GitHub operations** | `gh` CLI | `server-github` MCP |
| **Commit code** | `git commit` | — |
| **Debug complex problem** | `server-sequential-thinking` | Step-by-step in chat |
| **Build UI components** | `server-shadcn` | Manual React/Tailwind |
| **Persist important context** | `server-memory` | Update CLAUDE.md |

---

## 4. ENVIRONMENT NOTES

- **OS**: Windows 11 with Git Bash (MINGW64)
- **Package managers**: winget, Chocolatey, npm, pip
- **Shell**: Git Bash (use Unix-style paths in Claude Code)
- **Editor**: Cursor (VS Code fork)
- **Python**: Installed at `C:\Python314\`
- **Node.js**: Available via npm/npx
- **Coding standards**: TypeScript preferred, conventional commits, feature branches, ESM over CommonJS
- **Auto-updates**: Enabled (latest channel)
- **MCP limits**: Timeout 15s, max output 25,000 tokens

---

## 5. CONFIG MANAGEMENT

Config is backed up to GitHub: `https://github.com/Bigwar6868/claude-code-config`

| Script | Purpose |
|--------|---------|
| `scripts/sync.sh` | Backup ~/.claude config to git repo |
| `scripts/restore.sh` | Restore config from git repo to new machine |
| `scripts/discover.sh` | Find new MCP servers and plugins on GitHub |

---

## 6. NOT YET INSTALLED

The following could be added to enhance capabilities. Run `scripts/discover.sh` to find more.

**Plugins** (install via Claude Code marketplace):
- commit-commands (`/commit`, `/push`, `/pr`)
- feature-dev (`/feature-dev`)
- code-review (`/code-review`)

**External MCP integrations** (require API keys):
- playwright (browser automation)
- context7 (library docs)
- supabase (database)
- stripe (payments)

**Claude.ai connectors** (web interface only):
- Gmail, Google Calendar, Slack, Vercel, Notion

---

## 7. HOW TO UPDATE THIS FILE

When installing new MCP servers, plugins, or tools:
1. Add them to the appropriate section above
2. Run `scripts/sync.sh` to backup config
3. Update the Decision Matrix if the new tool is a better fit for any task
