---
name: test-coverage-audit
description: >-
  Map every Gherkin acceptance criterion in a set of stories against the
  existing test suite, find the gaps and rank them by risk. Use when you need
  to know what is untested and how dangerous that is, not a code coverage
  percentage. Triggers: "test coverage audit", "which AC are untested", "AC to
  test traceability", "coverage gaps".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, engineering, quality]
---

# /test-coverage-audit -- Assess test coverage gaps against acceptance criteria [Experimental]

Use this when you want to know how well your test suite covers the acceptance criteria in your stories. The skill maps Gherkin AC from stories against the existing test suite, identifies unmatched AC (coverage gaps) and classifies the gaps by risk. You walk away with an audit report that tells you exactly what is untested, how dangerous that is and what kind of test closes each gap. Coverage here means AC-to-test mapping, not code coverage percentage: a suite can have 90% code coverage and still miss critical AC.

> **Related skills:** Use [`/test-strategy`](../test-strategy/SKILL.md) to define where tests should live. Follows [`/test-case-design`](../test-case-design/SKILL.md), which expands AC before the audit. Feeds `/risk-based-test-plan` for prioritizing gap closure. Part of the `/quality-check` skillset.

## You provide

- `{{stories}}`: the stories or epics to audit. Paste stories with Gherkin AC, or point to a set of stories (epic, sprint, feature area).
- `{{test_suite}}`: where the tests are: file paths, test framework, CI output.
- `{{scope}}`: full audit or targeted: a single feature, one sprint's stories, or the whole product.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Extract the AC inventory

List every Gherkin scenario from `{{stories}}`:

```markdown
| Story | Scenario | AC text (Given/When/Then summary) |
|---|---|---|
| {{story_id}} | {{scenario_name}} | {{one-line summary}} |

Count: {{total_scenarios}} Gherkin scenarios across {{total_stories}} stories.
```

### Step 3: Map AC to tests

For each Gherkin scenario, find the test(s) in `{{test_suite}}` that cover it:

```markdown
| Scenario | Test file | Test name | Coverage |
|---|---|---|---|
| {{scenario}} | {{file}} | {{test_name}} | Full / Partial / None |
```

**Coverage definitions:**
- **Full:** a test directly maps to this scenario (setup matches Given, action matches When, assertion matches Then).
- **Partial:** a test covers part of the scenario but misses conditions or assertions.
- **None:** no test maps to this scenario.

### Step 4: Classify gaps by risk

For each gap (Partial or None), assess the risk:

```markdown
| Scenario | Coverage | Risk level | Rationale |
|---|---|---|---|
| {{scenario}} | None | Critical | User-facing workflow, high traffic |
| {{scenario}} | Partial | Medium | Error path, workaround exists |
```

### Step 5: Generate the report

Fill the template in [`reference/report-template.md`](reference/report-template.md): coverage summary (Full, Partial, None with counts and percentages), the AC-to-test ratio, critical gaps (fix now), medium gaps (fix this sprint), low gaps (backlog) and patterns observed.

### Step 6: Review

Ask:
- Do the risk classifications match your intuition?
- Any gaps you'd reclassify based on upcoming releases or known issues?
- Want to use [`/test-case-design`](../test-case-design/SKILL.md) to expand AC for the critical gaps?
- Want to feed the critical gaps to [`/tdd-tests`](../tdd-tests/SKILL.md) or [`/e2e-test-gen`](../e2e-test-gen/SKILL.md)?

## Output contract

Present the audit report in the conversation. The user tracks gap closure in their sprint planning.

- [ ] Every Gherkin scenario in scope appears in the AC inventory, and the count matches.
- [ ] Every scenario is marked Full, Partial or None against a named test file and test name, or "None".
- [ ] The coverage summary percentages add up from the counts, and the AC-to-test ratio is stated as covered/total.
- [ ] Every gap has a risk level, a rationale and a recommended test type.
- [ ] Every gap says specifically what is missing: "no test verifies the error message text", not "error handling untested".
- [ ] Patterns observed names any systemic gap (for example, error paths untested across all stories).
- [ ] The report follows [`reference/report-template.md`](reference/report-template.md).

## Ruled out

- Never report code coverage percentage as AC coverage. A suite can have 90% code coverage and still miss critical AC.
- Never describe a gap vaguely ("error handling untested"); name what no test verifies.
- Never list a gap without a risk level and a recommended test type. The audit must be actionable.
- Never stop at individual gaps when a pattern exists; a consistently untested path is a systemic issue and is named as one.

## Not covered

- Deciding where tests should live and at which level: use [`/test-strategy`](../test-strategy/SKILL.md).
- Expanding the AC with boundary and partition cases first: use [`/test-case-design`](../test-case-design/SKILL.md).
- Prioritizing which gaps to close: use `/risk-based-test-plan`.
- Writing the missing tests: use [`/tdd-tests`](../tdd-tests/SKILL.md) or [`/e2e-test-gen`](../e2e-test-gen/SKILL.md).
- Reporting suite health over time (flaky tests, pass rates): use [`/test-health-report`](../test-health-report/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
