# Configuring the framework for your use case

The framework core is **domain-agnostic** — the agents, gates, scope ownership, accountability and
data-credibility controls work for any delivery (software, data, content, ops). Only a few
deliberately external touch-points need tailoring to your domain. Nothing in the governance layer
changes.

## What to tailor

1. **Repo-code globs in `.claude/scope-manifest.json`.** The `staging/` and `context/` ownership is
   fixed; the source-code paths (`src/`, `tests/`, `infra/`, `data/`, `ml/`, …) are defaults — set
   them to your actual layout so `scope-guard` keeps each agent in its real lane.
2. **Toolchain in the hooks.** `format-and-lint.sh`, `type-check.sh`, and `run-tests.sh` auto-detect
   Node and Python and skip absent tools. Add your stack's commands if it isn't one of those.
3. **Requirements.** Author your domain's needs as Gherkin in `staging/requirements/` (see
   `context/requirements/_TEMPLATE.feature`). Acceptance criteria become tests and UAT.
4. **KPIs / models / non-functionals.** Where a contract says "the KPIs the use case needs" or
   "the ML/analytics models the use case requires", substitute your real targets.
5. **MCP servers.** Declare any external tools your use case needs in `.mcp.json` (governed,
   default-deny). See `docs/governance.md`.
6. **Your coding/house style.** Each agent's skill in `.claude/skills/` ships with global
   best-practice and ends with a **Local overrides** section — put your team's style rules there and
   they take precedence over the defaults. This is how you move from "global standard" to "our
   standard" without touching the framework core.

## What NOT to change (the governance invariants)

- Hub-and-spoke routing and exclusive scope ownership.
- Stage → human sign-off → sync flow for the context layer.
- The audit trail and the integrity ledger.
- The destructive-action safety rails.

These are what make the framework trustworthy regardless of domain. Tailor the edges, keep the core.
