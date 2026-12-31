---
name: migration-plan
description: 'Plan a system migration: pick the pattern, map what could break, validate the data, and write the rollback, cutover and communication plans. Use when a database, service, API or infrastructure move must happen with little risk or downtime, or a migration is already in trouble. Triggers: "migration plan", "database migration", "cutover plan", "rollback strategy", "strangler fig".'
status: experimental
updated: 2026-12-25
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [engineering, planning, infrastructure]
---

# /migration-plan -- Plan a system migration with pattern selection, risk mitigation, and cutover strategy [Experimental]

Use this when the team needs to migrate a database, service, API, infrastructure component or data model and wants a structured plan that minimizes risk and downtime. Also use it when evaluating whether a migration is worth the investment, or when a migration is already in trouble and needs a recovery plan. You walk away with a selected pattern and its rationale, a dependency map and blast radius, a data validation strategy, a rollback plan, a cutover checklist, a communication plan and success criteria.

> **Related skills:** Use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md) first to evaluate whether a migration is the right remediation for a debt item. Use [`/system-diagram`](../system-diagram/SKILL.md) to visualize before and after states. Feeds [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which stress-tests the plan before execution. Use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for complex migrations that require understanding bounded contexts.

## You provide

- `{{system}}`: what's being migrated: database, service, API, infrastructure, data model, or a combination.
- `{{from_to}}`: current state and target state. Be specific: versions, platforms, architectures.
- `{{why}}`: what's driving the migration: end of life, scaling limits, cost, compliance, tech debt, acquisition.
- `{{scope}}`: everything at once, or can it be phased?
- `{{consumers}}`: who and what depends on the thing being migrated: services, teams, external clients, integrations.
- `{{constraints}}`: downtime budget, compliance requirements, data retention rules, team capacity, deadline.
- `{{health}}`: whether the existing system is stable or already failing. It affects urgency and risk tolerance.

## Process

All templates for Steps 2-8 are in [`reference/migration-templates.md`](reference/migration-templates.md).

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Select the migration pattern

Evaluate which pattern fits, using the pattern evaluation table in [`reference/migration-templates.md`](reference/migration-templates.md): **Strangler Fig** (incremental replacement, gradual routing), **Parallel Run** (old and new side by side, outputs compared), **Blue-Green** (complete new environment, switch all traffic at once), **Big Bang** (replace everything in a maintenance window) or **Trickle Migration** (move data or traffic by segment). Record the selected pattern, its rationale against the constraints and risk tolerance, and the rejected alternatives with why they don't fit.

### Step 3: Map dependencies and blast radius

Fill the dependency map (dependent, type, coupling, impact if the migration breaks, who needs notice and when) and the blast radius assessment: direct, indirect, data and customer impact. Template in [`reference/migration-templates.md`](reference/migration-templates.md).

### Step 4: Design the data migration (if applicable)

State volume and approach (bulk export/import, streaming replication, dual-write, CDC). Fill the validation table in [`reference/migration-templates.md`](reference/migration-templates.md): row count match (0% tolerance), data integrity, referential integrity (0% tolerance) and business logic validation (exact match), each with its action if failed. Say how writes to the old system are handled during migration: dual-write, queue and replay, maintenance window or CDC stream.

### Step 5: Define the rollback strategy

Write the rollback plan in [`reference/migration-templates.md`](reference/migration-templates.md): the triggers, a step-by-step procedure with who does what, estimated times and a verification after rollback, the rollback window, what makes rollback impossible and why, and when and how the rollback is tested before the real migration.

### Step 6: Build the cutover plan

Write the cutover checklist in [`reference/migration-templates.md`](reference/migration-templates.md): pre-cutover (T minus 1 week), cutover (T zero) with action, verification, traffic shift, monitoring checkpoint and a go/no-go decision point, and post-cutover (T plus 1 hour / 1 day / 1 week), including scheduling the old system's decommission and a retrospective.

### Step 7: Communication plan

Fill the communication table in [`reference/migration-templates.md`](reference/migration-templates.md): engineering teams (T minus 2 weeks), customer-facing teams (T minus 1 week), customers if needed (T minus 3 days), leadership (T minus 1 day) and everyone at T zero, each with message, channel and owner.

### Step 8: Define success criteria

Write the success criteria and the monitoring table in [`reference/migration-templates.md`](reference/migration-templates.md): data validated and reconciled, error rate and latency at or below the pre-migration baseline for 48 hours, no customer-reported migration issues for 1 week, and the old system decommissioned or its decommission scheduled.

### Step 9: Discuss

Ask the user:
- Does the pattern selection match your constraints?
- Are there dependencies I missed?
- Is the rollback window realistic?
- Who needs to approve the go/no-go decision?
- Want me to break the cutover steps into sprint stories?
- Should I run a [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) on this plan?

## Output contract

Present the migration plan as formatted text in the conversation, or save it to a file if requested.

- [ ] A pattern is selected with a rationale tied to `{{constraints}}`, and every rejected alternative has a reason.
- [ ] Every consumer in `{{consumers}}` appears in the dependency map with its impact and who needs notice.
- [ ] The blast radius names direct, indirect, data and customer impact.
- [ ] When data moves, every validation check has a method, a tolerance and an action if it fails, and the write gap is handled.
- [ ] The rollback plan has triggers, a timed step-by-step procedure, a window, the point of no return and a test date. "We can't roll back" appears only with a plan around it.
- [ ] The cutover checklist has a go/no-go decision point with criteria.
- [ ] Decommissioning the old system is scheduled, not left open.
- [ ] Every audience in the communication plan has a message, timing, channel and owner.
- [ ] Success criteria and monitoring thresholds are measurable against a pre-migration baseline.

## Writing guidelines

- **Be paranoid about data.** Data migrations go wrong more often than code migrations. Over-invest in validation.
- **Rollback is not optional.** Every migration plan needs a rollback strategy. "We can't roll back" is a red flag, not an answer -- plan around it.
- **Decommission is part of the migration.** The migration isn't done until the old system is off. Schedule it. Don't let zombie systems accumulate.
- **Communication is half the work.** A technically perfect migration that surprises teams and customers is a failure.
- **Show the blast radius.** Decision-makers need to understand what breaks if this goes wrong, not just what improves if it goes right.

## Ruled out

- Never ship a migration plan without a rollback strategy. "We can't roll back" is a red flag, not an answer.
- Never call a migration done while the old system is still on; don't let zombie systems accumulate.
- Never rush the old system's decommission either; schedule it.
- Never surprise teams and customers with a cutover.
- Never show only what improves; show what breaks if it goes wrong.

## Not covered

- Deciding whether the debt justifies a migration: use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md).
- Drawing the before and after architecture: use [`/system-diagram`](../system-diagram/SKILL.md).
- Stress-testing the finished plan: use [`/pre-mortem`](https://k8mak.com/skills/pre-mortem/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Finding service boundaries in a system nobody understands: use [`/architecture-discovery`](https://k8mak.com/skills/architecture-discovery/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- The step-by-step operational runbook for cutover night: use `/runbook-author`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
