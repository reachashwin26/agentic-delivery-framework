---
name: coding-standards
description: >
  Engineering coding standards for the Developer agent — TypeScript/Node and Python. Covers style,
  structure, naming, error handling, security (OWASP Top 10:2025), testing, dependencies, and
  commits. Use whenever writing, refactoring, or reviewing application code, or defining an API
  contract in code.
---

# Coding Standards (Developer)

Apply these as the floor for all implementation. They encode widely-accepted global best practice;
the automated hooks (format/lint/type/test) enforce a subset — this skill covers the rest.

## Universal principles
- **Small, composable units.** One responsibility per function/module; prefer pure functions; keep
  cyclomatic complexity low. Favour composition over inheritance.
- **Clarity over cleverness.** Code is read far more than written. Name for intent
  (`unsettledInvoices`, not `data2`). No dead code, no commented-out blocks.
- **Fail fast, handle explicitly.** Validate inputs at boundaries; never swallow errors; no empty
  `catch`. Return typed results or raise/throw meaningful, typed errors.
- **Immutability by default.** Avoid shared mutable state; copy-on-write for value objects.
- **Dependency hygiene.** Add a dependency only when it earns its keep; pin versions; prefer the
  standard library; audit for known vulns (supply-chain risk — OWASP A03:2025).
- **No secrets in code.** Config and secrets come from the environment (12-Factor); never commit
  credentials.

## TypeScript / Node
- `tsconfig` in **strict** mode (`strict`, `noUncheckedIndexedAccess`, `noImplicitOverride`). No
  `any` — use `unknown` + narrowing. No non-null `!` assertions on untrusted data.
- Format with **Prettier**; lint with **ESLint** (typescript-eslint recommended-type-checked). Base
  conventions on the Google or Airbnb TS style guide.
- ESM modules; explicit named exports; no default exports for shared libs.
- `async/await` over raw promises; always handle rejection; never block the event loop on hot paths.
- Validate external input with a schema (e.g. zod) at the edge; types are not runtime validation.
- Errors: extend `Error`, set `name`, attach `cause`; don't throw strings.

## Python
- Follow **PEP 8** (style) and **PEP 257** (docstrings). Format with **Black**, lint/fix with
  **Ruff**, type-check with **mypy** (`--strict` where feasible).
- **PEP 484 type hints** on all public functions; no bare `except:` — catch specific exceptions.
- Prefer dataclasses/`pydantic` for structured data; f-strings for formatting; `pathlib` over
  `os.path`; context managers for resources.
- Keep functions importable and side-effect-free at module top level; guard scripts with
  `if __name__ == "__main__":`.

## Security (build to OWASP Top 10:2025)
- Enforce authorization on every access path (A01 Broken Access Control); deny by default.
- Parameterised queries / prepared statements only — never string-concatenate SQL (Injection).
- Validate, encode, and escape all untrusted input/output; set safe headers.
- Handle exceptional conditions explicitly (A10:2025) — no failing open, no leaking stack traces.
- Log security-relevant events without logging secrets or PII.

## Tests & commits (Developer scope)
- Unit-test every public function incl. edge/error paths; aim for meaningful coverage, not a number.
- Tests are deterministic and isolated (no network/clock/random without control).
- **Conventional Commits** (`feat:`, `fix:`, `refactor:` …) referencing the work item / `REQ-*`.
- Document public APIs; keep the API contract in `staging/artifacts/api/` in sync with the code.

## Definition of done (code)
Readable, typed, tested, lint/format/type-check green, no secrets, security checklist considered,
dependencies justified, commit messages conventional, and traceable to a `REQ-*`.

---
## Local overrides (your house style)
Add or override rules here to reflect your team's style; anything in this section takes precedence
over the global defaults above. (Leave empty to use the global standard as-is.)
