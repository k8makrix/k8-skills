---
name: test-case-design
description: >-
  Expand Gherkin acceptance criteria with boundary value analysis, equivalence
  partitioning and decision tables, so gaps show up before anyone writes a
  test. Use when a story has AC and you want a systematic edge-case pass.
  Triggers: "expand the AC", "boundary value analysis", "equivalence
  partitioning", "decision table", "what about edge cases".
status: experimental
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, engineering, quality]
---

# /test-case-design -- Apply systematic test design techniques to acceptance criteria [Experimental]

Use this when you have Gherkin acceptance criteria and want to expand them using formal test design techniques: boundary value analysis, equivalence partitioning and decision tables. It turns an intuitive "what about edge cases?" into a systematic process that catches gaps before engineers write a single test. It works for PMs writing AC and for engineers generating tests from AC. You walk away with additional Gherkin scenarios, each labelled with its technique, ready to fold into the story or feed straight to [`/tdd-tests`](../tdd-tests/SKILL.md) or [`/e2e-test-gen`](../e2e-test-gen/SKILL.md).

> **Related skills:** Feeds [`/tdd-tests`](../tdd-tests/SKILL.md) and [`/e2e-test-gen`](../e2e-test-gen/SKILL.md) for test generation. Pairs with [`/edge-case-hunt`](../edge-case-hunt/SKILL.md) for persona-driven edge cases. Follows [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills), which writes the initial AC.

## You provide

- `{{acceptance_criteria}}`: Gherkin scenarios pasted from a story, or the full story. If it is a full story, the AC is extracted from it.
- `{{techniques}}` (optional): which techniques to apply. Default: all applicable.
  - Boundary value analysis (BVA): for any field with min, max or length constraints.
  - Equivalence class partitioning (ECP): for inputs that fall into categories.
  - Decision tables: for features with multiple interacting conditions.
- `{{risk_appetite}}`: how thorough. Quick pass flags obvious gaps; full audit is an exhaustive expansion.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. If the user pastes a full story, extract the Gherkin AC and work from those.

### Step 2: Analyze each scenario

For each existing Gherkin scenario, identify:

**Inputs and conditions:**
- What values does the user provide? (form fields, selections, quantities)
- What system state is assumed? (logged in, has items, first visit)
- What external conditions apply? (network, permissions, time)

**For each input, determine the applicable technique:**

| Input type | Technique | What to check |
|---|---|---|
| Numeric range (age, quantity, price) | BVA | Min, min-1, min+1, max, max-1, max+1, zero, negative |
| Text field (name, email, search) | BVA + ECP | Empty, min length, max length, special chars, unicode, whitespace-only |
| Selection (dropdown, radio, toggle) | ECP | Each valid option, invalid option, no selection |
| Boolean (checkbox, toggle) | ECP | True, false, unset (if applicable) |
| Multiple interacting conditions | Decision table | All valid combinations, conflicting states |

### Step 3: Generate expanded scenarios

For each gap found, write additional Gherkin scenarios:

```gherkin
Scenario: [Technique] -- [what this tests]
Given [setup that creates the boundary/partition condition]
When [user action]
Then [expected observable outcome]
```

**Labelling convention:** prefix scenario names with the technique:
- `[BVA]`: boundary value analysis
- `[ECP]`: equivalence class partitioning
- `[DT]`: decision table

### Step 4: Present the expansion

Output two sections:

**Coverage summary table:**

| Original scenario | Technique applied | New scenarios added | Risk if untested |
|---|---|---|---|
| (scenario name) | BVA | 3 | User enters value at boundary, system crashes |
| (scenario name) | ECP | 2 | Invalid category accepted silently |

**Expanded Gherkin scenarios:**
- Group by original scenario.
- Mark each as `[BVA]`, `[ECP]` or `[DT]`.
- Include a one-line rationale for each.

### Step 5: Review with the user

Ask:
- Which expanded scenarios should be added to the story?
- Any scenarios that are overkill for your risk level?
- Want me to merge these into the original story AC?
- Ready to feed these to [`/tdd-tests`](../tdd-tests/SKILL.md) or [`/e2e-test-gen`](../e2e-test-gen/SKILL.md)?

## Output contract

Present the expanded scenarios in the conversation. The user merges them into their story or feeds them to test generation skills.

- [ ] The output has a coverage summary table (original scenario, technique, new scenarios added, risk if untested) and the expanded scenarios grouped by original scenario.
- [ ] Every expanded scenario is valid Gherkin (Given/When/Then) and tests an observable outcome, not internal state.
- [ ] Every scenario name carries its technique prefix (`[BVA]`, `[ECP]` or `[DT]`) and the boundary value or partition class.
- [ ] Every scenario has a one-line rationale.
- [ ] Values are specific: "enters 'ab' (2 characters, minimum length)", not "enters a short name".
- [ ] Scenarios that are already well covered are flagged "adequate", not expanded.
- [ ] A quick pass adds 5-10 scenarios; a full audit adds as many as the inputs demand.
- [ ] Technique names are the standard ones (equivalence partitioning, boundary value analysis and so on).

## Ruled out

- Never write an expanded scenario outside Given/When/Then.
- Never assert on internal state; test observable outcomes.
- Never use vague values ("a short name"); name the exact boundary or partition.
- Never expand a scenario that is already well covered; flag it as adequate and move on.

## Not covered

- Turning the scenarios into unit tests: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Turning them into Playwright e2e tests: use [`/e2e-test-gen`](../e2e-test-gen/SKILL.md).
- Generating a full test suite with AI and review annotations: use [`/ai-test-gen`](../ai-test-gen/SKILL.md).
- Persona-driven edge cases rather than technique-driven ones: use [`/edge-case-hunt`](../edge-case-hunt/SKILL.md).
- Writing the AC in the first place: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- Checking which AC the existing suite already covers: use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
