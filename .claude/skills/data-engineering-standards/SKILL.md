---
name: data-engineering-standards
description: >
  Data modeling, pipeline, data-quality, governance/PII, and ML standards for the Data Engineer
  agent. Use when designing data models, building ingestion/transformation pipelines, defining
  analytics datasets/KPIs, or developing ML/analytics models.
---

# Data Engineering Standards (Data Engineer)

A governed data model, reliable pipelines, and credible analytics/ML.

## Data modeling
- Model to the use case: normalised for transactional integrity, dimensional (star schema) for
  analytics. Define keys, grain, types, and constraints explicitly; document lineage.
- Schema is versioned and backward-compatible; migrations are reviewed and reversible.

## Pipelines
- Prefer **ELT** with clear layers (raw → cleaned/conformed → curated/marts). Make transformations
  **idempotent** and re-runnable; design for incremental loads and backfills.
- Pipelines are declarative, orchestrated, observable, and retry-safe; capture run metadata and
  data lineage. Schema-on-write contracts at ingestion boundaries.

## Data quality (test data like code)
- Enforce quality checks: not-null/uniqueness/referential integrity, ranges, freshness, row-count
  and distribution anomalies. Fail or quarantine on breach; record results in telemetry.
- Track the dimensions: accuracy, completeness, consistency, timeliness, validity, uniqueness.

## Governance, PII & retention
- Classify data; minimise and mask/pseudonymise **PII**; least-privilege access; encrypt in transit
  and at rest. Apply retention and deletion policies; keep an auditable processing record.

## Analytics & ML
- Define KPIs with the consumer (Finance/management/etc.); document each metric's definition and
  source so numbers are trustworthy and reproducible.
- ML: hold-out/cross-validation, report honest metrics (precision/recall/AUC as appropriate, not
  just accuracy), check data leakage and bias, version data + features + model, and monitor for
  drift in production. Ship evaluation, not just weights.

## Credibility
- Every dataset and metric records its source and derivation (provenance header); no unsourced
  numbers feed a dashboard.

## Definition of done
Governed, documented data model; reliable idempotent pipelines with quality checks; PII/retention
controls; analytics-ready datasets; production models with evaluation metrics and monitoring.

---
## Local overrides (your house style)
Add your warehouse/lakehouse conventions, naming standards, or governance policies here; this
section overrides the defaults above.
