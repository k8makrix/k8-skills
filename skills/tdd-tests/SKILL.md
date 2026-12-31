---
name: tdd-tests
description: >-
  Generate failing tests from a story's Gherkin acceptance criteria, expanded
  with BVA, ECP and decision tables, and wired as guardrails for a coding
  agent. Use when you have AC and want tests before any implementation code.
  Triggers: "write tests first", "TDD tests", "failing tests", "tests from
  acceptance criteria".
status: stable
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [tdd, testing, engineering]
---

# /tdd-tests -- Generate failing tests from acceptance criteria [Stable]

Use this when you have a user story with Gherkin acceptance criteria and need failing tests before writing implementation code. It maps Given/When/Then directly to test setup/action/assertion, expands coverage with formal test design techniques, and pins the result as the guardrail a coding agent implements against. This is the first step in the TDD++ workflow: tests come before code. You walk away with a complete, runnable test file that fails on first run (the Red phase).

> **Related skills:** Follows [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills) when the story has no Gherkin AC yet. Use [`/test-case-design`](../test-case-design/SKILL.md) first for a more thorough expansion. Feeds [`/tdd-implement`](../tdd-implement/SKILL.md) for the green phase, then [`/tdd-refactor`](../tdd-refactor/SKILL.md).

## You provide

- `{{user_story}}`: the full story with Gherkin acceptance criteria (Given/When/Then scenarios). If it has no Gherkin AC, ask for them or offer to write them first with [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- `{{tech_stack}}`: language, test framework and relevant libraries, for example TypeScript + Jest + React Testing Library, Python + pytest, Ruby + RSpec.
- `{{code_context}}` (optional): relevant existing code, module structure or API contracts the tests should work against.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing. If the story has no Gherkin AC, stop and help write them with [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).

### Step 2: Map criteria to tests

For each acceptance criterion, generate a failing test:

- **Given** to test setup (arrange)
- **When** to action (act)
- **Then** to assertion (assert)
- **And/But** to additional setup, actions or assertions within the same test

Output a complete, runnable test file, adapted to `{{tech_stack}}`:

```
// Example structure (adapt to the user's tech stack)

describe('(Feature name)', () => {

  // Scenario 1: (Scenario name from acceptance criteria)
  it('should (expected behavior from Then clause)', () => {
    // Given: (setup from Given clause)
    // When: (action from When clause)
    // Then: (assertion from Then clause)
  });

  // Scenario 2: (Error path scenario name)
  it('should (error handling behavior)', () => {
    // Given: (error setup)
    // When: (action that triggers error)
    // Then: (error assertion)
  });

  // Scenario 3: (Edge case scenario name)
  it('should (edge case behavior)', () => {
    // Given: (edge case setup)
    // When: (action)
    // Then: (expected behavior)
  });
});
```

### Step 3: Apply test design techniques

For each input in the AC:
- **Boundary value analysis (BVA):** test at min, max, min-1, max+1, zero and negative for numeric inputs.
- **Equivalence class partitioning (ECP):** test one value from each valid and invalid partition.
- **Decision tables:** for features with multiple interacting conditions, test key combinations.

Mark the expanded tests `// [BVA]`, `// [ECP]` or `// [DT]` to trace which technique generated them. For a more thorough expansion, run [`/test-case-design`](../test-case-design/SKILL.md) before generating tests.

### Step 4: Check for missing coverage

Review for gaps:
- Edge cases the AC doesn't cover (empty states, max lengths, concurrent actions, invalid inputs)?
- Error paths (network failures, auth failures, validation errors)?
- Boundary conditions (first item, last item, zero, one, many)?

Propose tests for any gaps, marked clearly as "additional coverage beyond AC."

### Step 5: Wire the tests as agent guardrails (Spec-Driven Development)

If a coding agent (Claude Code, Copilot, Cursor, Codex) will write the implementation, the failing tests are not just a Red phase: they are the executable guardrail layer of a versioned spec. In 2026 Spec-Driven Development, the spec is the primary artifact and code is generated from it. Tools like GitHub Spec Kit make the spec the source of truth, with 30-plus agent integrations. The tests are what keep the agent from operating in a vacuum.

- **Promote assertions into the spec's Success Criteria.** Copy the "these inputs produce these outputs" assertions, including the Step 3 BVA, ECP and DT cases, into a `## Success Criteria` block the agent reads before writing code. The spec states the behavior; the test file proves it.
- **Pin the test file as a non-negotiable.** The agent implements until the suite goes green and does not edit the tests to make them pass. This is the architectural separation TDD always provided, now enforced against an autonomous writer.
- **Commit the failing tests first.** A committed Red state gives the agent a verifiable target and gives you a clean diff to review. The test file is the contract; the agent's job is to satisfy it, not redefine it.

State plainly which tests are guardrails and which are exploratory. If you can't yet assert exact outputs for a scenario, mark it `[REVIEW: spec gap]` rather than letting the agent invent the expected behavior. Hand the green phase to [`/tdd-implement`](../tdd-implement/SKILL.md), then [`/tdd-refactor`](../tdd-refactor/SKILL.md).

### Step 6: Review with the user

Present the test file as a code block in the conversation and ask:
- Do these tests capture what the acceptance criteria intended?
- Are the test names clear enough that a failing test tells you exactly what's broken?
- Is the setup realistic for your codebase (mocking strategy, test data, dependencies)?
- Any tests that seem redundant or test the wrong thing?

Make edits as needed. The user copies the file into their codebase and runs it to confirm every test fails (Red phase).

## Output contract

- [ ] The file contains no implementation code, and every test fails when first run.
- [ ] Every Gherkin scenario has at least one test, with a comment citing the scenario it covers.
- [ ] Each test verifies one behavior; no test name includes "and".
- [ ] Test names describe expected behavior ("should display error message when email is invalid"), not implementation ("test email validation").
- [ ] Assertions are on observable outcomes (UI changes, return values, API responses), not internals (database calls, internal state).
- [ ] Tests are independent: each runs in isolation, in any order, with no shared state.
- [ ] Expanded tests carry `[BVA]`, `[ECP]` or `[DT]`; gap tests are marked "additional coverage beyond AC".
- [ ] When an agent will implement, guardrail tests are distinguished from exploratory ones, and any unassertable scenario carries `[REVIEW: spec gap]`.
- [ ] Style, naming and mocking match the team's existing conventions, or the user was asked.

## Ruled out

- Never write implementation code. Every test must fail on first run.
- Never test internals (database calls, internal state) instead of behavior.
- Never share state between tests or depend on run order.
- Never let the agent edit the pinned tests to make them pass.
- Never let an agent invent expected behavior for a scenario you can't assert yet; mark it `[REVIEW: spec gap]`.

## Not covered

- Writing the story and its Gherkin AC: use [`/story-write`](https://k8mak.com/skills/story-write/?utm_source=github&utm_medium=skills-repo&utm_campaign=k8-skills).
- A full BVA/ECP expansion before generating: use [`/test-case-design`](../test-case-design/SKILL.md).
- The green phase: use [`/tdd-implement`](../tdd-implement/SKILL.md). The refactor: use [`/tdd-refactor`](../tdd-refactor/SKILL.md).
- Locking in the behavior of existing untested code: use [`/pinning-tests`](../pinning-tests/SKILL.md).
- AI-generated tests from AC or code with confidence annotations: use [`/ai-test-gen`](../ai-test-gen/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
