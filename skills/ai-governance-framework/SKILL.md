---
name: ai-governance-framework
description: >-
  Draft an organization-wide AI governance framework: risk tiers, an acceptable
  use policy, data handling rules, vendor evaluation criteria, a governance
  structure and a rollout plan. Use when a company needs written rules for how
  staff may use AI tools. Triggers: "AI policy", "AI governance", "acceptable
  use policy for AI", "which AI tools can staff use".
status: stable
updated: 2026-12-27
category: AI & Agents
version: 1.0.0
license: MIT
distribution: public
tags: [ai, governance, policy]
---

# /ai-governance-framework -- Draft an organizational AI governance policy [Stable]

Use this when an organization needs a governance framework for AI usage: acceptable use policy, risk classification, data handling rules, human oversight requirements and vendor evaluation criteria. You walk away with one framework document that sets the rules for how AI gets adopted across the company, from risk tiers to a phased rollout. This is the org-level policy skill, not a feature-level ethics review.

> **Related skills:** Pairs with [`/ai-workflow-redesign`](../ai-workflow-redesign/SKILL.md) for implementation. Uses [`/compliance-map`](../compliance-map/SKILL.md) for regulatory mapping. See [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for individual tool decisions. For EU AI Act readiness specifically, use [`/eu-ai-act-readiness`](https://k8mak.com/skills/eu-ai-act-readiness/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), and track the gaps as risks in [`/ai-risk-register`](https://k8mak.com/skills/ai-risk-register/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## You provide

- `{{organization}}`: name, size, industry and regulatory environment.
- `{{current_ai_usage}}`: the AI tools people already use, including shadow AI (tools individuals adopted without IT approval).
- `{{data_sensitivity}}`: the types of data the org handles: PII, PHI, financial, classified, proprietary, public.
- `{{regulations}}`: which regulations apply: HIPAA, SOC 2, GDPR, CCPA, FedRAMP or industry-specific.
- `{{risk_appetite}}`: how conservative leadership is about AI adoption: aggressive, moderate or conservative.
- `{{existing_policies}}` (optional): any data governance, information security or acceptable use policy already in place.
- `{{incidents}}` (optional): AI-related incidents or near-misses: data leaks, inaccurate outputs used in decisions, customer complaints.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Shadow AI counts as current usage; ask for it by name.

### Step 2: Classify AI use cases by risk tier

Sort every use case into four tiers with the risk classification template in [`reference/framework-templates.md`](reference/framework-templates.md):

- **Tier 1, low risk, use freely:** errors have minimal impact and no sensitive data is involved.
- **Tier 2, medium risk, use with guardrails:** errors could cause moderate harm, involve some sensitive data, or produce outputs used in business decisions.
- **Tier 3, high risk, use with oversight:** errors could cause significant harm, involve highly sensitive data, or produce outputs affecting customers, patients or regulated decisions.
- **Tier 4, prohibited:** not allowed under any circumstances; each row names an alternative.

Give every tier concrete use cases and example tools from `{{current_ai_usage}}`.

### Step 3: Draft the acceptable use policy

Fill the acceptable use policy template in [`reference/framework-templates.md`](reference/framework-templates.md): purpose, scope (all employees, contractors and vendors; all AI tools; all use cases), the four general principles (humans own the output; data classification drives permission; transparency with stakeholders; no autonomous high-stakes decisions), the data handling table by data type and tool tier, and the always-off-limits list, with the org's own prohibitions added in its last row.

### Step 4: Define the vendor evaluation framework

Fill the vendor evaluation criteria table in [`reference/framework-templates.md`](reference/framework-templates.md): data handling, security, compliance, transparency, control, exit and liability, each with a must-have and a nice-to-have.

### Step 5: Design the governance structure

Fill the governance structure template in [`reference/framework-templates.md`](reference/framework-templates.md): the AI governance owner (a role, for example CTO, CISO, Head of Product or a dedicated AI Governance Lead), the review cadence table, the five-step escalation path by tier, and the training requirements by role.

### Step 6: Plan the rollout

Fill the rollout plan template in [`reference/framework-templates.md`](reference/framework-templates.md) in four phases: draft and review (legal, security, HR and 2-3 business leads for a practicality check), communicate, enable (training, tool inventory, vendor evaluation of unapproved tools in use), then enforce and iterate.

## Output contract

Combine Steps 2-6 into one document in this format, with the current tool inventory and its tier classification as the appendix.

```
# AI Governance Framework: {{Organization}}
**Date:** {{today}}
**Version:** 1.0

## Risk Classification
(From Step 2)

## Acceptable Use Policy
(From Step 3)

## Vendor Evaluation Framework
(From Step 4)

## Governance Structure
(From Step 5)

## Rollout Plan
(From Step 6)

## Appendix: Tool Inventory
(Current list of AI tools in use, with tier classification)
```

- [ ] All four risk tiers are present, and each has at least one concrete use case with example tools; Tier 4 rows name an alternative.
- [ ] Every tool in `{{current_ai_usage}}`, shadow AI included, appears in the appendix with a tier.
- [ ] The data handling table covers every data type in `{{data_sensitivity}}`.
- [ ] Every regulation in `{{regulations}}` is reflected in the vendor compliance row or the data handling rules.
- [ ] The governance owner, escalation contacts and executive sponsor are named roles or `{{handlebars}}`, never guessed names.
- [ ] Org-specific decisions are marked with `{{handlebars}}`, and sections requiring legal review carry `[REVIEW: legal should validate]`.
- [ ] A non-technical employee can read the policy: no jargon without an explanation.
- [ ] Prose is direct, grounded and warm, with no em-dashes.

## Writing guidelines

- Write the policy so a non-technical employee can understand it. No jargon without explanation.
- Be specific about what's allowed and what isn't. Ambiguity in governance creates either shadow AI or paralysis.
- Balance protection with enablement. A policy that says "no" to everything will be ignored.
- Include examples for each risk tier: abstract categories don't change behavior, concrete scenarios do.
- Mark org-specific decisions with `{{handlebars}}`. Mark sections requiring legal review with `[REVIEW: legal should validate]`.

## Ruled out

- Never leave what is allowed ambiguous. Ambiguity creates either shadow AI or paralysis.
- Never write a policy that says "no" to everything; it will be ignored.
- Never leave a risk tier as an abstract category without concrete examples.
- Never use jargon without explaining it.
- Never present a section that needs legal review without the `[REVIEW: legal should validate]` marker.

## Not covered

- Deciding on one AI tool or vendor: use [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Mapping regulations in detail: use [`/compliance-map`](../compliance-map/SKILL.md).
- EU AI Act readiness: use [`/eu-ai-act-readiness`](https://k8mak.com/skills/eu-ai-act-readiness/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), and track the gaps in [`/ai-risk-register`](https://k8mak.com/skills/ai-risk-register/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Redesigning the workflows the policy governs: use [`/ai-workflow-redesign`](../ai-workflow-redesign/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
