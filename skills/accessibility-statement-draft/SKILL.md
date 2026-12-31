---
name: accessibility-statement-draft
description: >-
  Draft a public accessibility conformance statement with known limitations,
  testing methodology, a feedback channel and a remediation timeline. Use when
  a product or website needs a public accessibility statement for the EAA,
  enterprise buyers or ADA good faith. Triggers: "accessibility statement",
  "conformance statement", "a11y statement", "EAA statement".
status: stable
updated: 2026-10-18
category: Content & Communication
version: 1.0.0
license: MIT
distribution: public
tags: [accessibility, compliance, documentation]
---

# /accessibility-statement-draft -- Draft a public accessibility conformance statement [Stable]

Use this when a product or website needs a public-facing accessibility statement. Statements are increasingly required by the EAA (European Accessibility Act), expected by enterprise clients, and demonstrate good faith for ADA compliance. You walk away with a conformance declaration covering known limitations, testing methodology, a feedback mechanism and a remediation timeline. The statement's value is transparency, not perfection; it reports conformance, it does not establish it.

> **Related skills:** Follows [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), whose findings document the conformance level and known limitations. Pair with [`/accessibility-remediation-plan`](../accessibility-remediation-plan/SKILL.md) to set realistic remediation timelines referenced in the statement.

## You provide

- `{{product}}`: the product or website the statement covers.
- `{{organization}}`: who is responsible for it.
- `{{level}}`: the target conformance level, WCAG 2.2 Level A, AA (most common) or AAA.
- `{{audit_findings}}` (optional): the most recent audit results, from [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or a third party.
- `{{known_limitations}}`: accessibility issues the team knows about but has not yet fixed, named specifically.
- `{{test_methods}}`: how accessibility was evaluated (automated tools, manual testing, assistive technology, third-party audit), with the tools named.
- `{{contact}}`: how users report accessibility barriers (email, form, phone). It must be staffed.
- `{{remediation_timeline}}`: when known issues will be addressed (specific dates or "ongoing").
- `{{legal_context}}`: the requirements driving the statement (EAA, ADA, Section 508, client contract).

## Process

### Step 1: Confirm the inputs

Ask for anything in **You provide** that is missing. If there is no recent audit, say so, and offer [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) first; without one, the conformance status in Step 2 rests on `{{known_limitations}}` and `{{test_methods}}` alone.

### Step 2: Determine conformance status

From the audit findings and known limitations, classify the product:

- **Fully conformant:** meets all criteria at the target level with no known exceptions.
- **Partially conformant:** meets most criteria but has documented exceptions.
- **Not conformant:** significant gaps exist (rarely published, but honest).

Most products are partially conformant. That's fine.

### Step 3: Generate the statement

Fill [`reference/statement-template.md`](reference/statement-template.md): header (last updated, organization, conformance target and status), our commitment, conformance status, testing methodology, known limitations table, feedback channel with a response time, and the remediation cadence. Present it as formatted text in the conversation.

### Step 4: Review

Ask the user:
- Is the conformance status accurate? (Partially conformant is honest; don't overclaim.)
- Are the known limitations complete? (Missing issues that users discover erode trust more than listing them upfront.)
- Is the contact method staffed? (An email that goes unanswered is worse than no email.)
- Does legal or compliance need to review this before publishing?
- Where will this statement live? (Dedicated page, footer link, help center.)

If the remediation timeline is still vague, set it with [`/accessibility-remediation-plan`](../accessibility-remediation-plan/SKILL.md) before publishing.

## Output contract

- [ ] The header has a last-updated date, the organization, the WCAG 2.2 target level and one conformance status.
- [ ] The conformance status matches the Step 2 classification of the findings and limitations.
- [ ] Every known limitation names the area, the specific issue, who is affected and a planned fix timeline.
- [ ] Every testing method names the tool, technique or assistive technology used.
- [ ] The feedback section has a real contact method and a stated response time.
- [ ] The statement recommends a review cadence (quarterly by default).
- [ ] It reads in plain language, for someone using a screen reader who wants to know if the product works for them.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never overclaim conformance. Overclaiming invites legal risk and user frustration; "Partially conformant" with a clear remediation plan is stronger than a vague "committed to accessibility."
- Never write a vague limitation. "Some components may not be keyboard accessible" is vague; "The date picker in the booking flow does not support keyboard navigation" is actionable.
- Never write "we test for accessibility" without naming the tools, techniques and assistive technologies.
- Never list a contact email nobody monitors. Users who report barriers and get silence lose trust permanently.
- Never write for lawyers instead of users.

## Not covered

- Establishing the conformance level: use [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Planning the fixes the statement promises: use [`/accessibility-remediation-plan`](../accessibility-remediation-plan/SKILL.md).
- Legal review of the published text: that is for the organization's legal or compliance team. `/accessibility-business-case` covers legal risk as an investment argument, not a review.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

## Writing guidelines

- **Keep it current:** a statement last updated two years ago signals abandonment. Recommend quarterly reviews.
- **Transparency over perfection:** listing issues upfront builds more trust than users finding them.
