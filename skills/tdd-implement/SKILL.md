---
name: tdd-implement
description: >-
  Write the minimum implementation that makes existing failing tests pass,
  without touching the tests. Use when you have a red test suite and need the
  Green step of Red-Green-Refactor. Triggers: "implement for tests", "make
  tests pass", "TDD implement", "green step".
status: stable
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [tdd, testing, engineering]
---

# /tdd-implement -- Write minimum implementation to pass failing tests [Stable]

Use this when you have a set of failing tests and need to write the simplest implementation code that makes them all pass. This is the "Green" step of the Red-Green-Refactor TDD cycle. You walk away with implementation files, a pass count, any questionable tests flagged, and a short note on design decisions. It is not for adding features no test asks for: the refactor step comes next.

> **Related skills:** Follows [`/tdd-tests`](../tdd-tests/SKILL.md), which writes the failing tests. Feeds [`/tdd-refactor`](../tdd-refactor/SKILL.md), the next step in the cycle.

## You provide

- `{{failing_tests}}`: the test file(s) to implement against, as pasted code, a file path or a directory. Without them there is nothing to implement; ask for them or run [`/tdd-tests`](../tdd-tests/SKILL.md) first.
- `{{code_context}}` (optional): existing modules, types, interfaces or code the implementation must integrate with, pasted or by path.
- `{{tech_stack}}`: language, framework and test runner, for example "TypeScript, React, Jest" or "Python, FastAPI, pytest".

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: the failing tests, the existing code context and the tech stack. With no failing tests yet, write them first with [`/tdd-tests`](../tdd-tests/SKILL.md).

### Step 2: Analyze the tests

Before writing code:
1. Read every test in `{{failing_tests}}` and understand what behavior it expects.
2. Group tests by the component or function they target.
3. Identify the public API surface the tests expect: function signatures, component props, endpoints.
4. Flag problematic tests: tests that depend on execution order, tests that verify implementation details rather than behavior, tests with unclear assertions, tests that seem to contradict each other.

If you find problematic tests, report them and ask whether to proceed or wait for fixes.

### Step 3: Write the implementation

Follow these rules strictly:
- **Simplest code that passes.** Write the minimum to make every test green. No over-engineering.
- **Do not modify the tests.** The tests are the spec. If one seems wrong, flag it; don't silently change it.
- **Add nothing the tests don't require.** If no test checks for it, don't build it.
- **Match the existing code style.** Follow the patterns, naming and structure in `{{code_context}}`.

### Step 4: Verify

1. If running in Claude Code with shell access, run the tests with the `{{tech_stack}}` test runner and confirm they all pass.
2. If any test fails, debug and fix the implementation, not the test.
3. Report how many tests pass, and any that were skipped or remain failing, with an explanation.

### Step 5: Present the code

Output the implementation with:
- clear file paths for each file created or modified, one file per block;
- brief inline comments only where the logic isn't self-evident;
- a summary of design decisions (for example, "Used a Map instead of an array for O(1) lookup since the test creates 1000 items").

Write files directly if running in Claude Code with file access; otherwise present code blocks in the conversation for the user to copy.

Then ask: want me to run the tests? Ready to move to the refactor step with [`/tdd-refactor`](../tdd-refactor/SKILL.md)? Any tests you want to add before refactoring?

## Output contract

- [ ] Every test from `{{failing_tests}}` passes, or each one still failing or skipped is listed with the reason.
- [ ] No test file was changed.
- [ ] Every function, prop or endpoint in the implementation is exercised by at least one test.
- [ ] No error handling, logging or abstraction appears that no test requires.
- [ ] Each file is presented separately with its path.
- [ ] Any questionable test is named, with why it may be checking the wrong thing ("I wrote code to pass this test, but the test may be checking the wrong thing because...").
- [ ] A short design-decisions summary is included.

## Ruled out

- Never modify a test to make it pass. Flag it instead.
- Never add functionality no test requires: no gold-plating, no error handling, logging or abstractions without a test behind them.
- Never fix a failing test by changing the test. Fix the implementation.
- Never mix several files into one code block.

## Not covered

- Writing the failing tests from acceptance criteria: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Cleaning up the green code: use [`/tdd-refactor`](../tdd-refactor/SKILL.md).
- Learning the TDD practice from scratch: use `/tdd-101`.

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
