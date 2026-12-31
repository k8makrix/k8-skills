---
name: beta-to-ga-plan
description: 'Plan the move from beta to general availability: a readiness verdict against the beta success criteria, a migration path, a deprecation and communication plan, and a launch readiness checklist. Use when a feature is in beta and needs a path to GA, or you must judge whether the beta is ready. Triggers: "beta to GA", "is the beta ready to launch", "GA launch plan", "move beta users to GA".'
status: stable
updated: 2026-12-25
category: Product Management
version: 1.0.0
license: MIT
distribution: public
tags: [product-management, launch, planning]
---

# /beta-to-ga-plan -- Plan the transition from beta to general availability [Stable]

Use this when a feature is in beta and needs a structured path to GA: success criteria, migration planning, deprecation strategy, customer communication and a launch readiness checklist. Also use it when evaluating whether a beta is ready for GA or needs another iteration. You walk away with a beta-to-GA transition plan with clear exit criteria, a readiness verdict and a phased launch approach.

> **Related skills:** Feeds [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) to validate data integrity before GA.

## You provide

- `{{feature}}`: what's in beta and what it does.
- `{{beta_scope}}`: how many users or accounts, how long the beta has run, open or closed.
- `{{beta_goals}}`: the original success criteria for the beta, and whether they've been met.
- `{{known_issues}}`: bugs, limitations and feedback themes.
- `{{architecture}}`: whether the beta is built on the GA architecture or GA requires a rebuild. This is the critical question.
- `{{customer_expectations}}`: what beta users have been told about the timeline and migration path.

## Process

### Step 1: Assess beta state

Ask for anything in **You provide** that is missing. Push hardest on `{{architecture}}`: if GA requires a rebuild, the timeline and risk change fundamentally. A beta built on shortcuts can need a full second build for GA, separate from the beta, and that is a different project.

### Step 2: Evaluate beta success metrics

Fill the beta assessment in [`reference/templates.md`](reference/templates.md): target, actual and met (Y/N) for adoption, usage depth, value signal, retention, satisfaction, integration and support load. Then choose one verdict: ready for GA, ready with conditions, needs another beta cycle, or pivot required.

### Step 3: Plan the migration path

Fill the migration strategy in [`reference/templates.md`](reference/templates.md): the architecture assessment (shared architecture, what changes, automatic migration, backward-compatible path, what breaks), the chosen approach (in-place upgrade, parallel migration, hard cutover or gradual rollout, with its risk level) and a phased migration plan with timeline, affected users and a rollback plan for each phase.

### Step 4: Define the deprecation strategy

Fill the deprecation plan in [`reference/templates.md`](reference/templates.md): coexistence, deprecation timeline, the fate of beta-only features, notification channels, grace period and transition support. Then build the communication timeline from GA minus 60 days through beta end, with audience, message and channel for each touchpoint.

### Step 5: Build the launch readiness checklist

Fill the GA launch readiness checklist in [`reference/templates.md`](reference/templates.md) across five areas: product, data, documentation, support and go-to-market.

### Step 6: Review

Ask the user:
- Is the beta readiness verdict accurate? Would you override any criteria?
- Is the migration approach realistic given your engineering capacity?
- What's the biggest risk in the deprecation timeline?
- Are there beta users who will be upset about the migration? How do we handle them?
- Is the launch readiness checklist missing anything specific to your product?

## Output contract

- [ ] Every success criterion has a target, an actual and a Y/N; missing actuals carry `[REVIEW: ...]`.
- [ ] Exactly one readiness verdict is chosen, and conditions are listed when it is "ready with conditions".
- [ ] The architecture question is answered first, and a required rebuild is stated early.
- [ ] One migration approach is chosen with its risk level, and every migration phase has a rollback plan.
- [ ] The migration section is the most detailed part of the plan.
- [ ] The deprecation plan answers all six decisions, and the communication timeline covers every touchpoint from GA minus 60 days to beta end.
- [ ] The launch readiness checklist covers all five areas.
- [ ] Presented as formatted text in the conversation; the launch readiness checklist can be exported as a standalone tracking document.
- [ ] Prose is plain and direct, with no em-dashes, no hedging and no filler.

## Ruled out

- Never pretend a beta is ready. "Ready with conditions" is more useful than pretending everything is fine.
- Never skimp on migration. Users forgive a delayed GA; they don't forgive lost data.
- Never skip the communication timeline. Beta users who feel surprised by changes become vocal detractors.
- Never bury a required rebuild. If GA requires one, say so early.

## Not covered

- Validating data integrity before GA: use [`/data-quality-assessment`](https://k8mak.com/skills/data-quality-assessment/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Run once (2026-12-25, solo agent run, no human reviewer yet) on taking the k8-product-toolkit plugin from a built 0.1 to a directory listing: [`examples/2026-12-25-k8-plugin.md`](examples/2026-12-25-k8-plugin.md). The verdict was "needs another beta cycle". That run had no beta users and no data to migrate, so the skill is still untested on the case it was written for.
