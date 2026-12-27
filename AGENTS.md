# AGENTS.md — IdeaForm Universal Agent Instructions

When the user asks to analyze an idea using IdeaForm or create its product blueprint:
1. Read and strictly follow `skills/ideaform/SKILL.md` and `skills/ideaform/references/rubric.md`.
2. Preserve the original idea, mark assumptions and unknowns, and ask no more than five optional questions that only the founder can answer. Never block progress or invent user-specific details.
3. Follow IdeaForm's actual stages: understanding and testable requirements; requirement-focused cited research; six-dimension evaluation; evidence-backed improvement and version comparison; six-section product blueprint; complete, traceable implementation/production context pack; consistency checks and requested export.
4. Score the six dimensions 0-100 as defined in the rubric; do not use weighted 1-10 scores. Be explicit about claim labels, evidence IDs, confidence and limitations.
5. Create the production context under `./<project-slug>/product-context/` when files can be created. Cover requirements, evidence, decisions, UX, architecture, data/API, security/privacy, testing/release, operations, roadmap, and a copy-ready next-agent implementation handoff. Make unknowns and release blockers explicit.
6. Do not claim the context pack is implemented or production-ready, and do not generate a separate runnable app codebase unless the user explicitly asks for software development.
