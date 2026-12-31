---
name: accessibility-maturity-assess
description: >-
  Score an organization's accessibility maturity across five dimensions and
  write a 90-day action plan. Use when you need to know where a team stands on
  accessibility and what to fix first, before or alongside a product audit.
  Triggers: "accessibility maturity", "a11y maturity", "how accessible is our
  team", "accessibility scorecard".
status: stable
updated: 2026-10-18
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [accessibility, assessment, maturity]
---

# /accessibility-maturity-assess -- Assess an organization's accessibility maturity [Stable]

Use this when you need to understand where a team or organization stands on accessibility and what to focus on first. It works for product teams, design orgs and engineering groups. You walk away with a 5-dimension scorecard, a current-state analysis and a 90-day action plan. It assesses the organization's practices, not the product; for product-level findings, run an audit.

> **Related skills:** Pair with [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for product-level findings after the org-level assessment. Feeds [`/accessibility-remediation-plan`](../accessibility-remediation-plan/SKILL.md), which converts gaps into a prioritized backlog. Use `/accessibility-business-case` if leadership needs ROI justification before investing.

## You provide

- `{{organization}}`: who is being assessed (a product team, a design org, an entire company), by name.
- `{{product_scope}}`: what they build (web app, mobile app, internal tools, public-facing site).
- `{{compliance_context}}`: any legal requirements (ADA, Section 508, EAA, a WCAG level target, industry-specific), or "none specified".
- `{{known_efforts}}`: what they have tried already (audits, training, tools, dedicated roles).
- `{{user_base}}`: whether they know how many users rely on assistive technology.
- `{{trigger}}`: what prompted this assessment (lawsuit, customer complaint, new regulation, team initiative, executive mandate).

## Process

### Step 1: Confirm the inputs

Ask for anything in **You provide** that is missing. The `{{trigger}}` matters: it tells you whether the plan has to answer a deadline or build momentum.

### Step 2: Assess each dimension

For each of the 5 dimensions, ask 2-3 behavioral questions about what the organization **actually does**, not what it aspires to. Ask one dimension at a time, and listen before moving on.

1. **Leadership and culture:** Is accessibility a stated priority? Is there budget, headcount or executive sponsorship? Do people talk about it in planning meetings, or only when something breaks?
2. **Process integration:** Does accessibility appear in PRDs, acceptance criteria and definition of done? Is it part of design reviews and code reviews, or a separate checklist run at the end?
3. **Design practices:** Do designers spec keyboard flows, focus states and contrast ratios? Do they use accessible design tools (Equalize, Stark)? Are accessible patterns in the design system?
4. **Engineering practices:** Do developers use semantic HTML? Do they test with screen readers? Are automated a11y checks in CI/CD (axe-core, Lighthouse)? Do they know when to use ARIA and when not to?
5. **Testing and QA:** Is accessibility part of QA? Does anyone test with assistive technology? Are there automated accessibility gates in the pipeline? Is there a regression process?

**Scoring levels:**

| Score | Level | Looks like |
|---|---|---|
| 1 | Ad hoc | No consistent accessibility practices. Issues found reactively (complaints, lawsuits). |
| 2 | Aware | Some team members care. Occasional audits or fixes. No systematic process. |
| 3 | Developing | Accessibility in some processes (for example, design reviews) but not all. Some tooling. Gaps in testing. |
| 4 | Integrated | Accessibility in PRDs, design, code review and QA. Automated checks. Dedicated point person or champion. |
| 5 | Leading | Accessibility is a product value, not a compliance task. User research includes disabled users. Team trains others. Continuous improvement. |

### Step 3: Score and analyze

After gathering answers for all 5 dimensions, score each 1-5 on **consistent organizational behavior**. The overall level is the lowest dimension score (the weakest-link model). Name the dimension that sets it as the biggest gap, and trace how it limits the others.

### Step 4: Generate the assessment

Fill [`reference/assessment-template.md`](reference/assessment-template.md): dimension scores, overall maturity level, biggest gap, what's working, the 90-day action plan (Foundation, Process, Scale) and recommended next steps. Present it as formatted text in the conversation.

### Step 5: Discuss

Ask the user:
- Does this assessment match your sense of where the team is?
- Any scores you'd adjust based on context I didn't hear?
- Is there executive support for the 90-day plan, or do we need to build a business case first (with `/accessibility-business-case`)?
- Want to run a product-level audit next to get concrete findings?

## Output contract

- [ ] All 5 dimensions have a 1-5 score and a one-sentence key observation.
- [ ] The overall maturity level equals the lowest dimension score, with its level name.
- [ ] The biggest gap names one dimension and says how it limits the others.
- [ ] "What's working" names 1-2 specific strengths.
- [ ] The 90-day plan has two actions per month, each naming who does what.
- [ ] Gaps between dimensions are named (for example, accessible design specs that engineering does not implement).
- [ ] Recommended next steps include the baseline audit, a champion, and accessibility acceptance criteria on the next 5 stories.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never score individual effort as organizational practice. One passionate developer does not make an integrated practice.
- Never score aspirations. Ask what the organization actually does.
- Never soften a gap into an "opportunity". "Your team has no automated accessibility testing" is clearer than "There's an opportunity to improve testing."
- Never put "Improve accessibility culture" in the plan. That is not a plan; "Add an accessibility question to the sprint retro" is.

## Not covered

- Product-level WCAG findings: use [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Turning findings into a sprint backlog: use [`/accessibility-remediation-plan`](../accessibility-remediation-plan/SKILL.md).
- The ROI case for leadership: use `/accessibility-business-case`.
- Building accessibility into the development process itself: use `/a11y-build-in`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

## Writing guidelines

- **Connect the dots between dimensions:** if design specs are accessible but engineering does not implement them, name that gap.
- **Use the Microsoft accessibility spectrum:** permanent, temporary, situational. It reframes accessibility from "edge case" to "universal."
- **Acknowledge what's working:** teams that sought out this assessment are already ahead. Name their strengths.
