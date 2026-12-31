---
name: ai-test-gen
description: >-
  Generate test cases with AI from Gherkin acceptance criteria, existing code,
  or both, with a review annotation on every test. Use when a team wants
  agent-generated tests under the TDD++ workflow, e2e first, ready for human
  review. Triggers: "generate tests with AI", "AI test generation", "tests from
  acceptance criteria", "TDD++".
status: experimental
updated: 2026-10-19
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, ai, engineering]
---

# /ai-test-gen -- Generate test cases using AI from requirements, code, or both [Experimental]

Use this when you want AI agents to generate tests from Gherkin acceptance criteria, existing code, or both, and you need every generated test traceable and reviewable. It operationalizes the TDD++ workflow: AC, then agent-generated tests, then human review. It applies the inverted testing pyramid: e2e tests first as the primary validation, unit tests as implementation detail. You walk away with a complete test file where each test cites its source, names its technique and carries a confidence annotation telling the reviewer what to check.

> **Related skills:** Use [`/e2e-test-gen`](../e2e-test-gen/SKILL.md) instead for Playwright-specific e2e tests. Use [`/tdd-tests`](../tdd-tests/SKILL.md) instead for manual AC-to-test mapping. Follows [`/test-case-design`](../test-case-design/SKILL.md), which expands AC before generating.

## You provide

- `{{feature_name}}`: the feature the suite covers.
- `{{source_material}}`: what tests are generated from: Gherkin AC only (requirements-driven), code only (behavior capture), or both (full coverage).
- `{{tech_stack}}`: language, test framework and test runner.
- `{{test_level_priority}}`: e2e first (recommended), integration, or unit.
- `{{existing_tests}}` (optional): example tests whose style the new ones should match.
- `{{review_rigor}}`: quick scan or thorough human review.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: source material, tech stack, test level priority, existing test patterns and review rigor.

### Step 2: Generate tests

Follow the inverted pyramid:

1. **E2e tests first:** generate from Gherkin AC. These validate what the user experiences. Each AC scenario becomes at least one e2e test.
2. **Integration tests second:** generate for service boundaries, API contracts and data transformations. These catch issues between components.
3. **Unit tests last:** generate only for complex business logic that benefits from isolation. In AI-assisted development, unit tests mostly verify how the agent implemented something, not whether it works.

For each test, include:
- a comment citing which AC scenario or code path it covers;
- the technique that generated it (AC mapping, BVA, ECP, code analysis);
- a review annotation: `// REVIEW: [confidence level] -- [what to check]`.

**Review annotations:**

| Confidence | Meaning | Human action |
|---|---|---|
| `HIGH` | Direct AC-to-test mapping, straightforward assertion | Quick scan |
| `MEDIUM` | Inferred behavior, edge case expansion | Verify the expected value |
| `LOW` | Generated from code analysis, no AC backing | Validate this is intended behavior |

### Step 3: Present for human review

Assemble the suite using the template below, with the generation summary, the human review checklist and the complete test file.

```markdown
## AI-Generated Test Suite: {{feature_name}}

**Generated from:** {{AC only / Code only / Both}}
**Test framework:** {{framework}}
**Date:** {{date}}

### Generation summary

| Test level | Count | From AC | From code | Confidence |
|---|---|---|---|---|
| E2e | {{count}} | {{count}} | {{count}} | {{avg confidence}} |
| Integration | {{count}} | {{count}} | {{count}} | {{avg confidence}} |
| Unit | {{count}} | {{count}} | {{count}} | {{avg confidence}} |

### Human review checklist

Before accepting generated tests:
- [ ] Do HIGH-confidence tests match intended behavior?
- [ ] Do MEDIUM-confidence tests have correct expected values?
- [ ] Do LOW-confidence tests represent behavior you want to preserve?
- [ ] Are there AC scenarios with no generated test? (Coverage gap)
- [ ] Do test names describe behavior, not implementation?
- [ ] Are mocks realistic (not over-mocked)?

### Generated tests

(Complete test file with review annotations on each test)
```

### Step 4: Review

Ask:
- Do the generated tests match what you expected?
- Any LOW-confidence tests to remove or adjust?
- Any AC scenarios I missed?
- Want to run these and see which pass and which fail?

## Output contract

- [ ] E2e tests come first; every AC scenario has at least one e2e test, or the gap is named.
- [ ] Every test has a source comment (AC scenario or code path), a technique, and a `HIGH`, `MEDIUM` or `LOW` review annotation saying what to check.
- [ ] Unit tests exist only for complex business logic that benefits from isolation.
- [ ] Every code path with no AC behind it is flagged as a requirements gap.
- [ ] The generation summary counts match the generated file, by level and by source.
- [ ] The human review checklist is included unchanged.
- [ ] Presented in the conversation for the user to review, adjust and integrate into the codebase.

## Ruled out

- Never hand over AI-generated tests without review annotations. AI-generated tests without human review are dangerous.
- Never lead with unit tests. The inverted pyramid is the default.
- Never over-generate unit tests just because it's easy. Fewer meaningful tests beat more trivial ones.
- Never let a test go uncited. Every test names its AC scenario or code path so a human can trace it.
- Never treat a code path with no AC as only a testing gap. It is a requirements gap; flag it.

## Not covered

- Playwright-specific e2e generation: use [`/e2e-test-gen`](../e2e-test-gen/SKILL.md).
- Mapping AC to tests by hand: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Expanding AC with BVA and ECP before generating: use [`/test-case-design`](../test-case-design/SKILL.md).
- Deciding where tests fit in the overall strategy: use [`/test-strategy`](../test-strategy/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
