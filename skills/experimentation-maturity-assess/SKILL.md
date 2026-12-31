---
name: experimentation-maturity-assess
description: >-
  Assess an organization's experimentation readiness across six dimensions,
  find the binding constraint and build a Crawl/Walk/Run/Fly roadmap. Use when
  coaching a team on experimentation, onboarding an engagement, or hearing "we
  should be more data-driven" from a team that has never shipped an A/B test.
  Triggers: "experimentation maturity", "are we ready to experiment",
  "Crawl Walk Run Fly", "experimentation flywheel".
status: experimental
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [experimentation, assessment, maturity]
---

# /experimentation-maturity-assess -- Assess an organization's experimentation readiness with a Crawl/Walk/Run/Fly roadmap [Experimental]

Use this when coaching a team or organization on experimentation practices, onboarding a new engagement where you need to understand how (or whether) a team runs experiments, or when a team says "we should be more data-driven" but has never shipped an A/B test. You walk away with a scored maturity assessment across six dimensions, the binding constraint on the experimentation flywheel, and a phased improvement roadmap whose first phase ends in one completed experiment.

> **Related skills:** Feeds [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to design the team's first experiment. Feeds [`/experimentation-operating-model`](../experimentation-operating-model/SKILL.md), which designs the org structure for experimentation. Pairs with [`/measurement-maturity-assessment`](../measurement-maturity-assessment/SKILL.md) for the broader data and metrics picture. Connects to [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for teams ready to run their first test. Phase 1 of [`/experimentation-launch`](../experimentation-launch/SKILL.md).

## You provide

- `{{scope}}`: a single product team, a department, or the full organization.
- `{{current_state}}`: how many experiments the team ran last quarter, and what types (A/B tests, feature flags, user research, none).
- `{{infrastructure}}`: the tools that exist: feature flags, analytics, experiment platforms like Optimizely, LaunchDarkly, Statsig or Eppo, custom tooling, or nothing.
- `{{team_structure}}`: who runs experiments today: a dedicated team, individual PMs, engineering, nobody.
- `{{decision_culture}}`: the last time a feature was killed or changed based on experiment results, and the last time something shipped without validation.
- `{{pain_points}}`: what triggered this assessment (a feature that flopped, a leadership mandate, a competitor out-experimenting you).
- `{{team}}`, `{{date}}`: for the assessment header.

## Process

### Step 1: Gather context

Ask the user for everything in **You provide** that is missing. Every dimension score in Step 2 needs a specific observation behind it, so press for examples rather than opinions.

### Step 2: Score the six dimensions

Assess each dimension on a 1-5 scale: hypothesis discipline, technical infrastructure, team structure and roles, metric maturity, experiment velocity and reach, and organizational buy-in. These dimensions are derived from Fabijan's Crawl-Walk-Run-Fly model, the RIGHT model for continuous experimentation, and the Experimentation Flywheel. Sources: Fabijan and others, [The Evolution of Continuous Experimentation in Software Product Development](https://doi.org/10.1109/ICSE.2017.76) (2017) for the four levels, and [It Takes a Flywheel to Fly](https://doi.org/10.1109/SEAA53835.2021.00023) (2021) for the flywheel.

Fill the dimension score table and apply the 1 (Ad hoc) to 5 (Leading) rubric in [`reference/scoring-rubric.md`](reference/scoring-rubric.md). Each row gets a score, the evidence and the key gap.

### Step 3: Map to the Crawl/Walk/Run/Fly model

Use the average dimension score to place the team on the maturity curve: Crawl 1.0-2.0, Walk 2.0-3.0, Run 3.0-4.0, Fly 4.0-5.0. Show the average calculation. Then name the binding constraint (the lowest-scoring dimension) and the flywheel status (stalled, starting, spinning or self-sustaining), and say which flywheel step is broken. The level table, the mapping template and the five flywheel steps are in [`reference/mapping-and-traps.md`](reference/mapping-and-traps.md).

### Step 4: Identify the binding constraint

The lowest-scoring dimension is usually the binding constraint, but not always. Diagnose what's actually blocking the flywheel using the six patterns in [`reference/mapping-and-traps.md`](reference/mapping-and-traps.md) (for example: infrastructure low but buy-in high means the org wants to experiment but can't, so fix tooling first). Name the actual binding constraint and why.

### Step 5: Design the improvement roadmap

Build the three-phase roadmap from [`reference/roadmap-template.md`](reference/roadmap-template.md):

- **Crawl (0-30 days):** run the first real experiment. Exit when the first experiment is completed and the team can answer "What did we learn? What would we do differently next time?"
- **Walk (30-90 days):** build the muscle. Exit at 3+ experiments completed and at least one roadmap decision changed by experiment results.
- **Run (90-180 days):** scale the capability. Exit at 8+ experiments per quarter, low marginal cost per experiment, and learnings that influence quarterly planning.

Each phase names a focus dimension, a goal, and actions with owner, effort (S/M/L) and expected impact. Crawl focuses on the lowest-scoring dimension.

### Step 6: Flag common traps

Check the team against the seven traps in [`reference/mapping-and-traps.md`](reference/mapping-and-traps.md): peeking addiction, HiPPO override, tweak testing, ship bias, metric gaming, infrastructure gold-plating and single-champion risk. Each trap carries its fix.

### Step 7: Review

Ask the user:
- Do the dimension scores match your experience? Where would you score differently?
- Is the binding constraint analysis right, or is something else blocking the flywheel?
- Is the Crawl/Walk/Run timeline realistic for your team?
- Who will champion the experimentation improvement? (Without a champion, this plan decays.)
- Is the team ready to run its first experiment now, or do infrastructure prerequisites need to come first?
- Should we design the first experiment now using [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)?

## Output contract

Present the assessment as formatted text in the conversation. The improvement roadmap can be exported for stakeholder planning.

- [ ] All six dimensions are scored 1-5, and every score cites a specific observation.
- [ ] The overall level follows from the average score, with the calculation shown.
- [ ] The binding constraint is named with the reasoning from Step 4, not just "lowest score".
- [ ] The flywheel status and the broken flywheel step are named.
- [ ] The roadmap has Crawl, Walk and Run phases, each with a focus dimension, goal, actions (owner, effort, impact) and exit criteria.
- [ ] Crawl ends in one completed experiment.
- [ ] Every roadmap action is achievable in the team's current context.
- [ ] The trap checklist is included with fixes.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never score a dimension on feeling. Every score cites evidence.
- Never propose an action the team can't take, such as "hire an experimentation expert" when the team can't hire.
- Never write a Crawl phase that doesn't result in one completed experiment. If it doesn't, the plan is too theoretical.
- Never spread improvement effort across all six dimensions at once. Name the flywheel blocker.
- Never treat infrastructure and culture as the same problem. A team with great tools but no experiment habit needs different medicine than a team with no tools but lots of curiosity.

## Not covered

- Designing the team structure and experiment pipeline: use [`/experimentation-operating-model`](../experimentation-operating-model/SKILL.md).
- Designing the first experiment: use [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Planning an A/B test's sample size and duration: use [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Data and metrics maturity beyond experimentation: use [`/measurement-maturity-assessment`](../measurement-maturity-assessment/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
