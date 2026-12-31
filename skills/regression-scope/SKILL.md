---
name: regression-scope
description: >-
  Define regression test scope for a release: map changed code to the Gherkin
  scenarios at risk, choose full, targeted or smoke-only, and write a scope
  document the team can execute. Use when preparing a release and deciding
  what to regression test. Triggers: "regression scope", "what should we
  regression test", "targeted regression", "release testing scope".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, engineering, release]
---

# /regression-scope -- Define regression test scope for a release [Experimental]

Use this when preparing a release and you need to decide what to regression test. The skill maps changed code to affected Gherkin scenarios, decides whether to run full or targeted regression, and produces a scope document the team can execute against. It prevents both under-testing (missed regressions) and over-testing (running everything when only a small area changed).

> **Related skills:** Follows [`/test-coverage-audit`](../test-coverage-audit/SKILL.md), which shows existing coverage before you scope regression. Feeds [`/production-testing`](../production-testing/SKILL.md) for post-deploy verification. Hands off to [`/exploratory-test-charter`](../exploratory-test-charter/SKILL.md) for areas worth exploring. Part of the `/release-ready` skillset.

## You provide

- `{{release_name}}`: the release being scoped.
- `{{release_scope}}`: what's shipping: a list of stories, PRs, or a summary of changes.
- `{{changed_areas}}`: which modules, services, or components were modified.
- `{{dependencies}}`: what the changed code depends on, and what depends on it.
- `{{release_risk}}`: routine or high-stakes. It affects scope.
- `{{time_available}}`: how much testing time there is before the release.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Map changes to affected scenarios

For each changed area, identify which Gherkin scenarios could be affected:

Record each row in the change map in [`reference/scope-template.md`](reference/scope-template.md#change-map-step-2): changed area, affected stories, Gherkin scenarios at risk, impact type.

**Impact types:**
- **Direct:** The changed code implements this scenario
- **Indirect:** The changed code is a dependency of this scenario's code path

### Step 3: Define regression scope

Choose the scope level with these decision criteria:
- Changes touch shared infrastructure? -> Full regression
- Changes isolated to one feature? -> Targeted regression
- Config-only or copy changes? -> Smoke-only

Fill the template in [`reference/scope-template.md`](reference/scope-template.md): header, the scope decision and its rationale, the targeted regression suite (scenarios, Must-run / Should-run priority, estimated time), the total estimated regression time as a visible sum, the exclusions with rationale, and the smoke tests that always run.

### Step 4: Review

Ask:
- Does the scope feel right for the risk level of this release?
- Any areas I excluded that you'd want to include as a safety net?
- Is the estimated regression time feasible before the release?
- Want to generate exploratory test charters for any areas using [`/exploratory-test-charter`](../exploratory-test-charter/SKILL.md)?

## Output contract

Present the regression scope in the conversation. The user executes against it before the release.

- [ ] Every changed area maps to named Gherkin scenarios, each marked Direct or Indirect.
- [ ] The scope decision (Full, Targeted or Smoke-only) cites the decision criterion that chose it.
- [ ] Every suite row has a Must-run or Should-run priority and an estimated time, and the total is summed visibly.
- [ ] Every excluded area has a rationale.
- [ ] Smoke tests are present, whatever the scope level.
- [ ] Prose is plain and direct: no em-dashes, no hedging, no filler.

## Writing guidelines

- Regression scope is a risk decision, not a completeness decision: you're choosing what to verify, not trying to test everything.
- Always include the rationale for exclusions: "we didn't test X because Y" prevents blame if something breaks.
- Smoke tests are non-negotiable regardless of scope level.
- Connect everything back to Gherkin scenarios: if you can't name the scenario at risk, the regression scope is based on guesswork.

## Ruled out

- Never try to test everything; scope is a risk decision.
- Never exclude an area without a rationale.
- Never drop smoke tests, whatever the scope level.
- Never scope on guesswork: if you can't name the scenario at risk, find it first.

## Not covered

- Understanding existing coverage first: use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).
- Post-deploy verification: use [`/production-testing`](../production-testing/SKILL.md).
- Planning tests for a whole feature by risk: use `/risk-based-test-plan`.
- The full release readiness check: use `/release-ready`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
