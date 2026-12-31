---
name: delivery-diagnose
description: >-
  Run a structured delivery diagnostic: velocity analysis, ranked root-cause
  hypotheses, what was ruled out, and targeted interventions with success
  signals. Use when a team feels stuck, velocity is declining or delivery is
  off. Triggers: "delivery issues", "why are we stuck", "iteration failures",
  "velocity is declining".
status: stable
updated: 2026-12-24
category: Assessment & Diagnostics
version: 1.0.0
license: MIT
distribution: public
tags: [delivery, assessment, diagnostics]
---

# /delivery-diagnose -- Run a structured delivery diagnostic [Stable]

Use this when the team feels stuck, velocity is declining, or something is off with delivery and you need to systematically identify root causes and recommend targeted interventions. You walk away with a diagnosis: the velocity pattern across recent iterations, root causes ranked by confidence with their evidence, the hypotheses ruled out, interventions with an owner and a success signal, and the knee-jerk reactions to avoid.

> **Related skills:** For systems-level root cause analysis using feedback loops and archetypes, see `/systems-diagnosis`.

## You provide

- `{{iteration_metrics}}`: for the last 4-6 iterations, stories committed, completed, carry-overs, and any disruptions.
- `{{symptoms}}`: what feels wrong (e.g., "we keep carrying over stories," "demos feel thin," "team morale is low," "stakeholders are frustrated").
- `{{retro_themes}}`: what the team has been raising in retrospectives.
- `{{team_composition}}`: who's on the team and any recent changes (people joining, leaving, changing roles).
- `{{engineering_signals}}` (optional): for an engineering-heavy team, DORA metrics, build and CI health, on-call burden and tech debt signals.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: iteration metrics, symptoms, recent retro themes and team composition.

### Step 2: Form hypotheses

Based on the data and symptoms, map to potential root causes from the failure modes catalog.

The catalog in [`reference/failure-modes.md`](reference/failure-modes.md) gives what to look for under each of 13 hypotheses: scope creep, story readiness, estimation accuracy, external blockers, team misalignment, stakeholder absence, technical debt, CI/CD friction, architecture bottleneck, knowledge concentration, pairing issues, meeting overload and AI output quality.

### Step 3: Ask diagnostic questions

Based on initial hypotheses, ask 3-5 targeted questions to confirm or rule out causes:

- "Are stories fully groomed before they enter the iteration, or do questions come up mid-build?"
- "How often do stories change scope after the team commits to them?"
- "When was the last time a stakeholder attended a demo and gave feedback?"
- "How much time does the team spend on bug fixes vs. new feature work?"
- "Is the team pair programming? How often do pairs rotate?"

### Step 4: Generate the diagnosis

Output in the format in [`reference/diagnosis-template.md`](reference/diagnosis-template.md): header (date, symptom, assessment period), velocity analysis table with the pattern it shows, root cause hypotheses ranked by confidence (each with evidence, contributing factors and what happens if unaddressed), ruled out, recommended interventions (priority, intervention, owner, try for, success signal), and what NOT to do.

### Step 5: Engineering health signals

When diagnosing an engineering-heavy team, add the engineering health indicators in [`reference/diagnosis-template.md`](reference/diagnosis-template.md): DORA metrics against high-performer benchmarks, build and CI health, on-call and incident burden, and technical debt velocity, each with its threshold.

Use these signals alongside the standard delivery diagnostic to distinguish between process problems and engineering infrastructure problems. A team can have perfect story readiness and still underdeliver if CI takes 40 minutes and deploys fail 20% of the time.

### Step 6: Discuss

Ask the user:
- Does this diagnosis match what you're experiencing?
- Any evidence that points in a different direction?
- Which intervention do you want to try first?
- Should we raise this in the retro?

## Output contract

Present the diagnosis as formatted text in the conversation.

- [ ] The velocity table covers every iteration supplied, with a completion rate and a named pattern (declining, erratic, stable but low).
- [ ] Every root cause has a confidence (High or Medium), specific evidence from the data and conversation, contributing factors, and what happens if unaddressed.
- [ ] A ruled-out list names the hypotheses considered but not supported by evidence.
- [ ] The highest-leverage root cause is recommended first.
- [ ] Every intervention is a concrete action with an owner role, a try-for period and a success signal.
- [ ] "What NOT to do" names at least one knee-jerk reaction that won't help.
- [ ] Root causes are written as process problems, not people problems.
- [ ] For an engineering-heavy team, the engineering health indicators are included.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Ruled out

- Never blame people. "Stories are entering iteration without clear acceptance criteria" is a process problem, not a people problem.
- Never recommend fixing everything at once. Even if there are multiple issues, recommend the highest-leverage one first.
- Never offer a vague intervention. "Improve communication" is not an intervention. "PM posts daily standup summary in Slack by 10am" is.
- Never recommend an intervention without a success signal.
- Never skip the ruled-out list. Showing what it's NOT is as valuable as showing what it IS.

## Not covered

- Systems-level root cause analysis with feedback loops and archetypes: use `/systems-diagnosis`.
- Running the retro where the diagnosis is raised: use [`/retro-facilitator`](https://k8mak.com/skills/retro-facilitator/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A full technical debt inventory: use [`/tech-debt-assessment`](../tech-debt-assessment/SKILL.md).
- Developer experience across tooling and flow: use [`/dx-assessment`](../dx-assessment/SKILL.md).
- Health across a whole engagement, not one team's delivery: use `/engagement-health-radar`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
