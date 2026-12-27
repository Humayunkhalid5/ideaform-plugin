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

Invoke the plugin's `ideaform` skill (for example, `Use ideaform: <your idea>`; clients that expose skills as slash commands may use `/ideaform`). One invocation runs all six phases and creates the files:
1. **Understand:** Preserve the original idea, organize it into a clear brief, and extract prioritized, testable requirements. Separate founder-provided facts from assumptions and suggestions.
2. **Research:** Build 4-8 focused queries from the idea's requirements, target 15-25 unique relevant sources across evidence categories, compare evidenced competitors and workarounds, and connect findings back to requirements. Run more targeted searches for uncovered areas; if sources are sparse, flag the research as limited instead of padding it.
3. **Evaluate and improve:** Score **technical feasibility, market opportunity, competition, business model, resource requirements, and execution complexity** from 0-100 with confidence and cited evidence. Include risks, Devil's Advocate, alternatives and a consolidated improvement plan; compare accepted changes across versions.
4. **Blueprint:** Produce a detailed PRD, `UI_UX_DESIGN.md`, architecture, database schema, API specification and roadmap, plus Mermaid user-flow, architecture and ERD diagram files. Add location-specific rental/workspace, incubator and launch research when relevant and when the founder supplied a location.
5. **Orchestrate and create files:** Track phase status, preserve complete project context and version history, and write all reports, diagrams, blueprints, and handoff documents.
6. **Guided production handoff and export:** Complete applicable location research, finalize security/privacy, testing, release, deployment and operations context, then validate a downloadable ZIP. The bundle enables implementation to continue; it does not claim the application is already built or deployed.

When file creation is available, the plugin creates the complete report and blueprint files, a stage-by-stage run log, a versioned `./<project-slug>/current/product-context/` pack, durable `PROJECT_CONTEXT.md` agent memory, immutable version snapshots, and a downloadable ZIP under `exports/`. After presenting the files, it asks whether the user approves implementation of that exact version. A “yes” starts implementation in a separate `implementation/` directory; requested edits update the documents and ZIP, then require approval again. Live deployment always requires separate explicit approval. The production pack is a handoff—not a claim that the software is implemented, compliant, secure, or deployed. IdeaForm supports review-led technical work and a more guided, autonomous non-technical flow. The plugin performs the supported research, evaluation, improvement, reporting, blueprint, versioning, location research, and export work with available tools; it does not implement NLP models, embeddings, vector search, or RAG. The plugin does not invent missing facts or silently change a founder's requirements. If browsing is unavailable, it states the evidence gap instead of presenting fabricated findings.
