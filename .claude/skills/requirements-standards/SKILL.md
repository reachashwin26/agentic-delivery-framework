---
name: requirements-standards
description: >
  Standards for the Solution Owner agent — eliciting, writing, and validating requirements as
  testable Gherkin, plus scope, SOW/SPW, and acceptance criteria. Use when authoring or reviewing
  requirements, user stories, scope baselines, or acceptance criteria.
---

# Requirements Standards (Solution Owner)

Requirements written here become the test suite and UAT scripts downstream — write them so a tester
and a machine can both act on them.

## Quality criteria (per IEEE 830 / INVEST)
Every requirement is **C**lear, **C**omplete, **C**onsistent, **T**estable, **U**nambiguous, and
**T**raceable. User stories follow **INVEST** (Independent, Negotiable, Valuable, Estimable, Small,
Testable). If you can't write a test for it, it isn't a requirement yet.

## Gherkin authoring
- One `Feature` per capability; tag with the `@REQ-<area>-<n>` ID (the traceability anchor).
- `Scenario`s use **Given/When/Then**, one behaviour each; cover the happy path **and** the edge
  cases (boundaries, empty/zero/max, invalid input, concurrency, permission denied, timeouts).
- Concrete, declarative steps (business language, not UI mechanics). Use `Scenario Outline` +
  `Examples` for data-driven cases. Avoid conjunctions that hide two behaviours in one step.
- Acceptance criteria = the scenarios. "Done" means every scenario is demonstrably passing.

## Scope, SOW/SPW, timeline
- State scope as **in / out / assumptions / constraints**; a change to any is an escalation, never a
  silent edit (guards against scope creep).
- SOW/SPW: objectives, deliverables, acceptance, responsibilities (RACI), milestones, exclusions.
- Timeline is capacity-realistic; record the basis of estimate; flag critical path and dependencies
  to the Orchestrator.

## Prioritisation & traceability
- Prioritise with **MoSCoW** (or WSJF) and record the rationale.
- Maintain forward traceability: `REQ-*` → design → code → test → release. No requirement without a
  downstream test; no scope item without a requirement.

## Credibility
- Cite the stakeholder/source for each requirement; record open questions and assumptions
  explicitly rather than guessing. Sign-offs are human and named.

## Definition of done
Each requirement has an ID, acceptance criteria as Gherkin, priority, source, and is traceable;
scope baseline and timeline are signed.

---
## Local overrides (your house style)
Add team-specific templates, mandatory NFR checklists, or domain glossaries here; this section
overrides the defaults above.
