---
name: quality-dashboard
description: >-
  Design a team quality metrics dashboard: pick the metrics that fit the
  team's pain points, lay out the views and set alert thresholds, as a spec
  any tool can implement. Use when a team needs visibility into its quality
  health. Triggers: "quality dashboard", "quality metrics", "escaped defect
  tracking", "test health dashboard", "QA metrics".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [quality, metrics, dashboard]
---

# /quality-dashboard -- Design a team quality metrics dashboard [Experimental]

Use this when a team needs visibility into their quality health. The skill selects the right metrics for the team's context, designs a dashboard layout, and defines alert thresholds. You walk away with a dashboard specification that can be implemented in any tool (Grafana, Datadog, a spreadsheet, or a Notion page).

> **Related skills:** Pairs with [`/test-health-report`](../test-health-report/SKILL.md) for periodic reporting. Use [`/quality-coaching-plan`](../quality-coaching-plan/SKILL.md) to set the quality improvement targets the dashboard tracks, and [`/qa-maturity-assessment`](../qa-maturity-assessment/SKILL.md) to identify which metrics matter most for the team's maturity level. Draws its untested AC list from [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).

## You provide

- `{{team_name}}`: who the dashboard is for: engineering team, PM, leadership.
- `{{pain_points}}`: the biggest quality problem right now: escaped defects, slow tests, unclear coverage, flaky CI.
- `{{tools}}`: where quality data lives: CI/CD tool, test runner, issue tracker, APM.
- `{{audience}}`: who will look at this dashboard daily: engineers, PM, manager.
- `{{current_metrics}}`: any quality metrics the team tracks today.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Select metrics

Choose metrics from this menu based on the team's pain points and maturity:

| Metric | What it measures | Good for teams who... | Data source |
|---|---|---|---|
| AC-to-test ratio | % of Gherkin scenarios with automated tests | Want to improve test coverage | Story tracker + test suite |
| Escaped defect rate | Bugs found in production per sprint | Have quality problems reaching users | Issue tracker |
| Test pass rate | % of tests passing in CI | Have reliability problems | CI/CD |
| Flaky test count | Tests that pass/fail non-deterministically | Lose trust in their test suite | CI/CD |
| Mean time to fix | Average time from bug report to fix deployed | Have slow bug response | Issue tracker |
| Test execution time | How long the full suite takes | Have slow feedback loops | CI/CD |
| Defect root cause distribution | AC gap vs. test gap vs. implementation gap | Want to improve upstream quality | Issue tracker (with root cause field) |
| Coverage trend | AC-to-test ratio over time | Want to track improvement | Story tracker + test suite |

**Starter set (recommended for most teams):** AC-to-test ratio, escaped defect rate, test pass rate, flaky test count.

### Step 3: Design the dashboard

Fill the template in [`reference/dashboard-template.md`](reference/dashboard-template.md): header (last updated, data sources, refresh cadence), health indicators at the top (current, target, trend, status), alert thresholds (green, yellow, red), trend charts, and drill-down views. The untested AC list comes from [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).

### Step 4: Review

Ask:
- Are these the right metrics for your team's biggest quality problem?
- Is the refresh cadence realistic given your data sources?
- Who should get alerted when a metric goes red?
- Want to start with a smaller set and expand as the team matures?

## Output contract

Present the dashboard spec in the conversation. The user implements it in their observability or project management tool.

- [ ] 4-6 metrics, each chosen for a named pain point, with a data source from `{{tools}}`.
- [ ] Every metric has a target and a green, yellow and red threshold.
- [ ] At least one trend chart shows change over time, so the dashboard answers "are we getting better?"
- [ ] Every red threshold is connected to an action (for example, escaped defect rate red: run `/test-coverage-audit`).
- [ ] The refresh cadence is stated and fits the data sources.
- [ ] Drill-down views for untested AC, flaky tests and open bugs are included, or their omission explained.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Fewer metrics is better: 4-6 metrics a team actually checks beats 20 they ignore.
- Every metric needs a target and a threshold, or it's just a number on a screen.
- The dashboard should answer "are we getting better?" not just "where are we?"
- Connect metrics to actions: if escaped defect rate is red, the action is run `/test-coverage-audit`.

## Ruled out

- Never pile on metrics; 20 the team ignores lose to 4-6 they check.
- Never show a metric without a target and a threshold.
- Never stop at "where are we?"; show the trend.
- Never leave a red metric without a named action.

## Not covered

- Periodic written quality reports: use [`/test-health-report`](../test-health-report/SKILL.md).
- Finding the untested AC behind a red ratio: use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).
- Setting the improvement targets: use [`/quality-coaching-plan`](../quality-coaching-plan/SKILL.md).
- Product or business metrics dashboards: use [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
