# IdeaForm — Universal Cross-Agent Product Discovery & Blueprint Plugin

This plugin is designed to complement the [IdeaForm product](https://github.com/Humayunkhalid5/ideaform), not replace it with a generic idea extractor or code generator. It follows IdeaForm's actual analysis model: understand the idea and its requirements, conduct cited research, evaluate six dimensions, improve and compare versions, and produce a development-ready blueprint plus a complete, traceable context pack for implementation and production planning.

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

The agent follows the product's end-to-end stages:
1. **Understand:** Preserve the original idea, organize it into a clear brief, and extract prioritized, testable requirements. Separate founder-provided facts from assumptions and suggestions.
2. **Research:** Build 4-8 focused queries from the idea's requirements, retrieve relevant sources, compare evidenced competitors and workarounds, and connect findings back to requirements.
3. **Evaluate:** Score **technical feasibility, market opportunity, competition, business model, resource requirements, and execution complexity** from 0-100, each with confidence and cited evidence. Include risks, Devil's Advocate, business-model analysis, alternatives, and one consolidated improvement plan.
4. **Improve and compare:** Review or apply evidence-backed changes, then explain score, risk, and requirement changes between versions. Preserve the founder's intent and the best-supported version.
5. **Blueprint:** Produce a PRD, product/UI-UX design, technical architecture, database schema, API specification, and roadmap. Add a researched local launch plan when relevant and when the founder provided a location.
6. **Production context pack:** Create linked implementation context for requirements, research, decisions, UX, architecture/integrations, data/API contracts, security/privacy/compliance, tests/release gates, production operations, roadmap/launch, and a copy-ready next-agent handoff.
7. **Orchestrate and hand off:** Check traceability and consistency, flag unresolved implementation/release decisions, preserve version history, and export only formats actually produced or requested.

When file creation is available, the context pack is created under `./<project-slug>/product-context/` with an index and linked documents, ready to hand to an engineering team or coding agent. It is a production handoff—not a claim that the software is implemented, compliant, secure, or deployed. IdeaForm supports review-led technical work and a more guided, autonomous non-technical flow. The plugin does not invent missing facts or silently change a founder's requirements. If browsing is unavailable, it states the evidence gap instead of presenting fabricated findings. It does not generate a source-code repository unless the user separately requests implementation.
