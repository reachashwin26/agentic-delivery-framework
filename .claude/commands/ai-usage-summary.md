---
description: Produce the AI usage summary and prompt library at closeout (Solution Owner + Orchestrator).
argument-hint: <release or engagement name>
allowed-tools: Read, Write, Edit, Glob, Grep
---

Acting jointly as **Solution Owner** and **Orchestrator**, compile the closeout AI-usage summary for:
**$ARGUMENTS**

1. Review `context/gates/gate-log.md`, `context/board/backlog.md`, ADRs, and artifacts to
   reconstruct how AI was used across the lifecycle.
2. Produce `context/artifacts/ai-usage-summary.md` covering: which agents/commands were used at each
   stage, what humans signed off and when, where rework was routed, and the realised benefits/risks.
3. Compile a **prompt library**: the reusable prompts and slash commands that worked well, with the
   context in which to use each — so the next engagement starts faster.
4. Confirm full traceability from board → requirements → design → code → tests → release.

This is a closeout (Stage 3) deliverable; it does not modify product code.
