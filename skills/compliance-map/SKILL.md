---
name: compliance-map
description: >-
  Map security controls to compliance framework requirements, with a gap
  analysis, a readiness scorecard and an audit preparation timeline. Use when
  preparing for an audit, assessing gaps or building a compliance program.
  Triggers: "compliance mapping", "SOC 2", "ISO 27001", "GDPR", "HIPAA",
  "audit preparation", "control gaps".
status: experimental
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [compliance, governance, risk]
---

# /compliance-map -- Map security controls to compliance frameworks with gap analysis [Experimental]

Use this when a client needs to understand their compliance posture against SOC 2, ISO 27001, GDPR, HIPAA, or other frameworks, whether preparing for an audit, assessing current gaps, or building a compliance program from scratch. You walk away with a control map per framework domain, a remediation plan for every gap, a readiness scorecard that can be lifted out for executive reporting, and an audit preparation timeline worked back from the audit date.

> **Related skills:** Use [`/threat-model`](https://k8mak.com/skills/threat-model/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to validate that controls address identified threats. Use `/decision-brief` when compliance investments need stakeholder approval. Use [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md) for vendor compliance evaluation. Use [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for feature-level compliance implications. See [`/ai-governance-framework`](../ai-governance-framework/SKILL.md) for comprehensive AI governance policy design.

## You provide

- `{{framework}}`: the target framework(s): SOC 2 Type I/II, ISO 27001, GDPR, HIPAA, PCI-DSS, NIST CSF, FedRAMP, or combinations.
- `{{current_controls}}`: policies, procedures and technical controls already in place.
- `{{audit_findings}}` (optional): past reports, open remediation items, auditor observations.
- `{{audit_date}}`: when the audit or assessment is.
- `{{team}}`: who owns compliance day-to-day.
- `{{budget}}` (optional): limits on tooling, staffing or consulting spend.
- `{{scope}}`: which systems, data types and business processes are in scope.
- `{{org_name}}` and `{{date}}`: for the output filename and scorecard heading.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: target framework(s), current security controls, previous audit findings, target audit date, team responsible, budget constraints and scope boundaries.

### Step 2: Select framework domains

Break the target framework into auditable domains. The SOC 2 Trust Service Criteria (CC1 to CC9, plus Availability, Processing Integrity, Confidentiality and Privacy if in scope) and the ISO 27001 Annex A (2022) groups (A.5 to A.8) are listed in [`reference/framework-domains.md`](reference/framework-domains.md).

For each domain, list the specific control requirements that apply given the organization's scope.

### Step 3: Map existing controls

For each domain requirement, document the current state in the control mapping table in [`reference/templates.md`](reference/templates.md): requirement, current control, control type (preventive, detective, corrective), maturity on the 1-5 scale (ad hoc, repeatable, defined, managed, optimized), evidence available and gap status (Fully Met, Partially Met, Not Met).

The critical distinction: "we do this informally" vs. "we have documented evidence." Auditors care about evidence. An undocumented control is, for audit purposes, a gap.

### Step 4: Gap analysis

For each gap (Partially Met or Not Met), produce a remediation plan with the gap remediation table in [`reference/templates.md`](reference/templates.md): remediation action, effort (S/M/L), suggested control, evidence needed and owner.

Distinguish between documentation gaps (the control exists but isn't written down, often quick wins), process gaps (the procedure needs to be built), technical gaps (tooling or infrastructure changes) and evidence gaps (the control runs but doesn't produce audit-ready evidence).

### Step 5: Generate compliance readiness scorecard

Produce the summary view in [`reference/templates.md`](reference/templates.md): per domain, total requirements, fully met, partially met, not met and coverage %, then overall readiness, the count of critical gaps blocking certification or attestation, and the estimated remediation timeline.

Flag any single gap that would block certification on its own (e.g., no encryption at rest for a SOC 2 confidentiality criterion).

### Step 6: Produce audit preparation checklist

Working backward from `{{audit_date}}`, fill the audit preparation timeline in [`reference/templates.md`](reference/templates.md): evidence gathering begins at 12 weeks out, the gap remediation deadline at 8 weeks, a dry run at 4 weeks, and final preparation at 1 week.

### Step 7: HIPAA-specific playbook (if applicable)

When HIPAA is a target framework, add the patterns in [`reference/hipaa-and-ai-controls.md`](reference/hipaa-and-ai-controls.md): the BAA execution strategy, PHI data handling rules (URL parameter protection, the opaque token pattern, data at rest and in transit, minimum necessary), the vendor compliance audit checklist, and the HIPAA-specific gap priorities (missing BAAs first, then unencrypted PHI at rest, missing access logs, no breach response plan, incomplete workforce training).

### Step 8: AI-specific controls (if applicable)

When the organization uses AI tools that process sensitive data, add the AI data handling controls (training data governance, input sanitization, output review, model transparency, vendor AI policies) and the AI risk classification (Tier 1 low, Tier 2 medium, Tier 3 high, Prohibited) in [`reference/hipaa-and-ai-controls.md`](reference/hipaa-and-ai-controls.md). For comprehensive AI governance policy design, use [`/ai-governance-framework`](../ai-governance-framework/SKILL.md).

### Step 9: Review

Ask the user:

- Is the target audit date realistic given the gaps identified?
- Who owns remediation for each domain? Are those people aware and resourced?
- Are there budget constraints that affect control choices (e.g., open-source vs. commercial SIEM)?
- Any framework-specific concerns from legal counsel?
- Are there overlapping frameworks where a single control can satisfy multiple requirements?
- (If HIPAA) Have all vendor BAAs been executed? Is the PHI data flow documented?
- (If AI) Are AI tools inventoried and classified by risk tier?

## Output contract

Deliver as a markdown document. Suggested filename: `compliance-map-{{framework}}-{{org_name}}-{{date}}.md`.

- [ ] Every framework reference cites a specific control number (e.g., SOC 2 CC6.1, ISO 27001 A.8.24), not just a category.
- [ ] Every requirement in scope has a row in the control map with control type, a 1-5 maturity, evidence status and gap status.
- [ ] Every Partially Met or Not Met row has a remediation action, effort, evidence needed and an owner, and is labelled documentation, process, technical or evidence gap.
- [ ] Gaps are prioritized by audit impact, not technical severity.
- [ ] Every gap that would block certification on its own is flagged.
- [ ] Where frameworks overlap, the map notes which single control satisfies more than one requirement.
- [ ] The readiness scorecard stands on its own, so it can be extracted for executive reporting.
- [ ] The audit timeline runs backward from `{{audit_date}}` at 12, 8, 4 and 1 weeks.
- [ ] HIPAA and AI sections appear only when they apply, and use the reference checklists.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never count an undocumented control as met. Auditors live in the evidence world; for audit purposes it is a gap.
- Never cite a framework by category alone when a control number exists.
- Never rank gaps by technical severity over audit impact. A missing access review log can block certification even though it's easy to fix.
- Never let PHI flow before a BAA is executed. A retroactive BAA is a documented violation.
- Never pass PHI in URL parameters.
- Never use application-managed keys for PHI at rest, and never exempt internal services from TLS 1.2+.
- Never let AI make autonomous decisions in regulated domains without human review.

## Not covered

- Validating that controls address identified threats: use [`/threat-model`](https://k8mak.com/skills/threat-model/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Assessing a single vendor's security and compliance: use [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md).
- Compliance implications of one feature: use [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Getting stakeholder approval for compliance spend: use `/decision-brief`.
- AI governance policy beyond the controls here: use [`/ai-governance-framework`](../ai-governance-framework/SKILL.md).
- Drafting the policies and procedures themselves: use `/compliance-docs`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
