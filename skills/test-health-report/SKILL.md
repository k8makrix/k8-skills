---
name: test-health-report
description: >-
  Produce a periodic test suite health report: AC-to-test traceability, pass
  rate, flaky tests, execution time and escaped defects, with trends and
  recommendations. Use when a team reviews quality in a retro or sprint review
  and wants to see whether it is improving. Triggers: "test health report",
  "flaky tests report", "test suite health", "escaped defects review".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, engineering, quality]
---

# /test-health-report -- Generate a periodic test suite health report [Experimental]

Use this when you need a snapshot of how the team's test suite is performing: coverage trends, flaky tests, execution time and Gherkin-to-test traceability. You walk away with a report the team reviews in retros or sprint reviews to track whether quality practices are improving, with a health summary, a flaky test inventory, escaped defects traced to root causes, and recommendations for this sprint, month and quarter.

> **Related skills:** Pairs with [`/quality-dashboard`](../quality-dashboard/SKILL.md) for ongoing monitoring. Uses data from [`/test-coverage-audit`](../test-coverage-audit/SKILL.md). Part of the `/quality-check` skillset.

## You provide

- `{{time_period}}`: the reporting window: last sprint, last month, last quarter.
- `{{test_suite_data}}`: test pass/fail counts, execution time and the flaky test list, from CI/CD output.
- `{{coverage_data}}` (optional): the AC-to-test ratio, if available, from a recent [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).
- `{{bug_data}}`: escaped defects in the period, with root cause classification if available.
- `{{baseline}}`: the previous report or a known baseline to measure progress against.
- `{{team_name}}`: the team the report is for.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. Take the AC-to-test ratio from a recent [`/test-coverage-audit`](../test-coverage-audit/SKILL.md) when one exists.

### Step 2: Analyze the data

Compute or estimate these metrics. Show the arithmetic for every percentage.

```markdown
**Traceability:**
- Gherkin scenarios in stories shipped this period: {{count}}
- Scenarios with automated tests: {{count}} ({{pct}}%)
- Traceability trend vs. previous period: up/down/flat

**Reliability:**
- Test pass rate: {{pct}}%
- Flaky tests identified: {{count}}
- Tests quarantined this period: {{count}}
- Tests fixed this period: {{count}}

**Speed:**
- Full suite execution time: {{duration}}
- Execution time trend: faster/slower/stable

**Effectiveness:**
- Escaped defects this period: {{count}}
- Defect root cause breakdown: AC gap ({{pct}}%) / test gap ({{pct}}%) / implementation gap ({{pct}}%)
```

### Step 3: Generate the report

Fill the template in [`reference/report-template.md`](reference/report-template.md): health summary (AC-to-test ratio, test pass rate, flaky tests, escaped defects, suite execution time, each with value, trend and green/yellow/red status), what improved, what needs attention, the flaky test inventory, escaped defects with root cause, and recommendations for this sprint, this month and this quarter.

### Step 4: Review

Ask:
- Does this report reflect how the team feels about test quality?
- Any metrics missing that would help tell the story?
- Who should see this report? (Team only, or share with stakeholders?)
- Want to set up a recurring cadence for this report?

## Output contract

Present the report in the conversation. The user shares it in sprint review, retro or the team wiki.

- [ ] The report follows [`reference/report-template.md`](reference/report-template.md) and states the period.
- [ ] Every indicator in the health summary has a value, a trend against `{{baseline}}` and a status.
- [ ] Trends are stated with both numbers: "escaped defects dropped from 8 to 3", not "3 escaped defects".
- [ ] "What needs attention" lists what got worse, with numbers and a recommended action, not only what improved.
- [ ] Every escaped defect has a root cause (AC gap, test gap or implementation gap) and says whether AC and a test existed.
- [ ] Every recommendation is specific and actionable, not "improve test coverage".

## Ruled out

- Never report absolute numbers without the trend; trends matter more.
- Never report only what is improving. Be honest about what is getting worse.
- Never write a generic recommendation such as "improve test coverage".
- Never prescribe more tests for defects whose root cause is an AC gap; the fix is better AC.

## Not covered

- Ongoing, live quality monitoring rather than a periodic snapshot: use [`/quality-dashboard`](../quality-dashboard/SKILL.md).
- Mapping AC against the suite to find gaps: use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).
- Setting the testing approach in the first place: use [`/test-strategy`](../test-strategy/SKILL.md).
- Running the full quality review: use the `/quality-check` skillset.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
