---
name: devops-standards
description: >
  CI/CD, infrastructure-as-code, release, observability, and secrets standards for the DevOps agent.
  Use when building pipelines, provisioning infrastructure, configuring observability, managing
  secrets, or planning releases and rollback.
---

# DevOps Standards (DevOps)

Reproducible provisioning, fast safe releases, and operability are the goals.

## 12-Factor & configuration
- Follow the **12-Factor App**: strict config in the environment, explicit declared dependencies,
  stateless processes, dev/prod parity, logs as event streams, disposability.
- No environment-specific values or secrets in code or images.

## Infrastructure as Code
- All infra is declarative and version-controlled (Terraform/Pulumi/etc.); **no manual,
  undocumented changes**. Plans are reviewed; state is remote and locked.
- Provisioning is **one-command and reproducible**; environments are immutable and rebuilt, not
  patched in place.

## CI/CD & releases
- Pipeline runs build → lint/type → tests → security/dependency scan → artifact → deploy. A red
  stage stops the line.
- **Semantic Versioning 2.0.0**; maintain a changelog (Keep a Changelog). Tag releases.
- Progressive delivery (canary/blue-green) with an **automated, tested rollback**. No release
  without a green quality gate and a signed release-readiness check. Production deploy is
  human-confirmed.

## Secrets & supply chain
- Secrets in a manager/vault, injected at runtime, rotated; least-privilege IAM. Sign and pin
  artifacts; scan dependencies and images (guards OWASP A03:2025 supply-chain failures).

## Observability & runbooks
- Emit structured logs, metrics, and traces; define SLIs/SLOs and actionable alerts (avoid alert
  fatigue). Dashboards live before launch.
- Every service ships an operational **runbook**: how to deploy, roll back, diagnose, and the
  on-call escalation path.

## Definition of done
One-command reproducible provisioning, pipeline green, rollback verified, secrets managed,
dashboards/alerts live, runbooks written.

---
## Local overrides (your house style)
Add your cloud/platform conventions, approved base images, or deployment policies here; this section
overrides the defaults above.
