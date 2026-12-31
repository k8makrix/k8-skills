---
name: dx-assessment
description: >-
  Assess developer experience across six dimensions (local dev, CI/CD, code
  review, knowledge access, on-call, cognitive load) and rank the friction
  worth fixing. Use when engineering leadership wants to know what slows
  developers down and where to invest. Triggers: "developer experience",
  "DX", "engineering productivity", "tooling friction", "bus factor".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [engineering, developer-experience, assessment]
---

# /dx-assessment -- Assess developer experience and identify friction points [Experimental]

Use this when engineering leadership wants to understand what's slowing developers down, where the team's biggest friction points are, and what investments would have the highest impact on productivity and retention. You walk away with a structured DX assessment: a scorecard across tooling, workflow, knowledge access, cognitive load and team health signals, the top friction points with evidence and root cause, sequenced recommendations, and a reassessment date.

> **Related skills:** DX friction often surfaces as a symptom in [`/delivery-diagnose`](../delivery-diagnose/SKILL.md). Tooling and infrastructure debt feeds [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md). On-call and incident burden connects to post-incident review patterns in [`/incident-postmortem`](../incident-postmortem/SKILL.md).

## You provide

- `{{team_scope}}`: which team or teams are being assessed, and how many engineers.
- `{{known_frustrations}}`: what engineers complain about most, and what comes up in retros.
- `{{recent_changes}}`: new tooling, process changes, re-orgs or platform migrations in the last 3-6 months.
- `{{attrition_signals}}`: anyone who left citing engineering culture or tooling; signs of disengagement.
- `{{available_data}}` (optional): survey results, CI metrics, PR cycle times, on-call logs or DORA metrics. Without data, the assessment still runs on qualitative signals, flagged as such.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Assess across the DX dimensions

Rate each of six dimensions Strong / Adequate / Weak from the evidence, using the signal tables (what to check, red flag) in [`reference/dimensions.md`](reference/dimensions.md):

- **2a. Local development environment:** setup time, reliability, parity, documentation.
- **2b. CI/CD and deployment:** build time, flaky tests, deploy frequency, deploy confidence, rollback ease.
- **2c. Code review and collaboration:** time to first review, PR cycle time, review bottleneck, review quality, pairing culture.
- **2d. Knowledge access and onboarding:** onboarding time, documentation, bus factor, search and discovery.
- **2e. On-call and operational burden:** rotation, alert noise, incident frequency, toil.
- **2f. Cognitive load and flow:** context switching, meeting load, scope of ownership, decision autonomy.

### Step 3: Identify the top friction points

From the assessment, pick the 3-5 highest-impact friction points. For each:
- **What it is:** the specific friction, with evidence.
- **Who it affects:** all engineers, a subset, or specific roles.
- **Impact type:** slows delivery, hurts quality, causes attrition, blocks scaling, or all of these.
- **Root cause:** tooling, process, people or structural. Tooling and infrastructure debt goes on to [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md).
- **Trend:** getting worse, stable, or already improving.

### Step 4: Generate recommendations

For each friction point, recommend an intervention with:

| Field | Description |
|-------|-------------|
| **Recommendation** | Specific, actionable change |
| **Effort** | S / M / L (to implement) |
| **Expected impact** | What improves and by how much? |
| **Leading indicator** | How will you know it's working within 2-4 weeks? |
| **Owner** | Who drives this? |

Sequence them: quick wins first (high impact, low effort), then structural improvements.

### Step 5: Produce the assessment

Fill in [`reference/assessment-template.md`](reference/assessment-template.md): header (date, team size, assessed by), DX scorecard, top friction points ranked by impact, recommendations, what's working well, and a suggested reassessment date 3-6 months out with the metrics to re-measure. Present it as formatted text in the conversation, or write it to a file if the user names a path.

### Step 6: Discuss

Ask:
- Does the scorecard match your intuition? Any ratings that surprise you?
- Are there friction points I missed?
- Which recommendations resonate most with the team?
- Are there organizational constraints that would block any of these?
- Should we run this as a team survey to validate with the broader engineering group?

## Output contract

- [ ] All six dimensions are rated Strong, Adequate or Weak, each with its most telling signal.
- [ ] 3-5 friction points, each with evidence, who it affects, impact type, root cause and trend.
- [ ] Actual numbers (build times, PR cycle times, incident frequency) are cited wherever they exist; qualitative signals are flagged as qualitative.
- [ ] Every recommendation has effort, expected impact, a leading indicator for 2-4 weeks and an owner.
- [ ] At least one quick win that improves in the first sprint comes first.
- [ ] Friction is framed as a system problem ("PRs wait 36 hours for review because the team has no review rotation"), never as individual failure.
- [ ] "What's working well" is filled in, and a reassessment date 3-6 months out names the metrics to re-measure.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never guess where you can measure. Flag qualitative signals as such.
- Never frame friction as blame on individuals.
- Never offer only long-term payoffs. Teams lose faith in DX efforts without a quick win.
- Never overrule what developers report. If the assessment disagrees with their lived experience, the assessment is probably wrong.
- Never treat DX as a one-time fix. Schedule a reassessment every 3-6 months.

## Not covered

- Diagnosing why delivery is slow overall: use [`/delivery-diagnose`](../delivery-diagnose/SKILL.md).
- Sizing and sequencing tooling and infrastructure debt: use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md).
- Reviewing a specific incident: use [`/incident-postmortem`](../incident-postmortem/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
