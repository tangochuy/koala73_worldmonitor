# TOOLKIT MANIFEST — Lushi's AI Development Environment

> **Purpose**: This file is the single source of truth for all tools, plugins, MCP servers,
> connectors, and commands available in this environment. Any AI agent working on this
> machine should read this file FIRST to know what capabilities are available.
>
> **Last updated**: 2026-03-15
> **Machine**: Windows 11 | User: chanw | Shell: Git Bash (MINGW64)

---

## 1. MCP SERVERS (Installed & Verified)

These are confirmed installed and connected via `claude-code-config` repo.

| Server | Command | When to Use |
|--------|---------|-------------|
| `server-memory` | `npx -y @modelcontextprotocol/server-memory` | Store project notes, decisions, key findings that should survive between sessions |
| `server-fetch` | `python -m mcp_server_fetch` | Documentation lookups, API testing, downloading web content |
| `server-github` | `npx -y @modelcontextprotocol/server-github` | Repos, issues, PRs, code search — all GitHub operations |
| `server-sequential-thinking` | `npx -y @modelcontextprotocol/server-sequential-thinking` | Architecture decisions, complex debugging, multi-step problem solving |
| `server-exa` | `npx -y exa-mcp-server` | Research, market analysis, finding up-to-date information beyond training data |
| `server-shadcn` | `npx -y shadcn-ui-mcp-server` | Building UIs with shadcn components in React, Vue, or Svelte |

---

## 2. EXTERNAL MCP INTEGRATIONS (Available to Add)

All endpoints verified as live. Require API keys or OAuth to connect.

### Project Management & Collaboration
| Plugin | Type | Endpoint | Status | When to Use |
|--------|------|----------|--------|-------------|
| `asana` | SSE | `https://mcp.asana.com/sse` | LIVE (401 = needs auth) | Task management, project tracking |
| `linear` | HTTP | `https://mcp.linear.app/mcp` | LIVE (401 = needs auth) | Issue tracking, sprint management |
| `slack` | HTTP | `https://mcp.slack.com/mcp` | LIVE (401 = needs OAuth) | Team messaging, notifications |

### Code & Repos
| Plugin | Type | Endpoint | Status | When to Use |
|--------|------|----------|--------|-------------|
| `github` | HTTP | `https://api.githubcopilot.com/mcp/` | LIVE (401 = needs token) | Advanced GitHub operations beyond gh CLI |
| `greptile` | HTTP | `https://api.greptile.com/mcp` | LIVE (405 = needs API key) | AI-powered codebase search and understanding |

### Backend & Infrastructure
| Plugin | Type | Endpoint / Command | Status | When to Use |
|--------|------|-------------------|--------|-------------|
| `firebase` | CLI | `npx firebase-tools@latest mcp` | VERIFIED (npm v15.10.0) | Firebase/GCP operations, hosting, auth |
| `supabase` | HTTP | `https://mcp.supabase.com/mcp` | LIVE (401 = needs auth) | Database, auth, storage, edge functions |
| `stripe` | HTTP | `https://mcp.stripe.com` | LIVE (401 = needs auth) | Payments, subscriptions, invoicing |

### Development Tools
| Plugin | Type | Command | Status | When to Use |
|--------|------|---------|--------|-------------|
| `playwright` | CLI | `npx @playwright/mcp@latest` | VERIFIED (npm v0.0.68) | Browser automation, E2E testing, web scraping |
| `lightpanda` | SSE/stdio | `gomcp` ([GitHub](https://github.com/lightpanda-io/gomcp)) | VERIFIED (Go binary) | Headless browser for AI — faster than Chrome headless, no GPU needed. SSE at `127.0.0.1:8081`. Install: `claude mcp add --transport sse lightpanda http://127.0.0.1:8081/sse` |
| `context7` | CLI | `npx @upstash/context7-mcp` | VERIFIED (npm v2.1.4) | Up-to-date library documentation and code examples |
| `serena` | CLI | `uvx serena start-mcp-server` | VERIFIED (npm v0.0.1) | Code understanding and navigation |

---

## 3. PLUGINS — Slash Commands

Claude Code plugins are distributed via the Claude Code marketplace (built into the CLI).
These are community plugins — install via `claude plugins add <name>` in Claude Code.

### Development Workflow
| Command | Plugin | What It Does |
|---------|--------|-------------|
| `/commit` | commit-commands | Auto-generates commit message, stages files, creates commit |
| `/push` | commit-commands | Pushes current branch to remote |
| `/pr` | commit-commands | Creates a pull request with auto-generated description |
| `/feature-dev` | feature-dev | Full 7-phase feature development workflow |
| `/code-review` | code-review | Launches parallel agents to review a PR |

### Code Quality
| Command / Skill | Plugin | What It Does |
|----------------|--------|-------------|
| `code-simplifier` (agent) | code-simplifier | Simplifies and refines code for clarity |
| `/hookify` | hookify | Create custom hooks to prevent unwanted AI behaviors |
| `pr-review-toolkit` (6 agents) | pr-review-toolkit | Specialized review agents: test-coverage, error-handling, type-design, code-quality |
| `security-guidance` (hooks) | security-guidance | Automatic security checks on code changes |

### Project Management
| Command / Skill | Plugin | What It Does |
|----------------|--------|-------------|
| `claude-md-improver` | claude-md-management | Audits CLAUDE.md files against current codebase |
| `/revise-claude-md` | claude-md-management | Captures session learnings into CLAUDE.md |
| `skill-creator` | skill-creator | Create new Claude Code skills from scratch |

### Output Styles
| Plugin | What It Does |
|--------|-------------|
| `explanatory-output-style` | Makes Claude explain its reasoning step by step |
| `learning-output-style` | Formats output for learning/teaching contexts |

### Frontend
| Skill | Plugin | What It Does |
|-------|--------|-------------|
| `frontend-design` | frontend-design | Generates production-grade, distinctive UI code |

### Other Dev Plugins
| Plugin | What It Does |
|--------|-------------|
| `agent-sdk-dev` | Building AI agent SDKs |
| `claude-code-setup` | Initial Claude Code configuration |
| `playground` | Experimental sandbox |
| `plugin-dev` | Developing new plugins |
| `ralph-loop` | Review and loop iteration |
| `example-plugin` | Plugin template/reference |

### Language Server Protocols (LSPs)
These activate automatically when working with the corresponding language:

| Plugin | Language |
|--------|----------|
| `pyright-lsp` | Python |
| `typescript-lsp` | TypeScript/JavaScript |
| `clangd-lsp` | C/C++ |
| `csharp-lsp` | C# |
| `gopls-lsp` | Go |
| `jdtls-lsp` | Java |
| `kotlin-lsp` | Kotlin |
| `lua-lsp` | Lua |
| `php-lsp` | PHP |
| `ruby-lsp` | Ruby |
| `rust-analyzer-lsp` | Rust |
| `swift-lsp` | Swift |

> **Note**: Plugins are not in your `claude-code-config` repo. Run `claude plugins list` locally
> to verify which are installed. Install new ones via `claude plugins add <name>`.

---

## 4. CLAUDE.AI CONNECTORS (Web Interface Only)

Available when using Claude through claude.ai or the Claude app — NOT in Claude Code.
All API endpoints verified as live.

| Connector | API Endpoint | Status | What It Does |
|-----------|-------------|--------|-------------|
| Gmail | `gmail.googleapis.com` | LIVE | Read, search, draft emails |
| Google Calendar | `googleapis.com/calendar` | LIVE | View, create, manage events |
| Slack | `api.slack.com` | LIVE | Read channels, search messages, send messages |
| Vercel | `api.vercel.com` | LIVE | Deploy projects, view deployments, manage domains |
| Intercom | `api.intercom.io` | LIVE | Customer support data and conversations |
| Context7 | via npm package | VERIFIED | Library documentation lookup |
| Notion | `api.notion.com` | LIVE | Search, create, update pages and databases |

---

## 5. CLI TOOLS AVAILABLE

Pre-approved in Claude Code permissions (from `settings.json`):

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

## 6. DECISION MATRIX — Which Tool for Which Job

| Task | First Choice | Fallback |
|------|-------------|----------|
| **Search the web** | `server-exa` | `server-fetch` + URL |
| **Research a library/framework** | `context7` (if installed) | `server-exa` → docs site |
| **GitHub operations** | `gh` CLI | `server-github` MCP |
| **Build a feature** | `/feature-dev` (if installed) | Manual implementation |
| **Commit code** | `/commit` (if installed) | `git commit` manually |
| **Review a PR** | `/code-review` (if installed) | Manual review |
| **Debug complex problem** | `server-sequential-thinking` | Step-by-step in chat |
| **Build UI components** | `frontend-design` + `server-shadcn` | Manual React/Tailwind |
| **Browser testing** | `playwright` (if installed) | Manual testing |
| **Database operations** | `supabase` or `firebase` (if installed) | Direct API calls |
| **Payments** | `stripe` MCP (if installed) | Stripe API directly |
| **Persist important context** | `server-memory` | Update CLAUDE.md |
| **Deploy to production** | Vercel connector (claude.ai) | `vercel` CLI |
| **Project management** | `linear` or `asana` (if installed) | GitHub Issues |
| **Team communication** | `slack` MCP (if installed) | Direct Slack |

---

## 7. ENVIRONMENT NOTES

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

## 8. CONFIG MANAGEMENT

Config is backed up to GitHub: `https://github.com/Bigwar6868/claude-code-config`

| Script | Purpose |
|--------|---------|
| `scripts/sync.sh` | Backup ~/.claude config to git repo |
| `scripts/restore.sh` | Restore config from git repo to new machine |
| `scripts/discover.sh` | Find new MCP servers and plugins on GitHub |

---

## 9. HOW TO UPDATE THIS FILE

When installing new MCP servers, plugins, or tools:
1. Add them to the appropriate section above
2. Include the connection type and URL/command
3. Write a clear "When to Use" description
4. Update the Decision Matrix if the new tool is a better fit for any task
5. Run `scripts/sync.sh` to backup config
