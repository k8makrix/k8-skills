---
name: production-testing
description: >-
  Create a post-launch production testing plan: smoke tests, regression
  checks, performance thresholds, edge case monitoring and a rollout decision
  point. Use when a feature is live and the team must verify it works with real
  users, real data and real load. Triggers: "production testing plan",
  "post-launch verification", "smoke tests after deploy", "is the release
  healthy".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, engineering, operations]
---

# /production-testing -- Create a post-launch production testing plan [Experimental]

Use this when a feature has been deployed to production and the team needs to verify it works correctly with real users, real data and real load. You walk away with a production testing plan: smoke tests, regression checks, performance validation, edge case monitoring, success criteria and a decision point for full rollout, extended testing or rollback. It is production health verification and ongoing monitoring setup, distinct from pre-launch usability testing.

> **Related skills:** Part of the `/release-ready` skillset. Follows `/release-plan`, which covers the release process itself, and [`/regression-scope`](../regression-scope/SKILL.md), which defines pre-deploy regression testing. Uses [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) and [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) for metrics and monitoring setup. Feeds [`/quality-dashboard`](../quality-dashboard/SKILL.md) for ongoing quality monitoring. Hand off to [`/incident-postmortem`](../incident-postmortem/SKILL.md) if something goes wrong.

## You provide

- `{{feature_name}}`: what launched, with a brief description of what changed.
- `{{critical_flows}}`: the paths that must work correctly ("user can complete checkout", "admin can generate report").
- `{{monitoring_tools}}`: what the team can observe: APM, error tracking, analytics, logs.
- `{{success_criteria}}`: what "working correctly" looks like: error rate, latency, conversion rate, specific behaviors.
- `{{rollout_strategy}}`: full rollout, canary, feature flag or percentage-based. It affects what to test and when.
- `{{time_window}}` (optional): the testing window. Default 48 hours.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. The feature should already pass all automated tests; if it does not, say so: this is not QA testing.

### Step 2: Generate test scenarios

Build the plan from [`reference/plan-template.md`](reference/plan-template.md), with launch date, testing window and owner:

- **Smoke tests (run immediately after deploy):** verify critical paths end-to-end in production. Write them as Gherkin scenarios for traceability, plus a smoke test checklist (scenario, steps, expected result, pass/fail).
- **Regression checks (run within the first 2 hours):** verify existing functionality was not broken, each against a pre-release baseline.
- **Performance validation (monitor for the first 24 hours):** response time (p95), error rate and throughput, each with baseline, threshold and alert condition (for example, alert if p95 is over threshold for more than 5 minutes, or error rate for more than 2 minutes).
- **Edge case monitoring (ongoing for the first week):** each edge case with how to detect it, expected frequency and the action if triggered.

If baselines don't exist, flag it: degradation cannot be detected without knowing what normal looks like.

### Step 3: Define success criteria

Use the success criteria block in [`reference/plan-template.md`](reference/plan-template.md). The feature is production-ready when all criteria hold for `{{time_window}}` (default 48 hours): smoke tests pass, no new error types, error rate and response time within threshold of baseline, no customer-reported issues, analytics events firing, plus any feature-specific criterion.

**Decision point:** at the end of the testing window, the release owner reviews these criteria and decides: full rollout, extend testing, or rollback. Match the window to traffic patterns: a feature launched on Friday afternoon needs a longer window than one launched Tuesday morning.

### Step 4: Monitoring setup

If monitoring gaps exist, recommend instrumentation:

```markdown
| What to monitor | Tool | Query or dashboard | Owner |
|----------------|------|-------------------|-------|
| {{Metric or log}} | {{APM / error tracker / analytics}} | {{Specific query or dashboard link}} | {{Person}} |
```

Flag gaps with `[NEEDS INSTRUMENTATION]` if the team cannot currently observe something critical. For a deeper plan, use [`/instrumentation-plan`](https://k8mak.com/skills/instrumentation-plan/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills); for the dashboard, [`/metrics-dashboard`](https://k8mak.com/skills/metrics-dashboard/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

### Step 5: Review

Present the plan in the conversation for the team to execute and track, then ask:
- Are the smoke test paths the right critical paths for this feature?
- Are the performance thresholds realistic based on pre-launch baselines?
- Is the testing window long enough for your traffic patterns?
- Does the team have access to all the monitoring tools listed?

## Output contract

- [ ] Every critical flow has a Gherkin smoke test scenario and a checklist row.
- [ ] Every regression check and performance metric has a baseline, or a flag that the baseline is missing.
- [ ] Every performance metric has a threshold and an alert condition.
- [ ] Every edge case has a detection method and an action.
- [ ] Success criteria name the testing window.
- [ ] The plan ends with the decision point: full rollout, extend, or rollback, owned by the release owner.
- [ ] Every monitoring gap is marked `[NEEDS INSTRUMENTATION]`.

## Writing guidelines

- **This is not QA testing.** Production testing verifies behavior with real users and real data. The feature should already pass all automated tests.
- **Baselines are required.** You can't detect degradation without knowing what "normal" looks like. If baselines don't exist, flag it.
- **Testing windows should match traffic patterns.**
- **Include the decision point.** The plan must end with a clear decision: full rollout, extend, or rollback.

## Ruled out

- Never use this plan as a substitute for QA or automated testing.
- Never set thresholds without a baseline, or without flagging that the baseline is missing.
- Never end the plan without the rollout, extend or rollback decision point.

## Not covered

- The release process itself: use `/release-plan`.
- Pre-deploy regression scope: use [`/regression-scope`](../regression-scope/SKILL.md).
- Ongoing quality monitoring: use [`/quality-dashboard`](../quality-dashboard/SKILL.md).
- Responding to a production incident: use [`/incident-postmortem`](../incident-postmortem/SKILL.md).
- Pre-launch usability testing: use [`/usability-test-plan`](../usability-test-plan/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
