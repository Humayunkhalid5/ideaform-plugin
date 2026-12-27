# AGENTS.md — IdeaForm Universal Agent Instructions

When the user asks to analyze an idea using IdeaForm or create its product blueprint:
1. Read and strictly follow `skills/ideaform/SKILL.md` and `skills/ideaform/references/rubric.md`.
2. Preserve the original idea, mark assumptions and unknowns, and ask no more than five optional questions that only the founder can answer. Never block progress or invent user-specific details.
3. Run all six IdeaForm phases in one invocation: understanding; source-gated research; six-dimension evaluation/improvement; detailed blueprint with UI/UX design and Mermaid user-flow/architecture/ERD files; complete file/version orchestration; guided production handoff and final export.
4. Score the six dimensions 0-100 as defined in the rubric; do not use weighted 1-10 scores. Be explicit about claim labels, evidence IDs, confidence and limitations.
5. Create the complete IdeaForm output files under `./<project-slug>/current/`, including `UI_UX_DESIGN.md`, Mermaid diagram files, and a run log; durable project memory at `PROJECT_CONTEXT.md`; and immutable version snapshots under `versions/`. Include all source/evidence context, reports, blueprints and production handoff documents.
6. Implement the research/evaluation/improvement/reporting/blueprint/version/export workflow with available tools and files; do not claim to implement NLP, embeddings, vector search, or RAG.
7. In Phase 6, complete applicable location-aware rental/incubator research, finalize the production handoff, create and validate a versioned downloadable ZIP under `exports/`, and ask whether the user approves implementation of that exact version.
8. Start implementation only after that explicit yes; requested edits update dependent files/version/ZIP and require renewed approval. Require separate explicit permission before live deployment.
9. Do not claim the context pack is implemented or production-ready. Implement only after the user approves the exact version; get separate explicit approval before live deployment.
