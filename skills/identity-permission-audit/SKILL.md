---
name: identity-permission-audit
description: >-
  Assess cloud identity sprawl and the gap between permissions granted and
  used, for least-privilege security and clean AI behavioral baselines. Use
  when a client's cloud environment has accumulated permissions over time or
  their AI security tools need trustworthy baselines. Triggers: "identity
  audit", "permission sprawl", "least privilege review", "IAM audit", "UEBA
  baseline".
status: experimental
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [security, access-control, audit]
---

# /identity-permission-audit -- Assess cloud identity sprawl and permission scope for security and AI baseline hygiene [Experimental]

Use this when a client's cloud environment has accumulated permissions over time and you need to assess the gap between permissions granted and permissions actually used. Overly broad permissions create two problems: traditional security risk (attack surface) and AI analysis risk (noisy behavioral baselines that make anomaly detection unreliable). This skill bridges the security team's least-privilege goals with the practical reality of identity sprawl in cloud environments. You walk away with an audit report: a permission scope scorecard, the highest-risk identities, a remediation plan with rollback paths, an AI baseline forecast and compliance alignment.

> **Related skills:** Use [`/telemetry-readiness-audit`](../telemetry-readiness-audit/SKILL.md) to assess whether the logging and tagging foundation supports AI analysis. Feeds [`/compliance-map`](../compliance-map/SKILL.md), which maps findings to compliance framework controls (least-privilege is a requirement in SOC 2, ISO 27001, FedRAMP). Use [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for feature-level security analysis. Use [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md) to evaluate AI security tool vendors.

## You provide

- `{{client_name}}`, `{{date}}`: the client and audit date, for the report header and filename.
- `{{cloud_environments}}`: AWS, Azure, GCP or hybrid.
- `{{identity_providers}}`: Entra ID, Okta, AWS IAM, Google Workspace.
- `{{identity_count}}`: approximate number of cloud identities: human users, service accounts, machine identities, API keys.
- `{{iam_standards}}`: existing IAM policies or standards: role definitions, access review cadence, provisioning and deprovisioning processes.
- `{{ai_security_tools}}`: whether the organization uses or plans AI-powered security tools (UEBA, anomaly detection, threat analysis). This determines how much to emphasize baseline quality.
- `{{compliance_frameworks}}`: SOC 2, ISO 27001, FedRAMP, HIPAA. Most require least-privilege controls.

## Process

### Step 1: Gather context

Ask the user for everything in **You provide** that is missing.

### Step 2: Inventory identity types

Catalog the identity landscape using the inventory table in [`reference/assessment-tables.md`](reference/assessment-tables.md): employees, contractors and vendors, service accounts, machine identities, API keys and tokens, cross-account and federated roles. Each row gets an approximate count, governance, lifecycle management and risk level.

### Step 3: Assess permission scope

For each identity type, evaluate the gap between granted and used permissions with the permission scope table in [`reference/assessment-tables.md`](reference/assessment-tables.md): permissions granted, permissions actually used, scope gap (wide, moderate, tight), last reviewed (date or "never"), risk. Start with the highest-blast-radius identities (admin roles, cross-account roles, CI/CD service accounts) and expand from there. Ask per identity:
- Which identities are allowed to perform administrative actions? How often should those actions happen?
- Where do these types of actions typically happen? (Specific regions, networks, time windows?)
- For these actions, which resources should the associated identities typically access?
- Which anomalies, activity thresholds and locations should be considered suspicious?

### Step 4: Evaluate AI baseline quality

If the organization uses or plans to use AI-powered security tools, assess whether the current permission landscape supports meaningful behavioral baselines, using the five factors in [`reference/assessment-tables.md`](reference/assessment-tables.md): permission uniformity, permission stability, activity-to-permission ratio, orphaned identities, shared credentials.

The core insight: AI behavioral analysis tools (UEBA) learn from what happens most often, regardless of whether that behavior is appropriate. When identities have overly broad permissions and routinely act outside their intended scope, AI treats that activity as normal. Tightening permissions doesn't just reduce attack surface; it makes AI analysis more accurate.

### Step 5: Map identity-to-resource ownership

Fill the ownership table in [`reference/assessment-tables.md`](reference/assessment-tables.md) for storage, compute, databases, networking, and secrets and key vaults: ownership tagged, owning identity clear, orphaned resources, impact if compromised. Orphaned resources (without a clear owning team or identity) are blind spots for AI analysis. They can't be attributed in investigations.

### Step 6: Generate the audit report

Fill [`reference/report-template.md`](reference/report-template.md): the permission scope scorecard (R/Y/G for least-privilege adherence, access review cadence, service account hygiene, credential lifecycle, resource ownership and AI baseline quality), the ranked highest-risk identities, the remediation plan (immediate, short-term, structural), the AI baseline improvement forecast, compliance alignment and open questions. Hand compliance findings to [`/compliance-map`](../compliance-map/SKILL.md) for control mapping. Where "least-privilege for compliance" hasn't motivated action, lead with AI baseline quality: "your AI security tool can't work without this" is often more compelling. Suggested filename: `identity-permission-audit-{{client_name}}-{{date}}.md`.

### Step 7: Review

Ask the user:
- Are there identity types we missed (federated partners, legacy accounts, break-glass accounts)?
- Does the remediation plan align with current change management processes?
- Who owns IAM policy enforcement: is there a platform team, security team, or is it decentralized?
- Are there upcoming compliance audits that create urgency for specific remediations?
- Has the organization experienced identity-based security incidents that should inform prioritization?

## Output contract

Present the audit as formatted text in the conversation.

- [ ] Every identity type in the inventory has a count, governance, lifecycle and risk level, or says "unknown".
- [ ] The permission scope table covers the highest-blast-radius identities first.
- [ ] Every remediation recommendation has a rollback path.
- [ ] Shared credentials are flagged explicitly wherever they exist.
- [ ] The AI baseline section is present when AI security tools are in use or planned, and the forecast is labelled a qualitative estimate.
- [ ] Every compliance finding names a framework and a control ID.
- [ ] Findings are framed for both audiences: security (least-privilege as a control) and platform or product teams (not breaking deployments).
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never recommend a permission change without a rollback plan. Permission tightening can break things.
- Never audit everything at once. Start with the highest-blast-radius identities.
- Never soft-pedal shared credentials. They make AI behavioral profiling impossible and security attribution meaningless; flag them aggressively.
- Never frame the findings for security alone. Platform and product teams need to see value too.

## Not covered

- Whether logging and tagging support AI analysis: use [`/telemetry-readiness-audit`](../telemetry-readiness-audit/SKILL.md).
- Mapping findings to compliance controls in depth: use [`/compliance-map`](../compliance-map/SKILL.md).
- Security analysis of a single feature: use [`/security-review`](https://k8mak.com/skills/security-review/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Evaluating AI security tool vendors: use [`/vendor-security-assessment`](../vendor-security-assessment/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
