---
name: measurement-maturity-assessment
description: >-
  Assess a team's measurement maturity across four dimensions and produce a
  crawl/walk/run improvement roadmap. Use when coaching a team on measurement,
  onboarding an engagement where you need to read the data culture, or when a
  team says it has no good metrics but can't say why. Triggers: "measurement
  maturity", "we don't have good metrics", "data culture assessment".
status: stable
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [analytics, assessment, maturity]
---

# /measurement-maturity-assessment -- Assess measurement maturity with a crawl/walk/run improvement roadmap [Stable]

Use this when coaching a team or organization on measurement practices, onboarding a new engagement where you need to understand the data culture, or when a team says "we don't have good metrics" but can't articulate why. You walk away with a scored maturity assessment across four dimensions (data literacy, tooling, practice, culture), the binding constraint named, and a phased improvement roadmap.

> **Related skills:** Use [`/analytics-dashboard-design`](https://k8mak.com/skills/analytics-dashboard-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the visualization layer. Pair with [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when the underlying data is suspect. Connects to [`/north-star-metric`](https://k8mak.com/skills/north-star-metric/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for metric selection.

## You provide

- `{{scope}}`: a single product team, a department, or the full organization.
- `{{current_state}}`: what metrics exist today, how they are used in decisions, and what tools are in place.
- `{{pain_points}}`: what triggered this assessment: wrong decisions from bad data, no data at all, or metrics nobody trusts.
- `{{decision_cadence}}`: how often the team makes data-informed decisions (daily standups, weekly reviews, quarterly planning).
- `{{data_team}}`: whether there is a dedicated data or analytics function, or PMs and engineers own measurement.
- `{{prior_efforts}}` (optional): previous attempts to improve measurement, and what happened.

## Process

### Step 1: Gather context

Ask for anything in **You provide** that is missing.

### Step 2: Score the four dimensions

Score each dimension 1-5 (data literacy, tooling and infrastructure, practice and habit, culture and trust), with the evidence and the key gap for each. Use the dimension table and the scoring rubric (1 Ad hoc, 2 Aware, 3 Practicing, 4 Proficient, 5 Optimizing) in [`reference/templates.md`](reference/templates.md#step-2-dimension-scores-and-scoring-rubric), then state the overall maturity level.

### Step 3: Identify the binding constraint

The lowest-scoring dimension is usually the binding constraint, but not always. Diagnose what's actually blocking progress:

- Tooling low, culture high: the team wants data but can't access it. Fix tooling first.
- Culture low, tooling high: the tools exist but nobody uses them. Fix habits and leadership modeling first.
- Literacy low, practice high: the team goes through the motions but misinterprets results. Fix education first.
- Practice low, literacy high: the team knows how to use data but hasn't built it into their workflow. Fix ceremonies and templates.

Write it up with the binding constraint block in [`reference/templates.md`](reference/templates.md#step-3-binding-constraint-analysis): lowest dimension, whether it is the real blocker, the actual constraint and why.

### Step 4: Design the improvement roadmap

Build the three phases from [`reference/templates.md`](reference/templates.md#step-4-improvement-roadmap), each with a focus dimension, a goal, an action table (action, owner, effort, expected impact) and exit criteria:

- **Crawl (0-30 days), build the foundation:** focus on the lowest-scoring dimension; the team can answer "what happened last week?" with data.
- **Walk (30-90 days), build the muscle:** the second priority; the team can answer "why did that happen?" with data.
- **Run (90-180 days), build the culture:** the remaining dimensions; the team can answer "what should we do next?" with data.

### Step 5: Flag common traps

Add the traps checklist from [`reference/templates.md`](reference/templates.md#step-5-measurement-traps), each with its fix: vanity metric addiction, dashboard graveyard, analysis paralysis, metric gaming, tool hoarding and single-champion dependency.

### Step 6: Review

Ask the user:
- Do the dimension scores match your experience? Where would you score differently?
- Is the binding constraint analysis right, or is there something else blocking progress?
- Is the crawl/walk/run timeline realistic for your team?
- Who will champion the measurement improvement? (Without a champion, this plan decays.)
- What's the team's appetite for measurement investment vs. shipping features?

## Output contract

Present the assessment as formatted text in the conversation. The improvement roadmap can be exported for stakeholder planning.

- [ ] All four dimensions have a 1-5 score, a specific observation as evidence, and a key gap.
- [ ] An overall maturity level is stated.
- [ ] One binding constraint is named with the reason, even when it is not the lowest score.
- [ ] The roadmap has crawl, walk and run phases, each with a focus dimension, a goal, owned actions with effort and impact, and exit criteria.
- [ ] Every crawl action is achievable in 30 days in the team's current context.
- [ ] The traps checklist is included, each trap with its fix.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Score with evidence, not feeling.** Every dimension score should cite a specific observation.
- **The roadmap must be actionable in the team's current context.**
- **Crawl must be achievable in 30 days.** If it's not, the plan will lose momentum.
- **Name the binding constraint.**

## Ruled out

- Never score a dimension on feeling; cite a specific observation.
- Never propose "hire a data analyst" if the team can't hire.
- Never spread improvement effort across all four dimensions at once.
- Never hedge or pad the write-up.

## Not covered

- Choosing the one metric that matters: use [`/north-star-metric`](https://k8mak.com/skills/north-star-metric/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Designing the dashboards: use [`/analytics-dashboard-design`](https://k8mak.com/skills/analytics-dashboard-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Checking whether the underlying data is trustworthy: use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
