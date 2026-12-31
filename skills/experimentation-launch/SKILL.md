---
name: experimentation-launch
description: >-
  Stand up an experimentation practice from zero by chaining a maturity
  assessment, an operating model, a first experiment and an A/B test plan. Use
  when a team wants to start experimenting but doesn't know where to begin.
  Triggers: "start experimenting", "launch an experimentation practice", "we
  don't run experiments", "experimentation program".
status: experimental
updated: 2026-12-24
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [experimentation, operations, setup]
---

# /experimentation-launch -- Stand up an experimentation practice from zero [Experimental]

Use this when a team or organization wants to start experimenting but doesn't know where to begin. It takes them from "we don't run experiments" to "we have a maturity assessment, an operating model, and our first experiment designed." This is the complete consulting delivery package for launching an experimentation practice. It orchestrates four skills in sequence, and each also works on its own.

> **Related skills:** Orchestrates [`/experimentation-maturity-assess`](../experimentation-maturity-assess/SKILL.md) (Phase 1), then [`/experimentation-operating-model`](../experimentation-operating-model/SKILL.md) (Phase 2), then [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (Phase 3), then [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) (Phase 4). Complemented by [`/measurement-maturity-assessment`](../measurement-maturity-assessment/SKILL.md) for the broader data and metrics picture, and [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the metrics infrastructure experiments measure against.

## You provide

- `{{team_or_org}}`: the team or organization launching the practice.
- `{{time_available}}`: how much facilitated time you have. The full arc is 1-2 days spread across 1-2 weeks; see the minimum viable launch table if it is less.
- `{{first_assumption}}`: the product assumption the team is most unsure about right now. Asked for at the Phase 2 bridge; it must be a real product question, not a practice exercise.
- `{{ab_inputs}}` (only if Phase 3 picks an A/B test): traffic volume, baseline conversion rate and minimum detectable effect.

- `{{level}}` and `{{dimension}}`: filled from the Phase 1 output (maturity level and binding constraint) for the first bridge question, not asked for.

Each phase skill gathers its own detailed inputs.

## The arc

| Phase | Skill | What it produces | Typical duration |
|-------|-------|-----------------|-----------------|
| Assess | `/experimentation-maturity-assess` | Maturity scores across 6 dimensions + binding constraint + flywheel diagnosis | 1-2 hours (facilitated) |
| Design | `/experimentation-operating-model` | Team structure, experiment pipeline, flywheel investment plan | 2-4 hours (workshop) |
| First experiment | `/experiment-design` | Structured hypothesis + test method + success criteria | 1-2 hours |
| Test plan | `/ab-test-planner` | Full A/B test plan with sample size, duration, decision framework (if A/B is the chosen method) | 1 hour |

**Total investment:** 1-2 days of facilitated work, spread across 1-2 weeks.

## Process

### Step 1: Assess -- where are we?

Run [`/experimentation-maturity-assess`](../experimentation-maturity-assess/SKILL.md) to score the team's current state.

**Produces:** maturity scores across 6 dimensions (hypothesis discipline, technical infrastructure, team structure, metric maturity, velocity, organizational buy-in), a Crawl/Walk/Run/Fly level, the binding constraint, and the flywheel diagnosis. This output is the input for Phase 2: the maturity level determines which operating model to recommend, and the binding constraint determines what the operating model should fix first.

**Facilitator action:** validate scores with the team. Resolve disagreements on dimension scores. Confirm the binding constraint before designing the operating model.

**Bridge question:**
> "The assessment shows you're at {{level}} maturity. The binding constraint is {{dimension}}. Before we design the operating model, does this match your experience? Any dimensions you'd score differently?"

### Step 2: Design -- how should experimentation work here?

Run [`/experimentation-operating-model`](../experimentation-operating-model/SKILL.md) with the assessment output as context. It reads the maturity scores and binding constraint from Phase 1.

**Produces:** a team structure recommendation (centralized, decentralized or CoE), the experiment pipeline (8-stage flow from hypothesis to learning capture), and the flywheel investment plan.

**Facilitator action:** get stakeholder alignment on team structure and pipeline. Confirm who will champion the operating model.

**Bridge question:**
> "The operating model is designed. What is the first experiment the team should run to start building the muscle? This should be a real product question, not a practice exercise. What assumption are you most unsure about right now?"

### Step 3: First experiment -- what should we test?

Run [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) with the user's answer to the bridge question. It needs a product assumption to test and the maturity context from Phase 1, so it recommends methods appropriate for the team's current capability.

**Produces:** a structured hypothesis (we believe / for / will achieve), a recommended test method (cheapest and fastest that provides enough confidence), success criteria and a timeline.

**Facilitator action:** help the team pick a real product question, not a safe practice run. The first experiment should matter.

**Bridge question:**
> "The experiment is designed. Is this an A/B test, or is the recommended method something lighter (interviews, fake door, prototype test)? If A/B, we'll build the full statistical plan next."

### Step 4: Test plan (if A/B test) -- how do we run this?

Run [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) if the experiment design calls for an A/B test. It needs the hypothesis from Phase 3, plus traffic volume, baseline conversion rate and minimum detectable effect.

**Produces:** a full A/B test plan with ICE/PIE prioritization, sample size calculation, duration estimate, variant design, and a ship/iterate/kill decision framework.

**If the experiment is not an A/B test:** skip this phase. The experiment plan from Phase 3 is sufficient. Move to the wrap-up.

**Facilitator action:** confirm the team can actually run this experiment with their current tooling. If not, adjust the method.

### Step 5: Wrap up

After all phases complete, summarize what the team now has, using the launch package template in [`reference/launch-package.md`](reference/launch-package.md): what we built, immediate next steps, and the 30-day check-in questions.

## Minimum viable launch

Not every team needs the full arc. Here's what each phase adds:

| If you only have time for... | Run | You get |
|------------------------------|-----|---------|
| 2 hours | `/experimentation-maturity-assess` | Clear picture of where you are and what to fix first |
| Half a day | + `/experimentation-operating-model` | A structural plan for how experimentation will work |
| 1 day | + `/experiment-design` | Your first experiment designed and ready to run |
| 1.5 days | + `/ab-test-planner` | Full statistical plan for the first A/B test |

The most valuable single phase is the maturity assessment. Everything downstream gets easier when the team agrees on where they are.

## Output contract

- [ ] Phases run in order, and each phase's output is carried into the next as context.
- [ ] Every bridge question was asked, and its answer recorded, before moving to the next phase.
- [ ] The binding constraint was confirmed with the team before the operating model was designed.
- [ ] The first experiment tests a real product assumption, not a practice exercise.
- [ ] Phase 4 ran only if Phase 3 chose an A/B test; otherwise the skip is stated.
- [ ] The wrap-up lists what was built, three immediate next steps tied to the Crawl roadmap, the experiment plan and the pipeline, and the 30-day check-in questions.
- [ ] A shortened launch follows the minimum viable launch table and says which phases were left out.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never design the operating model before the team has confirmed the binding constraint.
- Never let the first experiment be a safe practice run. It should matter.
- Never run `/ab-test-planner` for an experiment whose recommended method is lighter than an A/B test.
- Never hand over a test plan the team can't run with their current tooling; adjust the method.

## Not covered

- The broader data and metrics maturity picture: use [`/measurement-maturity-assessment`](../measurement-maturity-assessment/SKILL.md).
- Defining the metrics infrastructure experiments measure against: use [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Running only one phase: use that phase's skill directly, for example [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
