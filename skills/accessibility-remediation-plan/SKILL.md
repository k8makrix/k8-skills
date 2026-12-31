---
name: accessibility-remediation-plan
description: >-
  Turn accessibility audit findings into a prioritized, effort-sized
  remediation backlog with a sprint roadmap. Use when you know what is broken
  and need a staffable plan for fixing it. Triggers: "accessibility
  remediation", "a11y backlog", "fix audit findings", "remediation plan",
  "WCAG fixes".
status: stable
updated: 2026-10-18
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [accessibility, remediation, planning]
---

# /accessibility-remediation-plan -- Turn an accessibility audit into a prioritized remediation backlog [Stable]

Use this when you have accessibility audit findings and need to convert them into a staffable, prioritized plan. It bridges the gap between "we know what's broken" and "here's how we fix it." You walk away with effort-sized remediation stories, sprint assignments and a progress tracking template. It plans the fixes; it does not find the problems, so start from an audit.

> **Related skills:** Follows [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), whose findings are the input. Feeds [`/backlog-refine`](https://k8mak.com/skills/backlog-refine/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for iteration planning. Use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to expand high-priority remediation items into full stories with Gherkin AC. Pair with `/accessibility-business-case` if budget approval is needed before starting.

## You provide

- `{{audit_findings}}`: the output from [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) or any WCAG audit, as a findings table with severity, criterion and description.
- `{{deadline}}`: the compliance target date (legal requirement, product launch, client commitment) or "no deadline".
- `{{team}}`: who is available (frontend engineers, designers, QA, a dedicated a11y specialist, or a general full-stack team).
- `{{cadence}}`: iteration length and velocity (for example, 1-week sprints, about 8 points per sprint).
- `{{capacity}}`: how much capacity can realistically go toward remediation (dedicated sprints, 20% allocation, one story per sprint).
- `{{approach}}`: whether the team wants early quick wins for momentum, or a systematic severity-first approach.

## Process

### Step 1: Confirm the inputs

Ask for anything in **You provide** that is missing. If the findings came from screenshots or a design file rather than a running product, note how each contrast finding was obtained; contrast is measured on composited pixels, never copied from a declared hex.

### Step 2: Categorize and size findings

Group the findings into the five remediation categories in [`reference/templates.md`](reference/templates.md): quick fixes (under 1 hour each), component-level fixes (1-3 days each), architectural changes (1+ sprints each), design changes required, and third-party or dependency issues. Size each honestly; a fix repeated across 200 instances is not XS.

### Step 3: Prioritize remediation

| Priority | Criteria | Target |
|----------|----------|--------|
| P0 | Critical severity + core user flow | Fix this sprint |
| P1 | Critical severity + secondary flow, or Major + core flow | Fix within 2 sprints |
| P2 | Major severity + secondary flow | Fix within 4 sprints |
| P3 | Minor severity, any flow | Backlog for next quarter |

If a compliance deadline exists, compress the timeline. If the team has limited capacity, start with P0 quick fixes for momentum, then tackle P0 component fixes.

### Step 4: Generate remediation stories

For every P0 and P1 item, draft a story with the story template in [`reference/templates.md`](reference/templates.md): priority, category, WCAG criterion, effort, description, acceptance criteria (the fix, the verification method, the assistive technology check) and dependencies.

### Step 5: Generate the plan

Fill the plan template in [`reference/templates.md`](reference/templates.md): header (source audit date, deadline, capacity, findings by severity), sprint roadmap, capability gaps, progress tracking table and the definition of done for remediation. Present it as formatted text in the conversation. The sprint roadmap and tracking table can be exported to a spreadsheet or project tracker.

### Step 6: Review

Ask the user:
- Does the sprint allocation match your team's real capacity?
- Are the P0 items right, or would you reorder based on business context?
- Does the team need training before starting, or can they learn as they fix?
- Should we write full stories (with [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)) for any of these now?

## Output contract

- [ ] Every finding lands in exactly one of the five categories and has a P0-P3 priority from the Step 3 table.
- [ ] Every P0 and P1 item has a story with a WCAG criterion, an XS-XL effort and three acceptance criteria (fix, verification method, AT verification).
- [ ] The header counts findings by severity (Critical, Major, Minor).
- [ ] The sprint roadmap respects `{{capacity}}`, and is compressed when `{{deadline}}` is set.
- [ ] Capability gaps are named, with training scheduled where the team lacks a skill.
- [ ] Third-party blockers appear as their own stories (for example, evaluating alternatives).
- [ ] The definition of done includes assistive technology testing for Critical and Major items.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never under-size remediation. Teams consistently underestimate it; a "simple alt text fix" across 200 images is not XS.
- Never size ARIA on every component as one story. Fixing one component is a story; fixing every component is a project.
- Never assume the team can test with a screen reader. If they never have, training is part of the plan.
- Never paper over third-party issues. If the date picker library is inaccessible, evaluating alternatives is a story.
- Never treat automated checks as enough for Critical and Major items. Automated tools catch less than half of real issues; manual verification is not optional for high severity.

## Not covered

- Finding the issues in the first place: use [`/accessibility-audit`](https://k8mak.com/skills/accessibility-audit/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Writing full stories with Gherkin AC: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Accessibility acceptance criteria for new feature stories: use [`/accessibility-ac-generate`](../accessibility-ac-generate/SKILL.md).
- A test plan with assistive technology scenarios: use [`/accessibility-test-plan`](../accessibility-test-plan/SKILL.md).
- Getting budget approved: use `/accessibility-business-case`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.

## Writing guidelines

- **Group related fixes:** size by the scope of the change, not the count of findings.
- **Quick fixes build momentum:** even when severity-first is the right long-term strategy, shipping 15 quick fixes in Sprint 1 shows progress and builds confidence.
- **Name the capability gaps:** training is part of the plan, not an assumption.
