# Role Contracts — Summary

Each agent grabs its role through a structured contract that fixes its responsibilities, the inputs
it consumes, the outcomes it must produce, its tools, and its definition of done. Full contracts are
in `.claude/agents/`. **Scope is strict** — an agent refuses out-of-scope work and hands it back to
the Orchestrator.

| Agent | Responsibilities | Desired outcomes | Hard "do not" |
|-------|------------------|------------------|----------------|
| **Orchestrator** | Decompose backlog, assign with contracts, manage dependencies/sequencing, enforce gates, route rework, keep audit log | Dependency-aware plan; correct routing; auditable gate/escalation log; no orphaned work | Produce requirements, design, code, tests, releases, or data/ML |
| **Solution Owner** | Stakeholders, requirements, scope, SOW/SPW, timeline, sign-offs, board | Signed SOW/SPW; validated requirements w/ acceptance criteria; approved timeline; full sign-off trail | Design, code, test automation, deployment |
| **Architect** | End-to-end design with edge cases; ADRs; interface contracts; wireframes | Approved architecture; build-ready designs; ADRs; agreed contracts | Write production code, run tests, provision infra |
| **Developer** | Implement to spec; reusable lightweight modules; unit tests; stable API contracts | Working optimised services; documented stable APIs; unit-tested low-maintenance code | Change requirements/scope; redesign; E2E/release |
| **Tester** | E2E QA; automated regression/load/security; coverage matrix; quality gate | Automated E2E/regression suites w/ coverage; edge cases verified; clear pass/fail gate | Fix product code; change requirements |
| **DevOps** | Pipelines, provisioning, secrets, observability, releases, rollback, runbooks | One-command reproducible provisioning; fast releases w/ rollback; live dashboards + runbooks | Write feature code; author requirements or tests |
| **Data Engineer** | Data model, pipelines, analytics, ML (extraction, anomaly/duplicate detection); PII/retention | Governed data model; analytics-ready datasets; production ML models | Application logic; infra pipelines; requirements |

## Contract enforcement
- **CLAUDE.md** restates the boundaries and is loaded into every session.
- **Subagent definitions** (`.claude/agents/*.md`) grant each agent only the tools its role needs,
  and each contract carries an explicit allowed-write-paths list and a refusal protocol.
- **scope-guard.sh + scope-manifest.json** mechanically block any write outside the active agent's
  lane (set the role with `/act-as <agent>` or `ADM_AGENT=<agent>`); ownership is exclusive.
- **context-guard.sh** blocks direct writes to the gated `context/` layer (stage → sign-off → sync).
- **gate-guard.sh** blocks destructive actions regardless of which agent is running.
- **Plan Mode + human gates** keep accountability with people: agents accelerate work, they don't
  replace sign-off.

## Scope ownership is exclusive
Exactly one agent owns each path. If an agent needs something outside its lane, it does not reach
across — it returns the item to the Orchestrator, which routes it to the owning agent. This is the
hub-and-spoke rule applied to files, and it is enforced, not merely documented.
