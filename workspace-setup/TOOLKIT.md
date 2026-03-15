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

| Server | Purpose | When to Use |
|--------|---------|-------------|
| `server-memory` | Persistent memory across sessions | Store project notes, decisions, key findings that should survive between sessions |
| `server-fetch` | Fetch web pages and APIs | Documentation lookups, API testing, downloading web content |
| `server-github` | GitHub operations | Repos, issues, PRs, code search — all GitHub operations |
| `server-sequential-thinking` | Step-by-step reasoning | Architecture decisions, complex debugging, multi-step problem solving |
| `server-exa` | AI-powered web search | Research, market analysis, finding up-to-date information beyond training data |
| `server-shadcn` | shadcn/ui component context | Building UIs with shadcn components in React, Vue, or Svelte |

---

## 2. PLUGINS — Slash Commands

These are Claude Code plugins providing slash commands. Type the command in Claude Code to invoke.

### Development Workflow
| Command | Plugin | What It Does |
|---------|--------|-------------|
| `/commit` | commit-commands | Auto-generates commit message, stages files, creates commit |
| `/push` | commit-commands | Pushes current branch to remote |
| `/pr` | commit-commands | Creates a pull request with auto-generated description |
| `/feature-dev` | feature-dev | Full 7-phase feature development workflow: explore codebase → ask questions → design architecture → implement → review |
| `/code-review` | code-review | Launches 4 parallel agents to review a PR for compliance, bugs, and quality |

### Code Quality
| Command / Skill | Plugin | What It Does |
|----------------|--------|-------------|
| `code-simplifier` (agent) | code-simplifier | Simplifies and refines code for clarity and maintainability |
| `/hookify` | hookify | Create custom hooks to prevent unwanted AI behaviors using markdown config files |
| `pr-review-toolkit` (6 agents) | pr-review-toolkit | Specialized agents: comment-analyzer, test-coverage, error-handling, type-design, code-quality, code-simplification |
| `security-guidance` (hooks) | security-guidance | Automatic security checks on code changes |

### Project Management
| Command / Skill | Plugin | What It Does |
|----------------|--------|-------------|
| `claude-md-improver` (skill) | claude-md-management | Audits CLAUDE.md files against current codebase — periodic maintenance |
| `/revise-claude-md` | claude-md-management | Captures session learnings into CLAUDE.md — use at end of sessions |
| `skill-creator` | skill-creator | Create new Claude Code skills from scratch |

### Output Styles
| Plugin | What It Does |
|--------|-------------|
| `explanatory-output-style` | Makes Claude explain its reasoning step by step |
| `learning-output-style` | Formats output for learning/teaching contexts |

### Frontend
| Skill | Plugin | What It Does |
|-------|--------|-------------|
| `frontend-design` | frontend-design | Generates production-grade, distinctive UI code — avoids generic AI aesthetics |

### Other Dev Plugins (Available but Specialized)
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

---

## 3. EXTERNAL PLUGINS (MCP-based Integrations)

These connect Claude Code to external services. Some require API keys or OAuth.

### Project Management & Collaboration
| Plugin | Type | Connection | When to Use |
|--------|------|-----------|-------------|
| `asana` | SSE | `https://mcp.asana.com/sse` | Task management, project tracking |
| `linear` | HTTP | `https://mcp.linear.app/mcp` | Issue tracking, sprint management |
| `slack` | HTTP | `https://mcp.slack.com/mcp` (OAuth) | Team messaging, notifications |

### Code & Repos
| Plugin | Type | Connection | When to Use |
|--------|------|-----------|-------------|
| `github` | HTTP | `https://api.githubcopilot.com/mcp/` (needs `GITHUB_PERSONAL_ACCESS_TOKEN`) | Advanced GitHub operations beyond gh CLI |
| `gitlab` | — | MCP plugin | GitLab repo operations |
| `greptile` | HTTP | `https://api.greptile.com/mcp` (needs `GREPTILE_API_KEY`) | AI-powered codebase search and understanding |

### Backend & Infrastructure
| Plugin | Type | Connection | When to Use |
|--------|------|-----------|-------------|
| `firebase` | CLI | `npx firebase-tools@latest mcp` | Firebase/GCP operations, hosting, auth |
| `supabase` | HTTP | `https://mcp.supabase.com/mcp` | Database, auth, storage, edge functions |
| `stripe` | HTTP | `https://mcp.stripe.com` | Payments, subscriptions, invoicing |

### Development Tools
| Plugin | Type | Connection | When to Use |
|--------|------|-----------|-------------|
| `playwright` | CLI | `npx @playwright/mcp@latest` | Browser automation, E2E testing, web scraping |
| `context7` | CLI | `npx @upstash/context7-mcp` | Up-to-date library documentation and code examples |
| `serena` | CLI | `uvx serena start-mcp-server` | Code understanding and navigation |

### Other
| Plugin | Type | When to Use |
|--------|------|-------------|
| `laravel-boost` | — | Laravel PHP framework optimization |

---

## 4. CLAUDE.AI CONNECTORS (Web Interface Only)

These are available when using Claude through claude.ai or the Claude app — NOT in Claude Code.

| Connector | What It Does |
|-----------|-------------|
| Gmail | Read, search, draft emails |
| Google Calendar | View, create, manage events |
| Slack | Read channels, search messages, send messages |
| Vercel | Deploy projects, view deployments, manage domains |
| Intercom | Customer support data and conversations |
| Context7 | Library documentation lookup |
| Notion | Search, create, update pages and databases |

---

## 5. CLI TOOLS AVAILABLE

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

## 6. DECISION MATRIX — Which Tool for Which Job

| Task | First Choice | Fallback |
|------|-------------|----------|
| **Search the web** | `server-exa` | `server-fetch` + URL |
| **Research a library/framework** | `context7` | `server-exa` → docs site |
| **GitHub operations** | `gh` CLI | `server-github` MCP |
| **Build a feature** | `/feature-dev` command | Manual implementation |
| **Commit code** | `/commit` command | `git commit` manually |
| **Review a PR** | `/code-review` | `pr-review-toolkit` agents |
| **Debug complex problem** | `server-sequential-thinking` | Step-by-step in chat |
| **Build UI components** | `frontend-design` plugin + `server-shadcn` | Manual React/Tailwind |
| **Browser testing** | `playwright` | Manual testing |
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

---

## 8. HOW TO UPDATE THIS FILE

When installing new MCP servers, plugins, or tools:
1. Add them to the appropriate section above
2. Include the connection type and URL/command
3. Write a clear "When to Use" description
4. Update the Decision Matrix if the new tool is a better fit for any task
5. Run `/revise-claude-md` to keep CLAUDE.md in sync too
