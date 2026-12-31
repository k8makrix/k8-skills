---
name: vendor-security-assessment
description: >-
  Assess a vendor's security posture with a risk-proportional questionnaire,
  pass/fail scoring, Red, Yellow or Green ratings, a recommendation and
  contract security clauses. Use when vetting a vendor before signing, at
  periodic review, or after it discloses an incident. Triggers: "vendor security", "third-party
  risk", "security questionnaire", "vendor due diligence".
status: experimental
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [security, vendor-management, assessment]
---

# /vendor-security-assessment -- Assess a vendor's security posture for procurement or periodic review [Experimental]

Use this when you're evaluating a SaaS vendor, API provider, or third-party integration and need to assess their security posture: before signing a contract, during a periodic review, or after a vendor has disclosed a security incident. You walk away with a tailored questionnaire, a scored risk assessment, an Approve, Approve with conditions or Reject recommendation, and draft contract security clauses. For AI vendors and model providers specifically (training on your data, lock-in, usage-pricing risk), use [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (vendor mode).

> **Related skills:** Use [`/compliance-map`](../compliance-map/SKILL.md) for framework knowledge when evaluating vendor certifications. Use `/decision-brief` for vendor selection decisions. Use [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for broader vendor evaluation beyond security. Use [`/build-vs-buy`](../build-vs-buy/SKILL.md) when vendor selection is part of a build-vs-buy decision. For AI vendors and model providers specifically, use [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (vendor mode).

## You provide

- `{{vendor_name}}`: the vendor and what service they provide.
- `{{data_access}}`: what data the vendor will access, process, or store.
- `{{data_sensitivity}}`: the classification: PII, PHI, financial, proprietary, public.
- `{{integration_points}}`: how it connects to your systems: API, SSO, data sync, webhook, file transfer.
- `{{contract_timeline}}`: new procurement, renewal, or periodic review.
- `{{known_concerns}}` (optional): any known concerns or prior incidents with this vendor.
- `{{vendor_responses}}`: the vendor's answers to the questionnaire, once they come back, with any SOC 2 or other reports.

## Process

### Step 1: Gather context

Collect anything in **You provide** that is missing.

The depth of assessment should be proportional to risk. A logging SaaS that ingests application metrics gets a lighter review than a payment processor handling credit card data.

### Step 2: Generate tailored questionnaire

Based on vendor type and data sensitivity, generate questions from [`reference/questionnaire.md`](reference/questionnaire.md):

- **For all vendors:** data handling, access controls, incident response, business continuity, compliance.
- **For vendors handling sensitive data (add):** subprocessor management, data residency, vulnerability management, employee security, data lifecycle.
- **For infrastructure/platform vendors (add):** network security, logging and monitoring, multi-tenancy isolation.
- **For vendors with AI/ML capabilities (add):** AI training data, AI failure transparency, baseline requirements, AI explainability, model update cadence, AI-specific incident handling. For a vendor whose product is the AI, run [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (vendor mode) as well.

Questionnaire length should be proportional to risk. Don't send 200 questions to a low-risk vendor.

### Step 3: Define scoring criteria

Build a weighted evaluation with clear pass/fail thresholds, using the scoring criteria table in [`reference/assessment-templates.md`](reference/assessment-templates.md): data encryption (encryption at rest, AES-256 or equivalent, must pass), access controls (MFA for admin access, must pass), incident response (documented IR plan, must pass), compliance (SOC 2 Type II or equivalent, must pass for sensitive data) and business continuity (scored only). Use [`/compliance-map`](../compliance-map/SKILL.md) for what each certification covers.

Pass/fail items are non-negotiable. If a vendor fails any pass/fail item, that's a disqualifier unless compensating controls exist.

### Step 4: Score vendor responses

Evaluate each response with a risk-rated assessment, one row per question, using the response scoring table in [`reference/assessment-templates.md`](reference/assessment-templates.md).

**Rating definitions:**
- **Red flag:** immediate disqualifier or critical gap. Example: no encryption at rest for PII, no incident response plan, SOC 2 report expired 18+ months ago.
- **Yellow flag:** acceptable with conditions. Example: SOC 2 Type I only (not Type II), patching cadence is quarterly rather than monthly, no dedicated security team but outsourced to reputable firm.
- **Green:** meets or exceeds requirements.

The 18-month and monthly-patching lines are practitioner rules of thumb, not sourced standards; set your own where policy says otherwise.

Distinguish between what a vendor claims and what they can evidence. "We encrypt everything" without specifying algorithms, key management, or providing a SOC 2 report is a yellow flag.

### Step 5: Generate risk assessment

Produce an overall risk profile with the risk assessment template in [`reference/assessment-templates.md`](reference/assessment-templates.md): overall rating (Low, Medium, High or Critical), red flags and yellow flags with counts, residual risks with likelihood and impact, and the compensating controls your organization should implement.

### Step 6: Produce recommendation

One of three outcomes:

1. **Approve:** vendor meets security requirements. Proceed with procurement.
2. **Approve with conditions:** vendor is acceptable if specific conditions are met. List each condition, the timeline for the vendor to meet it, and monitoring requirements.
3. **Reject:** vendor has critical gaps that cannot be mitigated. Document the specific disqualifiers.

For conditional approval, define:
- Reassessment triggers (vendor incident, contract renewal, material change in data handling)
- Monitoring cadence (quarterly check-ins, annual reassessment)
- Conditions the vendor must meet and by when

When the choice is between vendors, frame it with `/decision-brief`.

### Step 7: Generate contract security clauses

Based on findings, draft security-specific contract terms from [`reference/contract-clauses.md`](reference/contract-clauses.md): data processing agreement, breach notification, audit rights, security SLAs and data deletion, with every placeholder filled from the findings.

Contract clauses should be specific and enforceable. "Vendor will maintain reasonable security" is not a useful clause.

### Step 8: Review

Ask the user:

- Are there industry-specific requirements we should add (HIPAA BAA, PCI SAQ)?
- Does legal need to review the contract clauses before they go to the vendor?
- What's the reassessment cadence: annual, semi-annual, or triggered by vendor incidents?
- Are there existing vendor management policies this assessment should align with?
- Is there a vendor risk register where this assessment should be recorded?

## Output contract

Deliver as a markdown document. Suggested filename: `vendor-assessment-<vendor-name>-<date>.md`. The recommendation section should be extractable for procurement review.

- [ ] The questionnaire covers the all-vendor domains plus every add-on set that applies, and its length matches the risk.
- [ ] Every pass/fail item has a result, and any failure is a disqualifier unless a compensating control is named.
- [ ] Every response has a Red, Yellow or Green rating and a note; claims without evidence are at most Yellow.
- [ ] Every red flag cites the specific concern and why it matters, not just "fails requirement."
- [ ] Any SOC 2 report is noted by type (I or II), scope and report date.
- [ ] The overall risk is Low, Medium, High or Critical, with residual risks and compensating controls.
- [ ] The recommendation is Approve, Approve with conditions (conditions, timelines, reassessment triggers, monitoring cadence) or Reject (specific disqualifiers).
- [ ] Every contract clause has a measurable obligation and a clear timeline.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Questionnaires should be proportional to risk. A vendor handling public data gets a shorter questionnaire than one handling PHI.
- Distinguish between what a vendor claims and what they can evidence with certifications, reports, or documentation.
- Contract clauses should be specific and enforceable, with measurable obligations and clear timelines.
- Red flags should cite the specific concern and why it matters, not just "fails requirement."
- If the vendor provides a SOC 2 report, note its type (I vs II), scope, and report date: a Type I from three years ago is not the same as a current Type II.

## Ruled out

- Never send a long questionnaire to a low-risk vendor. Don't send 200 questions to a low-risk vendor.
- Never waive a failed pass/fail item without a compensating control.
- Never take a claim as evidence: "We encrypt everything" without algorithms, key management or a SOC 2 report is a yellow flag.
- Never write a clause like "Vendor will maintain reasonable security"; it is not enforceable.
- Never write a red flag as just "fails requirement."

## Not covered

- AI vendors and model providers (training on your data, lock-in, usage pricing): use [`/ai-adoption-evaluator`](https://k8mak.com/skills/ai-adoption-evaluator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (vendor mode).
- Broader vendor fit beyond security: use [`/vendor-evaluation`](https://k8mak.com/skills/vendor-evaluation/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- What a certification or framework requires: use [`/compliance-map`](../compliance-map/SKILL.md).
- Whether to build or buy at all: use [`/build-vs-buy`](../build-vs-buy/SKILL.md).
- Writing up the selection decision: use `/decision-brief`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
