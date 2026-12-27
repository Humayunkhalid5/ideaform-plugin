# IdeaForm Evaluation Rubric

Use this rubric after retrieving evidence relevant to the project's actual requirements. Scores are evidence-based estimates, not probabilities of success or guarantees.

## Six Evaluation Dimensions

Each dimension is scored from **0 to 100**. Higher is always better for the idea:

| Dimension | Question | Direction |
| --- | --- | --- |
| Technical feasibility | Can it be built with available technology, time, and skills? | Higher = more feasible |
| Market opportunity | Is there evidence of demand and a meaningful market? | Higher = stronger opportunity |
| Competition | How crowded is the space and how strong are rivals? | Higher = less threatening competition or stronger differentiation |
| Business model | Can it earn sustainable revenue? | Higher = more plausible and supported model |
| Resource requirements | What team, money, data, and infrastructure are needed? | Higher = resources are easier or cheaper to obtain |
| Execution complexity | How hard is delivery, including integrations, regulation, and scale? | Higher = easier and more manageable execution |

Do not substitute a weighted five-dimension 1-10 scorecard. Do not invent dimension weights or an aggregate-score formula. If a product interface displays an overall score, use that product's defined calculation; otherwise report the six scores without manufacturing an overall score.

## Score Anchors

| Score | Meaning |
| --- | --- |
| 80-100 | Strong: clear, relevant evidence supports this dimension; remaining issues are limited and manageable. |
| 60-79 | Good: generally favourable, with specific gaps or moderate concerns. |
| 40-59 | Mixed: meaningful uncertainty or obstacles need to be addressed. |
| 20-39 | Weak: serious evidence-backed obstacles; the current scope or approach likely needs substantial change. |
| 0-19 | Very weak: a likely blocking issue or almost no support for the current proposition. |

Use the full range when evidence justifies it. Explain the score in 2-4 concise sentences and cite the evidence IDs that support factual claims. A high score with weak evidence must not be presented as validated.

## Confidence Rules

- **High:** At least three independent, recent, relevant sources agree.
- **Medium:** One or two relevant sources support the assessment, or relevant sources partly conflict.
- **Low:** Little or no direct evidence; the assessment relies mainly on assumptions.

Source count is not a substitute for relevance or independence. State conflicts, source age, and evidence gaps. Do not elevate confidence because the model sounds certain.

## Evidence and Claim Labels

Every factual claim must be traceable to retrieved evidence:

- **`verified_fact`** — directly supported by at least one cited source; include valid evidence IDs.
- **`assumption`** — needed to proceed but not verified; list it explicitly.
- **`ai_suggestion`** — recommendation or judgement, not a factual claim.

Use only supplied/retrieved evidence IDs. If a citation is missing, invalid, unrelated to the project requirements, or does not support the claim, remove the citation and relabel the claim as an assumption or suggestion. Do not invent companies, prices, statistics, URLs, quotations, or source contents. Name a competitor only when it appears in the evidence; if evidence contains no competitors, report that gap rather than filling it from memory.

## Evaluation and Improvement Loop

- Include four to six material risks with severity, likelihood, mitigation, relevant dimension, and evidence IDs where available.
- Make the Devil's Advocate challenge the idea using the strongest counter-evidence and hidden assumptions.
- Produce one consolidated, non-contradictory improvement plan of five to eight concrete changes that addresses dimensions below 80 and the identified risks. Each change should include rationale, expected effect, evidence IDs, affected dimension, and specific testable requirements it would add or revise.
- Do not repeat existing requirements. Mark new requirements as suggestions until the user confirms them, except when the chosen non-technical flow explicitly permits bounded automatic improvement.
- When comparing versions, provide a reason for every score movement (including no change), citing what changed in the idea or evidence. Do not promise that an edit will raise a score.
- Re-evaluate the improved version against the same six dimensions. Preserve the founder's intent and choose the best-supported version, not merely the version with the highest score.
