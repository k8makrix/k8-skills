---
name: experimentation-operating-model
description: >-
  Design how experimentation works at an organization: team structure, the
  operating model quadrant, an 8-stage experiment pipeline and a flywheel
  investment plan. Use when an org has decided to invest in experimentation
  but hasn't designed who runs experiments or how decisions flow. Triggers:
  "experimentation operating model", "experimentation center of excellence",
  "experiment pipeline", "who owns experiments".
status: experimental
updated: 2026-12-24
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [experimentation, operations, frameworks]
---

# /experimentation-operating-model -- Design how experimentation works at an organization [Experimental]

Use this when a team or organization has decided to invest in experimentation but hasn't designed how it will work structurally: who runs experiments, how they're prioritized, what the decision pipeline looks like, and how the organization invests in lowering the cost of each experiment. This is the organizational design layer above individual experiment skills. You walk away with a recommended team structure, an operating model quadrant with an evolution path, an experiment pipeline from hypothesis to learning capture, and a flywheel investment plan with targets.

> **Related skills:** Receives readiness input from [`/experimentation-maturity-assess`](../experimentation-maturity-assess/SKILL.md). Individual experiments are designed using [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills). Connects to [`/product-command-centre`](https://k8mak.com/skills/product-command-centre/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the visibility layer around experiments. Pairs with [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for the measurement infrastructure. Phase 2 of [`/experimentation-launch`](../experimentation-launch/SKILL.md).

## You provide

- `{{org_structure}}`: how many product teams and how they're organized (feature teams, platform teams, business units).
- `{{maturity}}`: the current experimentation maturity level. If `/experimentation-maturity-assess` has been run, use its output.
- `{{ambition}}`: what the organization wants experimentation to look like in 6-12 months (ad hoc validation, experiment-by-default, competitive advantage).
- `{{existing_roles}}`: who touches experimentation today (PMs, engineers, data scientists, analysts, nobody).
- `{{platform}}`: the experiment infrastructure that exists (feature flags, analytics, experiment platform, statistical tools).
- `{{decision_authority}}`: who decides to ship, iterate or kill based on results, and how that authority flows today.
- `{{constraints}}`: budget, headcount, technology stack limits, regulatory requirements, or organizational politics that shape what's possible.

## Process

### Step 1: Gather context

Ask the user for everything in **You provide** that is missing. Reference the `/experimentation-maturity-assess` output if it exists; the maturity level drives every later step.

### Step 2: Select the team structure model

Present the three canonical experimentation team structures from [`reference/team-structures.md`](reference/team-structures.md): **Centralized** (a dedicated team runs all experiments), **Decentralized** (each product team runs its own) and **Center of Excellence** (a small central team sets standards, provides tools and coaches, product teams run the experiments). Each comes with who runs experiments, pros, cons and when it fits. Help the user select the right model for their context:

| If the maturity assessment shows... | Start with... | Evolve toward... |
|-------------------------------------|--------------|------------------|
| Crawl (scores 1-2) | Centralized, one team builds the muscle for the whole org | CoE once 2-3 teams have experiment experience |
| Walk (scores 2-3) | CoE, set standards while product teams build capability | Decentralized once teams can self-serve |
| Run (scores 3-4) | CoE or Decentralized, depends on consistency needs | Decentralized with platform support |
| Fly (scores 4-5) | Decentralized with centralized platform | Already there, optimize and share externally |

### Step 3: Design the operating model 2x2

Map the organization onto the matrix in [`reference/operating-model-2x2.md`](reference/operating-model-2x2.md): centralized or decentralized, crossed with product-driven or feature-led. Each quadrant has a fit and a risk (for example, Product-Driven Centralization risks becoming a bottleneck where the central team is a gate). Record the selected quadrant, why, and the evolution path from the current quadrant to the target over a timeline.

### Step 4: Design the experiment pipeline

Define how experiments flow from idea to decision, using the eight stages in [`reference/pipeline.md`](reference/pipeline.md): hypothesis generation, prioritization, design, implementation, running, analysis, decision, learning capture. Each stage names its input or output, its owner and its quality gate. The running stage carries the rules: no peeking, no early stopping unless a guardrail is violated, no changing the experiment mid-flight. The decision stage uses the ship/iterate/kill framework from [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

### Step 5: Design the experimentation flywheel investment plan

Sources: Fabijan and others, [The Evolution of Continuous Experimentation in Software Product Development](https://doi.org/10.1109/ICSE.2017.76) (2017) for the four levels, and [It Takes a Flywheel to Fly](https://doi.org/10.1109/SEAA53835.2021.00023) (2021) for the flywheel.

The experimentation flywheel converts investment into lower experiment costs, which drives higher volume, which drives better decisions, which drives more investment. Fill the plan in [`reference/flywheel-plan.md`](reference/flywheel-plan.md): where the flywheel is stuck, investment priorities ordered by flywheel impact (each tied to a flywheel connection, with effort and expected impact), and flywheel metrics with Crawl, Walk and Run targets.

### Step 6: Review

Ask the user:
- Does the team structure model match your organization's culture and constraints?
- Is the experiment pipeline realistic for your current tooling and team?
- Are the flywheel investments in the right priority order?
- Who will champion this operating model? (Without an owner, the model stays a document.)
- What's the biggest risk to adoption? (Politics, tooling, skills, time, or something else?)
- Should we design the first experiment now using [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills)?

## Output contract

Present the operating model as formatted text in the conversation. It can be exported as a stakeholder-facing document for alignment.

- [ ] One team structure is recommended, with the maturity level that justifies it and what it evolves toward.
- [ ] One operating model quadrant is selected, with a rationale and an evolution path with a timeline.
- [ ] All eight pipeline stages are present, each with an owner and a quality gate.
- [ ] The pipeline is lighter than the experiments: approval takes less time than running the experiment.
- [ ] Every flywheel investment names the flywheel connection it moves.
- [ ] Flywheel metrics have Crawl, Walk and Run targets.
- [ ] The recommended model fits the current maturity level, not a later one.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never design for the team you wish you had. A Crawl-stage org can't adopt a Run-stage operating model.
- Never design a pipeline where getting an experiment approved takes longer than running it. Nobody will use it.
- Never present an operating model as permanent. Show where to start and where to grow.
- Never prioritize an investment that doesn't connect to a specific flywheel step.
- Never let a CoE become a gate instead of a coach.

## Not covered

- Scoring readiness before designing the model: use [`/experimentation-maturity-assess`](../experimentation-maturity-assess/SKILL.md).
- Designing an individual experiment: use [`/experiment-design`](https://k8mak.com/skills/experiment-design/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Sample size, duration and decision rules for one A/B test: use [`/ab-test-planner`](https://k8mak.com/skills/ab-test-planner/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- The visibility layer around experiments: use [`/product-command-centre`](https://k8mak.com/skills/product-command-centre/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- The measurement infrastructure: use [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
