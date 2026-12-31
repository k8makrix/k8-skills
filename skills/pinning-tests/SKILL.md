---
name: pinning-tests
description: >-
  Write pinning (characterization) tests that lock legacy code's current
  behavior, bugs included, before you change it. Use when you must modify
  existing code that has no tests. Triggers: "pinning tests", "legacy safety
  net", "behavior lock", "characterization tests".
status: stable
updated: 2026-12-24
category: Engineering
version: 1.0.0
license: MIT
distribution: public
tags: [testing, legacy-code, engineering]
---

# /pinning-tests -- Generate pinning tests for legacy code before modification [Stable]

Use this when you need to modify existing code that has no tests. Pinning tests capture the current behavior -- even if buggy -- so you can make changes safely without accidentally breaking things. You walk away with a test file that passes against today's code, a coverage summary, and a list of behaviors that look like bugs. It is a safety net for a change, not a bug fix: the tests assert what the code does, not what it should do.

> **Related skills:** Use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md) first to find which code paths have AC coverage before pinning. Feeds [`/tdd-refactor`](../tdd-refactor/SKILL.md), which refactors once the safety net is in place.

## You provide

- `{{code}}`: the function, class, module or file that needs pinning tests, as pasted code or file paths.
- `{{tech_stack}}`: language and test framework (for example, "JavaScript, Mocha" or "Python, pytest").
- `{{planned_change}}`: a brief description of the upcoming modification, so tests can focus on the areas most at risk of unintended breakage.
- `{{acceptance_criteria}}` (optional): any acceptance criteria or story for the code, by link or pasted. If there are none, say so.

## Process

### Step 1: Gather inputs

Ask for anything in **You provide** that is missing: the code to pin, the tech stack and what you plan to change.

### Step 2: Check for existing acceptance criteria

Before analyzing the code, check if acceptance criteria exist for the code being modified. [`/test-coverage-audit`](../test-coverage-audit/SKILL.md) finds which code paths have AC coverage.

1. **AC exists:** Pin against the AC. Each Gherkin scenario should have a pinning test that verifies the current behavior matches (or diverges from) the specified AC.
2. **AC doesn't exist:** Pin observed behavior. Document that no AC was found -- the pinning tests capture what the code does, not what it was supposed to do.
3. **AC partially exists:** Pin against AC where available, pin observed behavior for the rest. Flag the gap.

**Document the AC status in the test file:**
```
// AC STATUS: [Has AC / No AC / Partial AC]
// Source: [story link or "no AC found"]
```

### Step 3: Analyze the code

Before writing tests:
1. Identify all public functions, methods, and entry points
2. Trace the main execution paths (happy path, error paths, branches)
3. Note any side effects (database writes, API calls, file operations, state mutations)
4. Identify input types and boundary values
5. Note any behavior that looks buggy -- pin it anyway, but flag it

### Step 4: Write pinning tests

For each public function or entry point, write tests in the `{{tech_stack}}` framework that:

1. **Capture current behavior** -- what the code does today, whether correct or not
2. **Cover main paths** -- the primary success case and the most obvious failure cases
3. **Hit branches** -- if there are conditionals, test both sides
4. **Test edge cases** -- null/undefined inputs, empty collections, boundary values
5. **Will break if behavior changes** -- the whole point is detecting unintended changes

Label every test clearly:
```
PINNING: (description of current behavior being captured)
```

Rules:
- **Do not fix bugs** -- if the code returns the wrong value, the pinning test asserts the wrong value. That's correct.
- **Do not improve the code** -- no refactoring, no cleanup, no optimization.
- **Do not add new functionality** -- only capture what exists.
- **Mock external dependencies** -- if the code calls APIs, databases, or file systems, mock them to capture the code's logic in isolation.

### Step 5: Verify

If running in Claude Code with shell access:
1. Run the pinning tests with the project's test runner -- they should all pass against the current code
2. If any test fails, the test is wrong (it's not capturing actual behavior). Fix the test, not the code.

### Step 6: Present results

Output:
- The complete test file with all pinning tests
- A coverage summary: which functions/methods are pinned, which aren't
- A list of flagged behaviors: "This looks like a bug, but the pinning test captures current behavior. Consider fixing after your changes."

Write test files directly if running in Claude Code with file access. Place them alongside the code being pinned, following the project's test file conventions. Otherwise, present in the conversation for the user to copy.

Ask the user:
- Are there specific paths or behaviors you want pinned more thoroughly?
- Ready to make your changes with this safety net in place?

## Output contract

- [ ] The test file opens with the `AC STATUS` and `Source` comment.
- [ ] Every test name starts with `PINNING:` and describes the current behavior it captures.
- [ ] Every public function or entry point has a test for its main success case, its obvious failure cases and both sides of each conditional, or is listed as not pinned in the coverage summary.
- [ ] Edge cases (null or undefined inputs, empty collections, boundary values) are covered where the inputs allow them.
- [ ] Every behavior that looks like a bug is asserted as it is and flagged with a comment, for example `// PINNING: Returns -1 for empty input (likely a bug -- consider fixing after changes)`.
- [ ] External dependencies are mocked, and each test runs in isolation with no shared mutable state.
- [ ] Tests assert what the code returns or does, not how it does it internally.
- [ ] With shell access, every pinning test was run and passes against the current code; without it, the output says the tests were not run.
- [ ] The coverage summary and the flagged-behaviors list are included.

## Writing guidelines

- **Pin behavior, not implementation** -- test what the function returns or does, not how it does it internally. Pinning tests should survive internal refactoring.
- **Label everything** -- every test name starts with "PINNING:" so future developers know these tests capture legacy behavior, not intended behavior.
- **Flag bugs explicitly** -- when you see behavior that looks wrong, add a comment: `// PINNING: Returns -1 for empty input (likely a bug -- consider fixing after changes)`
- **Keep tests independent** -- each test should be runnable in isolation, no shared mutable state between tests.
- **Err on the side of more tests** -- pinning tests are cheap insurance. When in doubt, add the test.

## Ruled out

- Never fix bugs while pinning. If the code returns the wrong value, the pinning test asserts the wrong value.
- Never improve the code: no refactoring, no cleanup, no optimization.
- Never add new functionality; only capture what exists.
- Never fix the code to make a pinning test pass. A failing pinning test is wrong; fix the test.
- Never test internal implementation details; pinning tests should survive internal refactoring.

## Not covered

- Finding which code paths have AC coverage: use [`/test-coverage-audit`](../test-coverage-audit/SKILL.md).
- Refactoring once the safety net is in place: use [`/tdd-refactor`](../tdd-refactor/SKILL.md).
- Writing tests for new behavior from acceptance criteria: use [`/tdd-tests`](../tdd-tests/SKILL.md).
- Deciding what to retest around a change: use [`/regression-scope`](../regression-scope/SKILL.md).

## Examples

**Evidence:** Not run. There is no recorded run on real work yet.
