---
name: quality-coaching-plan
description: >-
  Build a phased coaching plan that moves a team from Gherkin AC to test
  design, TDD and CI/CD, with measurable exit criteria per phase. Use when you
  have a QA maturity assessment, or a gut sense of where a team struggles, and
  need an improvement roadmap. Triggers: "quality coaching plan", "QA
  improvement roadmap", "coach the team on testing", "quality uplift plan".
status: experimental
updated: 2026-12-24
category: Onboarding & Learning
version: 1.0.0
license: MIT
distribution: public
tags: [coaching, quality, engineering]
---

# /quality-coaching-plan -- Build a coaching plan to improve a team's quality practices [Experimental]

Use this when you have a QA maturity assessment (or a gut sense of where a team struggles) and want to build a phased coaching plan. The plan moves the team through a deliberate progression: Gherkin AC adoption, then test design, then TDD practice, then test automation and CI/CD. Each phase has measurable outcomes so you know when to move on. You walk away with a dated plan, week by week, with risks and progress metrics.

> **Related skills:** Follows [`/qa-maturity-assessment`](../qa-maturity-assessment/SKILL.md), which supplies the starting scores. Uses `/acceptance-criteria-workshop`, [`/test-case-design`](../test-case-design/SKILL.md) and `/tdd-101` as coaching sessions. Part of the `/qa-uplift` skillset.

## You provide

- `{{team_name}}`: the team being coached.
- `{{assessment}}`: the output from `/qa-maturity-assessment`, pasted, or a description of the team's current state.
- `{{appetite}}`: is the team eager, cautious, or resistant? Any past failed quality initiatives?
- `{{constraints}}`: time available for coaching (weekly hour? monthly workshop?), budget, management support.
- `{{target_state}}`: where the team needs to be in 3 months, and in 6 months.
- `{{quick_wins}}`: does leadership need visible progress fast, or is there patience for foundational work?

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. If there is no assessment, offer [`/qa-maturity-assessment`](../qa-maturity-assessment/SKILL.md) first, or work from the user's description of the current state.

### Step 2: Design the phased plan

Build phases in this order (skip phases where the team is already strong):

**Phase 1: Acceptance Criteria Foundation** (weeks 1-3)
- Goal: Team writes testable Gherkin AC for every story
- Activities: Run `/acceptance-criteria-workshop`, pair on AC writing, review AC in IPM
- Measurable outcome: 80% of stories have Gherkin AC before engineering starts
- Exit criteria: Team writes AC without coaching support

**Phase 2: Test Design Discipline** (weeks 3-5)
- Goal: Team applies test design techniques to expand AC coverage
- Activities: Introduce BVA and ECP via [`/test-case-design`](../test-case-design/SKILL.md), practice on real stories
- Measurable outcome: Stories include boundary and error scenarios, not just happy paths
- Exit criteria: Engineers reference AC when writing tests (not inventing scenarios)

**Phase 3: TDD Practice** (weeks 5-8)
- Goal: Engineers write failing tests before implementation
- Activities: Run `/tdd-101` workshop, pair on TDD for 2-3 stories, team retro on experience
- Measurable outcome: 50% of stories developed with TDD workflow
- Exit criteria: At least 2 engineers practice TDD independently

**Phase 4: Automation and CI/CD** (weeks 8-12)
- Goal: Automated tests run on every commit, failures block merge
- Activities: Set up test pipeline, automate e2e for critical paths, establish flaky test policy
- Measurable outcome: CI runs tests on every PR, <5% flaky test rate
- Exit criteria: Team maintains test suite without external coaching

### Step 3: Generate the plan

Fill the template in [`reference/plan-template.md`](reference/plan-template.md): header (date, starting maturity from the assessment, target maturity and timeframe, coaching cadence), a 2-3 sentence current state summary, each phase with its goal, a week-by-week activity table naming the skill used, and exit criteria, then the risks table and the progress metrics (baseline, 6-week and 12-week targets).

### Step 4: Review

Ask:
- Does the phase ordering match the team's biggest pain point?
- Are the timelines realistic given the team's delivery commitments?
- Any phases to skip because the team is already strong there?
- Want to start with an `/acceptance-criteria-workshop` as the first coaching session?

## Output contract

Present the coaching plan in the conversation. The user adopts it in their engagement plan or team wiki.

- [ ] Phases run in the Step 2 order, and any skipped phase says the team is already strong there.
- [ ] The plan starts where the assessment puts the team: if AC quality is a 1, it does not start with TDD.
- [ ] Every phase has a goal, a week-by-week activity table naming the skill used, a measurable outcome and exit criteria.
- [ ] Outcomes are measured results, not activity counts.
- [ ] The current state summary names any past failed quality initiative or resistance.
- [ ] The risks table and the progress metrics table (baseline, 6-week, 12-week) are filled.
- [ ] Every phase connects back to acceptance criteria quality.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- **Start where the team is, not where you wish they were.** If AC quality is a 1, don't start with TDD.
- **Each phase earns the next.** Don't jump to automation before AC is solid: you'll automate the wrong things.
- **Measurable outcomes, not activity counts.** "Ran 3 workshops" is not progress. "80% of stories have testable AC" is.
- **Name the resistance.** Teams that tried quality initiatives before and failed need different coaching than teams starting fresh.
- **Gherkin is the throughline.** Every phase connects back to acceptance criteria quality.

## Ruled out

- Never start with TDD when AC quality is a 1.
- Never jump to automation before AC is solid.
- Never count activities as progress; "Ran 3 workshops" is not an outcome.
- Never coach a team with failed past initiatives as if it were starting fresh.

## Not covered

- Scoring the team's starting point: use [`/qa-maturity-assessment`](../qa-maturity-assessment/SKILL.md).
- Running the AC session itself: use `/acceptance-criteria-workshop`.
- Running the TDD workshop: use `/tdd-101`.
- The full QA uplift arc: use `/qa-uplift`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
