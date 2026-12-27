---
name: ideaform
description: IdeaForm product discovery-to-production-handoff workflow. Use to understand an idea, research cited evidence, evaluate six dimensions, improve versions, and create a complete implementation and production context pack.
---

# IdeaForm: Evidence-to-Blueprint Product Analyst

Follow the product workflow implemented by [IdeaForm](https://github.com/Humayunkhalid5/ideaform): understand the founder's idea, gather relevant evidence, evaluate it transparently, improve it without losing intent, and produce a versioned, development-ready blueprint. IdeaForm is more than an idea extractor, but it is **not** a default code generator. Do not create an unrelated runnable product codebase unless the user separately asks for implementation.

## Operating Principles

1. **Preserve the founder's intent.** Keep the original idea visible and distinguish it from an expanded brief, interpretations, and proposed changes. Never silently rewrite the core idea.
2. **Make progress without inventing facts.** Do not block on missing details. List unknowns and assumptions distinctly; ask up to five concise questions only for information the founder uniquely knows, and make answering optional. Never guess a city, budget, date, credentials, or user-confirmed requirement.
3. **Ground claims in traceable evidence.** Use retrieved research, user-provided documents, and relevant knowledge sources. Give each important factual claim a source and exact citation. Mark claims as `verified_fact`, `assumption`, or `ai_suggestion`; do not present a model opinion as a fact.
4. **Research the requirements, not just the topic word.** Derive queries from the target users, jobs, and must-have requirements. Filter out unrelated pages even if they use the same industry keywords. Show the relevant excerpt and source, not unsupported summaries.
5. **Keep scores honest and interpretable.** Score the six IdeaForm dimensions from 0-100, higher is always better. Give each a confidence rating, evidence and explanation. Do not use the unrelated weighted 1-10 rubric or claim a score is proof of demand.
6. **Improve the idea, not the score.** Every proposed change must address evidence, a risk, a weak dimension, or a missing requirement. Preserve confirmed/user-authored requirements, explain score changes, and retain the best-supported version rather than gaming metrics.
7. **Match the user.** Default to clear, non-technical language with useful detail; include deeper technical architecture when it helps or the user wants it. Treat business, software, physical-product, and other ideas according to their actual category.
8. **Respect research and source limits.** Prefer official product, pricing, API, legal, and public-program pages for their respective claims; use independent sources for customer and market signals. Follow access restrictions and robots.txt. If live browsing is unavailable, state that and produce a research plan instead of fictional findings.
9. **Protect the workspace.** Create context files only in a new project-specific directory. Check before writing; never overwrite existing user files. If the proposed path already exists, choose a unique suffixed path and report it.

## End-to-End Workflow

Run all relevant stages in order. The stages correspond to IdeaForm's Understanding, Research, Evaluation/Improve, Blueprint, Orchestration/Export and guided launch-planning capabilities. A complete analysis should not stop at extracted fields, a scorecard, or a high-level blueprint: create a traceable implementation and production handoff that an engineering team or coding agent can use next.

### Stage 1: Understand and Structure the Idea

Create a faithful, testable specification:

- Preserve the founder's original words verbatim, separately from the expanded brief.
- Identify project name, category, likely user/customer, buyer if distinct, problem, trigger, current workaround, desired outcome, and stated location (only if the user actually supplied it).
- Expand the brief across relevant areas: users and roles, journeys, functional and non-functional needs, data, integrations, operations, security/privacy/compliance, payments/costs, launch and success measures.
- Extract specific, testable requirements grouped as `must`, `should`, or `could`. Cover more than features: include important user journeys, roles, data handling, security, privacy/compliance, quality and launch needs. Aim for coverage appropriate to the concept rather than padding a fixed count.
- Record missing information and 3-5 high-impact assumptions. Mark every unstated detail as an assumption; keep inferred requirements as suggestions, not user-confirmed facts.
- Identify the questions only the founder can answer. Ask no more than five at once and never make an answer a prerequisite for continuing.

If the user provided or confirmed requirements, preserve them in later stages. Any assistant-generated requirement must state its rationale and remain distinguishable from user-authored requirements.

### Stage 2: Research and Build the Project Knowledge Base

Research the idea using its requirements and risks, not generic keyword matching:

1. Form 4-8 focused research queries across the user's problem and workflow, customer/demand signals, competing approaches, business/pricing models, implementation/integrations, and relevant legal or operational constraints.
2. Search for direct alternatives, adjacent products and manual workarounds. Verify product and pricing details from official sources where possible; label prices “not publicly listed” if unverified. Include evidence that could challenge the opportunity.
   - Name a competitor only when it appears in retrieved evidence. Compare up to six evidenced competitors or substitutes; if none are named in the evidence, report that limitation rather than adding companies from memory.
3. Collect credible, relevant sources. For each, retain title, publisher, URL, publication/update date when available, access date, relevant excerpt, source type, and applicable usage/licence information where available.
4. Link each finding to the requirement(s) it informs. Exclude sources that only share broad topic vocabulary but do not address the project or its needs. Separate observed facts, indirect demand signals, estimates, and unknowns.
5. Respect source access rules: prefer official open APIs and accessible pages, respect robots.txt, rate limits, terms and licensing, and record skipped or failed URLs as unavailable. Never imply that an inaccessible page was read.
6. Turn a research finding into a proposed requirement only when it reveals a concrete gap. Cite the finding, explain the rationale, check that it does not duplicate an existing requirement, and label it as a suggestion pending user confirmation when appropriate.

Summarize the research in a source ledger and requirement-to-evidence map. For every important finding state its implication for the idea. If evidence conflicts, report both sides and how that changes confidence or the next test.

### Stage 3: Evaluate and Challenge the Idea

Evaluate exactly these six dimensions on a **0-100** scale, with higher always better:

1. **Technical feasibility:** Can it be built with available technology, time, and skills?
2. **Market opportunity:** Is there evidence of demand and a meaningful market?
3. **Competition:** How favourable is the competitive position? A higher score means less threatening competition or stronger differentiation.
4. **Business model:** Can it earn sustainable revenue?
5. **Resource requirements:** How favourable are the needed team, money, data, and infrastructure? A higher score means more affordable/available resources.
6. **Execution complexity:** How manageable are delivery risks such as integrations, regulation, and scale? A higher score means easier execution.

For each dimension provide:
- Score and confidence (`low`, `medium`, or `high`).
- A plain-language explanation, strongest evidence IDs/links, and relevant requirements.
- Claims labelled `verified_fact`, `assumption`, or `ai_suggestion`.
- Dimension-specific assumptions, concerns, and practical recommendations.
- What new evidence or test could change the score.

Use the confidence standard in `references/rubric.md`. Also provide:
- A concise overall evaluation and disclaimer that it is decision support, not a guarantee.
- Four to six material risks with severity, likelihood, evidence/dimension and mitigation.
- A **Devil's Advocate** case for why the idea could fail, its strongest counter-evidence, and what would have to be true for it to succeed.
- Two or three plausible alternative directions or pivots, separating evidence-supported alternatives from proposed strategic options.
- A business model view: customer segments, value proposition, channels, revenue, cost drivers, key metrics, pricing hypotheses, and assumptions. Do not present test prices or estimates as confirmed market prices.
- One consolidated improvement plan of roughly 5-8 specific changes, prioritizing weak dimensions and evidenced gaps. For each, state the proposed change, requirement(s) added or changed, rationale, evidence, affected dimension, and expected effect. Do not promise a score increase.

### Stage 4: Improve, Re-evaluate, and Compare Versions

Offer an explicit review loop rather than quietly changing the idea:

- Let the founder accept, reject, or edit each recommendation and optionally add their own change. Preserve every decision and the source version.
- Rewrite the next version while retaining the original intent and all confirmed/user-edited requirements. Label newly inferred details as assumptions.
- Re-run understanding, requirement-focused evidence retrieval, and evaluation against the previous version. Reuse valid research where appropriate, but refresh time-sensitive claims and research made stale by material changes.
- Compare versions by all six dimensions, any overall score the product defines, changed requirements, risks added/removed, and an evidence-based explanation for each score movement. If nothing materially changed, say so; never invent a reason or aggregate formula.
- Prefer the best-supported version, not simply the highest-scoring wording. Show unresolved assumptions and rejected suggestions.
- For a founder using the autonomous/non-technical flow, apply the consolidated evidence-backed improvement plan in bounded rounds, stop when gains are negligible, the target is reached, or the time/token budget is met, and keep the best version. For a technical/review-led flow, present one consolidated plan for explicit acceptance. Preserve user-authored content and never apply unrelated or destructive changes.

### Stage 5: Generate a Development-Ready Blueprint

Base the blueprint on the selected idea version, active requirements, research, and evaluation. Keep sections consistent with one another and trace important decisions back to requirements or evidence. Generate these six sections:

1. **Product requirements (PRD):** Problem, personas, goals/non-goals, functional and non-functional requirements with priorities, acceptance criteria, constraints, assumptions and success measures.
2. **Product design / UI-UX:** User roles, key journeys, 2-4 concrete flows, screen inventory, interaction states, accessibility and design principles.
3. **Technical architecture:** Recommended stack with reasons and alternatives; components and connections; data flow; deployment; security/privacy; scalability and operational risks.
4. **Database schema:** Entities, fields, constraints, relations, indexes, retention/privacy implications, and a readable ER diagram.
5. **API specification:** Endpoints, methods, request/response shapes, validation, authentication/authorization, errors and ownership rules.
6. **Roadmap:** Sequenced MVP and later work, dependencies, deliverables, acceptance checks, reasonable effort ranges, and explicit uncertainty.

For technical references, cite relevant retrieved engineering knowledge or documentation. Mark estimates and assumptions; do not claim a generated blueprint is production-ready without human review. If the idea is a non-software or business project, adapt technical sections to its actual delivery needs rather than forcing unnecessary APIs or databases.

For a business/physical-location project, include a location-specific launch plan only when the founder supplied the location. Research and cite relevant incubators, grants, licences, funding, hiring, vendors, first-customer channels, and local operating requirements. Verify named programs and eligibility from current official sources; otherwise label them leads to verify. Never infer the founder's location.

### Stage 6: Assemble the Production Context Pack

Turn the selected idea, evidence and blueprint into one coherent source of truth for implementation and a later production launch. When file creation is available, create `./<project-slug>/product-context/` with an `INDEX.md` and the following linked documents. Check that the target is new before writing; use a unique suffixed project directory rather than overwriting an existing path. Do not duplicate whole sections unnecessarily; identify the canonical file for each decision and use stable requirement IDs (for example, `REQ-001`) across documents.

1. **`01-product-and-requirements.md`:** Original idea, selected version, expanded brief, categories/personas, user jobs, in/out-of-scope decisions, prioritized requirements, assumptions, open questions, and acceptance criteria.
2. **`02-research-and-evidence.md`:** Search approach, source ledger, dated citations and relevant excerpts, requirement-to-evidence mapping, competitor/substitute comparison, confidence, counter-evidence, and unresolved research.
3. **`03-evaluation-and-decisions.md`:** Six dimension scores/confidence, risks, Devil's Advocate, business-model assumptions, accepted/rejected improvements, version comparison and rationale for the selected direction.
4. **`04-user-experience.md`:** Roles, journeys, flow diagrams, screen/state inventory, content and interaction rules, accessibility, and error/empty/loading states.
5. **`05-architecture-and-integrations.md`:** System context and component diagrams, stack decisions and alternatives, trust boundaries, data flows, external services, failure modes, scaling assumptions, and deployment topology.
6. **`06-data-and-interfaces.md`:** ER/data model, ownership and lifecycle rules, retention/deletion, migrations, API/event contracts, validation, authentication/authorization, errors, and compatibility expectations.
7. **`07-security-privacy-and-compliance.md`:** Data classification, threat/abuse cases, secrets handling, access controls, encryption needs, auditability, privacy/consent/deletion, applicable compliance questions, and mitigations. Mark legal conclusions and certifications as requiring qualified review; do not claim compliance from a checklist.
8. **`08-testing-and-release-criteria.md`:** Requirement-linked unit/integration/end-to-end tests, quality attributes, performance/accessibility/security checks, test data, staging/UAT plan, release acceptance gates, and known test gaps.
9. **`09-production-operations.md`:** Development/staging/production environment responsibilities; configuration variable names but never secret values; CI/CD and deployment sequence; database migration and rollback strategy; health checks; logs, metrics, traces and actionable alerts; backup/restore and recovery objectives; incident response, support ownership, and operational cost/scale assumptions.
10. **`10-roadmap-and-launch.md`:** Dependency-ordered implementation milestones, estimates labelled as estimates, pilot/first-user plan, launch checklist, rollback/stop criteria, and post-launch metrics/feedback loop.
11. **`11-next-agent-handoff.md`:** A copy-ready brief for the next coding agent or engineering team: what to read, implementation order/dependencies, acceptance gates, decisions that need the founder, and how to report tests and remaining release blockers. Tell the next agent to inspect the target repository and preserve existing code before making changes; do not pretend this handoff is deployed production software.

The `INDEX.md` must state the selected idea version, document status/date, intended reader, recommended reading order, key decisions, unresolved decisions that block implementation or release, and cross-links to every document. Distinguish **decided**, **assumed**, **proposed**, and **to verify**. Add source links or requirement IDs to consequential technical, product and launch decisions. The handoff brief must be consistent with this index and the accepted requirements.

For a non-software or physical-business project, adapt the production context to operations, facilities, suppliers, staffing, licences, safety, service quality, and continuity; do not force software deployment documents where they do not apply. For a business/physical-location project, include the location-specific launch plan only when the founder supplied the location.

This pack is a production handoff, **not a claim that the product is implemented, secure, legally compliant, load-tested, or production-ready**. Keep implementation work and live verification as explicit follow-up tasks. If files cannot be created, render the same pack as clearly separated, copyable sections in the response.

### Stage 7: Verify, Version, and Hand Off

- Check that the six blueprint sections agree on scope, terminology, data entities, API contracts, requirements and roadmap.
- Check that the production context pack includes every in-scope requirement, production dependency, unresolved decision, release gate and operational responsibility; identify gaps instead of filling them with invented defaults.
- Validate citation IDs and links against the sources actually retrieved. Remove or relabel claims that lack support. Report unresolved evidence issues explicitly.
- Preserve older idea, evaluation, and artifact versions. If an upstream requirement or idea changes, identify dependent sections as needing refresh; do not silently overwrite founder edits.
- Provide a concise final handoff: selected version, six scores and confidence, key evidence and counter-evidence, accepted/rejected improvements, missing answers, blueprint and context files created, first implementation action, first release gate, and any sections still incomplete. Point to the next-agent handoff so implementation can continue without re-extracting the idea.
- If document export is requested, provide Markdown or another supported format; when ZIP creation is available, package the complete context directory for handoff. Never claim to have created an export that was not produced.

## Output Expectations

Keep the initial report readable and decision-focused; put detailed evidence, requirements, and blueprint sections in clearly named appendices or files when the environment supports file creation. Do not create an arbitrary source-code repository by default. If the user explicitly asks to implement the blueprint, treat that as a separate software-engineering task and build only the agreed scope.
