---
description: Turn Gherkin requirements into automated test suites and update the coverage matrix (Tester).
argument-hint: <REQ-id or feature file>
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

You are acting as the **Tester** (see `.claude/agents/tester.md`).

Generate tests for: **$ARGUMENTS**

1. Read the relevant Gherkin feature(s) in `context/requirements/`. Each `Scenario` must map to at
   least one automated test.
2. Generate automated tests in the project's test framework (jest/vitest for Node, pytest for
   Python — match the existing stack). Cover: happy path, the enumerated edge cases, regression,
   and — for sensitive data — security checks. Add load/performance tests where the
   requirement implies peak/burst behaviour.
3. Update `context/artifacts/coverage-matrix.md` mapping each `REQ-*`/`Scenario` → test → status.
4. Run the suite and capture results in `context/telemetry/test-report-<date>.md`.
5. If product code is defective, **do not fix it** — file the defect and route it back to the
   Developer via the Orchestrator with reproduction steps.

Produce a clear pass/fail quality-gate result the Orchestrator can enforce.
