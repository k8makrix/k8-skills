---
name: telemetry-readiness-audit
description: >-
  Audit whether a client's logging, tagging and metadata can feed an AI-powered
  security or analytics tool, before they buy it. Use when a client is
  evaluating UEBA, anomaly detection or AI analytics and nobody has checked the
  telemetry foundation. Triggers: "telemetry readiness", "are our logs ready
  for AI", "UEBA readiness", "log and tag audit".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [engineering, observability, audit]
---

# /telemetry-readiness-audit -- Assess whether logging, tagging, and metadata can support AI-powered analysis [Experimental]

Use this when a client wants to adopt AI-powered security or analytics tools (Datadog, CrowdStrike, Splunk, custom UEBA) but hasn't evaluated whether their telemetry foundation can actually feed those tools. AI-powered analysis (behavioral baselines, anomaly detection, threat correlation) is only as good as the data going in. This skill audits the data foundation before the tool purchase, not after. You walk away with a readiness scorecard, ranked critical gaps, a remediation roadmap and the baseline-building requirements.

> **Related skills:** Use [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md) to evaluate the vendor's AI capabilities once readiness is established. Use [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for SRE-focused instrumentation design. Use [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to assess whether the AI tool adoption makes sense at all. Use [`/identity-permission-audit`](../identity-permission-audit/SKILL.md) to assess whether identity hygiene supports meaningful behavioral baselines.

## You provide

- `{{client_name}}`: the client the audit is for.
- `{{ai_tool}}`: the AI-powered tool or capability being evaluated: vendor name, product, or a general capability like "UEBA" or "anomaly detection".
- `{{cloud_environments}}`: the cloud environments in scope: AWS, Azure, GCP, hybrid, on-prem.
- `{{analysis_targets}}`: what the AI tool needs to analyze: user behavior, network traffic, API calls, identity activity, resource access patterns.
- `{{current_logging}}`: what's already being logged: cloud provider logs, application logs, identity provider logs, network flow logs, SIEM.
- `{{tagging_standards}}`: tagging or metadata standards that exist: resource tagging policies, ownership conventions, environment labels.
- `{{compliance_frameworks}}`: frameworks that apply (SOC 2, HIPAA, FedRAMP, ISO 27001). These often mandate specific logging.

## Process

All tables and the scorecard template are in [`reference/audit-templates.md`](reference/audit-templates.md).

### Step 1: Gather context

Ask for anything in **You provide** that is missing: the tool under evaluation, cloud environments, what the tool needs to analyze, what's already logged, tagging standards and compliance frameworks.

### Step 2: Inventory telemetry sources

Catalog existing log sources and assess coverage in the source inventory table in [`reference/audit-templates.md`](reference/audit-templates.md): cloud audit logs, authentication logs, network flow logs, application logs, DNS logs, container and orchestration logs, and third-party SaaS logs. For each: enabled, what it captures, retention, format and gaps.

### Step 3: Assess telemetry coverage

For each AI analysis use case (identity behavioral baseline, anomaly detection, attack path reconstruction, threat correlation), evaluate whether the required signals are available, using the coverage table in [`reference/audit-templates.md`](reference/audit-templates.md): availability, quality and gap severity.

**Key question for each gap:** if the AI tool can't see this data, what conclusions will it get wrong?

### Step 4: Evaluate tag discipline

Tags and metadata are what allow AI tools to connect activity to owners, services and resources. Without them, the AI can detect anomalies but can't attribute them. Assess each tag dimension (resource ownership, environment, data sensitivity, cost center or business unit, compliance scope) in the tag coverage table in [`reference/audit-templates.md`](reference/audit-templates.md): standard defined, applied consistently, coverage estimate and impact on AI analysis.

### Step 5: Score log quality dimensions

Rate each dimension that affects AI analysis accuracy Red, Yellow or Green, with evidence and impact, in the log quality table in [`reference/audit-templates.md`](reference/audit-templates.md): completeness, consistency, freshness, retention, identity correlation and structured output.

### Step 6: Generate the readiness scorecard

Fill the scorecard in [`reference/audit-templates.md`](reference/audit-templates.md): six dimensions with R/Y/G scores and a one-sentence finding each, overall readiness (Ready, Ready with conditions, or Not ready), ranked critical gaps with what the AI will get wrong, a remediation roadmap (before tool deployment, within 30 days, within 90 days, each action with S/M/L effort), baseline-building requirements, and open questions.

### Step 7: Review

Ask the user:
- Are there log sources we missed that are already in place?
- Are there compliance mandates that require specific logging we haven't covered?
- Does the remediation timeline align with the tool procurement timeline?
- Who owns the tagging standards and can enforce consistency?
- Has the AI tool vendor specified their minimum data requirements?

## Output contract

Present the audit as formatted text in the conversation. Suggested filename: `telemetry-readiness-audit-{{client_name}}-<date>.md`.

- [ ] Every log source in the inventory has an enabled status, retention in days, a format and its gaps.
- [ ] Every AI use case in scope has its required signals rated for availability, quality and gap severity.
- [ ] Every gap says what the AI will get wrong without the data, specifically, not "incomplete logging".
- [ ] Gaps are ranked; the critical-gaps list is ordered by impact on AI analysis accuracy.
- [ ] Retention is checked against the 30-90 days of history behavioral baselines typically need.
- [ ] Every tag dimension has a coverage estimate and its impact on attribution.
- [ ] The scorecard gives one overall readiness verdict, and every remediation action names the gap it addresses and an S/M/L effort.
- [ ] The audit's depth is proportional to the tool under evaluation.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Be specific about what the AI will get wrong.** "Incomplete logging" is vague. "Without Entra ID sign-in logs, the UEBA tool can't detect credential-based attacks" is actionable.
- **Proportional to the tool.** A simple log aggregation tool needs less telemetry discipline than a behavioral analytics platform. Scale the audit to match.
- **Don't just flag gaps: prioritize them.** Not all gaps are equal. A missing authentication log source is more critical than missing DNS logs for most UEBA use cases.
- **Retention matters for baselines.** AI behavioral analysis typically needs 30-90 days of historical data to build meaningful baselines. If retention is 7 days, the tool can't learn what "normal" looks like.
- **Tags are the bridge.** Logs tell you what happened; tags tell you who owns it. Without both, AI can detect anomalies but can't route them to the right team.

## Ruled out

- Never write a gap as a vague label ("incomplete logging"); say what the AI will get wrong.
- Never flag gaps without prioritizing them.
- Never run the same depth of audit for every tool; scale it to the tool.

## Not covered

- Evaluating the vendor's AI capabilities: use [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md).
- SRE-focused instrumentation design: use [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Whether adopting the AI tool makes sense at all: use [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Identity hygiene for behavioral baselines: use [`/identity-permission-audit`](../identity-permission-audit/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
