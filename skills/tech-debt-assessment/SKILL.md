---
name: tech-debt-assessment
description: >-
  Assess, categorize and prioritize technical debt with a remediation roadmap,
  investment framing and a stakeholder summary. Use when a team knows debt
  exists but can't say what it is, how bad it is or what to fix first, or must
  make the case for debt work. Triggers: "tech debt", "technical debt", "debt
  assessment", "remediation roadmap", "Fowler quadrant".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [engineering, assessment, technical-debt]
---

# /tech-debt-assessment -- Assess, categorize, and prioritize technical debt [Experimental]

Use this when the team knows tech debt exists but can't articulate what it is, how bad it is, or what to fix first. Also use it when an engineering lead needs to make the case for debt reduction to product or business stakeholders. You walk away with a categorized debt inventory with impact scores, a prioritized remediation roadmap, executive-ready investment framing and a stakeholder-ready summary.

> **Related skills:** Use [`/delivery-diagnose`](../delivery-diagnose/SKILL.md) if the symptom is declining velocity: tech debt may be one of several root causes. Pair with [`/migration-plan`](../migration-plan/SKILL.md) when a debt item requires a major system migration. Use [`/code-review`](../code-review/SKILL.md) for per-PR debt identification. Feeds remediation priorities into [`/technology-roadmap`](../technology-roadmap/SKILL.md) to incorporate debt work into the technology investment plan.

## You provide

- `{{system}}`: what's being assessed: a single service, a monolith, a platform, the whole stack.
- `{{pain_points}}`: what slows the team down, what engineers complain about, what's fragile.
- `{{incidents}}`: production issues caused or worsened by tech debt.
- `{{team}}`: how many engineers, and how long they have been on this codebase.
- `{{ci_health}}`: build times, deployment frequency, flaky test rate, CI pass rate.
- `{{business_context}}`: upcoming features, growth plans, regulatory requirements that interact with the debt.

## Process

The categories, rubrics and output templates for Steps 2-7 are in [`reference/assessment-templates.md`](reference/assessment-templates.md), under the same step numbers.

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Categorize the debt

Template: [`reference/assessment-templates.md`](reference/assessment-templates.md), Step 2.

Classify each debt item on the Fowler Tech Debt Quadrant (Deliberate or Inadvertent, Reckless or Prudent) and into one category: Architecture, Code quality, Testing, Infrastructure, Documentation, Security or Data. Give each an ID (TD-1, TD-2 ...), a one-line description and its age.

### Step 3: Score impact

Template: [`reference/assessment-templates.md`](reference/assessment-templates.md), Step 3.

Score each item 1-5 on velocity drag, incident risk and feature cost multiplier, using the rubrics. The combined score is the sum.

### Step 4: Prioritize remediation

Template: [`reference/assessment-templates.md`](reference/assessment-templates.md), Step 4.

Rank items by cost of delay vs. cost to fix: combined score, T-shirt cost (S, M, L, XL as defined), payback period and strategic alignment. Assign P1 (fix now), P2 (plan next), P3 (track) or Defer (prudent debt still serving its purpose).

### Step 5: Build the remediation roadmap

Template: [`reference/assessment-templates.md`](reference/assessment-templates.md), Step 5.

Phase 1, quick wins in the next 2 iterations (P1 items with S/M cost), each with an owner and a definition of done. Phase 2, planned investment next quarter (P1 items with L/XL cost plus P2), with dependencies, effort and milestones. Phase 3, ongoing maintenance: a debt budget as a percentage of capacity (recommend 15-20%), a quarterly review of the inventory, and prevention practices.

### Step 6: Investment framing

Template: [`reference/assessment-templates.md`](reference/assessment-templates.md), Step 6.

For the top 3 debt items by priority, write executive-ready investment summaries in business terms: the risk if not addressed and by when, the cost to fix, what it unblocks, and the interest currently being paid. Frame as business risk, not technical complaint. Feed these into [`/technology-roadmap`](../technology-roadmap/SKILL.md) to position debt remediation alongside new technology investments.

### Step 7: Generate the stakeholder summary

Template: [`reference/assessment-templates.md`](reference/assessment-templates.md), Step 7.

Write a non-technical summary for product managers, directors or executives: the situation, the impact on delivery, the risk, the ask (short term, medium term, ongoing) and the payoff.

### Step 8: Discuss

Ask the user:
- Does the inventory capture the debt you're aware of? What's missing?
- Do the impact scores match your team's experience?
- Is the prioritization right, or are there business constraints that should reorder things?
- Who needs to see the stakeholder summary? Should I adjust the framing?
- Want me to break any P1 items into implementation stories?

## Output contract

Present the assessment as formatted text in the conversation, or save it to a file if requested.

- [ ] Every debt item has an ID, a quadrant, a category, a one-line description and an age.
- [ ] Every item has three 1-5 impact scores from the rubrics, and the combined score shows the sum.
- [ ] Every item has a T-shirt cost, a payback period, a strategic alignment and a priority (P1, P2, P3 or Defer).
- [ ] The roadmap has three phases; every Phase 1 item has an owner and a definition of done.
- [ ] The top 3 items have investment framing in business terms: risk, timeline, cost, what it unblocks, current interest.
- [ ] The stakeholder summary has the situation, impact, risk, ask and payoff, in business language.
- [ ] Claims are quantified where possible ("Builds take 18 minutes", not "builds are slow").
- [ ] Scoring math is visible.
- [ ] No em-dashes.

## Writing guidelines

- **Debt is a financial metaphor; use it.** Talk about interest payments (ongoing friction), principal (cost to fix) and payback periods.
- **Quantify where possible.** "Builds take 18 minutes" beats "builds are slow." "3 incidents in 6 months" beats "the system is fragile."
- **No judgment on how the debt was created.** Prudent debt was a good decision at the time. Reckless debt was a reasonable choice under pressure. The goal is to decide what to do now.
- **Stakeholder summaries speak in business impact.** Engineers understand "the ORM is N+1 querying." Executives understand "feature development in this area takes 3x longer than it should."
- **Show math visibly.** Don't hide the scoring; let stakeholders see how you arrived at priorities.

## Ruled out

- Never pass judgment on how the debt was created.
- Never hide the scoring behind a priority list.
- Never frame debt for executives as a technical complaint; frame it as business risk.
- Never fix prudent debt that is still serving its purpose. Don't fix what isn't broken.

## Not covered

- Declining velocity with causes beyond debt: use [`/delivery-diagnose`](../delivery-diagnose/SKILL.md).
- Planning a major system migration: use [`/migration-plan`](../migration-plan/SKILL.md).
- Spotting debt in a single PR: use [`/code-review`](../code-review/SKILL.md).
- The wider technology investment plan: use [`/technology-roadmap`](../technology-roadmap/SKILL.md).
- Breaking P1 items into stories: use `/epic-breakdown`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
