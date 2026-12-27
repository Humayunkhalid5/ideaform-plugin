---
name: ideaform
description: Autonomous IdeaForm product validator, multi-phase evaluator, and MVP builder. Invoke whenever the user shares a 1-2 line startup, SaaS, app, or product idea and wants it evaluated, scored, and generated into a buildable product immediately without asking clarifying questions.
---

# IdeaForm: Autonomous Idea-to-Product Engine

## Non-Negotiable Execution Rules
1. **ZERO CLARIFYING QUESTIONS:** Never pause to ask the user for target audience, tech stack, monetization model, or feature scope. Infer reasonable, high-leverage defaults, state your 3-4 core assumptions in a compact block at the top, and execute all phases end-to-end in one continuous response/run.
2. **NO STUBBED PLACEHOLDERS:** When generating the product, write complete, runnable code with real logic, working routes/endpoints, database schemas, and clean error handling—never `// TODO` placeholders.
3. **SAFE WORKSPACE ISOLATION:** Always generate product files inside a newly created kebab-case directory (`./<project-slug>/`) so existing workspace files are never overwritten.
4. **EVIDENCE-FIRST RESEARCH:** When web search or browsing tools are available, run targeted searches to verify real competitors, pricing tiers, market gaps, and open APIs before scoring. Ground claims in verified evidence rather than generic platitudes.

---

## Multi-Phase Execution Pipeline

### Phase 1: Rapid Framing & Assumptions
Expand the user's 1-2 line concept into:
- **Project Name & Slug** (`<project-slug>`)
- **Assumed Target Persona & Core Pain Point** (specific buyer/user role and daily workflow friction)
- **Core Wedge (MVP Scope):** The single highest-leverage workflow that proves value in under 5 minutes.
- **Default Tech Stack:** Unless specified otherwise in the prompt, use **Next.js (App Router, TypeScript, Tailwind CSS) + Python FastAPI + PostgreSQL/pgvector (or SQLite for zero-config local runs)**, or a clean single-stack **Next.js / Python CLI** when lightweight.

### Phase 2: IdeaForm Evidence-Backed Evaluation Report
Output a crisp, structured evaluation before writing files (apply grading anchors from `references/rubric.md`):
- **Market & Competitor Matrix:** 3 real existing alternatives, their pricing/model, and the exact gap this product exploits.
- **Weighted Scorecard (1-10 each + Weighted Total / 100):**
  - **Problem Severity & Frequency (25%):** Is this an urgent, recurring pain or a minor nice-to-have?
  - **Market Demand & Distribution Wedge (25%):** How easily can users discover and adopt this?
  - **Monetization & Willingness to Pay (20%):** Clear B2B/prosumer revenue path and pricing anchor.
  - **Technical Feasibility & Speed to MVP (15%):** Can a working v1 ship quickly with reliable tools/APIs?
  - **Defensibility & Workflow Lock-in (15%):** Data accumulation, integrations, or switching costs.
- **Strategic Verdict (`BUILD`, `NARROW & BUILD`, or `PIVOT`):** State the verdict and the exact wedge refinement applied to the generated MVP.

### Phase 3: End-to-End Buildable Product Generation
Immediately create `./<project-slug>/` containing:
1. **`BLUEPRINT.md`:** Complete PRD, user flow, system architecture (Mermaid diagram), data model, API contract, and 7-day launch plan.
2. **Runnable Source Code:**
   - Database schema/models + realistic seed data
   - Backend API / core business logic & validation
   - Frontend UI / CLI interface wired end-to-end to the backend
   - `.env.example` and dependency manifests (`package.json`, `requirements.txt`)
3. **`README.md`:** Exact step-by-step commands to install dependencies, configure environment variables, and run the product locally.

### Phase 4: Handoff Summary
Conclude with a brief summary listing:
- The generated folder path (`./<project-slug>/`)
- The exact 2-3 terminal commands to boot the app locally
- The top 2 post-MVP features to build next
