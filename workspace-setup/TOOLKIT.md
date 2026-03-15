# TOOLKIT MANIFEST — Lushi's AI Development Environment

> **Purpose**: This file is the single source of truth for all tools, plugins, MCP servers,
> connectors, and commands available in this environment. Any AI agent working on this
> machine should read this file FIRST to know what capabilities are available.
>
> **Last updated**: 2026-03-15
> **Machine**: Windows 11 | User: chanw | Shell: Git Bash (MINGW64)

---

## 1. MCP SERVERS (Installed — All Tested & Working)

Confirmed installed via `claude-code-config` repo. All 6 started successfully and returned valid MCP protocol responses.

| Server | Command | Version | Test Result |
|--------|---------|---------|-------------|
| `server-memory` | `npx -y @modelcontextprotocol/server-memory` | v0.6.3 | PASS — Knowledge Graph MCP Server running |
| `server-fetch` | `python -m mcp_server_fetch` | v1.26.0 | PASS — mcp-fetch running |
| `server-github` | `npx -y @modelcontextprotocol/server-github` | v0.6.2 | PASS — GitHub MCP Server running (deprecated npm pkg, still works) |
| `server-sequential-thinking` | `npx -y @modelcontextprotocol/server-sequential-thinking` | v0.2.0 | PASS — Sequential Thinking MCP Server running |
| `server-exa` | `npx -y exa-mcp-server` | v3.1.9 | PASS — Smithery MCP connected (needs EXA_API_KEY for queries) |
| `server-shadcn` | `npx -y shadcn-ui-mcp-server` | v0.1.0 | PASS — shadcn/ui MCP server running |

---

## 2. EXTERNAL MCP INTEGRATIONS (Available to Add)

### Tested & Working (npm packages start successfully)
| Plugin | Command | Version | Test Result | When to Use |
|--------|---------|---------|-------------|-------------|
| `playwright` | `npx @playwright/mcp@latest` | v0.0.68 | PASS — Playwright MCP running | Browser automation, E2E testing, web scraping |
| `context7` | `npx @upstash/context7-mcp` | v2.1.4 | PASS — Context7 Documentation MCP running | Up-to-date library docs and code examples |
| `lightpanda` | `gomcp` ([GitHub](https://github.com/lightpanda-io/gomcp)) | Go binary | AVAILABLE — GitHub releases exist | Headless browser for AI, faster than Chrome. SSE at `127.0.0.1:8081` |

### Tested — Package Exists, Needs Config
| Plugin | Command | Version | Test Result | When to Use |
|--------|---------|---------|-------------|-------------|
| `firebase` | `npx firebase-tools@latest mcp` | v15.10.0 | TIMEOUT — large package, needs longer install | Firebase/GCP operations, hosting, auth |
| `serena` | `uvx serena start-mcp-server` | v0.9.1 | FAIL — no executable entry point via uvx | Code understanding and navigation |

### Endpoints Verified Live (need API keys/OAuth to connect)
| Plugin | Endpoint | HTTP Status | What It Means |
|--------|----------|-------------|---------------|
| `asana` | `https://mcp.asana.com/sse` | 401 | Live — needs OAuth |
| `linear` | `https://mcp.linear.app/mcp` | 401 | Live — needs OAuth |
| `slack` | `https://mcp.slack.com/mcp` | 401 | Live — needs OAuth |
| `github` | `https://api.githubcopilot.com/mcp/` | 401 | Live — needs `GITHUB_PERSONAL_ACCESS_TOKEN` |
| `greptile` | `https://api.greptile.com/mcp` | 405 | Live — needs `GREPTILE_API_KEY` |
| `supabase` | `https://mcp.supabase.com/mcp` | 401 | Live — needs auth |
| `stripe` | `https://mcp.stripe.com` | 401 | Live — needs auth |

---

## 3. PLUGINS — Slash Commands

Claude Code plugins are distributed via the built-in marketplace.
**Cannot verify remotely** — run `claude plugins list` on your Windows PC to confirm.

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
Auto-activate when working with the corresponding language:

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

> **To verify**: Run `claude plugins list` on your Windows PC.

---

## 4. CLAUDE.AI CONNECTORS (Web Interface Only)

Available through claude.ai — NOT in Claude Code. All API endpoints verified live.

| Connector | API Endpoint | HTTP Status | What It Does |
|-----------|-------------|-------------|-------------|
| Gmail | `gmail.googleapis.com` | 403 (needs OAuth) | Read, search, draft emails |
| Google Calendar | `googleapis.com/calendar` | 403 (needs OAuth) | View, create, manage events |
| Slack | `api.slack.com` | 302 (live) | Read channels, search messages, send messages |
| Vercel | `api.vercel.com` | 308 (live) | Deploy projects, view deployments, manage domains |
| Intercom | `api.intercom.io` | 302 (live) | Customer support data and conversations |
| Context7 | npm package | PASS (v2.1.4) | Library documentation lookup |
| Notion | `api.notion.com` | 302 (live) | Search, create, update pages and databases |

---

## 5. CLI TOOLS (Tested on this environment)

| Tool | Version | Status |
|------|---------|--------|
| `git` | 2.43.0 | PASS |
| `node` | 22.22.0 | PASS |
| `npm` / `npx` | 10.9.4 | PASS |
| `python3` | 3.11.14 | PASS |
| `pip` | 24.0 | PASS |
| `curl` | 8.5.0 | PASS |
| `jq` | 1.7 | PASS |
| `grep` | 3.11 | PASS |
| `rg` (ripgrep) | 14.1.0 | PASS |
| `cat`, `ls`, `find`, `mkdir`, `cp`, `mv`, `rm`, `echo` | coreutils | PASS |
| `gh` | — | NOT on this server (available on your Windows PC) |
| `tree` | — | NOT on this server (available on your Windows PC) |

---

## 6. DECISION MATRIX — Which Tool for Which Job

| Task | First Choice | Fallback |
|------|-------------|----------|
| **Search the web** | `server-exa` | `server-fetch` + URL |
| **Research a library/framework** | `context7` | `server-exa` → docs site |
| **GitHub operations** | `gh` CLI | `server-github` MCP |
| **Build a feature** | `/feature-dev` (plugin) | Manual implementation |
| **Commit code** | `/commit` (plugin) | `git commit` manually |
| **Review a PR** | `/code-review` (plugin) | `pr-review-toolkit` agents |
| **Debug complex problem** | `server-sequential-thinking` | Step-by-step in chat |
| **Build UI components** | `frontend-design` + `server-shadcn` | Manual React/Tailwind |
| **Browser automation** | `playwright` MCP | `lightpanda` (headless) |
| **Database operations** | `supabase` or `firebase` | Direct API calls |
| **Payments** | `stripe` MCP | Stripe API directly |
| **Persist important context** | `server-memory` | Update CLAUDE.md |
| **Deploy to production** | Vercel connector (claude.ai) | `vercel` CLI |
| **Project management** | `linear` or `asana` | GitHub Issues |
| **Team communication** | `slack` MCP | Direct Slack |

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
