---
name: test-strategy
description: >-
  Write a one-page, multi-layer test strategy for a product or feature area:
  which acceptance criteria get tested at which level, automation priorities,
  coverage targets and owners. Use when a team needs a deliberate testing
  approach for a new project or feature area. Triggers: "test strategy",
  "testing approach", "test pyramid", "what should we automate".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, engineering, planning]
---

# /test-strategy -- Create a multi-layer test strategy for a product or feature area [Experimental]

Use this when you need a deliberate testing approach for a product, feature area or new project. The skill maps acceptance criteria types to test levels (unit, integration, e2e), defines automation priorities and builds a coverage model. You walk away with a one-page strategy document the team references when deciding what to test, how, and where in the pyramid, answering "which AC get tested where?"

> **Related skills:** Feeds [`/test-case-design`](../test-case-design/SKILL.md) for expanding AC into test scenarios. Pairs with `/risk-based-test-plan` to prioritize testing effort. Feeds [`/e2e-test-gen`](../e2e-test-gen/SKILL.md) and [`/tdd-tests`](../tdd-tests/SKILL.md), which generate tests from the strategy.

## You provide

- `{{product_or_feature_area}}`: what the strategy is for.
- `{{team_and_stack}}`: team size, engineering capacity, language/framework, CI/CD setup.
- `{{current_testing_state}}`: what tests exist today, and the biggest quality pain point.
- `{{user_risk_profile}}`: who uses this, and the cost of a defect reaching production.
- `{{deployment_cadence}}`: how often the team ships.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing.

### Step 2: Map AC types to test levels

Classify the feature area's acceptance criteria into test levels:

| AC type | Test level | Rationale | Automation priority |
|---|---|---|---|
| User workflow (Given/When/Then with UI) | E2e | Validates real user paths end-to-end | High -- automate happy paths first |
| Data transformation (input -> output) | Integration | Tests service boundaries without UI | High -- fast feedback, high coverage |
| Business rule (conditional logic) | Unit | Tests isolated logic cheaply | Medium -- useful for complex rules |
| Visual/layout (element appears, styling) | Visual regression | Catches unintended UI changes | Low -- add after core coverage exists |
| Performance (response time, throughput) | Performance | Validates non-functional requirements | Low -- add for critical paths |
| Accessibility (assistive tech interaction) | Accessibility | Validates inclusive design | Medium -- automate what tooling supports |

**The inverted pyramid rule:** in AI-assisted development, e2e and integration tests provide the real validation. Unit tests verify how the agent implemented something, not whether it works. Prioritize e2e first, then integration, then unit.

### Step 3: Define the coverage model

For each test level, specify:
- **What to automate:** which Gherkin scenarios get automated tests?
- **What stays manual:** which scenarios need exploratory testing or human judgment?
- **Target coverage:** what percentage of AC should have automated tests at each level?
- **Who owns it:** PM writes AC, engineers write tests, QA reviews coverage.

### Step 4: Generate the strategy

Fill the template in [`reference/strategy-template.md`](reference/strategy-template.md): testing approach (1-2 paragraphs on the overall approach, the inverted pyramid rationale and key risks), test level mapping with automation targets and owners, coverage targets (current, target, gap), the top three automation priorities with reasons, what stays manual, and risks with mitigations.

### Step 5: Review

Ask:
- Does the test level mapping match how your team thinks about testing?
- Are the coverage targets realistic given your team size and deployment cadence?
- Any areas where you'd shift automation priority?
- Ready to use this with [`/test-case-design`](../test-case-design/SKILL.md) to expand AC for your highest-priority areas?

## Output contract

Present the strategy in the conversation. The user adopts it in their project wiki or working agreement.

- [ ] The strategy follows [`reference/strategy-template.md`](reference/strategy-template.md) and fits on one page.
- [ ] Every AC type in the feature area is mapped to a test level with a rationale and automation priority.
- [ ] Levels are prioritized e2e first, then integration, then unit.
- [ ] Every test level has what to automate, what stays manual, a target coverage and an owner.
- [ ] Coverage targets fit the team's actual capacity and deployment cadence.
- [ ] Specific tools (Playwright, Jest, Cypress) are named when the stack is known.
- [ ] The strategy answers "which AC get tested where?"

## Ruled out

- Never recommend more than the team can maintain. A 2-person team can't maintain 500 e2e tests.
- Never let the strategy run past one page. If it's longer, it won't get read.
- Never write a strategy disconnected from the Gherkin AC.
- Never lead with unit tests; the inverted pyramid puts e2e and integration first.

## Not covered

- Expanding AC into boundary and partition scenarios: use [`/test-case-design`](../test-case-design/SKILL.md).
- Prioritizing test effort by risk: use `/risk-based-test-plan`.
- Generating the tests: use [`/e2e-test-gen`](../e2e-test-gen/SKILL.md) or [`/tdd-tests`](../tdd-tests/SKILL.md).
- Checking how well an existing suite covers the AC: use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).
- Planning exploratory sessions for what stays manual: use [`/exploratory-test-charter`](../exploratory-test-charter/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
