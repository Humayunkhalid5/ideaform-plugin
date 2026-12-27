# IdeaForm — Universal Cross-Agent Skill & Plugin

Turn any **1–2 line idea** into an evidence-backed product evaluation and a runnable MVP codebase—with **zero clarifying questions**.

Built on the open **Agent Skills (`SKILL.md`)** standard so one repository works across **Claude Code, Claude.ai/Desktop, Cursor, OpenAI Codex CLI, Google Antigravity, Gemini CLI, Windsurf, Cline, and OpenCode**.

## One-Command Global Install (All Agents at Once)

### macOS / Linux
```bash
chmod +x install.sh && ./install.sh
```

### Windows (PowerShell)
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

## Platform-Specific Setup

| Agent / Platform | How It Loads IdeaForm |
| :--- | :--- |
| **Claude Code** | Installed at `~/.claude/skills/ideaform` or load plugin via `claude --plugin-dir .` |
| **Claude.ai / Desktop** | Zip `skills/ideaform/` and upload via **Customize -> Skills** |
| **Cursor** | Reads `~/.cursor/skills/ideaform`, `~/.agents/skills/ideaform`, or `.cursor/rules/ideaform.mdc` |
| **Codex CLI / Gemini CLI / Antigravity / OpenCode** | Automatically discovers `~/.agents/skills/ideaform/SKILL.md` and root `AGENTS.md` |
| **Windsurf** | Reads `~/.codeium/windsurf/skills/ideaform/SKILL.md` |

## Usage Example
In any agent, type:
> `Use ideaform: A micro-SaaS that monitors Stripe webhook failures and auto-sends recovery SMS links to customers.`

The agent will skip clarifying questions, output your IdeaForm weighted scorecard, and build the runnable project inside `./<project-slug>/`.
