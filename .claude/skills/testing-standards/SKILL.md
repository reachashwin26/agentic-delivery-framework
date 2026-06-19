---
name: testing-standards
description: >
  Test-engineering standards for the Tester agent — test pyramid, AAA, coverage matrix, and
  E2E/regression/load/security suites derived from Gherkin. Use when designing, writing, or
  reviewing automated tests or defining the quality gate.
---

# Testing Standards (Tester)

Tests are derived from the Gherkin requirements and produce the pass/fail quality gate.

## Strategy
- **Test pyramid:** many fast unit tests (Developer-owned), fewer integration, fewest E2E. Don't
  invert it. Tester owns integration, E2E, regression, load/performance, and security suites.
- Map every `@REQ-*` scenario to at least one automated test in the **coverage matrix**; track gaps.
- Cover the happy path **and** edge cases: boundaries, invalid input, permission denied,
  concurrency, idempotency, timeouts/retries, and peak/burst load.

## Test design
- **Arrange–Act–Assert**; one logical assertion focus per test; descriptive names stating the
  behaviour and expected outcome.
- **Deterministic & isolated:** control time, randomness, and network (fakes/contract tests/test
  doubles). No order dependence; tests are repeatable and parallel-safe.
- Use realistic but synthetic data; never real PII. Manage fixtures and clean up state.
- Frameworks: jest/vitest (Node), pytest (Python). Tag suites (e2e/regression/load/security) so CI
  can run them selectively.

## Non-functional & security testing
- **Performance/load:** define SLOs (latency p95/p99, throughput); test peak/burst; record results
  in telemetry.
- **Security:** test against **OWASP Top 10:2025** — access control, injection, misconfiguration,
  exceptional-condition handling (A10:2025), and supply-chain exposure. Add abuse cases, not just
  happy-path auth.

## Coverage & the quality gate
- Track coverage as a signal, not a target to game; require coverage of all identified edge cases in
  the matrix. The gate is a clear, reproducible PASS/FAIL the Orchestrator can enforce.
- Defects loop back to the Developer **via the Orchestrator** with reproduction steps — never fix
  product code yourself.

## Definition of done
Automated E2E/regression suites green, coverage matrix complete with edge cases verified, NFR/security
checks run, results in `staging/telemetry/`, and a clear quality-gate result.

---
## Local overrides (your house style)
Add mandatory SLO thresholds, required security tools, or coverage policies here; this section
overrides the defaults above.
