# Governance, Accountability & Data Credibility

This framework is built so that, for **any** use case, you can answer three questions at any time:
*who did what, who approved it, and is the data still exactly what was approved.* The controls below
make those answers verifiable rather than assumed.

## Accountability — who did what, and who approved it

Two independent records, kept for every session:

1. **Audit trail** (`context/audit/audit-log.jsonl`) — the `audit-log.sh` hook appends a structured
   line on every lifecycle event: `SessionStart`, `UserPromptSubmit`, every tool use (`PostToolUse`),
   `SubagentStop`, `Stop`, `SessionEnd`, and `PreCompact`. Each line records UTC time, the active
   role, session id, the tool, and the target. Nothing an agent does is off the record.
2. **Gate log** (`context/gates/gate-log.md`) — every human sign-off and escalation, with the named
   approver. Agents never self-certify; a gate is a human decision.

Accountability is also *structural*: the Orchestrator routes all work (hub-and-spoke), and
`scope-guard` keeps each agent in its owned paths, so an action can always be attributed to the
right role.

## Data credibility — is the data trustworthy and unchanged

1. **Provenance** — staged artifacts carry a provenance header (`staging/_PROVENANCE-HEADER.md`):
   producer, requirement IDs, **sources** (mandatory for any external fact), derivation, confidence,
   and verifier. Unsourced external data is not gate-ready.
2. **Gated entry** — data enters the shared `context/` layer only after a human PASS sign-off
   (`/sync-context`, blocked otherwise by `context-guard` + the sync script's gate-log check).
3. **Tamper-evidence** — at sync, each artifact's SHA-256 is recorded with its approver and gate in
   `context/audit/integrity-ledger.csv`. `/verify-integrity` re-hashes and flags anything changed or
   missing since sign-off. Signed data that silently changes is detectable.

## The Claude Code governance features in use

| Feature | How it's used here |
|---------|--------------------|
| `CLAUDE.md` constitution | Loaded every session; encodes roles, gates, scope, credibility rules |
| Settings & permissions | `.claude/settings.json` — `defaultMode: plan`, allow/deny/ask, `disableBypassPermissionsMode`, `cleanupPeriodDays` |
| Full hook lifecycle | SessionStart, UserPromptSubmit, PreToolUse, PostToolUse, SubagentStop, Stop, SessionEnd, PreCompact |
| PreToolUse guards | `gate-guard` (destructive cmds), `scope-guard` (role lanes), `context-guard` (gated layer) |
| PostToolUse automation | `format-and-lint`, `type-check`; `audit-log` on all tools |
| Stop quality gate | `run-tests` must be green before "done" |
| Subagents | Seven role contracts with least-privilege tools in `.claude/agents/` |
| Skills | Seven standards skills in `.claude/skills/` — each role's "how", to global best-practice |
| Slash commands | Packaged operations incl. `/act-as`, `/sync-context`, `/verify-integrity`, `/governance-check` |
| Plan Mode | Human approval before writes; human sign-off at every gate |
| Scope manifest | `.claude/scope-manifest.json` — exclusive per-agent write ownership, enforced |
| MCP governance | `.mcp.json` project-scoped, least-privilege; `enableAllProjectMcpServers: false` |
| Audit & integrity | `context/audit/` trail + SHA-256 ledger; `/verify-integrity`, `/governance-check` |

## One-command assurance

Run `/governance-check` (or `bash .claude/hooks/governance-check.sh`) any time to confirm the control
environment is intact: files present and valid, hooks wired and executable, scope coverage complete,
and the integrity ledger verifying. Wire it into CI to fail the build if governance regresses.

## Hardening for regulated environments
- Ship `audit-log.jsonl` and `integrity-ledger.csv` to an external WORM/SIEM store so local edits
  can't hide tampering.
- Distribute `.claude/settings.json` as enterprise **managed settings** so permissions and
  `disableBypassPermissionsMode` cannot be overridden by a user's local settings.
- Run `/verify-integrity` and `/governance-check` in CI on every PR.
